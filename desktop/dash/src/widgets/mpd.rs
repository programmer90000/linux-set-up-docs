use super::{menu_button, tag, Ctx};
use crate::source;
use gtk4 as gtk;
use gtk::{glib, prelude::*};
use std::{
    io::{BufRead, BufReader},
    process::{Command, Stdio},
};

#[derive(Clone, Default)]
struct AppStream {
    index: u32,
    name: String,
    vol: u32,
    mute: bool,
}

#[derive(Clone, Default)]
struct PlayerStream {
    name: String,
    status: String,
    artist: String,
    title: String,
    sink_index: Option<u32>,
    vol: u32,
    mute: bool,
}

fn pactl_json(args: &[&str]) -> serde_json::Value {
    Command::new("pactl").arg("--format=json").args(args).output().ok()
        .and_then(|o| serde_json::from_slice(&o.stdout).ok()).unwrap_or_default()
}

fn get_app_streams() -> Vec<AppStream> {
    let v = pactl_json(&["list", "sink-inputs"]);
    v.as_array().cloned().unwrap_or_default().iter().filter_map(|d| {
        let index = d["index"].as_u64()? as u32;
        let props = d["properties"].as_object()?;
        let name = props.get("application.name")
            .or_else(|| props.get("media.name"))
            .and_then(|v| v.as_str())
            .unwrap_or("Unknown")
            .to_string();
            
        let vol = d["volume"].as_object()?.values().next()?["value_percent"]
            .as_str()?.trim_end_matches('%').parse().ok().unwrap_or(100);
            
        let mute = d["mute"].as_bool().unwrap_or(false);
        Some(AppStream { index, name, vol, mute })
    }).collect()
}

fn get_players() -> Vec<String> {
    Command::new("playerctl").arg("--list-all").output().ok().map(|o| {
        String::from_utf8_lossy(&o.stdout)
            .lines()
            .map(|s| s.trim().to_string())
            .filter(|s| !s.is_empty())
            .collect()
    }).unwrap_or_default()
}

fn get_player_info(name: &str, streams: &[AppStream]) -> PlayerStream {
    let meta_output = Command::new("playerctl")
        .args(["-p", name, "metadata", "--format", "{{status}}|{{artist}}|{{title}}"])
        .output()
        .ok();
    let meta_str = meta_output
        .map(|o| String::from_utf8_lossy(&o.stdout).trim().to_string())
        .unwrap_or_default();
    
    let mut parts = meta_str.splitn(3, '|');
    let status = parts.next().unwrap_or("Stopped").trim().to_string();
    let artist = parts.next().unwrap_or("").trim().to_string();
    let raw_title = parts.next().unwrap_or("").trim().to_string();
    
    let title = if raw_title.is_empty() { name.to_string() } else { raw_title };
    
    let matched_stream = streams.iter().find(|s| {
        let app_lower = s.name.to_lowercase();
        let player_lower = name.to_lowercase();
        app_lower.contains(&player_lower) || player_lower.contains(&app_lower)
    });
    
    PlayerStream {
        name: name.to_string(),
        status: if status.is_empty() { "Stopped".into() } else { status },
        artist,
        title,
        sink_index: matched_stream.map(|s| s.index),
        vol: matched_stream.map_or(100, |s| s.vol),
        mute: matched_stream.map_or(false, |s| s.mute),
    }
}

fn snapshot() -> Vec<PlayerStream> {
    let streams = get_app_streams();
    let players = get_players();
    
    let mut result = Vec::new();
    let mut matched_players = std::collections::HashSet::new();
    
    for stream in streams {
        let matched_player = players.iter().find(|p| {
            let app_lower = stream.name.to_lowercase();
            let player_lower = p.to_lowercase();
            app_lower.contains(&player_lower) || player_lower.contains(&app_lower)
        });
        
        if let Some(p) = matched_player {
            matched_players.insert(p.clone());
        }
        
        let player_name = matched_player.unwrap_or(&stream.name).clone();
        
        let (status, artist, title) = if let Some(p) = matched_player {
            fetch_metadata_for_player(p)
        } else {
            ("Playing".into(), "".into(), stream.name.clone())
        };
        
        result.push(PlayerStream {
            name: player_name,
            status,
            artist,
            title,
            sink_index: Some(stream.index),
            vol: stream.vol,
            mute: stream.mute,
        });
    }
    
    for player in players {
        if !matched_players.contains(&player) {
            let (status, artist, title) = fetch_metadata_for_player(&player);
            result.push(PlayerStream {
                name: player.clone(),
                status: if status.is_empty() { "Stopped".into() } else { status },
                artist,
                title,
                sink_index: None,
                vol: 100,
                mute: false,
            });
        }
    }
    
    result
}

fn fetch_metadata_for_player(name: &str) -> (String, String, String) {
    let meta_output = Command::new("playerctl")
        .args(["-p", name, "metadata", "--format", "{{status}}|{{artist}}|{{title}}"])
        .output()
        .ok();
    let meta_str = meta_output
        .map(|o| String::from_utf8_lossy(&o.stdout).trim().to_string())
        .unwrap_or_default();
    
    let mut parts = meta_str.splitn(3, '|');
    let status = parts.next().unwrap_or("Playing").trim().to_string();
    let artist = parts.next().unwrap_or("").trim().to_string();
    let raw_title = parts.next().unwrap_or("").trim().to_string();
    let title = if raw_title.is_empty() { name.to_string() } else { raw_title };
    
    (if status.is_empty() { "Playing".into() } else { status }, artist, title)
}

fn snapshots() -> async_channel::Receiver<Option<Vec<PlayerStream>>> {
    let (tx, rx) = async_channel::unbounded();
    let (trigger_tx, trigger_rx) = async_channel::unbounded::<()>();
    
    let t_player = trigger_tx.clone();
    std::thread::spawn(move || {
        if let Ok(mut child) = Command::new("playerctl")
            .args([
                "--all-players",
                "metadata",
                "--format",
                "{{playerName}}:{{status}}:{{title}}",
                "--follow",
            ])
            .stdout(Stdio::piped())
            .spawn()
        {
            if let Some(stdout) = child.stdout.take() {
                for _ in BufReader::new(stdout).lines().flatten() {
                    if t_player.send_blocking(()).is_err() {
                        break;
                    }
                }
            }
            let _ = child.wait();
        }
    });
    
    let t_audio = trigger_tx.clone();
    std::thread::spawn(move || {
        if let Ok(mut child) = Command::new("pactl")
            .arg("subscribe")
            .stdout(Stdio::piped())
            .spawn()
        {
            if let Some(stdout) = child.stdout.take() {
                for line in BufReader::new(stdout).lines().flatten() {
                    if line.contains("sink-input") && t_audio.send_blocking(()).is_err() {
                        break;
                    }
                }
            }
            let _ = child.wait();
        }
    });
    
    std::thread::spawn(move || {
        let snap = snapshot();
        let initial_msg = if snap.is_empty() { None } else { Some(snap) };
        let _ = tx.send_blocking(initial_msg);
        while trigger_rx.recv_blocking().is_ok() {
            while trigger_rx.try_recv().is_ok() {}
            let snap = snapshot();
            let msg = if snap.is_empty() { None } else { Some(snap) };
            if tx.send_blocking(msg).is_err() {
                break;
            }
        }
    });
    rx
}

struct PlayerSection {
    root: gtk::Box,
}

impl PlayerSection {
    fn new() -> Self {
        let root = gtk::Box::new(gtk::Orientation::Vertical, 6);
        let t = gtk::Label::new(Some("Media Players"));
        t.set_xalign(0.0);
        t.add_css_class("section-title");
        root.append(&t);
        PlayerSection { root }
    }
    
    fn update(&self, players: &[PlayerStream]) {
        while let Some(child) = self.root.last_child() {
            if child.has_css_class("section-title") {
                break;
            }
            self.root.remove(&child);
        }
        
        if players.is_empty() {
            let lbl = gtk::Label::new(Some("No active media players"));
            lbl.set_xalign(0.0);
            lbl.add_css_class("muted");
            self.root.append(&lbl);
            return;
        }
        
        for player in players {
            let row = gtk::Box::new(gtk::Orientation::Horizontal, 8);
            row.add_css_class("player-row");
            
            let p_name = player.name.clone();
            let is_playing = player.status == "Playing";
            let is_muted = player.mute;
            let sink_idx = player.sink_index;
            
            let pp_btn = gtk::Button::with_label(if is_playing { "⏸" } else { "▶" });
            pp_btn.add_css_class("flat");
            pp_btn.set_tooltip_text(Some("Play / Pause"));
            
            let mute_btn = gtk::Button::with_label(if is_muted { "🔇" } else { "🔊" });
            mute_btn.add_css_class("flat");
            if is_muted {
                mute_btn.add_css_class("muted");
            }
            mute_btn.set_tooltip_text(Some("Mute / Unmute App Audio"));
            
            // Disable mute button if no matching audio stream is found yet
            mute_btn.set_sensitive(sink_idx.is_some());
            
            let info_box = gtk::Box::new(gtk::Orientation::Vertical, 2);
            info_box.set_hexpand(true);
            
            let title_text = if player.artist.is_empty() {
                player.title.clone()
            } else {
                format!("{} - {}", player.artist, player.title)
            };
            
            let title_lbl = gtk::Label::new(Some(&title_text));
            title_lbl.set_xalign(0.0);
            title_lbl.set_ellipsize(gtk::pango::EllipsizeMode::End);
            
            let subtitle_text = format!("[{}] - {}", player.name, player.status);
            let sub_lbl = gtk::Label::new(Some(&subtitle_text));
            sub_lbl.set_xalign(0.0);
            sub_lbl.add_css_class("muted");
            
            info_box.append(&title_lbl);
            info_box.append(&sub_lbl);
            
            // Volume Scale Slider
            let scale = gtk::Scale::with_range(gtk::Orientation::Horizontal, 0.0, 100.0, 1.0);
            scale.set_size_request(120, -1);
            scale.set_value(player.vol as f64);
            scale.set_draw_value(true);
            scale.set_sensitive(sink_idx.is_some());
            
            let name_clone = p_name.clone();
            pp_btn.connect_clicked(move |btn| {
                let currently_playing = btn.label().as_deref() == Some("⏸");
                btn.set_label(if currently_playing { "▶" } else { "⏸" });
                source::exec(&["playerctl", "-p", &name_clone, "play-pause"]);
            });
            
            if let Some(idx) = sink_idx {
                let idx_mute = idx;
                mute_btn.connect_clicked(move |btn| {
                    let currently_muted = btn.label().as_deref() == Some("🔇");
                    if currently_muted {
                        btn.set_label("🔊");
                        btn.remove_css_class("muted");
                    } else {
                        btn.set_label("🔇");
                        btn.add_css_class("muted");
                    }
                    source::exec(&["pactl", "set-sink-input-mute", &idx_mute.to_string(), "toggle"]);
                });
                
                let idx_vol = idx;
                scale.connect_value_changed(move |s| {
                    let v = s.value() as u32;
                    source::exec(&["pactl", "set-sink-input-volume", &idx_vol.to_string(), &format!("{v}%")]);
                });
            }
            
            row.append(&pp_btn);
            row.append(&mute_btn);
            row.append(&info_box);
            row.append(&scale);
            
            self.root.append(&row);
        }
    }
}

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let base_icon = ctx.cfg.icon.clone().unwrap_or_else(|| "♫".into());
    
    let content = gtk::Box::new(gtk::Orientation::Vertical, 10);
    content.set_margin_start(12);
    content.set_margin_end(12);
    content.set_margin_top(12);
    content.set_margin_bottom(12);
    
    let players_section = PlayerSection::new();
    content.append(&players_section.root);
    
    let (mb, _pop) = menu_button(ctx, &content);
    mb.set_label(&base_icon);
    tag(&mb, "media");
    
    let initial_snap = snapshot();
    if initial_snap.is_empty() {
        mb.set_visible(false);
    } else {
        players_section.update(&initial_snap);
        if let Some(p) = initial_snap.iter().find(|p| p.status == "Playing").or_else(|| initial_snap.first()) {
            let display_text = if !p.title.is_empty() {
                if p.artist.is_empty() { p.title.clone() } else { format!("{} - {}", p.artist, p.title) }
            } else {
                p.name.clone()
            };
            mb.set_label(&format!("♫ {}", display_text));
        }
    }
    
    let rx = snapshots();
    let mbc = mb.clone();
    
    glib::spawn_future_local(async move {
        while let Ok(maybe_players) = rx.recv().await {
            match maybe_players {
                Some(players) => {
                    players_section.update(&players);
                    mbc.set_visible(true);
                    
                    let active_player = players
                        .iter()
                        .find(|p| p.status == "Playing")
                        .or_else(|| players.first());
                    
                    if let Some(p) = active_player {
                        let display_text = if !p.title.is_empty() {
                            if p.artist.is_empty() {
                                p.title.clone()
                            } else {
                                format!("{} - {}", p.artist, p.title)
                            }
                        } else {
                            p.name.clone()
                        };
                        mbc.set_label(&format!("♫ {}", display_text));
                    } else {
                        mbc.set_label(&base_icon);
                    }
                }
                None => {
                    players_section.update(&[]);
                    mbc.set_visible(false);
                }
            }
        }
    });
    
    mb.upcast()
}

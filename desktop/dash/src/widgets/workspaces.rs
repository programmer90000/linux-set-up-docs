use super::{tag, Ctx};
use gtk4 as gtk;
use gtk::{glib, prelude::*};
use swayipc::{Connection, EventStream, Subscribe};
use std::time::Duration;

fn query_workspaces() -> Option<(u64, u64)> {
    let mut conn = Connection::new().ok()?;
    let workspaces = conn.get_workspaces().ok()?;
    
    let current = workspaces
        .iter()
        .position(|w| w.focused)
        .map(|p| (p + 1) as u64)
        .unwrap_or(1);
    
    let total = workspaces.len() as u64;
    
    if total == 0 {
        None
    } else {
        Some((current, total))
    }
}

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let icon = ctx.cfg.icon.clone().unwrap_or_else(|| "▦".into());
    let format = ctx.cfg.format.clone().unwrap_or_else(|| "{icon} {current}/{total}".into());
    let label = gtk::Label::new(Some(&icon));
    tag(&label, "workspaces");
    
    let (tx, rx) = async_channel::unbounded::<(u64, u64)>();
    
    std::thread::spawn(move || {
        if let Some((cur, total)) = query_workspaces() {
            let _ = tx.send_blocking((cur, total));
        }
        
        if let Ok(mut event_stream) = EventStream::new() {
            if event_stream.subscribe(&[Subscribe::Workspace]).is_ok() {
                for event in event_stream {
                    if event.is_ok() {
                        if let Some((cur, total)) = query_workspaces() {
                            if tx.send_blocking((cur, total)).is_err() {
                                return;
                            }
                        }
                    }
                }
            }
        }
        
        loop {
            std::thread::sleep(Duration::from_secs(2));
            if let Some((cur, total)) = query_workspaces() {
                if tx.send_blocking((cur, total)).is_err() {
                    return;
                }
            }
        }
    });
    
    let report = ctx.report.clone();
    let l = label.clone();
    glib::spawn_future_local(async move {
        while let Ok((cur, total)) = rx.recv().await {
            let text = if total == 0 { "n/a".to_string() } else {
                format.replace("{icon}", &icon).replace("{current}", &cur.to_string()).replace("{total}", &total.to_string())
            };
            l.set_text(text.trim());
            report(&text, "");
        }
    });
    label.upcast()
}

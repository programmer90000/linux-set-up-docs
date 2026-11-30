use super::{menu_button, tag, Ctx};
use crate::source;
use gtk4 as gtk;
use gtk::{gio, glib, prelude::*};
use std::{cell::RefCell, process::Command, rc::Rc, time::Duration};

struct NetworkSection {
    root: gtk::Box,
    status_label: gtk::Label,
    type_label: gtk::Label,
    details_label: gtk::Label,
}

impl NetworkSection {
    fn new() -> Self {
        let root = gtk::Box::new(gtk::Orientation::Vertical, 8);
        root.set_margin_start(12);
        root.set_margin_end(12);
        root.set_margin_top(12);
        root.set_margin_bottom(12);
        
        let title = gtk::Label::new(Some("Network Connection"));
        title.set_xalign(0.0);
        title.add_css_class("section-title");
        root.append(&title);
        
        let status_label = gtk::Label::new(Some("Checking status..."));
        status_label.set_xalign(0.0);
        root.append(&status_label);
        
        let type_label = gtk::Label::new(Some("Type: N/A"));
        type_label.set_xalign(0.0);
        root.append(&type_label);
        
        let details_label = gtk::Label::new(Some("Details unavailable"));
        details_label.set_xalign(0.0);
        details_label.add_css_class("muted");
        root.append(&details_label);
        
        NetworkSection { root, status_label, type_label, details_label }
    }
    
    fn update(&self, conn_type: &str, name: &str, details: &str) {
        if conn_type == "down" || name.is_empty() {
            self.status_label.set_text("Status: Disconnected");
            self.type_label.set_text("Type: N/A");
            self.details_label.set_text("Details unavailable");
        } else {
            self.status_label.set_text(&format!("Connected: {}", name));
            self.type_label.set_text(&format!("Type: {}", conn_type));
            self.details_label.set_text(details);
        }
    }
}

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let content = gtk::Box::new(gtk::Orientation::Vertical, 10);
    let net_section = NetworkSection::new();
    content.append(&net_section.root);
    
    let (mb, _pop) = menu_button(ctx, &content);
    mb.set_label("📶❌");
    tag(&mb, "network");
    
    let menu = gio::Menu::new();
    menu.append(Some("Edit Connections"), Some("net_menu.open-nm-editor"));
    
    let popover = gtk::PopoverMenu::from_model(Some(&menu));
    popover.set_parent(&mb);
    popover.set_has_arrow(false);
    
    let action = gio::SimpleAction::new("open-nm-editor", None);
    action.connect_activate(move |_, _| {
        Command::new("nm-connection-editor").spawn().ok();
    });
    
    let action_group = gio::SimpleActionGroup::new();
    action_group.add_action(&action);
    mb.insert_action_group("net_menu", Some(&action_group));
    
    let gesture = gtk::GestureClick::new();
    gesture.set_button(3);
    let popover_clone = popover.clone();
    gesture.connect_pressed(move |_, _, x, y| {
        let rect = gtk::gdk::Rectangle::new(x as i32, y as i32, 1, 1);
        popover_clone.set_pointing_to(Some(&rect));
        popover_clone.popup();
    });
    mb.add_controller(gesture);
    
    let mbc = mb.clone();
    glib::spawn_future_local(async move {
        let ev = source::lines("nmcli monitor");
        loop {
            let output = Command::new("sh")
                .arg("-c")
                .arg(r##"nmcli -t -f TYPE,STATE,CONNECTION dev | awk -F: '$2=="connected" && $3!="" {print $1 ":" $3; f=1} END {if(!f)print "down"}'"##)
                .output();
            
            let conn_info = if let Ok(out) = output {
                String::from_utf8_lossy(&out.stdout).trim().to_string()
            } else {
                "down".into()
            };
            
            let (conn_type, conn_name) = if conn_info == "down" || conn_info.is_empty() {
                ("down", "".to_string())
            } else if let Some((t, n)) = conn_info.split_once(':') {
                (t, n.to_string())
            } else {
                ("unknown", conn_info)
            };
            
            let details_output = Command::new("sh")
                .arg("-c")
                .arg(r##"
                    dev=$(nmcli -t -f DEVICE,STATE dev | awk -F: '$2=="connected"{print $1; exit}')
                    if [ -n "$dev" ]; then
                        ip=$(ip -4 -o addr show dev "$dev" 2>/dev/null | awk '{print $4}' | cut -d/ -f1)
                        speed=$(cat /sys/class/net/$dev/speed 2>/dev/null)
                        if [ -n "$speed" ] && [ "$speed" -gt 0 ] 2>/dev/null; then
                            speed_str="${speed} Mbps"
                        else
                            speed_str="N/A"
                        fi
                        echo "IP: ${ip:-N/A} | Speed: $speed_str"
                    else
                        echo "IP: N/A | Speed: N/A"
                    fi
                "##)
                .output();
                
            let details = if let Ok(out) = details_output {
                String::from_utf8_lossy(&out.stdout).trim().to_string()
            } else {
                "IP: N/A | Speed: N/A".into()
            };
            
            if conn_name == "down" || conn_name.is_empty() {
                mbc.set_label("📶❌");
                mbc.add_css_class("muted");
                net_section.update("down", "", "");
            } else {
                mbc.set_label("📶");
                mbc.remove_css_class("muted");
                net_section.update(&conn_type, &conn_name, &details);
            }
            
            // Wait for next monitor event line
            if ev.recv().await.is_err() {
                break;
            }
        }
    });
    
    mb.upcast()
}

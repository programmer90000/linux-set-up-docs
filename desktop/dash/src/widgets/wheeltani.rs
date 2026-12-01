use super::{tag, Ctx};
use gtk4 as gtk;
use gtk::{glib, prelude::*};
use std::process::Command;

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let icon = ctx.cfg.icon.clone().unwrap_or_else(|| "🖱".into());
    let label = gtk::Label::new(Some(&icon));
    tag(&label, "wheeltani");
    label.set_visible(false);
    
    let label_clone = label.clone();
    
    glib::timeout_add_seconds_local(2, move || {
        let output = Command::new("sh")
            .arg("-c")
            .arg("wayland-wheeltani --status | jq -r '.engine'")
            .output();
        
        let active = if let Ok(out) = output {
            let engine = String::from_utf8_lossy(&out.stdout).trim().to_string();
            engine == "scrolling"
        } else {
            false
        };
        
        label_clone.set_visible(active);
        glib::ControlFlow::Continue
    });
    
    label.upcast()
}

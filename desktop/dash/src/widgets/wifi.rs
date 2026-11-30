use super::{command::{build as cmd, Defaults}, Ctx};
use gtk4 as gtk;
use gtk::{gio, prelude::*};
use std::process::Command;

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let widget = cmd(ctx, Defaults {
        kind: "wifi", 
        icon: "📶",
        watch: Some("nmcli monitor"),
        command: Some(r##"nmcli -t -f TYPE,STATE,CONNECTION dev | awk -F: '$2=="connected" && $3!="" {print $3; f=1} END {if(!f)print "down"}'"##),
        on_click: None,
        ..Default::default()
    });
    
    if let Ok(button) = widget.clone().downcast::<gtk::Button>() {
        let menu = gio::Menu::new();
        menu.append(Some("Edit Connections"), Some("wifi_menu.open-nm-editor"));
        
        let popover = gtk::PopoverMenu::from_model(Some(&menu));
        popover.set_parent(&button);
        popover.set_has_arrow(false);
        
        let action = gio::SimpleAction::new("open-nm-editor", None);
        action.connect_activate(move |_, _| {
            Command::new("nm-connection-editor").spawn().ok();
        });
        
        let action_group = gio::SimpleActionGroup::new();
        action_group.add_action(&action);
        button.insert_action_group("wifi_menu", Some(&action_group));
        
        let gesture = gtk::GestureClick::new();
        gesture.set_button(3);
        let popover_clone = popover.clone();
        gesture.connect_pressed(move |_, _, x, y| {
            let rect = gtk::gdk::Rectangle::new(x as i32, y as i32,  1, 1);
            popover_clone.set_pointing_to(Some(&rect));
            popover_clone.popup();
        });
        button.add_controller(gesture);
    }
    
    widget
}

use super::{menu_button, tag, Ctx};
use gtk4 as gtk;
use gtk::prelude::*;

pub fn build(ctx: &Ctx) -> gtk::Widget {
    let label = super::time_label(ctx, "date", "%a %e %b");
    
    let content = gtk::Box::new(gtk::Orientation::Vertical, 8);
    content.set_margin_start(12);
    content.set_margin_end(12);
    content.set_margin_top(12);
    content.set_margin_bottom(12);
    
    let calendar = gtk::Calendar::new();
    content.append(&calendar);
    
    let (mb, _pop) = menu_button(ctx, &content);
    
    mb.set_child(Some(&label));
    mb.add_css_class("flat");
    tag(&mb, "date");
    
    mb.upcast()
}

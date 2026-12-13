#!/bin/bash

sudo apt update
sudo apt install --no-install-recommends -y sway
sudo apt install -y swaybg
sudo cp desktop/desktop-wallpaper.png /usr/share/pixmaps/
mkdir -p ~/.config/sway/conf.d/
cp desktop/sway/config ~/.config/sway/config
cp desktop/sway/conf.d/autostart.conf ~/.config/sway/conf.d/
cp desktop/sway/conf.d/input.conf ~/.config/sway/conf.d/
cp desktop/sway/conf.d/keybindings.conf ~/.config/sway/conf.d/
cp desktop/sway/conf.d/settings.conf ~/.config/sway/conf.d/
mkdir -p ~/.config/sway/scripts/
cp desktop/scripts/* ~/.config/sway/scripts/

sudo apt install -y build-essential meson ninja-build git libgtk-4-dev guile-3.0-dev libgtk4-layer-shell-dev pkg-config

cd desktop/window-switcher/
cargo build --release
sudo cp target/release/window-switcher /usr/local/bin/
sudo chmod +x /usr/local/bin/window-switcher
cd ../../
sudo cp desktop/assets/window-switcher.png /usr/share/icons/hicolor/scalable/apps/
sudo gtk-update-icon-cache -f /usr/share/icons/hicolor/

sudo apt update
sudo apt install -y build-essential libgtk-3-dev libgtk-layer-shell-dev
cd desktop/icons/
make
sudo make install
cd ../../
mkdir -p ~/.config/desktop-icons/
cp desktop/icons/order.conf ~/.config/desktop-icons/
cp desktop/icons/config.conf ~/.config/desktop-icons/

mkdir -p ~/Desktop/
cp desktop/desktop-files/brave-browser.desktop ~/Desktop/
cp desktop/desktop-files/thunderbird.desktop ~/Desktop/
cp desktop/desktop-files/alacritty.desktop ~/Desktop/
cp desktop/desktop-files/shotcut.desktop ~/Desktop/
cp desktop/desktop-files/vlc.desktop ~/Desktop/
cp desktop/desktop-files/gimp.desktop ~/Desktop/
cp desktop/desktop-files/hard-info-2.desktop ~/Desktop/

mkdir -p ~/.config/desktop-files/
cp desktop/desktop-files/* ~/.config/desktop-files/

sudo apt install -y build-essential cmake meson ninja-build pkg-config libgtk-3-dev libgdk-pixbuf-2.0-dev libcairo2-dev libglib2.0-dev libwayland-dev libgtk-layer-shell-dev libxkbregistry-dev libgtkmm-3.0-dev libjson-c-dev nlohmann-json3-dev libpulse-dev libasound2-dev libpipewire-0.3-dev python3-docutils
cd desktop/app-launcher/
meson setup builddir -Dbuildtype=release
ninja -C builddir
sudo ninja -C builddir install
mkdir -p ~/.config/nwg-launchers/nwggrid/
cp grid/grid.conf ~/.config/nwg-launchers/nwggrid/
cd ../../

sudo apt update
sudo apt install -y build-essential rustc cargo pkg-config libssl-dev
cd desktop/dash/
cargo build --release
sudo cp target/release/dash /usr/local/bin/
cd ../../
mkdir -p ~/.config/dash/
cp desktop/dash-config/config.toml ~/.config/dash/

sudo apt install -y make build-essential
cd desktop/wl-find-cursor/
make
cd ../../
sudo cp desktop/wl-find-cursor/wl-find-cursor /usr/local/bin/

cd desktop/wayland-wheeltani/
cargo build --release --workspace --bins
cd ../../
sudo cp desktop/wayland-wheeltani/target/release/wayland-wheeltani /usr/local/bin/
sudo cp desktop/etc/uinput.conf /etc/modules-load.d/uinput.conf
sudo cp desktop/etc/99-uinput.rules /etc/udev/rules.d/99-uinput.rules
sudo udevadm control --reload-rules
sudo udevadm trigger
mkdir -p ~/.config/systemd/user/
cp desktop/config/systemd/wayland-wheeltani.service ~/.config/systemd/user/wayland-wheeltani.service
systemctl --user daemon-reload
systemctl --user enable --now wayland-wheeltani
sudo usermod -aG input $USER
newgrp input

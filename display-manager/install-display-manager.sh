#!/bin/bash
set -e

if [ "$EUID" -eq 0 ]; then
    echo "Error: This script should not be run as root or with sudo."
    echo "Please run it as a regular user."
    exit 1
fi

CURRENT_USER="$(whoami)"
LOGIN_SCREEN_THEME_DIR="/usr/share/greetd/login-screen"
LOCK_SCREEN_THEME_DIR="/usr/share/greetd/lock-screen"

sudo apt update
sudo apt install -y greetd cargo rustc pkg-config libgtk-4-dev libgtk4-layer-shell-dev polkitd
cd display-manager/login-screen/
cargo build --release
sudo install -Dm755 target/release/wayfire-greetd-ui /usr/local/bin/wayfire-greetd-ui
cd ../../
sudo mkdir -p "${LOGIN_SCREEN_THEME_DIR}/assets"
sudo mkdir -p "${LOGIN_SCREEN_THEME_DIR}/${CURRENT_USER}"
sudo cp -r display-manager/login-screen/assets/* "${LOGIN_SCREEN_THEME_DIR}/assets/"
sudo cp display-manager/login-screen/splash_background.png "${LOGIN_SCREEN_THEME_DIR}/"
sudo cp display-manager/login-screen/profile-picture.png "${LOGIN_SCREEN_THEME_DIR}/${CURRENT_USER}/"
sudo chmod -R 755 "${LOGIN_SCREEN_THEME_DIR}"
sudo mkdir -p /etc/greetd/
sudo cp display-manager/login-screen/config/wayfire-greeter.ini /etc/greetd/wayfire-greeter.ini
sudo cp display-manager/login-screen/config/config.toml /etc/greetd/config.toml
sudo mkdir -p /etc/polkit-1/rules.d
sudo cp display-manager/login-screen/rules.d/50-greetd-power.rules /etc/polkit-1/rules.d/50-greetd-power.rules

sudo mkdir -p /usr/share/greetd/login-screen/
sudo apt update
sudo apt install -y greetd cargo rustc pkg-config libgtk-4-dev libgtk4-layer-shell-dev polkitd libpam0g-dev clang libclang-dev
cd display-manager/lock-screen/
cargo build --release
sudo install -Dm755 target/release/wayfire-greetd-ui /usr/local/bin/wayfire-greetd-ui
cd ../../
sudo mkdir -p "${LOCK_SCREEN_THEME_DIR}/assets"
sudo mkdir -p "${LOCK_SCREEN_THEME_DIR}/${CURRENT_USER}"
sudo cp -r display-manager/lock-screen/assets/* "${LOCK_SCREEN_THEME_DIR}/assets/"
sudo cp display-manager/lock-screen/splash_background.png "${LOCK_SCREEN_THEME_DIR}/"
sudo cp display-manager/lock-screen/splash_background.png /usr/share/greetd/login-screen/splash_background.png
sudo cp display-manager/lock-screen/profile-picture.png "${LOCK_SCREEN_THEME_DIR}/${CURRENT_USER}/"
sudo chmod -R 755 "${LOCK_SCREEN_THEME_DIR}"
sudo mkdir -p /etc/greetd/
sudo cp display-manager/lock-screen/config/wayfire-greeter.ini /etc/greetd/wayfire-greeter.ini
sudo cp display-manager/lock-screen/config/config.toml /etc/greetd/config.toml
sudo mkdir -p /etc/polkit-1/rules.d
sudo cp display-manager/lock-screen/rules.d/50-greetd-power.rules /etc/polkit-1/rules.d/50-greetd-power.rules
sudo systemctl enable greetd

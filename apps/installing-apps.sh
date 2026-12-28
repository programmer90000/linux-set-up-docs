#!/bin/bash

mkdir -p ~/.config/

echo "Refreshing package list"
sudo apt update

echo "Installing git"
sudo apt install -y git git-delta lazygit
mkdir -p ~/.config/git/
cp apps/config/git/config ~/.config/git/

echo "Installing curl"
sudo apt install -y curl

echo "Installing NodeJS"
sudo apt install -y nodejs npm

echo "Installing tmux"
sudo apt install -y tmux
mkdir -p ~/.config/tmux/
cp apps/config/tmux/tmux.conf ~/.config/tmux/
mkdir -p ~/.config/tmux/tmux-resurrect/
cp -r apps/config/tmux/tmux-resurrect/* ~/.config/tmux/tmux-resurrect/
chmod +x ~/.config/tmux/tmux-resurrect/scripts/*.sh
cp -r apps/config/tmux/tmux-better-mouse-mode/ ~/.config/tmux/
sudo mkdir -p /usr/share/icons/hicolor/256x256/apps/
sudo cp apps/app-icons/tmux/tmux.png /usr/share/icons/hicolor/256x256/apps/

echo "Installing Neovim"
sudo apt install -y neovim
mkdir -p ~/.config/nvim/plugins/
mkdir -p ~/.config/nvim/config/
cp apps/config/nvim/.stylua.toml ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/lualine ~/.config/nvim/plugins/lualine/
cp -r apps/config/nvim/plugins/mason/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/neo-tree/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nui/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-surround/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-treesitter/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-web-devicons/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/plenary/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/indent-blankline/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/comment/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/neominimap ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/autopairs/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/quickui/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvimpager/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/render-markdown/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/atone/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-dap-ui/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-dap/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-nio/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/conform/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/diffview.nvim/ ~/.config/nvim/plugins/
cp -r apps/config/nvim/plugins/nvim-lint/ ~/.config/nvim/plugins/
cp -r apps/config/tmux/tmux-logging/ ~/.config/nvim/plugins/
cp -r apps/config/tmux/tmux-named-snapshot/ ~/.config/nvim/plugins/
cp -r apps/config/tmux/tmux-power-zoom/ ~/.config/nvim/plugins/
cd apps/config/nvim/plugins/vscode-js-debug/
npm install --legacy-peer-deps
npx gulp dapDebugServer
mv dist out
cd ../../../../../
cp -r apps/config/nvim/plugins/vscode-js-debug ~/.config/nvim/plugins/
cp apps/config/nvim/config/autopairs.lua ~/.config/nvim/config/
cp apps/config/nvim/config/comment.lua ~/.config/nvim/config/
cp apps/config/nvim/config/dependencies.lua ~/.config/nvim/config/
cp apps/config/nvim/config/indent-blankline.lua ~/.config/nvim/config/
cp apps/config/nvim/config/lualine.lua ~/.config/nvim/config/
cp apps/config/nvim/config/mason.lua ~/.config/nvim/config/
cp apps/config/nvim/config/neo-tree.lua ~/.config/nvim/config/
cp apps/config/nvim/config/neominimap.lua ~/.config/nvim/config/
cp apps/config/nvim/config/nvim-surround.lua ~/.config/nvim/config/
cp apps/config/nvim/config/nvim-treesitter.lua ~/.config/nvim/config/
cp apps/config/nvim/config/quickui.lua ~/.config/nvim/config/
cp apps/config/nvim/config/nvimpager.lua ~/.config/nvim/config/
cp apps/config/nvim/config/render-markdown.lua ~/.config/nvim/config/
cp apps/config/nvim/config/atone.lua ~/.config/nvim/config/
cp apps/config/nvim/config/folding.lua ~/.config/nvim/config/
cp apps/config/nvim/config/conform.lua ~/.config/nvim/config/
cp apps/config/nvim/config/diffview.lua ~/.config/nvim/config/
cp apps/config/nvim/config/nvim-dap.lua ~/.config/nvim/config/
cp apps/config/nvim/config/nvim-lint.lua ~/.config/nvim/config/
cp apps/config/nvim/config/settings.lua ~/.config/nvim/config/
cp apps/config/nvim/config/highlight-whitespace.lua ~/.config/nvim/config/
cp apps/config/nvim/config/dap.lua ~/.config/nvim/config/
mkdir -p ~/.config/nvim/colors/
cp apps/config/nvim/colours/colour-scheme.lua ~/.config/nvim/colors/
cp apps/config/nvim/init.lua ~/.config/nvim/

echo "Installing Shotcut"
sudo apt install -y shotcut
mkdir -p ~/.config/Meltytech/
cp apps/config/Meltytech/Shotcut.conf ~/.config/Meltytech/

echo "Installing VLC Media Player"
sudo apt install -y vlc
mkdir -p ~/.config/vlc/
cp apps/config/vlc/vlcrc ~/.config/vlc/

echo "Installing Gimp Image Editor"
sudo apt install -y gimp
mkdir -p ~/.config/GIMP/3.0/
cp apps/config/GIMP/3.0/gimprc ~/.config/GIMP/3.0/

echo "Installing Thunderbird"
sudo apt install -y thunderbird
mkdir -p ~/.config/thunderbird/custom-profile/
thunderbird -CreateProfile "custom-profile $HOME/.config/thunderbird/custom-profile/"
thunderbird -P custom-profile &
sleep 3
pkill thunderbird 2>/dev/null
cp apps/config/thunderbird/addons.json ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/extensions.json ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/installs.ini ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/mailViews.dat ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/prefs.js ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/profiles.ini ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/user.js ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/virtualFolders.dat ~/.config/thunderbird/custom-profile/
cp apps/config/thunderbird/xulstore.json ~/.config/thunderbird/custom-profile/

echo "Installing CopyQ"
sudo apt install -y copyq
mkdir -p ~/.config/copyq/
cp apps/config/copyq/copyq.conf ~/.config/copyq/
cp apps/config/copyq/copyq-commands.ini ~/.config/copyq/

echo "Installing Audacity"
sudo apt install -y audacity
mkdir -p ~/.config/audacity/
cp apps/config/audacity/audacity.cfg ~/.config/audacity/

echo "Installing LibreOffice"
sudo apt install -y libreoffice
mkdir -p ~/.config/libreoffice/4/user/
cp apps/config/libreoffice/registrymodifications.xcu ~/.config/libreoffice/4/user/

echo "Installing Screen Ruler"
sudo apt install -y screenruler
mkdir -p ~/.config/screenruler/
cp apps/config/screenruler/settings.yml ~/.config/screenruler/

echo "Installing GPRename"
sudo apt install -y gprename
mkdir -p ~/.config/gprename/
cp apps/config/gprename/gprename ~/.config/gprename/

echo "Installing xdg-desktop-portal-wlr"
sudo apt install -y xdg-desktop-portal-wlr

echo "Installing grim"
sudo apt install -y grim

echo "Installing slurp"
sudo apt install -y slurp

echo "Installing imagemagick"
sudo apt install -y imagemagick
sudo cp apps/app-icons/ImageMagick/ImageMagick.png /usr/share/icons/hicolor/512x512/apps/

echo "Installing wf-recorder"
sudo apt install -y wf-recorder

echo "Installing Kooha"
sudo apt install -y kooha

echo "Installing Hardinfo2"
echo "iperf3 iperf3/start_daemon boolean false" | sudo debconf-set-selections
sudo apt install -y lm-sensors sysbench lsscsi mesa-utils dmidecode udisks2 xdg-utils iperf3 vulkan-tools gawk
sudo DEBIAN_FRONTEND=noninteractive apt install -y hardinfo2
mkdir -p ~/.config/hardinfo2/
cp apps/config/hardinfo2/settings.ini ~/.config/hardinfo2/

echo "Installing trash-cli"
sudo apt install -y trash-cli

echo "Installing wdiff"
sudo apt install -y wdiff

echo "Installing colordiff"
sudo apt install -y colordiff

echo "Installing rmlint"
sudo apt install -y rmlint

echo "Installing lnav"
sudo apt install -y lnav
sudo cp apps/app-icons/lnav/lnav.png /usr/share/icons/hicolor/512x512/apps/

echo "Installing Valgrind"
sudo apt install -y valgrind

echo "Installing Beekeeper Studio"
sudo apt install -y ca-certificates curl gpg
curl -fsSL https://deb.beekeeperstudio.io/beekeeper.key | sudo gpg --dearmor --output /usr/share/keyrings/beekeeper.gpg
sudo chmod go+r /usr/share/keyrings/beekeeper.gpg
sudo tee /etc/apt/sources.list.d/beekeeper-studio-app.sources > /dev/null << EOF
Types: deb
URIs: https://deb.beekeeperstudio.io
Suites: stable
Components: main
Signed-By: /usr/share/keyrings/beekeeper.gpg
EOF
sudo apt update
sudo apt install -y beekeeper-studio

echo "Installing dunst"
sudo apt install -y dunst

echo "Installing libnotify-bin"
sudo apt install -y libnotify-bin

echo "Installing KeePassXc"
sudo apt install -y keepassxc-full

echo "Installing QEMU/KVM"
sudo apt install -y qemu-kvm libvirt-daemon-system libvirt-clients virtinst bridge-utils build-essential libx11-dev spice-vdagent libxfixes-dev xwayland wl-clipboard
cd apps/config/qemu-kvm/clipnotify/
make
sudo install -m755 clipnotify /usr/local/bin/
cd ../../../../
sudo systemctl enable --now spice-vdagent
mkdir -p ~/.config/qemu-kvm/
cp apps/config/qemu-kvm/sync-clipboard.sh ~/.config/qemu-kvm/sync-clipboard.sh
chmod +x ~/.config/qemu-kvm/sync-clipboard.sh
sudo apt install -y virtiofsd
sudo mkdir -p /srv/share

echo "Installing Pipewire"
sudo apt install -y pipewire pipewire-audio wireplumber pulsemixer pavucontrol

echo "Installing Playerctl"
sudo apt install -y playerctl mpv-mpris

echo "Installing Network Manager Applet"
sudo apt install -y network-manager-applet

echo "Installing ClamAV"
sudo apt install -y clamav clamav-daemon clamav-freshclam

echo "Installing ssh"
sudo apt install -y ssh

echo "Installing btop"
sudo apt install -y btop

echo "Installing Docker"
sudo apt install -y docker.io docker-cli ca-certificates apparmor

echo "Installing strace"
sudo apt install -y strace

echo "Installing fzf"
sudo apt install -y fzf

echo "Installing Virt Viewer"
sudo apt install -y virt-viewer

echo "Installing TreeSitter CLI"
sudo npm install -g tree-sitter-cli

echo "Installing @ast-grep/cli"
sudo npm install -g @ast-grep/cli

echo "Installing Yad"
sudo apt install -y yad

echo "Installing FFmpeg"
sudo apt install -y ffmpeg

echo "Installing ncdu"
sudo apt install -y ncdu

echo "Installing bat"
sudo apt install -y bat

echo "Installing tree"
sudo apt install -y tree

echo "Installing Ripgrep"
sudo apt install -y ripgrep

echo "Installing tig"
sudo apt install -y tig

echo "Installing lf"
sudo apt install -y lf

echo "Installing Rust"
sudo apt install -y rustup
rustup default stable

echo "Installing Go"
sudo apt install -y golang

echo "Installing Blueman Bluetooth Manager"
sudo apt install -y blueman bluez

echo "Installing Extrepo"
sudo apt install -y extrepo
sudo cp apps/config/extrepo/config.yaml /etc/extrepo/config.yaml

echo "Installing Brave Browser"
sudo extrepo enable brave_release
sudo apt update
sudo apt install -y brave-browser
mkdir -p ~/.config/BraveSoftware/Brave-Browser/Default/sanitized_background_images/
cp apps/config/brave/background.png ~/.config/BraveSoftware/Brave-Browser/Default/sanitized_background_images/
cp apps/config/brave/avatar.png ~/.config/BraveSoftware/Brave-Browser/Default/
cp "apps/config/brave/Local State" ~/.config/BraveSoftware/Brave-Browser/
cp apps/config/brave/Preferences ~/.config/BraveSoftware/Brave-Browser/Default/
cp apps/config/brave/Bookmarks ~/.config/BraveSoftware/Brave-Browser/Default/

echo "Installing Vivaldi browser"
wget -qO- https://repo.vivaldi.com/archive/linux_signing_key.pub | gpg --dearmor | sudo dd of=/usr/share/keyrings/vivaldi-browser.gpg
echo "deb [signed-by=/usr/share/keyrings/vivaldi-browser.gpg arch=$(dpkg --print-architecture)] https://repo.vivaldi.com/archive/deb/ stable main" | sudo dd of=/etc/apt/sources.list.d/vivaldi-archive.list
sudo apt update
sudo apt install -y vivaldi-stable

echo "Installing LibreWolf browser"
sudo extrepo enable librewolf
sudo extrepo update librewolf
sudo apt update
sudo apt install librewolf -y
mkdir -p ~/.config/librewolf/librewolf/
cp apps/config/librewolf/librewolf.overrides.cfg ~/.config/librewolf/librewolf/

echo "Installing man pages"
sudo apt install -y man-db manpages manpages-dev

echo "Updating system icon cache"
sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor

echo "Installing Emoji Picker"
sudo mkdir -p /opt/emoji-picker/
sudo cp apps/apps/emoji/emoji-picker /opt/emoji-picker/
sudo cp apps/apps/emoji/list.txt /opt/emoji-picker/
sudo chmod +x /opt/emoji-picker/emoji-picker

echo "Installing Rofi"
sudo apt install -y ninja-build pkg-config flex bison libwayland-dev wayland-protocols libpango1.0-dev libcairo2-dev libglib2.0-dev libgdk-pixbuf-2.0-dev libstartup-notification0-dev libxkbcommon-dev
cd apps/apps/rofi/
meson setup build -Dwayland=enabled -Dxcb=disabled
ninja -C build
sudo ninja -C build install

echo "Installing igrep"
cd ../igrep/
cargo build --release

echo "Installing pkgtop"
cd ../pkgtop/
echo "Installing pkgtop"
go build -o pkgtop ./cmd

echo "Installing pik"
cd ../pik/
echo "Installing pik"
rustup override set 1.96
cargo build --release

echo "Installing repgrep"
cd ../repgrep/
echo "Installing repgrep"
cargo build --release

echo "Installing serpl"
cd ../serpl/
rustup override set 1.89.0
cargo build --release

echo "Installing swpui"
cd ../swpui/
rustup override set 1.94.1
cargo build --release

echo "Installing atac"
cd ../atac/
cargo build --release

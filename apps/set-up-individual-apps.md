# Set Up Individual Apps

## Git

Run:
```
mkdir -p ~/.config/ssh
ssh-keygen -t ed25519 -C "your_email@example.com" -f ~/.config/ssh/id_ed25519
chmod 700 ~/.config/ssh
chmod 600 ~/.config/ssh/id_ed25519
ln -s ~/.config/ssh ~/.ssh
cat ~/.ssh/id_ed25519.pub
```

Copy the SSH key

Go to GitHub > Settings > SSH and GPG keys

Create a new SSH key

Give it a title

Set the key type to Authentication key

Paste the SSH key you copied

Run:
```
ssh -T git@github.com
```

Type `yes` when prompted

## Neovim

Inside Neovim, run:
```
:TSInstall javascript c rust dart
```

## KeePassXc

1. Click `Create Database`
2. Set the name to `Passwords`
3. Click `Continue`
4. Set the `Database format` to the recommended option
5. Set the `Encryption Settings` to `Basic`. Do **not** change any `Advanced` settings
6. Set the `Decryption Time` to `1.0 sec`
7. Select `Continue`
8. Set the `Password` to a strong password different to your user password
9. Select `Add additional protection...`
10. Select `Add Key File`
11. Select `Generate`
12. Set it to `~/.config/keepassxc/passwords.keyx`
13. Select `Done`
14. Save the database as `~/.config/keepassxc/Passwords.kdbx`
15. Go to `Settings > Browser integration`
16. Enable `Browser Integration`
17. Enable `Brave`
18. For each website, create a new password. Set the `Title`, `Username`, `Password` and `URL`
19. Press `Ok`
20. Open `Brave browser`
21. Go to the `Extensions` page
22. Install the `KeePassXC-Browser` extension by `https://keepassxc.org/`. The publisher should have a tick before the name. Hovering over the name should reveal the message: `Created by the owner of the listed website. The publisher has a good record with no history of violations.`
23. Click `Add to Brave`
24. Click on the extension
25. Click `Connect`
26. Set the name of the connection to `brave-browser`
27. Open each website
28. This should open `Keepassxc`. Enable `Remember`. Click `Allow Selected`
29. When asked to save the password in Brave browser, select `Never`

## Thunderbird

- Go to `Settings > Add-ons and Themes > Themes`
- Enable `Dark` theme
- Login to all email accounts

## Brave

1. Go to `Settings > Search Engine`
2. Update the default search engine in a normal window to Google
3. Update the default search engine in a private window to Google
4. Go to `Settings > System > Shortcuts`
5. Remove all shortcuts
6. Set the shortcut for `New tab` to `Ctrl + t`


## QEMU/ KVM

Follow the docs in [../installation.md](../installation.md) to create the VM

Set the `hostname` to `are-debian-13-vm` or another appropriate hostname

Set the `Full name` to `Password Is Admin`

Set the `Username` to `password-is-admin`

Set the `Password` to `admin`

Set the `Partitioning method` to `Guided - use entire disk`

Select `Yes` when asked to install the GRUB boot loader

Set the device to the device shown. Do not manually enter a device

After creating the VM, before running any other commands, shut the VM down and make a snapshot with the name `Initial Snapshot`

After this, run all of the commands to setup the computer found in [../setup.md](../setup.md)

Shutdown the VM

On the host machine, run:
```
virt-xml debian-13 --edit --audio type=pipewire,id=1
virt-xml debian-13 --add-device --sound model=ich9,audio.id=1
```

Make a snapshot with the name `Ran all config files`

Start the VM, login and make a snapshot with the name `Running-VM-Ran-all-config-files`

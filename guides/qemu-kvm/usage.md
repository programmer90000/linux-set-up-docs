### Copy-Paste between host and guest

In the guest, run:
```
spice-vdagent
~/.config/qemu-kvm/sync-clipboard.sh
```

### Share files between host and guest

Inside the guest, run:
```
sudo mkdir -p /mnt/share
sudo mount -t virtiofs shared-data /mnt/share
```

Files are shared between `~/.local/vm-shared-dir/debian-13/` in the host and `/mnt/shared-data/` in the guest
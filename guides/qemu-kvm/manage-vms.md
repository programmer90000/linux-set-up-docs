Run:
```
virt-install --name debian-13 --memory 2048 --vcpus 1 --disk size=20,format=qcow2 --os-variant=debian13 --location /home/abdul/Downloads/debian-13.7.0-amd64-netinst.iso --extra-args "vga=788 debian-installer/gtk=true" --network bridge=br0 --graphics spice,listen=127.0.0.1 --memorybacking source.type=memfd,access.mode=shared --filesystem source.dir=/home/abdul/.local/vm-shared-dir/debian-13/,target.dir=shared-data,driver.type=virtiofs --noautoconsole
```

Change the name, memory, vcpus, disk size, OS variant, cdrom and listen appropriately

Inside the VM, run:
```
sudo mkdir -p /mnt/share
sudo mount -t virtiofs shared-data /mnt/share
```

To list all VMs, run:
```
virsh list --all
```

To get the IP or port of a VM, run:
```
virsh domdisplay <vm_name>
```

To connect to a VM, run either:
```
remote-viewer spice://127.0.0.1:5900
```

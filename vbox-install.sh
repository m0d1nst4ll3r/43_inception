#!/bin/sh

VM="inception"
ISO="$HOME/Downloads/debian-13.8.0-amd64-netinst.iso"
USER="rapohlen"
LOCALE="en_US"
TZ="Europe/Paris"
DISK="$HOME/VirtualBox VMs/$VM/$VM.vdi"

# Create the VM
VBoxManage createvm \
    --name "$VM" \
    --ostype Debian_64 \
    --register

# Configure hardware
VBoxManage modifyvm "$VM" \
    --memory 4096 \
    --cpus 2 \
    --nic1 nat

# Create virtual disk
VBoxManage createmedium disk \
    --filename "$DISK" \
    --size 6000

# Configure storage
VBoxManage storagectl "$VM" \
    --name "SATA" \
    --add sata \
    --controller IntelAhci

VBoxManage storageattach "$VM" \
    --storagectl "SATA" \
    --port 0 \
    --device 0 \
    --type hdd \
    --medium "$DISK"

# Start unattended installation
VBoxManage unattended install "$VM" \
    --iso="$ISO" \
    --user="$USER" \
    --user-password-file="./password.txt" \
    --hostname="$VM" \
    --locale="$LOCALE" \
    --time-zone="$TZ" \
    --script-template="./debian_preseed.cfg" \
    --start-vm="headless"

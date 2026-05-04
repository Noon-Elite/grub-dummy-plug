#!/bin/bash
# Headless Server Monitor Hack Fix
# Backs up /etc/default/grub and injects parameters to prevent sleep panics when a monitor is disconnected.

set -e

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (use sudo)"
  exit 1
fi

GRUB_FILE="/etc/default/grub"
BACKUP_FILE="/etc/default/grub.bak.$(date +%F_%T)"
PARAM_LINE='GRUB_CMDLINE_LINUX_DEFAULT="quiet consoleblank=0 drm_kms_helper.poll=0 video=DP-1:1920x1080@60e video=DP-2:1920x1080@60e video=HDMI-A-1:1920x1080@60e"'

echo "Backing up $GRUB_FILE to $BACKUP_FILE..."
cp "$GRUB_FILE" "$BACKUP_FILE"

echo "Injecting headless parameters into GRUB..."
# Use sed to safely replace the existing GRUB_CMDLINE_LINUX_DEFAULT line
sed -i 's/^GRUB_CMDLINE_LINUX_DEFAULT=.*/'"$PARAM_LINE"'/' "$GRUB_FILE"

echo "Updating GRUB..."
update-grub

echo "Done! Please reboot the system for the changes to take effect."

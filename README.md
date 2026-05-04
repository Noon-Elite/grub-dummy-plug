# GRUB Dummy Plug (Headless Server Fix)

A simple, automated fix for headless Linux mini PCs (like the HP
ProDesk/EliteDesk) that go to sleep, panic, or refuse to boot when a physical
monitor is disconnected.

## Why it works

Many modern mini PCs and NUCs have BIOS or display manager quirks where they
will halt the boot sequence or enter a suspended state if no display is
detected. By injecting specific kernel parameters (`drm_kms_helper.poll=0` and
forced `video=` flags) into the GRUB bootloader, we trick the OS and graphics
drivers into believing there are permanent 1080p monitors plugged into the
DisplayPort and HDMI ports.

This completely eliminates headless boot hangs and sleep panics, allowing the
machine to run headless 24/7.

> [!WARNING]
> **Modifying GRUB carries inherent risks.** If the bootloader configuration is corrupted, your system may fail to boot. The provided bash script automatically creates a timestamped backup of your `/etc/default/grub` file before making any changes, but you should still review the code and understand what it does before running it on any critical systems.

## How to use it

### Option 1: Automated Bash Installer (Manual)

If you just want to run this once on a single server, use the bash script. It
automatically backs up your existing GRUB configuration before making any
changes.

```bash
git clone https://github.com/Noon-Elite/grub-dummy-plug.git
cd grub-dummy-plug
chmod +x headless-fix.sh
sudo ./headless-fix.sh
```

After running, simply reboot your server.

### Option 2: Ansible Automation (Fleet Deployment)

Include the `ansible-task.yml` snippet in your infrastructure playbook. It uses
`lineinfile` to safely and idempotently update `/etc/default/grub` across all
your nodes. Don't forget to include an `update-grub` handler!

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file
for details.

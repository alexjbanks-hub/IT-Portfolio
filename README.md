# Alex J Banks - IT-Portfolio
PerScholas
 
I'm training for an entry-level IT Support / Data Center Technician role.
This portfolio shows hands-on projects from my coursework.
 
**Certifications in progress:** CompTIA A+
 
**Skills:** Hardware troubleshooting, Windows troubleshooting, Basic networking.
 
**Contact:** https://linkedin.com/in/alexbanx
 
## Projects

- [01 – Build a Linux VM: Pop!_OS in VirtualBox](01-linux-vm-popos/)

  # Build a Linux Virtual Machine: Pop!_OS in VirtualBox

**Skills shown:** Installing a Type 2 hypervisor, creating and configuring a virtual machine, installing Linux, basic Linux verification commands

**Tools/equipment:** Windows 11 PC (16 GB DDR4, 477 GB storage, 2 disks visible), Oracle VirtualBox 7.2.22 r175245, Pop!_OS 26.04 (`pop-os_26.04_amd64_generic_9.iso`), PowerShell

**CompTIA A+ connection:** Core 1 (220-1201) 4.1 Explain virtualization concepts; Core 2 (220-1202) Domain 1.0 Operating Systems (Linux)

## Objective

I set out to build and verify a Pop!_OS Linux virtual machine in VirtualBox from a downloaded ISO image and update its packages. Technicians need this skill to spin up safe, isolated test environments for troubleshooting, software testing, and learning Linux administration without risking a main workstation.

## What I Did

### 1. Installed VirtualBox and created the VM

I used VirtualBox `7.2.22 r175245` on my Windows 11 PC (16 GB DDR4 memory, 477 GB storage, with 2 disks visible) to create the `popos-lab01` VM with the configured RAM, processor, storage, display, and EFI settings, and attached `pop-os_26.04_amd64_generic_9.iso`.

![Host virtualization enabled](screenshots/host-virtualization-enabled.png)

![VirtualBox version](screenshots/virtualbox-version.png)

![VM name and OS](screenshots/vm-name-and-os.png)

![VM hardware settings](screenshots/vm-hardware-settings.png)

![EFI on and Secure Boot off](screenshots/vm-settings-efi.png)

![VM display settings](screenshots/vm-settings-display.png)

### 2. Installed Pop!_OS

I started the Pop!_OS installer, selected the virtual disk (`popos-select-drive.png`), chose not to enable disk encryption (`popos-encryption-choice.png`), and completed the installation to the desktop (`popos-desktop.png`).

![Pop!_OS installer start](screenshots/popos-installer-start.png)

![Pop!_OS select drive](screenshots/popos-select-drive.png)

![Pop!_OS encryption choice](screenshots/popos-encryption-choice.png)

![Pop!_OS desktop after installation](screenshots/popos-desktop.png)

### 3. Verified and updated the system

I ran the system verification commands to check the OS and kernel details, Pop!_OS release info, memory and CPU count, disks and free space, UEFI boot status, and network/DNS connectivity, then updated the system using `sudo apt full-upgrade` followed by `sudo apt update`.

![hostnamectl output](screenshots/linux-hostnamectl.png)

![Memory, CPU, and disk check](screenshots/linux-memory-cpu-disk.png)

![Network and ping test](screenshots/linux-network-ping.png)

![APT upgrade output](screenshots/linux-apt-upgrade.png)

Full commands: [popos-verify-commands.sh](scripts/popos-verify-commands.sh)

### 4. Took a snapshot

I took a snapshot of the VM (`vm-snapshot.png`) to save a clean state so I can restore back to it if a later lab step or configuration change breaks anything.

![Snapshot list](screenshots/vm-snapshot.png)

## Problems & Troubleshooting

- **Installer / startup behavior:** When starting the VM, an automated install/setup behavior appeared before I reached the manual installer screens; powering off and booting cleanly from the ISO brought up the Pop!_OS language and installer prompts.
  
- **Upgrade order & DKMS warning:** I ran `sudo apt full-upgrade` before `sudo apt update` and saw a DKMS `system76_acpi` warning during the upgrade. I let `full-upgrade` finish, ran `sudo apt update` afterward, and kept going because the `system76_acpi` hardware module isn't needed on a VirtualBox VM.

## Results

- [x] VM boots to the Pop!_OS desktop
- [x] Memory, processors, and disk match the VM settings
- [x] VM has internet access and DNS works
- [x] System fully updated and snapshot saved

## What I Learned

Using `sudo` taught me how Linux grants temporary administrator privileges only when needed rather than running everything as root. On a real work laptop, I would keep routine security updates enabled and be more careful about keeping production/work environments clean and documented.

 
(More projects coming soon)


# Lab 01 - Commands used to verify the Pop!_OS VM
# Show OS, kernel, and virtualization details
hostnamectl
# Show the exact Pop!_OS version
cat /etc/os-release
# Check memory and processor count
free -h
nproc
# Check disks, partitions, and free space
lsblk
df -h /
# Confirm the VM booted in UEFI mode
ls /sys/firmware/efi
# Check IP address, internet, and DNS
ip -br a
ping -c 4 8.8.8.8
ping -c 4 system76.com
# Update the system
sudo apt update
sudo apt full-upgrade
sudo reboot

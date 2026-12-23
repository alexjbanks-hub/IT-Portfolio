# Lab 01 - Verify the Pop!_OS ISO download with SHA-256
# Create the scripts folder if it does not already exist
New-Item -ItemType Directory -Force -Path "$HOME\Desktop\PerScholas\GitHub\01-linux-vm-popos\scripts"
# Start a transcript (session log) of this PowerShell session
Start-Transcript -Path "$HOME\Desktop\PerScholas\GitHub\01-linux-vm-popos\scripts\hash-check-log.txt"
# Go to the GitHub folder where the ISO is stored and list matching ISO files
cd "$HOME\Desktop\PerScholas\GitHub"
dir *.iso
# Calculate the SHA-256 hash of the ISO
Get-FileHash .\pop-os_26.04_amd64_generic_9.iso
# Compare the calculated hash against the published hash
(Get-FileHash .\pop-os_26.04_amd64_generic_9.iso).Hash -eq "PUBLISHED-HASH"
# Edit the last character of the pasted hash to test a mismatch
(Get-FileHash .\pop-os_26.04_amd64_generic_9.iso).Hash -eq "PUBLISHED-HASH-WITH-CHANGED-LAST-CHAR"
# Stop the transcript (session log)
Stop-Transcript

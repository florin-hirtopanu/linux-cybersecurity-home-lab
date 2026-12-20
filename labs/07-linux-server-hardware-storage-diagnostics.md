
# Lab 07 - Linux Server Hardware and Storage Diagnostics

## Objective

Perform Linux hardware and storage diagnostics with a focus on software RAID, filesystem configuration, ECC memory verification and power supply monitoring.

## Environment

- Operating system: Linux Mint 22.3 XFCE
- Laptop: Acer Aspire ES1-512
- Architecture: x86_64
- Date: December 20, 2026
- Training reference: Windows, Linux and Scripting Foundations, Module 1, Lesson 2 - Server Hardware Fundamentals

This lab applies server hardware diagnostic concepts to a personal Linux laptop.

## 1. Software RAID Verification

Command:

    cat /proc/mdstat

Results:

    Personalities : [raid0] [raid1] [raid4] [raid5] [raid6] [raid10] [linear]
    unused devices: <none>

Findings:

- Linux software RAID personalities were identified.
- RAID levels 0, 1, 4, 5, 6 and 10 were listed.
- Linear mode was also listed.
- No active Linux software RAID arrays were detected.
- No unused MD devices were reported.

No RAID array was created or configured.

The results do not independently establish whether hardware RAID is present.

## 2. Root Filesystem Verification

Command:

    findmnt /

Results:

    TARGET SOURCE    FSTYPE OPTIONS
    /      /dev/sda3 ext4   rw,relatime,errors=remount-ro

Findings:

- Root filesystem: /dev/sda3
- Filesystem type: EXT4
- Mount point: /
- Read/write mode: rw
- Relative access time updates: relatime
- Filesystem error handling: errors=remount-ro

The filesystem is configured to remount as read-only when applicable filesystem errors occur.

## 3. Power Supply Identification

Command:

    ls /sys/class/power_supply/

Results:

    ADP1  BAT0

Detected power supply devices:

- ADP1: External power adapter
- BAT0: Laptop battery

## 4. External Power Supply Verification

Command:

    cat /sys/class/power_supply/ADP1/online

Result:

    1

The operating system reported that the external power adapter was online.

## 5. Battery Status Verification

Command:

    cat /sys/class/power_supply/BAT0/status

Result:

    Not charging

Findings:

- External power supply: online
- Battery charging status: Not charging

The battery charging issue previously investigated in Lab 06 remained observable.

The exact root cause could not be established through software inspection alone.

No hardware repair or replacement was performed.

## 6. Memory and ECC Verification

Command:

    inxi -m

Results:

- Installed RAM: 4 GiB
- Usable RAM: 3.71 GiB
- Used RAM: 1.7 GiB (45.9%)
- Memory type: DDR3
- Memory transfer rate: 1333 MT/s
- Reported memory slots: 2
- Installed memory modules: 1
- DIMM0: 4 GiB
- DIMM1: No module installed
- Error correction: None
- Firmware-reported maximum capacity: 32 GiB

ECC memory protection was not reported by the system.

The reported maximum memory capacity does not establish verified hardware upgrade compatibility.

## 7. Storage Device and Partition Verification

Command:

    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,ROTA

Results:

Primary storage device:

- Device: /dev/sda
- Capacity: 931.5 GiB
- Storage type: Rotational HDD

Detected partitions:

- sda1: 1 MiB
- sda2: 513 MiB, VFAT, mounted at /boot/efi
- sda3: 931 GiB, EXT4, mounted at /

Optical drive:

- Device: /dev/sr0
- Reported size: 1024 MiB

No active Linux software RAID block devices were identified.

## 8. Disk Space Monitoring

Command:

    df -h /

Results:

- Filesystem: /dev/sda3
- Total filesystem capacity: 916 GiB
- Used space: 50 GiB
- Available space: 819 GiB
- Disk utilization: 6%
- Mount point: /

The root filesystem had sufficient available space at the time of inspection.

## Security and Operational Considerations

- All eight diagnostic commands were executed personally.
- Commands were used for read-only inspection.
- No administrative privileges were required.
- No RAID arrays were created or modified.
- No filesystem configuration was changed.
- No hardware configuration was modified.
- No hardware serial numbers were collected or published.
- All findings reflect actual observations from the Linux home lab.

## Skills Demonstrated

- Linux command-line administration
- Server hardware fundamentals
- Software RAID status verification
- Storage device inventory
- Partition and filesystem inspection
- Filesystem mount option analysis
- Disk capacity and utilization monitoring
- Memory inventory
- ECC memory verification
- Power supply monitoring
- Battery troubleshooting
- Evidence collection
- Technical documentation

## Conclusion

This lab demonstrated practical Linux diagnostic procedures related to server hardware, storage reliability, memory configuration and power management.

The inspection identified a rotational HDD, an EXT4 root filesystem, no active Linux software RAID arrays, no reported ECC memory protection and an unresolved battery charging issue.

The project strengthens my practical skills in IT Support, Help Desk, Linux System Administration and IT infrastructure fundamentals.

The exercise was performed on a personal laptop rather than a production server.

All documented observations are based on commands personally executed and actual results obtained in my Linux home lab.

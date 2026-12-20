# Lab 06 - Linux PC Hardware Inventory and Diagnostics

## Objective

Perform hardware inventory, system resource verification, device driver identification and basic battery troubleshooting using Linux command-line tools.

## Environment

- Operating system: Linux Mint 22.3 XFCE
- Laptop: Acer Aspire ES1-512
- Architecture: x86_64
- Date: December 20, 2026
- Training reference: Windows, Linux and Scripting Foundations, Module 1, Lesson 1 - PC Hardware Fundamentals

## 1. CPU Identification

Command:

    lscpu

Results:

- Processor: Intel Pentium N3540
- Architecture: x86_64
- Operating modes: 32-bit and 64-bit
- Physical cores: 4
- Logical CPUs: 4
- Threads per core: 1
- CPU sockets: 1
- Base frequency: 2.16 GHz
- Maximum reported frequency: approximately 2.67 GHz
- L1 data cache: 96 KiB
- L1 instruction cache: 128 KiB
- L2 cache: 2 MiB
- Virtualization: Intel VT-x

The processor supports hardware virtualization.

CPU vulnerability information was also reviewed. Linux reported mitigation mechanisms for MDS, Meltdown, Spectre v1 and Spectre v2.

These results represent the security status reported by the running kernel and do not constitute a complete security assessment.

## 2. System Memory Verification

Command:

    free -h

Results:

- Total usable RAM: 3.7 GiB
- Used RAM: 2.0 GiB
- Free RAM: 341 MiB
- Shared memory: 174 MiB
- Buffer/cache: 1.8 GiB
- Available RAM: 1.7 GiB
- Total swap: 3.9 GiB
- Used swap: 633 MiB
- Free swap: 3.3 GiB

Memory and swap utilization were successfully inspected.

## 3. Storage Device Identification

Command:

    lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL,ROTA

Results:

- Primary disk: /dev/sda
- Model: WDC WD10JPLX-00MBPT0
- Capacity: 931.5 GiB
- Storage type: rotational HDD

Partitions:

- sda1: 1 MiB
- sda2: 513 MiB, VFAT, mounted at /boot/efi
- sda3: 931 GiB, EXT4, mounted at /

Optical drive:

- Device: /dev/sr0
- Model: MATSHITA DVD-RAM UJ8HC

## 4. Disk Space Verification

Command:

    df -h /

Results:

- Filesystem: /dev/sda3
- Total filesystem size: 916 GiB
- Used space: 50 GiB
- Available space: 819 GiB
- Utilization: 6%
- Mount point: /

The root filesystem had sufficient available space at the time of inspection.

## 5. PCI Devices and Kernel Drivers

Command:

    lspci -k

A total of 13 PCI devices were identified.

Main hardware components and associated kernel drivers:

- Intel integrated graphics: i915
- Intel SATA AHCI controller: ahci
- Intel High Definition Audio: snd_hda_intel
- Broadcom BCM43142 wireless adapter: wl
- Realtek Gigabit Ethernet controller: r8169
- Intel USB EHCI controller: ehci-pci
- Intel Trusted Execution Engine: mei_txe
- Intel host bridge: iosf_mbi_pci
- PCI Express root ports: pcieport
- Intel ISA bridge: lpc_ich
- Intel SMBus controller: i801_smbus

All detected PCI devices reported a kernel driver in use.

This confirms driver association, but does not independently verify every device's functionality.

## 6. USB Device Inventory

Command:

    lsusb

Seven USB entries were identified:

- Linux Foundation USB 2.0 root hub
- Intel USB device
- Genesys Logic USB hub
- Chicony VGA webcam
- Broadcom BCM43142A0 Bluetooth adapter
- SHARKOON wireless mouse
- Realtek RTS5129 card reader

## 7. System and Motherboard Identification

Command:

    inxi -M

Results:

- Manufacturer: Acer
- Product: Aspire ES1-512
- System version: V1.10
- Motherboard: Acer Aspire ES1-512
- Firmware manufacturer: Insyde
- Firmware version: 1.10
- Firmware date: December 15, 2014
- Reported boot mode: Legacy

Serial numbers were not collected or published.

## 8. Physical Memory Inventory

Command:

    inxi -m

Results:

- Installed RAM: 4 GiB
- Usable RAM: 3.71 GiB
- Memory type: DDR3
- Memory speed: 1333 MT/s
- Reported memory slots: 2
- Installed modules: 1
- DIMM0: 4 GiB
- DIMM1: No module installed
- Firmware-reported maximum capacity: 32 GiB

The reported maximum capacity is not considered verified hardware upgrade compatibility.

Manufacturer specifications must be checked before recommending memory upgrades.

## 9. Battery Troubleshooting

### Initial observation

Command:

    inxi -B

Result:

    Battery:
      ID-1: BAT0 charge: N/A condition: N/A

The battery was enumerated, but charge and condition information were unavailable.

### Battery status verification

Command:

    cat /sys/class/power_supply/BAT0/status

Result:

    Not charging

The battery was reported as not charging.

### Battery capacity verification

Command:

    cat /sys/class/power_supply/BAT0/capacity

Result:

    No such file or directory

The capacity attribute was unavailable.

### Available battery attributes

Command:

    ls /sys/class/power_supply/BAT0/

Available attributes included:

- status
- present
- charge_now
- current_now
- voltage_now
- voltage_min_design
- cycle_count
- technology
- manufacturer
- model_name

The charge_now attribute was identified as an alternative source of battery information.

### Current battery charge

Command:

    cat /sys/class/power_supply/BAT0/charge_now

Result:

    0

The reported remaining charge was zero.

### Battery presence verification

Command:

    cat /sys/class/power_supply/BAT0/present

Result:

    1

The battery was reported as physically present.

### Troubleshooting conclusion

- Battery presence: confirmed by the system
- Charging status: Not charging
- Reported remaining charge: zero
- Battery capacity percentage: unavailable
- Battery health information: unavailable

The observations indicate an abnormal or incomplete battery charging and reporting condition.

The exact root cause could not be established through software inspection alone.

Further hardware diagnostics would be required to distinguish between battery degradation, charging circuit problems, power adapter issues and firmware-related reporting limitations.

No physical repair or hardware replacement was performed.

## Security and Privacy Considerations

- All 14 diagnostic commands were executed personally.
- Commands were used for read-only inspection.
- No administrative privileges were required.
- No hardware configuration was modified.
- No operating system configuration was changed.
- Hardware serial numbers were not collected or published.
- Results reflect the system state at the time of testing.

## Skills Demonstrated

- Linux command-line administration
- PC hardware inventory
- CPU architecture identification
- Hardware virtualization verification
- Memory and swap monitoring
- Storage device identification
- Partition and filesystem inspection
- Disk space monitoring
- PCI and USB device enumeration
- Linux kernel driver identification
- Motherboard and firmware inventory
- Battery troubleshooting
- Evidence collection
- Technical documentation

## Conclusion

This lab demonstrated practical Linux hardware inventory and basic diagnostic procedures across CPU, memory, storage, peripheral devices and power management.

A real battery charging and reporting issue was investigated through multiple independent checks using Linux system interfaces.

The project strengthens my practical skills in IT Support, Help Desk, Linux System Administration and cybersecurity fundamentals.

All documented observations are based on commands personally executed and actual results obtained in my Linux home lab.

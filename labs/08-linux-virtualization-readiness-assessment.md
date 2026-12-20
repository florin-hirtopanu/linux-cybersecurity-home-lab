
# Lab 08 - Linux Virtualization Readiness Assessment

## Objective

Evaluate Linux system readiness for hardware-assisted virtualization by inspecting CPU capabilities, KVM kernel modules, device permissions, virtualization software availability and system resources.

## Environment

- Operating system: Linux Mint 22.3 XFCE
- Laptop: Acer Aspire ES1-512
- Architecture: x86_64
- Date: December 20, 2026
- Training reference: Windows, Linux and Scripting Foundations, Module 1, Lesson 3 - Introduction to Virtualization

## 1. CPU Virtualization Capability

Command:

    lscpu

Results:

- Processor: Intel Pentium N3540
- Architecture: x86_64
- Physical cores: 4
- Logical CPUs: 4
- Threads per core: 1
- CPU sockets: 1
- Base frequency: 2.16 GHz
- Maximum reported frequency: approximately 2.67 GHz
- Virtualization technology: Intel VT-x
- CPU virtualization flag: vmx

The processor supports Intel hardware-assisted virtualization.

## 2. KVM Kernel Module Verification

Command:

    lsmod | grep kvm

Results:

    kvm_intel    536576   0
    kvm         1511424   1 kvm_intel
    irqbypass     16384   1 kvm

Findings:

- kvm_intel: Loaded
- kvm: Loaded
- irqbypass: Loaded

KVM virtualization support was present at the Linux kernel level.

## 3. KVM Device Verification

Command:

    ls -l /dev/kvm

Results:

- Device: /dev/kvm
- Device type: Character device
- Owner: root
- Group: kvm
- Permissions: crw-rw----+
- Major device number: 10
- Minor device number: 232
- Extended ACL permissions: Present

The KVM device was available on the system.

## 4. User Group Verification

Command:

    id -nG

Findings:

- The current user was not a member of the kvm group.
- The current user was not a member of the libvirt group.
- Additional ACL permissions required inspection.

No user group memberships were modified.

## 5. KVM Access Control List Verification

Command:

    getfacl /dev/kvm

Results:

    # file: dev/kvm
    # owner: root
    # group: kvm
    user::rw-
    user:florin:rw-
    group::rw-
    mask::rw-
    other::---

Findings:

- The device owner had read and write permissions.
- The current user had explicit read and write permissions through ACL.
- The owning group had read and write permissions.
- Other users had no permissions.

The current user had ACL-based access permissions to the KVM device despite not belonging to the kvm group.

No permissions or access control lists were modified.

## 6. QEMU Availability Verification

Command:

    command -v qemu-system-x86_64

Result:

    No output

The QEMU x86_64 executable was not found in the current shell search path.

This result alone does not establish that QEMU is completely absent from the system.

## 7. Virtual Machine Manager Availability

Command:

    command -v virt-manager

Result:

    No output

The Virtual Machine Manager executable was not found in the current shell search path.

## 8. Virtual Machine Manager Package Verification

Command:

    dpkg -s virt-manager

Result:

    Package virt-manager is not installed and no information is available.

The package manager confirmed that virt-manager was not installed.

No software was installed during this lab.

## 9. RAM and Swap Resource Assessment

Command:

    free -h

Results:

- Total usable RAM: 3.7 GiB
- Used RAM: 1.8 GiB
- Free RAM: 174 MiB
- Shared memory: 161 MiB
- Buffer/cache: 2.1 GiB
- Available RAM: 1.9 GiB
- Total swap: 3.9 GiB
- Used swap: 0 B
- Available swap: 3.9 GiB

The available physical memory represents a limitation for running resource-intensive virtual machines.

## 10. Storage Capacity Verification

Command:

    df -h /

Results:

- Filesystem: /dev/sda3
- Total filesystem capacity: 916 GiB
- Used space: 50 GiB
- Available space: 819 GiB
- Disk utilization: 6%
- Mount point: /

Sufficient disk space was available for storing virtual machine disk images.

## Virtualization Readiness Summary

- Intel VT-x support: Confirmed
- CPU vmx flag: Present
- KVM kernel modules: Loaded
- KVM device: Present
- User ACL read/write permissions: Confirmed
- QEMU executable availability in PATH: Not detected
- Virtual Machine Manager: Not installed
- Available disk space: 819 GiB
- Available RAM: 1.9 GiB
- Memory limitations: Identified

The system demonstrated hardware and kernel-level virtualization support.

However, a complete operational virtualization environment was not verified.

No virtual machine was created, started or tested.

## Security and Privacy Considerations

- All ten diagnostic commands were executed personally.
- Commands were used for read-only inspection.
- No administrative privileges were required.
- No packages were installed.
- No user group memberships were modified.
- No device permissions were changed.
- No operating system configuration was modified.
- No virtual machines were deployed.
- Hardware serial numbers were not collected or published.

## Skills Demonstrated

- Linux command-line administration
- Hardware-assisted virtualization assessment
- Intel VT-x identification
- KVM kernel module verification
- Linux device inspection
- User and group permission analysis
- Access Control Lists (ACL)
- QEMU availability verification
- Virtual Machine Manager package verification
- RAM and swap monitoring
- Storage capacity assessment
- Technical troubleshooting
- Evidence collection
- Technical documentation

## Conclusion

This lab demonstrated practical procedures for assessing Linux virtualization readiness using hardware, kernel, permission, software and system resource checks.

Intel VT-x support, loaded KVM kernel modules and ACL-based KVM device access were confirmed.

Software availability and physical memory limitations were identified before attempting virtual machine deployment.

The project strengthens my practical skills in IT Support, Linux System Administration, virtualization fundamentals and cybersecurity.

All documented observations are based on commands personally executed and actual results obtained in my Linux home lab.

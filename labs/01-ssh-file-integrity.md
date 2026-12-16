# Lab 01 - SSH Configuration File Integrity

## Date

December 9, 2026

## Objective

Verify the integrity of the OpenSSH server configuration file by comparing its SHA-256 hash with the hash of its backup.

## Lab Environment

- Operating System: Linux Mint 22.3 Zena
- Desktop Environment: XFCE
- Shell: Bash
- Service: OpenSSH

## Command Executed

```bash
sudo sha256sum /etc/ssh/sshd_config /etc/ssh/sshd_config.backup
```

## Actual Terminal Output

```text
64325541513d33ea1d2ccd19c77750d458e67e7967fd2e7ef81d92f0aa2ffe21  /etc/ssh/sshd_config
64325541513d33ea1d2ccd19c77750d458e67e7967fd2e7ef81d92f0aa2ffe21  /etc/ssh/sshd_config.backup
```

## Result

Both SHA-256 hashes were identical.

The configuration file and its backup had matching contents at the time of verification.

The command did not modify either file.

## Cybersecurity Relevance

- File integrity verification
- Configuration change detection
- Security monitoring
- Backup verification
- GRC and SOC fundamentals

## Conclusion

I successfully performed a practical SHA-256 file integrity verification in my personal Linux home lab.

Matching hashes confirm content consistency but do not guarantee that the configuration is secure.

# Lab 02 - UFW Firewall Status Verification

## Date

December 9, 2026

## Objective

Verify the status, logging level and default traffic policies of the UFW firewall.

## Lab Environment

- Operating System: Linux Mint 22.3 Zena
- Desktop Environment: XFCE
- Shell: Bash
- Security Tool: UFW (Uncomplicated Firewall)

## Command Executed

```bash
sudo ufw status verbose
```

## Actual Terminal Output

Original terminal output in Romanian:

```text
Stare: activ
Jurnalizare: on (low)
Implicit: deny (care-intră), allow (care-iese), disabled (direcționat)
Profiluri noi: skip
```

## Result and Interpretation

- Firewall status: Active
- Logging: Enabled at low level
- Default incoming policy: Deny
- Default outgoing policy: Allow
- Routed traffic policy: Disabled
- New application profiles: Skip

The firewall was active at the time of verification.

The default policy denies incoming traffic and allows outgoing traffic, subject to configured firewall rules.

The command was read-only and did not modify the firewall configuration.

## Cybersecurity Relevance

- Network security fundamentals
- Firewall monitoring
- Access control
- Security logging
- Security configuration verification
- GRC and SOC fundamentals

## Conclusion

I successfully verified the UFW firewall status, logging level and default traffic policies in my personal Linux home lab.

An active firewall is an important security control, but it does not guarantee complete system security.

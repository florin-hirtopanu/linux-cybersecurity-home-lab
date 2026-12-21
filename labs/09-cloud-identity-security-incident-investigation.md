
# Lab 09 - Cloud Identity Security & Incident Investigation

## Author
Florin Hirtopanu

## Date
December 21, 2026

## Environment
- Operating System: Linux Mint 22.3 Zena
- Desktop Environment: XFCE
- Shell: Bash

## Objective
Investigate simulated suspicious authentication activity, correlate security events, generate SOC investigation reports and verify digital evidence integrity using Linux command-line tools.

## Investigation Scenario
A synthetic authentication log was created containing failed and successful login attempts, application access and a recorded role change.

The investigation focused on identifying suspicious activity without assuming that account compromise had occurred.

## Tools Used
- grep - Log filtering
- cut - Field extraction
- awk - Structured data processing
- sort - Data sorting
- uniq - Duplicate detection and event counting
- sha256sum - File integrity verification
- tar - Evidence archiving
- Bash pipes and output redirection

## 1. Authentication Log Analysis

```bash
grep "Failed" authentication.csv
```

Result: 3 failed authentication attempts.

```bash
grep ",Login,Success$" authentication.csv
```

Result: 2 successful authentication attempts.

## 2. Suspicious IP Investigation

```bash
grep -F "203.0.113.50" authentication.csv
```

Result: 6 associated security events.

Three consecutive failed logins were followed by a successful login, application access and a recorded role change.

## 3. IP Address Statistics

```bash
awk -F ',' 'NR > 1 {print $3}' authentication.csv | sort | uniq -c
```

Actual output:

```text
1 192.0.2.10
6 203.0.113.50
```

Two unique IP addresses were identified across seven simulated security events.

## 4. Role Change Investigation

```bash
grep -F "RoleChange" authentication.csv
```

Actual output:

```text
10:09,employee01,203.0.113.50,Unknown,RoleChange,Recorded
```

A role change was recorded, but the available log did not establish its authorization or the permissions affected.

## 5. SOC Report Generation

Seven reports were created and validated:

- failed_logins.txt
- successful_logins.txt
- suspicious_ip.txt
- role_changes.txt
- ip_statistics.txt
- integrity_check.txt
- incident_summary.txt

## 6. Digital Evidence Integrity

```bash
sha256sum authentication.csv reports/*.txt > SHA256SUMS
```

The SHA-256 manifest was generated before creating the integrity check and final incident summary reports.

```bash
sha256sum -c SHA256SUMS
```

Actual verification results:

```text
authentication.csv: OK
reports/failed_logins.txt: OK
reports/ip_statistics.txt: OK
reports/role_changes.txt: OK
reports/successful_logins.txt: OK
reports/suspicious_ip.txt: OK
```

Result: 6 of 6 files passed integrity verification.

## 7. Evidence Archiving

```bash
tar -czf ../SOC-Lab-09.tar.gz authentication.csv SHA256SUMS README.md reports/
```

```bash
tar -tzf ../SOC-Lab-09.tar.gz
```

Result: All ten expected files were listed successfully.

## Investigation Results

- Total security events: 7
- Failed logins: 3
- Successful logins: 2
- Unique IP addresses: 2
- Events associated with suspicious IP: 6
- Application access events: 1
- Role change events: 1
- Generated reports: 7
- Integrity checks passed: 6/6
- Files archived: 10

## Security Recommendations

- Review MFA and authentication logs.
- Investigate the role change and its authorization.
- Apply role-based access control and least privilege.
- Implement conditional access policies.
- Monitor suspicious authentication activity.
- Protect digital evidence and integrity manifests.

## Skills Demonstrated

- Linux command-line operations
- Bash log analysis
- Security event correlation
- Identity and access management concepts
- SOC incident investigation
- Evidence collection and reporting
- SHA-256 integrity verification
- Technical documentation

## Conclusion

Suspicious authentication activity was identified through structured log analysis and event correlation. Account compromise was not confirmed.

This laboratory demonstrates practical SOC investigation skills, security reporting and digital evidence integrity verification.

All commands were personally executed in my Linux home lab using synthetic data. No live Microsoft Azure infrastructure was accessed or modified.

## Status

Completed - December 21, 2026.

# Lab 05 - Bash System Health Check

## Objective

Develop and test a Bash script to automate basic Linux
system health checks, monitor system resources, and
investigate the status of systemd services.

## Environment

- Operating system: Linux Mint 22.3 XFCE
- Bash version: 5.2.21
- Architecture: x86_64
- Text editor: GNU Nano 7.2
- Date: December 19, 2026

## Tools and Commands Used

- bash
- mkdir
- cd
- pwd
- nano
- hostname
- echo
- uptime
- free
- df
- systemctl
- chmod
- ls
- ss
- cat
- sed
- diff

## Initial Script

The initial script collected the computer name,
system uptime, memory usage, disk usage, and
the status of SSH and NetworkManager.

Bash concepts applied:

- Variables
- Command substitution
- Variable expansion
- Conditional statements (if/else)
- For loops
- Exit status
- File permissions

## Syntax Validation

```bash
bash -n system_health_check.sh
echo $?
```

Result:

```text
0
```

The initial script passed syntax validation.

## Execution Permissions

```bash
chmod u+x system_health_check.sh
ls -l system_health_check.sh
```

Execution permission was granted to the file owner.

## Initial Execution

```bash
./system_health_check.sh
```

The script successfully collected system information.

However, the SSH service was reported as not active,
while NetworkManager was active.

## SSH Troubleshooting

The SSH service status was investigated using:

```bash
systemctl status ssh --no-pager
```

Observed results:

- ssh.service: inactive (dead)
- Service activation: disabled
- Triggered by: ssh.socket

The associated socket was investigated using:

```bash
systemctl status ssh.socket --no-pager
```

Observed results:

- ssh.socket: active (listening)
- Socket activation: enabled
- Listening address: 127.0.0.1:22

An independent listening port verification was performed:

```bash
ss -tln 'sport = :22'
```

Result:

```text
State: LISTEN
Recv-Q: 0
Send-Q: 4096
Local Address:Port: 127.0.0.1:22
```

## Investigation Findings

OpenSSH was configured for systemd socket activation.

The SSH service was inactive at the time of inspection,
but its associated socket was active and listening
on the local loopback address.

An inactive service does not necessarily indicate
a service failure when socket activation is used.

The observed SSH listener was limited to localhost.

SSH authentication was not tested.

## Script Improvement

The original script only checked ssh.service.

The service monitoring loop was updated to check:

- ssh.service
- ssh.socket
- NetworkManager.service

A backup was created automatically during the update.

```bash
sed -i.bak '8s/ssh NetworkManager/ssh.service ssh.socket NetworkManager.service/' system_health_check.sh
```

The original and updated scripts were compared:

```bash
diff -u system_health_check.sh.bak system_health_check.sh
```

The comparison confirmed that only the intended
line had been modified.

## Final Bash Script

```bash
#!/bin/bash
# Lab 05 - Linux System Health Check

computer_name=$(hostname)
echo "Computer name: $computer_name"

uptime -p
free -h
df -h /

for service in ssh.service ssh.socket NetworkManager.service; do
    if systemctl is-active --quiet "$service"; then
        echo "$service: ACTIVE"
    else
        echo "$service: NOT ACTIVE OR CHECK FAILED"
    fi
done
```

## Final Validation

```bash
bash -n system_health_check.sh
./system_health_check.sh
```

The updated script passed syntax validation
and executed successfully.

## Final Observed Results

- System uptime: 12 hours and 17 minutes
- Total RAM: 3.7 GiB
- Used RAM: 1.7 GiB
- Free RAM: 196 MiB
- Shared memory: 165 MiB
- Buffer/cache: 2.2 GiB
- Available RAM: 2.0 GiB
- Total swap: 3.9 GiB
- Used swap: 365 MiB
- Free swap: 3.6 GiB
- Root filesystem: /dev/sda3
- Total filesystem size: 916 GiB
- Used disk space: 50 GiB
- Available disk space: 819 GiB
- Reported disk utilization: 6%

Service monitoring results:

```text
ssh.service: NOT ACTIVE OR CHECK FAILED
ssh.socket: ACTIVE
NetworkManager.service: ACTIVE
```

## Security Considerations

- No sudo privileges were required.
- No SSH or firewall configuration was modified.
- No services were started, stopped, or restarted.
- The script performs read-only system checks.
- A backup was created before modifying the script.
- File execution permissions were granted to the owner.

## Limitations

This script provides a basic system health overview.

It does not perform vulnerability scanning,
continuous monitoring, or SSH authentication testing.

The systemctl checks report unit activation status,
not complete service functionality.

## Skills Developed

- Bash scripting and automation
- Linux system administration
- System resource monitoring
- Linux troubleshooting
- Service and socket monitoring
- TCP listening port analysis
- File permission management
- Backup and change management
- Script syntax validation
- Regression testing
- Technical documentation

## Conclusion

This lab demonstrated how Bash scripting can automate
basic Linux system monitoring tasks.

A real SSH service status observation was investigated
and explained through systemd socket activation.

The script was improved, compared against its backup,
validated, and successfully retested.

This hands-on project contributes to my practical
development in IT Support, Linux administration,
and cybersecurity fundamentals.

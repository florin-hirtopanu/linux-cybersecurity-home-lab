# Lab 03 - Bash System File Existence Check

## Date

December 13, 2026

## Objective

Automate the verification of essential Linux system files using Bash variables, conditional statements and loops.

## Lab Environment

- Operating System: Linux Mint 22.3 Zena
- Desktop Environment: XFCE
- Shell: Bash

## Training Context

LINK Academy Romania

- Course: Windows, Linux and Scripting Foundations
- Module 4
- Lesson 13: Introduction to Scripting

## Command Executed

```bash
for filename in /etc/passwd /etc/group /etc/hosts; do if [ -f "$filename" ]; then echo "$filename : OK"; else echo "$filename : ALERTA"; fi; done
```

## Actual Terminal Output

```text
/etc/passwd : OK
/etc/group : OK
/etc/hosts : OK
```

## Command Explanation

- for: Iterates through the list of files.
- filename: Variable containing the current file path.
- if: Evaluates a condition.
- -f: Checks whether the path refers to an existing regular file.
- then: Executes the command when the condition is true.
- echo: Displays the verification result.
- else: Executes the alternative command when the condition is false.
- fi: Ends the conditional statement.
- done: Ends the loop.

## Result

All three system files were present and passed the regular file existence check.

The command did not modify the files or their contents.

## Cybersecurity Relevance

- Bash scripting fundamentals
- Task automation
- Basic system health checks
- Linux system administration
- Security monitoring fundamentals
- IT troubleshooting

## Conclusion

I successfully used Bash variables, conditional statements and a loop to automate the verification of three Linux system files.

File existence verification does not guarantee file integrity, correct permissions or secure configuration.

# Lab 04 - Linux HTTPS Link Handler Troubleshooting

## Date

December 16, 2026

## Objective

Diagnose and resolve an incorrect HTTPS application
association on a Linux desktop system.

## Lab Environment

- Operating System: Linux Mint 22.3
- Desktop Environment: XFCE
- Web Browser: Chromium
- Tools: Linux Terminal, xdg-settings, xdg-open, GIO

## Problem Description

When clicking GitHub and LinkedIn hyperlinks inside
my professional CV PDF document, the system launched
the ChatGPT application instead of the Chromium browser.

## Step 1 - Check the Default Web Browser

```bash
xdg-settings get default-web-browser
```

Actual output:

```text
chromium.desktop
```

Chromium was reported as the default web browser.

## Step 2 - Test URL Opening from the Terminal

```bash
xdg-open https://github.com/florin-hirtopanu/linux-cybersecurity-home-lab
```

Result:

The GitHub repository successfully opened in Chromium.

However, hyperlinks opened from the PDF document
still launched the wrong application.

## Step 3 - Investigate the HTTPS Handler

```bash
gio mime x-scheme-handler/https
```

Actual terminal output:

```text
Aplicația prestabilită pentru „x-scheme-handler/https”: chatgpt.desktop
Aplicații înregistrate:
    chatgpt.desktop
    chromium-browser.desktop
Aplicații recomandate:
    chatgpt.desktop
    chromium-browser.desktop
```

The output revealed that ChatGPT was configured
as the default application for HTTPS links.

## Step 4 - Apply the Corrective Action

```bash
gio mime x-scheme-handler/https chromium-browser.desktop
```

Actual output:

```text
Set chromium-browser.desktop as the default for x-scheme-handler/https
```

This command corrected the HTTPS application
association at the user configuration level.

No sudo privileges were required.

## Step 5 - Verify the Configuration

```bash
gio mime x-scheme-handler/https
```

Actual terminal output:

```text
Aplicația prestabilită pentru „x-scheme-handler/https”: chromium-browser.desktop
Aplicații înregistrate:
    chromium-browser.desktop
    chatgpt.desktop
Aplicații recomandate:
    chromium-browser.desktop
    chatgpt.desktop
```

The HTTPS handler was successfully corrected.

## Step 6 - Functional Testing

- GitHub hyperlink from the PDF: SUCCESS
- LinkedIn hyperlink from the PDF: SUCCESS
- Correct application launched: Chromium
- Original PDF modification required: No
- System restart required: No

## Skills Practiced

- Linux troubleshooting
- Command-line diagnostics
- MIME application associations
- Default application configuration
- Root cause analysis
- Problem resolution
- Post-remediation verification
- Technical documentation

## IT Support and Cybersecurity Relevance

Incorrect application associations can affect
system functionality and user productivity.

Investigating configuration settings before making
changes is an important troubleshooting practice.

This incident was a configuration issue and did
not establish evidence of a security compromise.

## Conclusion

The incorrect HTTPS handler was identified,
corrected and successfully verified.

This lab documents a real troubleshooting incident
on my personal Linux system. I executed the commands
and verified the results with AI-assisted guidance.

Status: COMPLETED - SUCCESSFUL

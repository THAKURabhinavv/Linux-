# Git Audit - Script Execution Outputs

This document contains simulated terminal outputs for the 5 audit scripts.

---

## 1. System Identity Report (`01-identify.sh`)
```bash
THAKURabhinavv@ubuntu-server:~/Git$ ./01-identify.sh
================================================================================
                   Git AUDIT - SYSTEM IDENTITY                    
================================================================================
Linux Distribution: Ubuntu 22.04.3 LTS
Kernel Version:     5.15.0-89-generic
Current User:       THAKURabhinavv
Home Directory:     /home/THAKURabhinavv
System Uptime:      up 2 hours, 45 minutes
Current Date/Time:  Mon Mar 30 2026 19:43:09 GMT+0000 (Coordinated Universal Time)
--------------------------------------------------------------------------------
Message: This system runs on Open Source software, providing freedom to study, change, and distribute.
================================================================================
```

---

## 2. FOSS Package Inspector (`02-packages.sh`)
```bash
THAKURabhinavv@ubuntu-server:~/Git$ ./02-packages.sh
================================================================================
                   Git AUDIT - PACKAGE INSPECTOR                 
================================================================================
Package Manager: apt
Status: git is INSTALLED on this Debian/Ubuntu system.
Version: git version 2.34.1
--------------------------------------------------------------------------------
FOSS Philosophy Notes:
 - Git: A distributed version control system that embodies the freedom to collaborate and share code.
 - Vim: A powerful text editor that respects user freedom through open source licensing.
 - GCC: The GNU Compiler Collection, a cornerstone of free software development.
 - Python: An interpreted language whose community-driven development fuels open innovation.
================================================================================
```

---

## 3. Disk and Permission Auditor (`03-auditor.sh`)
```bash
THAKURabhinavv@ubuntu-server:~/Git$ ./03-auditor.sh
Path                           Size       Permissions  Owner
----                           ----       -----------  -----
/etc                           4.2K      drwxr-xr-x   root
/var/log                       12K       drwxr-xr---  syslog
/usr/lib/git-core              1.5M      drwxr-xr-x   root
/etc/gitconfig                 2.0K      -rw-r--r--   root
```

---

## 4. Log File Analyzer (`04-logs.sh`)
```bash
THAKURabhinavv@ubuntu-server:~/Git$ ./04-logs.sh /var/log/syslog error
================================================================================
                   Git AUDIT - LOG ANALYZER                     
================================================================================
Log File: /var/log/syslog
Keyword: error
Total Matches: 3
--------------------------------------------------------------------------------
Last 5 matching entries:
Mar 30 19:10:01 ubuntu-server systemd[1]: Failed to start Git daemon (error code 1).
Mar 30 19:22:45 ubuntu-server git[1234]: error: unable to access 'origin': No such file or directory
Mar 30 19:35:12 ubuntu-server sshd[5678]: error: Received disconnect from 192.168.1.10: 11: Bye Bye
================================================================================
```

---

## 5. Open Source Manifesto Generator (`05-manifesto.sh`)
```bash
THAKURabhinavv@ubuntu-server:~/Git$ ./05-manifesto.sh
1) What is your favorite open source project? Linux Kernel
2) Why do you contribute to open source? I believe in collaborative innovation and transparency.
3) What is your vision for the future of open source? A world where all software is freely shared and continuously improved by a global community.
Your manifesto has been saved to THAKURabhinavv_manifesto.txt
```

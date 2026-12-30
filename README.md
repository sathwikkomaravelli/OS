# Operating Systems (OS)

Coursework, lab documentation, and hands-on Linux shell labs for Operating Systems, organized by session folders (`session-1`, `session-2`, ...).

## Sessions

| Session | Topic | Folder |
| --- | --- | --- |
| **Session 1** | Linux Commands & File System Navigation — **Task 1:** File System Commands (`man`, `pwd`, `ls`, `cd`, `mkdir`, `rmdir`, `touch`, `cp`, `mv`, `rm`, `cat`, `more`, `head`, `tail`) & **Task 2:** Miscellaneous Commands (`date`, `cal`, `who`, `whoami`, `echo`, `clear`, `history`, `wc`, `sort`, `grep`, `find`), Redirection (`>`, `>>`) & Pipes (`\|`) | [session-1/](session-1/) |
| **Session 2** | File Permissions, Process Commands & Shell Scripting — **Task 1:** Permissions & Ownership (`ls -l`, `chmod` symbolic/octal, `chown`, `umask`) & **Task 2:** Process Control (`ps`, `top`, `kill`, `jobs`, `bg`, `fg`) & Automated Bash Scripting (`file_management.sh`) | [session-2/](session-2/) |

## Quick Run — Session 1

**Task 1 — File System Navigation & Management:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/linux_commands_demo.sh
```

**Task 2 — Miscellaneous Commands, Redirection & Pipes:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/misc_commands_demo.sh
```

## Quick Run — Session 2

**Task 1 — File Permissions & Ownership:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-2/permissions_demo.sh
```

**Task 2 — Process Commands & Shell Scripting:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-2/process_and_scripting_demo.sh
```

Or inside an interactive Linux / WSL2 Bash terminal:

```bash
cd session-2
bash permissions_demo.sh
bash process_and_scripting_demo.sh
```

Open an interactive Ubuntu session to try interactive controls (`man`, `more`, `top`, `fg`, `Ctrl+Z`, `sudo chown`):

```bat
wsl -d Ubuntu
```

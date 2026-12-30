# Operating Systems (OS)

Coursework, lab documentation, and hands-on Linux shell labs for Operating Systems, organized by session folders (`session-1`, ...).

## Sessions

| Session | Topic | Folder |
| --- | --- | --- |
| **Session 1** | Linux Commands & File System Navigation — **Task 1:** File System Commands (`man`, `pwd`, `ls`, `cd`, `mkdir`, `rmdir`, `touch`, `cp`, `mv`, `rm`, `cat`, `more`, `head`, `tail`) & **Task 2:** Miscellaneous Commands (`date`, `cal`, `who`, `whoami`, `echo`, `clear`, `history`, `wc`, `sort`, `grep`, `find`), Redirection (`>`, `>>`) & Pipes (`\|`) | [session-1/](session-1/) |

## Quick Run — Session 1

**Task 1 — File System Navigation & Management:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/linux_commands_demo.sh
```

**Task 2 — Miscellaneous Commands, Redirection & Pipes:**

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/misc_commands_demo.sh
```

Or inside an interactive Linux / WSL2 Bash terminal:

```bash
cd session-1
bash linux_commands_demo.sh
bash misc_commands_demo.sh
```

Open an interactive Ubuntu session to try paging commands (`man`, `more`), `clear`, and live `history`:

```bat
wsl -d Ubuntu
```

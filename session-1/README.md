# Session 1 — Linux File System Navigation and Management

A hands-on Operating Systems lab executed on **Ubuntu (WSL2)** (`Linux 6.18.58.1-microsoft-standard-WSL2 x86_64`) demonstrating 14 essential Linux shell commands to browse documentation, navigate directories, create and inspect files, copy/move/rename entries, and safely delete files and directories.

## Overview

- **Isolated Execution**: Runs inside `~/linux_lab_demo` so no existing user files are modified, and cleans up on exit (exit code `0`).
- **Complete Captured Output**: Exact 132-line stdout from Ubuntu WSL2 is saved in `demo_output.txt`.
- **Case Sensitivity Note**: Linux commands are strictly case-sensitive — use lowercase `pwd`, not `Pwd`.
- **Non-Interactive `more` Note**: Inside automated scripts without a TTY, `more -5 notes.txt` waits for interactive input; the script uses `timeout 5 more notes.txt </dev/null | head -n 10` for clean output capture. Interactively, run `more notes.txt` and press `Space` (next page) or `q` (quit).

## Commands Covered

| # | Command | Category | Purpose | Example Used |
| --- | --- | --- | --- | --- |
| 1 | `man` | Help | Display manual pages | `MANWIDTH=80 man ls \| head -n 12` |
| 2 | `pwd` | Navigation | Print working directory | `pwd` |
| 3 | `ls` | Navigation | List directory contents & metadata | `ls -la`, `ls -l` |
| 4 | `cd` | Navigation | Change active directory | `cd ~/linux_lab_demo` |
| 5 | `mkdir` | Directories | Create (and nested) directories | `mkdir -p .../docs/archive .../temp_empty` |
| 6 | `rmdir` | Directories | Remove empty directories | `rmdir temp_empty`, `rmdir docs/archive docs` |
| 7 | `touch` | Files | Create empty files | `touch notes.txt sample.txt` |
| 8 | `cp` | Files | Copy files | `cp notes.txt docs/notes_backup.txt` |
| 9 | `mv` | Files | Move or rename files | `mv sample.txt docs/renamed_sample.txt` |
| 10 | `rm` | Files | Delete files | `rm docs/renamed_sample.txt`, `rm notes.txt` |
| 11 | `cat` | Viewing | Write and display file contents | `cat <<'EOF' > notes.txt`, `cat notes.txt` |
| 12 | `more` | Viewing | View file page by page | `timeout 5 more notes.txt </dev/null \| head -n 10` |
| 13 | `head` | Viewing | Display first N lines | `head -n 5 notes.txt` |
| 14 | `tail` | Viewing | Display last N lines | `tail -n 5 notes.txt` |

## Project Structure

```text
.
├── linux_commands_demo.sh                                          # Bash script running all 14 commands
├── demo_output.txt                                                 # Captured Ubuntu WSL2 output (132 lines)
├── Linux_File_System_Navigation_and_Management_Documentation.docx  # Full Word lab report documentation
├── screenshots/                                                    # Terminal execution screenshot
│   └── output-demo.jpg
├── .gitignore
└── README.md
```

## Setup & Running

Run directly from Windows (PowerShell / Command Prompt) using Ubuntu WSL2:

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/linux_commands_demo.sh
```

Or run from a Linux / WSL2 Bash shell:

```bash
bash linux_commands_demo.sh
```

Capture fresh output to `demo_output.txt`:

```bash
bash linux_commands_demo.sh > demo_output.txt
```

## Demo & Results

### Ubuntu WSL2 Command Execution Output

![Linux Commands Demo Output](screenshots/output-demo.jpg)

## Included Document

- [Linux_File_System_Navigation_and_Management_Documentation.docx](Linux_File_System_Navigation_and_Management_Documentation.docx)

> Local `.pdf` exports are excluded via `.gitignore` and are not committed to Git.

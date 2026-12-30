# Session 2 — File Permissions, Process Commands and Shell Scripting

Hands-on Operating Systems lab executed on **Ubuntu (WSL2)** (`Linux 6.18.58.1-microsoft-standard-WSL2 x86_64`) covering both tasks from Practical Session 2 of the OS Lab Manual:

- **Task 1:** Inspect and change file permissions and ownership using `ls -l`, `chmod` (symbolic & octal), `chown`, and `umask`, demonstrating read (`r`), write (`w`), and execute (`x`) access enforcement.
- **Task 2:** Monitor and control Linux processes using `ps`, `top`, `kill`, `jobs`, `bg`, and `fg`, and automate file backup using `file_management.sh` (variables, conditionals, and loops).

## Task 1 — File Permissions & Ownership

- **Isolated Execution**: Runs inside `~/linux_lab_s2_task1` and cleans up on exit (exit code `0`).
- **Complete Captured Output**: Exact 75-line stdout from Ubuntu WSL2 is saved in `permissions_demo_output.txt`.
- **Ownership (`chown`) Note**: Non-root attempts fail with `Operation not permitted (os error 1)`. Run `sudo chown root:root file1.txt` interactively and restore with `sudo chown $USER:$(id -gn) file1.txt`.
- **`umask` Note**: Masks bits off base permissions (`666` for files, `777` for directories). `022` produces `644`/`755`, while `077` produces `600`/`700`. Original mask (`0022`) is restored before exit.

| # | Command | Category | Command Used | Observed Result |
| --- | --- | --- | --- | --- |
| 1 | `ls -l` | Inspect | `ls -l file1.txt` | `-rw-r--r--` (33 bytes) |
| 2 | `chmod u+x` | Symbolic | `chmod u+x file1.txt` | `-rwxr--r--` |
| 3 | `chmod g+w` | Symbolic | `chmod g+w file1.txt` | `-rwxrw-r--` |
| 4 | `chmod o-r` | Symbolic | `chmod o-r file1.txt` | `-rwxrw----` |
| 5 | `chmod 755` | Octal | `chmod 755 file1.txt` | `-rwxr-xr-x` |
| 6 | `chmod 644` | Octal | `chmod 644 file1.txt` | `-rw-r--r--` |
| 7 | `chmod 600` | Octal | `chmod 600 file1.txt` | `-rw-------` |
| 8 | `r` test | Access | `chmod 200 file1.txt && cat file1.txt` | `Permission denied`; restored with `u+r` |
| 9 | `w` test | Access | `chmod 444 file1.txt && echo ... >> file1.txt` | `Permission denied`; restored with `u+w` |
| 10 | `x` test | Access | `chmod 644 hello.sh && ./hello.sh` | `Permission denied`; `u+x` ran script |
| 11 | `chown` | Owner | `chown root:root file1.txt` | `Operation not permitted` (needs `sudo`) |
| 12 | `umask` | Defaults | `umask 022` / `umask 077` | `755`/`644` then `700`/`600` |

## Task 2 — Process Commands & Shell Scripting

- **Isolated Execution**: Runs inside `~/linux_lab_s2_task2` with sample files (`file1.txt`, `file2.txt`, `file3.txt`, `file4.csv`), and cleans up on exit (exit code `0`).
- **Complete Captured Output**: Exact 96-line stdout from Ubuntu WSL2 is saved in `process_and_scripting_output.txt`.
- **Non-Interactive Capture Notes**: `top -b -n 1` captures a batch snapshot (interactively press `q` to quit, `P` for CPU, `M` for memory, `k` to kill). Job control is enabled via `set -m`, and `kill -STOP` simulates `Ctrl+Z` before resuming with `bg %1`.

| # | Command | Category | Command Used | Observed Result |
| --- | --- | --- | --- | --- |
| 1 | `ps` | Monitor | `ps`, `-e`, `-ef`, `aux` | Active terminal & system processes |
| 2 | `top` | Monitor | `top -b -n 1 \| head -n 14` | 70 tasks, memory & CPU snapshot |
| 3 | `kill` | Control | `sleep 300 &; kill <pid>` | Terminated background process cleanly |
| 4 | `jobs -l` | Jobs | `jobs -l` | Listed running & stopped jobs with PID |
| 5 | `bg` / `fg` | Jobs | `kill -STOP <pid>; bg %1` | Suspended & resumed job in background |
| 6 | Script | Automate | `./file_management.sh` | Created `Backup/`, copied 3 `.txt` files |

## Project Structure

```text
.
├── permissions_demo.sh                                     # Task 1 script (ls -l, chmod, r/w/x, chown, umask)
├── permissions_demo_output.txt                             # Task 1 captured Ubuntu WSL2 output (75 lines)
├── File_Permissions_and_Ownership_Documentation.docx       # Task 1 Word lab report
├── file_management.sh                                      # Task 2 standalone backup automation script
├── process_and_scripting_demo.sh                           # Task 2 script (ps, top, kill, jobs, bg, fg, script)
├── process_and_scripting_output.txt                        # Task 2 captured Ubuntu WSL2 output (96 lines)
├── Process_Commands_and_Shell_Scripting_Documentation.docx # Task 2 Word lab report
├── screenshots/                                            # Terminal execution screenshots
│   ├── permissions-output-demo.jpg                         # Task 1 screenshot
│   └── process-output-demo.jpg                             # Task 2 screenshot
├── .gitignore
└── README.md
```

## Setup & Running

Run directly from Windows (PowerShell / Command Prompt) using Ubuntu WSL2:

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-2/permissions_demo.sh
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-2/process_and_scripting_demo.sh
```

Or inside a Linux / WSL2 Bash shell:

```bash
bash permissions_demo.sh > permissions_demo_output.txt
bash process_and_scripting_demo.sh > process_and_scripting_output.txt
```

## Demo & Results

### Task 1 — File Permissions & Ownership Output

![File Permissions Output](screenshots/permissions-output-demo.jpg)

### Task 2 — Process Commands & Shell Scripting Output

![Process and Scripting Output](screenshots/process-output-demo.jpg)

## Included Documents

- [File_Permissions_and_Ownership_Documentation.docx](File_Permissions_and_Ownership_Documentation.docx) (Task 1)
- [Process_Commands_and_Shell_Scripting_Documentation.docx](Process_Commands_and_Shell_Scripting_Documentation.docx) (Task 2)

> Local `.pdf` exports are excluded via `.gitignore` and are not committed to Git.

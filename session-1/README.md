# Session 1 — Linux Commands and File System Navigation

Hands-on Operating Systems lab executed on **Ubuntu (WSL2)** (`Linux 6.18.58.1-microsoft-standard-WSL2 x86_64`) covering both tasks from Practical Session 1 of the OS Lab Manual:

- **Task 1:** Navigate the file system and create, copy, move, inspect, and delete files and directories using 14 essential Linux commands.
- **Task 2:** Use 11 miscellaneous utility commands along with output redirection (`>`, `>>`) and pipelines (`|`).

## Task 1 — File System Navigation & Management

- **Isolated Execution**: Runs inside `~/linux_lab_demo` so no existing user files are modified, and cleans up on exit (exit code `0`).
- **Complete Captured Output**: Exact 132-line stdout from Ubuntu WSL2 is saved in `demo_output.txt`.
- **Case Sensitivity Note**: Linux commands are strictly case-sensitive — use lowercase `pwd`, not `Pwd`.
- **Non-Interactive `more` Note**: Inside automated scripts without a TTY, `more -5 notes.txt` waits for interactive input; the script uses `timeout 5 more notes.txt </dev/null | head -n 10` for clean output capture. Interactively, run `more notes.txt` and press `Space` (next page) or `q` (quit).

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

## Task 2 — Miscellaneous Commands, Redirection & Pipes

- **Isolated Execution**: Runs inside `~/linux_lab_task2` with sample files (`file1.txt`, `fruits.txt`, `numbers.txt`, `students.txt`, `empty_note.txt`), and cleans up on exit (exit code `0`).
- **Complete Captured Output**: Exact 180-line stdout from Ubuntu WSL2 is saved in `misc_demo_output.txt`.
- **Non-Interactive Capture Notes**: In scripts, `history` is disabled by default (seeded entries `1–6` with `set -o history`) and `clear` skips emitting ANSI clear codes to keep logs readable. On some WSL2 setups `who` may be empty if `utmp` is unused; this session reported `komaravelli_sathwik` on `pts/1`.

| # | Command / Op | Category | Purpose | Example Used |
| --- | --- | --- | --- | --- |
| 1 | `date` | System | Display date & time | `date`, `date "+%d-%m-%Y"`, `date "+%H:%M:%S"` |
| 2 | `cal` | System | Display calendar | `cal 11 2026` |
| 3 | `who` | System | Show logged-in users | `who` |
| 4 | `whoami` | System | Print effective username | `whoami` |
| 5 | `echo` | Output | Print text, escapes & variables | `echo -e "Name\tBranch"`, `echo $HOME` |
| 6 | `clear` | Terminal | Clear terminal screen (`Ctrl+L`) | `clear` |
| 7 | `history` | Shell | Display command history | `history` |
| 8 | `wc` | Text | Count lines, words, bytes, chars, width | `wc`, `-l`, `-w`, `-c`, `-m`, `-L file1.txt` |
| 9 | `sort` | Text | Sort text/numbers | `sort [-r\|-u] fruits.txt`, `sort -n/-nr numbers.txt` |
| 10 | `grep` | Search | Match patterns in files | `grep [-i\|-n\|-c\|-v] "CSE" students.txt` |
| 11 | `find` | Search | Locate files & directories | `find . -name "*.txt"`, `-type f\|d`, `-empty` |
| 12 | `>` / `>>` | Redirect | Overwrite (`>`) or append (`>>`) | `date > output.txt; whoami >> output.txt` |
| 13 | `\|` | Pipes | Chain command stdout to stdin | `ls \| wc -l`, `cat fruits.txt \| sort -u \| head -n 3` |

## Project Structure

```text
.
├── linux_commands_demo.sh                                          # Task 1 script (14 file system commands)
├── demo_output.txt                                                 # Task 1 captured Ubuntu WSL2 output (132 lines)
├── Linux_File_System_Navigation_and_Management_Documentation.docx  # Task 1 Word lab report
├── misc_commands_demo.sh                                           # Task 2 script (11 misc commands, >, >>, |)
├── misc_demo_output.txt                                            # Task 2 captured Ubuntu WSL2 output (180 lines)
├── Miscellaneous_Linux_Commands_Redirection_and_Pipes_Documentation.docx # Task 2 Word lab report
├── screenshots/                                                    # Terminal execution screenshots
│   ├── output-demo.jpg                                             # Task 1 screenshot
│   └── misc-output-demo.jpg                                        # Task 2 screenshot
├── .gitignore
└── README.md
```

## Setup & Running

Run directly from Windows (PowerShell / Command Prompt) using Ubuntu WSL2:

```bat
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/linux_commands_demo.sh
wsl -d Ubuntu bash /mnt/c/Users/komar/Downloads/OS/session-1/misc_commands_demo.sh
```

Or inside a Linux / WSL2 Bash shell:

```bash
bash linux_commands_demo.sh > demo_output.txt
bash misc_commands_demo.sh > misc_demo_output.txt
```

## Demo & Results

### Task 1 — File System Navigation & Management Output

![Linux Commands Demo Output](screenshots/output-demo.jpg)

### Task 2 — Miscellaneous Commands, Redirection & Pipes Output

![Misc Commands Demo Output](screenshots/misc-output-demo.jpg)

## Included Documents

- [Linux_File_System_Navigation_and_Management_Documentation.docx](Linux_File_System_Navigation_and_Management_Documentation.docx) (Task 1)
- [Miscellaneous_Linux_Commands_Redirection_and_Pipes_Documentation.docx](Miscellaneous_Linux_Commands_Redirection_and_Pipes_Documentation.docx) (Task 2)

> Local `.pdf` exports are excluded via `.gitignore` and are not committed to Git.

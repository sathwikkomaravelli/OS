#!/usr/bin/env bash
set -u

echo "=== Linux System Info ==="
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "OS:   $(uname -srm)"
echo ""

# Create isolated working directory (matching lab manual Session 1 Task 2)
LAB_DIR="$HOME/linux_lab_task2"
rm -rf "$LAB_DIR"
mkdir -p "$LAB_DIR/subdir"
cd "$LAB_DIR" || exit 1

echo "=== 1. date (display date and time) ==="
echo "$ date"
date
echo '$ date "+%d-%m-%Y"'
date "+%d-%m-%Y"
echo '$ date "+%H:%M:%S"'
date "+%H:%M:%S"
echo '$ date "+%A, %B %Y (%I:%M:%S %p)"'
date "+%A, %B %Y (%I:%M:%S %p)"
echo ""

echo "=== 2. cal (display calendar) ==="
if command -v cal >/dev/null 2>&1; then
    echo "$ cal 11 2026"
    cal 11 2026
else
    echo "$ cal 11 2026"
    echo "[Note: 'cal' not installed on this Ubuntu WSL2 image; install with: sudo apt update && sudo apt install ncal]"
fi
echo ""

echo "=== 3. who (display logged-in users) ==="
echo "$ who"
who_out="$(who)"
if [ -n "$who_out" ]; then
    echo "$who_out"
else
    echo "(empty output - expected in WSL2, as terminal sessions are not recorded in utmp)"
fi
echo ""

echo "=== 4. whoami (display current effective username) ==="
echo "$ whoami"
whoami
echo ""

echo "=== 5. echo (display text, escape sequences, and variables) ==="
echo '$ echo "Welcome to Operating Systems Lab"'
echo "Welcome to Operating Systems Lab"
echo '$ echo -e "Welcome to Linux\nOperating Systems Lab"'
echo -e "Welcome to Linux\nOperating Systems Lab"
echo '$ echo -e "Name\tBranch"'
echo -e "Name\tBranch"
echo '$ echo "HOME=$HOME | USER=$USER | SHELL=$SHELL"'
echo "HOME=$HOME | USER=$USER | SHELL=$SHELL"
echo ""

echo "=== 6. clear (clear terminal screen) ==="
echo "$ clear   (clears screen without deleting files/history; shortcut: Ctrl+L)"
echo "(skipped ANSI screen-clear sequence in non-interactive capture to preserve readable output)"
echo ""

echo "=== 7. history (display command history) ==="
echo "$ history   (demo entries seeded because scripts run non-interactively)"
set -o history
history -c
history -s "pwd"
history -s "ls"
history -s "mkdir -p OSLab/Session01"
history -s "date"
history -s "whoami"
history
echo ""

# Create sample files for wc, sort, grep, find, redirection, and pipes
echo -e "Welcome to Linux\nOperating Systems Lab\nLearning Linux Commands" > file1.txt
echo -e "Mango\nApple\nOrange\nBanana\nApple" > fruits.txt
echo -e "50\n10\n30\n20\n40" > numbers.txt
echo -e "Ravi CSE\nPriya AIML\nRahul CSE\nAnjali ECE\nKiran AIML" > students.txt
touch empty_note.txt

echo "=== 8. wc (count lines, words, bytes, chars, max width) ==="
echo "$ wc file1.txt"
wc file1.txt
echo "$ wc -l file1.txt"
wc -l file1.txt
echo "$ wc -w file1.txt"
wc -w file1.txt
echo "$ wc -c file1.txt"
wc -c file1.txt
echo "$ wc -m file1.txt"
wc -m file1.txt
echo "$ wc -L file1.txt"
wc -L file1.txt
echo ""

echo "=== 9. sort (sort file contents alphabetically/numerically) ==="
echo "$ sort fruits.txt"
sort fruits.txt
echo "$ sort -r fruits.txt"
sort -r fruits.txt
echo "$ sort -u fruits.txt"
sort -u fruits.txt
echo "$ sort -n numbers.txt"
sort -n numbers.txt
echo "$ sort -nr numbers.txt"
sort -nr numbers.txt
echo ""

echo "=== 10. grep (search for patterns in a file) ==="
echo '$ grep "CSE" students.txt'
grep "CSE" students.txt
echo '$ grep -i "cse" students.txt'
grep -i "cse" students.txt
echo '$ grep -n "CSE" students.txt'
grep -n "CSE" students.txt
echo '$ grep -c "CSE" students.txt'
grep -c "CSE" students.txt
echo '$ grep -v "CSE" students.txt'
grep -v "CSE" students.txt
echo ""

echo "=== 11. find (search files and directories) ==="
echo '$ find . -name "file1.txt"'
find . -name "file1.txt"
echo '$ find . -name "*.txt" | sort'
find . -name "*.txt" | sort
echo "$ find . -type f | sort"
find . -type f | sort
echo "$ find . -type d | sort"
find . -type d | sort
echo '$ find . -iname "FILE1.TXT"'
find . -iname "FILE1.TXT"
echo "$ find . -type f -empty | sort"
find . -type f -empty | sort
echo ""

echo "=== 12. Output Redirection (> overwrite, >> append) ==="
echo "$ date > output.txt"
date > output.txt
echo "$ whoami >> output.txt"
whoami >> output.txt
echo "$ pwd >> output.txt"
pwd >> output.txt
echo "$ cat output.txt"
cat output.txt
echo ""

echo "=== 13. Pipes (|) and Pipes with Redirection ==="
echo "$ ls | wc -l"
ls | wc -l
echo "$ cat fruits.txt | sort"
cat fruits.txt | sort
echo '$ cat students.txt | grep "CSE"'
cat students.txt | grep "CSE"
echo '$ grep "CSE" students.txt | wc -l'
grep "CSE" students.txt | wc -l
echo "$ cat fruits.txt | sort -u | head -n 3"
cat fruits.txt | sort -u | head -n 3
echo '$ cat students.txt | grep "CSE" > cse_students.txt'
cat students.txt | grep "CSE" > cse_students.txt
echo '$ cat students.txt | grep "AIML" >> cse_students.txt'
cat students.txt | grep "AIML" >> cse_students.txt
echo "$ cat cse_students.txt"
cat cse_students.txt
echo ""

echo "=== Cleanup lab directory ==="
cd "$HOME" || exit 1
rm -rf "$LAB_DIR"
echo "Done. Removed $LAB_DIR."

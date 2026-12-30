#!/usr/bin/env bash
set -u

echo "=== Linux System Info ==="
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "OS:   $(uname -srm)"
echo ""

echo "=== 1. man (display manual page) ==="
echo "$ man ls | head -n 12"
MANWIDTH=80 man ls 2>&1 | head -n 12
echo ""

echo "=== 2. pwd (print working directory; note: lowercase 'pwd', not 'Pwd') ==="
echo "$ pwd"
pwd
echo ""

echo "=== 3. mkdir & cd (create directories and navigate) ==="
LAB_DIR="$HOME/linux_lab_demo"
rm -rf "$LAB_DIR"
echo "$ mkdir -p $LAB_DIR/docs/archive $LAB_DIR/temp_empty"
mkdir -p "$LAB_DIR/docs/archive" "$LAB_DIR/temp_empty"
echo "$ cd $LAB_DIR"
cd "$LAB_DIR" || exit 1
echo "$ pwd"
pwd
echo ""

echo "=== 4. ls (list directory contents) ==="
echo "$ ls -la"
ls -la
echo ""

echo "=== 5. touch (create empty files) ==="
echo "$ touch notes.txt sample.txt"
touch notes.txt sample.txt
echo "$ ls -l"
ls -l
echo ""

echo "=== 6. cat (create/write and display file contents) ==="
echo "$ cat <<'EOF' > notes.txt"
cat <<'EOF' > notes.txt
Line 1: Introduction to Linux File System
Line 2: Using pwd to check the current directory
Line 3: Using ls to list files and directories
Line 4: Using cd to change directories
Line 5: Using mkdir to create directories
Line 6: Using rmdir to remove empty directories
Line 7: Using touch to create empty files
Line 8: Using cp to copy files
Line 9: Using mv to move or rename files
Line 10: Using rm to delete files
Line 11: Using cat to display file contents
Line 12: Using more to view files page by page
Line 13: Using head to view the beginning of a file
Line 14: Using tail to view the end of a file
Line 15: End of sample file
EOF
echo "$ cat notes.txt"
cat notes.txt
echo ""

echo "=== 7. more (view file contents page by page) ==="
echo "$ more notes.txt | head -n 10   (non-interactive preview; interactively press Space for next page, q to quit)"
timeout 5 more notes.txt </dev/null | head -n 10
echo ""

echo "=== 8. head (view first N lines) ==="
echo "$ head -n 5 notes.txt"
head -n 5 notes.txt
echo ""

echo "=== 9. tail (view last N lines) ==="
echo "$ tail -n 5 notes.txt"
tail -n 5 notes.txt
echo ""

echo "=== 10. cp (copy file) ==="
echo "$ cp notes.txt docs/notes_backup.txt"
cp notes.txt docs/notes_backup.txt
echo "$ ls -l docs/"
ls -l docs/
echo ""

echo "=== 11. mv (move and rename files) ==="
echo "$ mv sample.txt docs/renamed_sample.txt"
mv sample.txt docs/renamed_sample.txt
echo "$ ls -l docs/"
ls -l docs/
echo "$ mv docs/notes_backup.txt docs/archive/"
mv docs/notes_backup.txt docs/archive/
echo "$ ls -l docs/archive/"
ls -l docs/archive/
echo ""

echo "=== 12. rm (delete files) ==="
echo "$ rm docs/renamed_sample.txt"
rm docs/renamed_sample.txt
echo "$ rm notes.txt"
rm notes.txt
echo "$ ls -l docs/"
ls -l docs/
echo ""

echo "=== 13. rmdir (remove empty directories) ==="
echo "$ rmdir temp_empty"
rmdir temp_empty
echo "$ rm docs/archive/notes_backup.txt"
rm docs/archive/notes_backup.txt
echo "$ rmdir docs/archive docs"
rmdir docs/archive docs
echo "$ ls -la"
ls -la
echo ""

echo "=== Cleanup lab directory ==="
cd "$HOME" || exit 1
rmdir "$LAB_DIR"
echo "Done. Removed $LAB_DIR."

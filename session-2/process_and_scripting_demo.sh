#!/usr/bin/env bash
set -u
set -m  # Enable job control for jobs, bg, fg demonstration

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Linux System Info ==="
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "OS:   $(uname -srm)"
echo ""

echo "=== 1. ps (display active processes) ==="
echo "$ ps"
ps
echo "$ ps -e | head -n 6"
ps -e | head -n 6
echo "$ ps -ef | head -n 6"
ps -ef | head -n 6
echo "$ ps aux | head -n 6"
ps aux | head -n 6
echo ""

echo "=== 2. top (monitor processes in batch snapshot mode) ==="
echo "$ top -b -n 1 | head -n 14   (interactive keys: q=quit, P=CPU, M=memory, k=kill)"
top -b -n 1 | head -n 14
echo ""

echo "=== 3. kill (terminate a background process) ==="
echo "$ sleep 300 &"
sleep 300 &
pid1=$!
echo "[1] $pid1"
echo "$ ps -p $pid1"
ps -p "$pid1"
echo "$ kill $pid1"
kill "$pid1"
wait "$pid1" 2>/dev/null || true
echo "Process $pid1 terminated."
echo "$ ps -p $pid1   (verify gone)"
ps -p "$pid1" || echo "(no active process with PID $pid1)"
echo ""

echo "=== 4. jobs, bg, and fg (job control) ==="
echo "$ sleep 300 &"
sleep 300 &
pid2=$!
sleep 0.2
echo "$ jobs -l"
jobs -l
echo "$ kill -STOP $pid2   (simulates Ctrl+Z suspend)"
kill -STOP "$pid2"
sleep 0.2
echo "$ jobs -l"
jobs -l
echo "$ bg %1   (resume suspended job in background)"
bg %1
sleep 0.2
echo "$ jobs -l"
jobs -l
echo "[Note: interactively, 'fg %1' brings job 1 to foreground and Ctrl+C stops it]"
echo "$ kill $pid2   (clean up background job)"
kill "$pid2"
wait "$pid2" 2>/dev/null || true
echo ""

echo "=== 5. Shell Script Automation (file_management.sh) ==="
LAB_DIR="$HOME/linux_lab_s2_task2"
rm -rf "$LAB_DIR"
mkdir -p "$LAB_DIR/Source"
cp "$SCRIPT_DIR/file_management.sh" "$LAB_DIR/"
cd "$LAB_DIR" || exit 1
echo "$ touch Source/file1.txt Source/file2.txt Source/file3.txt Source/file4.csv"
touch Source/file1.txt Source/file2.txt Source/file3.txt Source/file4.csv
echo "$ ls Source/"
ls Source/
echo "$ chmod +x file_management.sh && ./file_management.sh"
chmod +x file_management.sh
./file_management.sh
echo "$ ls Backup/"
ls Backup/
echo ""

echo "=== Cleanup lab directory ==="
cd "$HOME" || exit 1
rm -rf "$LAB_DIR"
echo "Done. Removed $LAB_DIR."

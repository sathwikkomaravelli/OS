#!/usr/bin/env bash
set -u

echo "=== Linux System Info ==="
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "OS:   $(uname -srm)"
echo ""

LAB_DIR="$HOME/linux_lab_s2_task1"
rm -rf "$LAB_DIR"
mkdir -p "$LAB_DIR"
cd "$LAB_DIR" || exit 1

echo "=== 1. Inspect Initial File Permissions (ls -l) ==="
echo 'echo "Welcome to Operating Systems Lab" > file1.txt'
echo "Welcome to Operating Systems Lab" > file1.txt
echo "$ ls -l file1.txt"
ls -l file1.txt
echo ""

echo "=== 2. chmod - Symbolic Method (u, g, o, +, -, =) ==="
echo "$ chmod 644 file1.txt && ls -l file1.txt"
chmod 644 file1.txt && ls -l file1.txt
echo "$ chmod u+x file1.txt && ls -l file1.txt"
chmod u+x file1.txt && ls -l file1.txt
echo "$ chmod g+w file1.txt && ls -l file1.txt"
chmod g+w file1.txt && ls -l file1.txt
echo "$ chmod o-r file1.txt && ls -l file1.txt"
chmod o-r file1.txt && ls -l file1.txt
echo ""

echo "=== 3. chmod - Octal Method (r=4, w=2, x=1) ==="
echo "$ chmod 755 file1.txt && ls -l file1.txt"
chmod 755 file1.txt && ls -l file1.txt
echo "$ chmod 644 file1.txt && ls -l file1.txt"
chmod 644 file1.txt && ls -l file1.txt
echo "$ chmod 600 file1.txt && ls -l file1.txt"
chmod 600 file1.txt && ls -l file1.txt
echo ""

echo "=== 4. Effect on Read Permission (r) ==="
echo "$ chmod 200 file1.txt && cat file1.txt"
chmod 200 file1.txt
cat file1.txt 2>&1 || true
echo "$ chmod u+r file1.txt && cat file1.txt"
chmod u+r file1.txt
cat file1.txt
echo ""

echo "=== 5. Effect on Write Permission (w) ==="
echo '$ chmod 444 file1.txt && echo "New Line" >> file1.txt'
chmod 444 file1.txt
(echo "New Line" >> file1.txt) 2>&1 || true
echo '$ chmod u+w file1.txt && echo "New Line" >> file1.txt && cat file1.txt'
chmod u+w file1.txt
echo "New Line" >> file1.txt
cat file1.txt
echo ""

echo "=== 6. Effect on Execute Permission (x) ==="
printf '#!/bin/bash\necho "Welcome to OS Lab"\n' > hello.sh
echo "$ chmod 644 hello.sh && ./hello.sh"
chmod 644 hello.sh
./hello.sh 2>&1 || true
echo "$ chmod u+x hello.sh && ./hello.sh"
chmod u+x hello.sh
./hello.sh
echo ""

echo "=== 7. File Ownership (id, groups, chown) ==="
echo "$ whoami; id -gn; groups"
whoami
id -gn
groups
echo "$ id"
id
echo "$ ls -l file1.txt"
ls -l file1.txt
echo "$ chown root:root file1.txt   (non-root attempt)"
chown root:root file1.txt 2>&1 || true
if sudo -n true 2>/dev/null; then
    echo "$ sudo chown root:root file1.txt && ls -l file1.txt"
    sudo chown root:root file1.txt && ls -l file1.txt
    echo '$ sudo chown $USER:$(id -gn) file1.txt && ls -l file1.txt'
    sudo chown "$USER:$(id -gn)" file1.txt && ls -l file1.txt
else
    echo "[Note: non-interactive sudo requires a password; run 'sudo chown root:root file1.txt' interactively]"
fi
echo ""

echo "=== 8. umask - Default File & Directory Permissions ==="
original_umask=$(umask)
echo "$ umask"
echo "$original_umask"
echo "$ umask -S"
umask -S
echo "$ umask 022 && touch sample1.txt && mkdir Folder1 && ls -ld sample1.txt Folder1"
umask 022
touch sample1.txt
mkdir Folder1
ls -ld sample1.txt Folder1
echo "$ umask 077 && touch sample2.txt && mkdir Folder2 && ls -ld sample2.txt Folder2"
umask 077
touch sample2.txt
mkdir Folder2
ls -ld sample2.txt Folder2
echo '$ umask "$original_umask"   (restored original mask)'
umask "$original_umask"
echo ""

echo "=== Cleanup lab directory ==="
cd "$HOME" || exit 1
rm -rf "$LAB_DIR"
echo "Done. Removed $LAB_DIR."

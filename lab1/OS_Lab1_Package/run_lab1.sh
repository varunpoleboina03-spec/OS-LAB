#!/bin/bash
# Operating Systems Lab - Experiment 1
# Run this script from your ~/OS-LAB/Lab1 directory.
# It creates the sample files and saves command output in lab1_output.txt.

LOG="lab1_output.txt"
exec > >(tee "$LOG") 2>&1

echo "===== OPERATING SYSTEMS LAB - EXPERIMENT 1 ====="
echo "Date: $(date)"
echo

echo "1. Present working directory"
pwd
echo

echo "2. List files"
ls
echo

echo "3. Create and remove LinuxLab directory"
mkdir LinuxLab
rmdir LinuxLab
echo "LinuxLab directory created and removed."
echo

echo "4. Create file1.txt"
touch file1.txt
echo

echo "5. Copy file1.txt to file2.txt"
cp file1.txt file2.txt
echo

echo "6. Rename file2.txt to newfile.txt"
mv file2.txt newfile.txt
echo

echo "7. Write sample text to file1.txt"
echo "Hello OS Lab Linux" > file1.txt
echo

echo "8. Display file1.txt with cat"
cat file1.txt
echo

echo "9. Display file1.txt with more"
more file1.txt
echo

echo "10. First five lines"
head -n 5 file1.txt
echo

echo "11. Last five lines"
tail -n 5 file1.txt
echo

echo "12. Date and calendar"
date
if command -v cal >/dev/null 2>&1; then
    cal
else
    echo "The 'cal' command is not installed on this Ubuntu system."
fi
echo

echo "13. Logged-in users and current username"
who
whoami
echo

echo "14. Print a message"
echo "Hello Linux"
echo

echo "15. Word, line, and byte count"
wc file1.txt
echo

echo "16. Sort file contents"
sort file1.txt
echo

echo "17. Search for Linux"
grep "Linux" file1.txt
echo

echo "18. Find file1.txt from the current directory"
find . -name "file1.txt"
echo

echo "19. Write to output.txt"
echo "Hello Linux" > output.txt
echo

echo "20. Append to output.txt"
echo "Welcome to Ubuntu" >> output.txt
echo

echo "21. Verify output.txt"
cat output.txt
echo

echo "22. Sort directory listing"
ls | sort
echo

echo "===== EXPERIMENT 1 COMMAND RUN FINISHED ====="
echo "Output saved in: $LOG"
echo
echo "Run these separately in the interactive terminal for your lab record:"
echo "  man ls"
echo "  history"

# 🎭 ShakespeareScript.sh - Theatrical Backup Tool

[![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)](https://www.linux.org/)
[![Shell](https://img.shields.io/badge/Shell_Script-4EAA25?style=for-the-badge&logo=powershell&logoColor=white)](https://en.wikipedia.org/wiki/Shell_script)
[![Git](https://img.shields.io/badge/Git-181717?style=for-the-badge&logo=git&logoColor=white)](https://git-scm.com/)

### Description
This script is a creative **"Theatrical Shakespeare Backup Tool"**.  

It automatically sets up a complete project directory structure (`~/Shakespeare_project`), creates sample Shakespeare-themed files (a custom Hamlet rhyme written line-by-line plus the famous "To be, or not to be" soliloquy via heredoc), backs them up to a dedicated `backups` folder, logs the entire process with timestamps and location info, dynamically creates *another* executable shell script inside `temp/`, makes it executable, runs it, and finally displays everything.

It combines file management, backups, theatrical poetry output, logging, and meta-script creation in a fun, self-contained way — perfect for demonstrating real-world Linux workflow creativity with a Shakespearean flair!

The script issues **19+ commands**  includes the shebang line, and performs an in-script `chmod +x`.

---

### 📁 Project File Structure

```bash
your-project-folder/
├── ShakespeareScript.sh      # Main executable shell script
├── .gitignore                # Keeps the repo clean (ignores generated files)
├── README.md                 # This file (you are here!)
└── Shakespeare_project/      # ← GENERATED at runtime (ignored by .gitignore)
    ├── originals/
    ├── backups/
    └── temp/


🚀 How to Run

Bash
# 1. Make the script executable
chmod +x ShakespeareScript.sh

# 2. Run it
./ShakespeareScript.sh


Commands Used and Explanations

#!/bin/bash (Shebang): Specifies that the script should be interpreted by the Bash shell. Used at the very top of every shell script to ensure it runs correctly when executed.

echo: Prints text to the console (or redirects it to files). Used for user feedback messages, writing poem content line-by-line, appending to logs, and final status updates.

mkdir -p: Creates one or more directories (and any required parent directories) without error if they already exist. Used to safely set up the main project folder and subdirectories (originals, backups, temp).

cd: Changes the current working directory. Used to move into the newly created ~/Shakespeare_project so all subsequent commands operate inside the project.

touch: Creates empty files or updates their timestamps if they already exist. Used to initialize the two poem files before writing content.

cat > file << EOF ... EOF (heredoc): Creates or overwrites a file with multi-line content directly from the script. Used for the second poem and to dynamically generate the greet.sh script.

ls -la: Lists files and directories in long format, including hidden files and detailed permissions/sizes. Used to inspect the contents of the originals directory after creation.

cp -r: Copies files or directories recursively (preserving structure). Used to back up all poems from originals/ into the backups/ directory.
date: Displays the current date and time (or redirects it to a file). Used to timestamp the backup log file.

pwd: Prints the name of the current working directory. Used in the backup log to record exactly where the operation took place.

chmod +x: Changes file permissions to make a script executable. Used on the dynamically created temp/greet.sh so it can be run immediately.

./temp/greet.sh (script execution): Runs the newly created executable script. Demonstrates how one script can generate and invoke another.

cat backups/backup_log.txt: Concatenates and displays the contents of a text file. Used to show the backup log right in the console.

ls -R: Lists files and directories recursively (shows the entire tree). Used at the end to visually confirm the full project structure after all operations.

>> (append redirection): Appends output to the end of a file instead of overwriting it. Used when building the backup log with additional information.
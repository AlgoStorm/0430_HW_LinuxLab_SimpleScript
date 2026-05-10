#!/bin/bash

# Creative Shakespeare Backup and Demo Script
echo "=== Starting Theatrical Shakespeare Backup Script!!!! ==="

# 1. Create main project directory
mkdir -p ~/Shakespeare_project

# 2. Navigate into it
cd ~/Shakespeare_project

# 3. Create subdirectories
mkdir -p originals backups temp

# 4. Create empty poem files
touch originals/poem1.txt originals/poem2.txt

# 5,6,7,8: Write content to first poem using echo and append
echo "Hamlet is old," > originals/poem1.txt
echo "Hamlet is the Prince of Denmark," >> originals/poem1.txt
echo "THEATRE IS FUN!!!," >> originals/poem1.txt
echo "And Hamlet helps too!" >> originals/poem1.txt

# 9: Create second poem using heredoc with cat
cat > originals/poem2.txt << EOF
To be, or not to be: that is the question:
Whether 'tis nobler in the mind to suffer,
The slings and arrows of outrageous fortune,
Or to take arms against a sea of troubles,
And by opposing end them? 
EOF

# 10: List the original poems
ls -la originals/

# 11: Backup by copying files
cp -r originals/* backups/

# 12: Log backup with date
date > backups/backup_log.txt

# 13: Append more info to log
echo "Backup created at:" >> backups/backup_log.txt
pwd >> backups/backup_log.txt

# 14: Create a new executable shell script dynamically
cat > temp/greet.sh << 'EOL'
#!/bin/bash
echo "Shakespeare says salutations!"
echo "Current user: $(whoami)"
echo "System date: $(date)"
EOL

# 15: Make the new script executable
chmod +x temp/greet.sh

# 16: Execute the newly created script
./temp/greet.sh

# 17: Display the backup log
cat backups/backup_log.txt

# 18: Recursive list to show everything
ls -R

# 19: Final message
echo "=== Shakespeare Theatrical Backup Script completed successfully! ==="
echo "Check ~/Shakespeare_project for files and backups."
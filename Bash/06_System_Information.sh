
#!/bin/bash

echo "===== CaroWater System Information Practice ====="

# 1. Current date and time
echo "Current Date and Time:"
date

# 2. Hostname
echo "Hostname:"
hostname

# 3. Current user
echo "Current User:"
whoami

# 4. Operating system information
echo "Operating System:"
uname -a

# 5. Disk space
echo "Disk Usage:"
df -h

# 6. Directory size
echo "Current Directory Size:"
du -sh .

# 7. Memory information (if available)
echo "Memory Information:"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "free command is not available"
fi

# 8. Running processes
echo "Running Processes:"
ps aux | head -n 10

# 9. Environment variables
echo "Current PATH:"
echo "$PATH"

# 10. Shell information
echo "Current Shell:"
echo "$SHELL"

echo "===== System Information Completed ====="

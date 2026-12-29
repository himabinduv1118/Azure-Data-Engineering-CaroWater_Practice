
#!/bin/bash

echo "===== CaroWater File and Directory Practice ====="

# 1. Show current directory
echo "Current Directory:"
pwd

# 2. List files and directories
echo "List Files:"
ls -la

# 3. Create a directory
echo "Creating directory:"
mkdir -p Bash_Practice

# 4. Navigate into directory
cd Bash_Practice

# 5. Create a file
touch customers.txt

# 6. List files
echo "Files inside Bash_Practice:"
ls -la

# 7. Write content into file
echo "Ravi,Hyderabad" > customers.txt
echo "Priya,Vijayawada" >> customers.txt

# 8. Display file content
echo "Customer Details:"
cat customers.txt

# 9. Copy file
cp customers.txt customers_backup.txt

# 10. Rename file
mv customers_backup.txt customers_copy.txt

# 11. Display directory contents
echo "Final Directory Contents:"
ls -la

echo "===== Practice
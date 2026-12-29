
#!/bin/bash

echo "===== CaroWater File Operations Practice ====="

# Create practice directory
mkdir -p File_Operations_Practice

# Navigate to directory
cd File_Operations_Practice

# 1. Create a file
touch customers.txt
echo "Customer 101 - Ravi" > customers.txt

# 2. Read file
echo "Reading file:"
cat customers.txt

# 3. Append data
echo "Customer 102 - Priya" >> customers.txt

# 4. Display updated content
echo "Updated file content:"
cat customers.txt

# 5. Copy file
cp customers.txt customers_backup.txt

# 6. Rename file
mv customers_backup.txt customer_backup.txt

# 7. Create another file
touch orders.txt

# 8. Move file
mkdir -p Archive
mv orders.txt Archive/

# 9. Check file details
echo "File details:"
ls -lh

# 10. Check archive folder
echo "Archive contents:"
ls -lh Archive/

# 11. Delete a file
rm customer_backup.txt

# 12. Final directory listing
echo "Final directory structure:"
ls -R

echo "===== File Operations Completed ====="

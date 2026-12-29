
#!/bin/bash

echo "===== CaroWater Text Processing Practice ====="

# Create practice directory
mkdir -p Text_Practice
cd Text_Practice

# Create sample customer data
cat > customers.txt << EOF
101,Ravi,Hyderabad
102,Priya,Vijayawada
103,Kumar,Hyderabad
104,Anjali,Chennai
105,Suresh,Bangalore
106,Meena,Hyderabad
EOF

# 1. Display complete file
echo "Customer Records:"
cat customers.txt

# 2. Search for Hyderabad customers
echo "Hyderabad Customers:"
grep "Hyderabad" customers.txt

# 3. Sort customer records
echo "Sorted Records:"
sort customers.txt

# 4. Count records
echo "Total Lines:"
wc -l customers.txt

# 5. Display first 3 records
echo "First 3 Records:"
head -n 3 customers.txt

# 6. Display last 2 records
echo "Last 2 Records:"
tail -n 2 customers.txt

# 7. Extract customer IDs
echo "Customer IDs:"
cut -d',' -f1 customers.txt

# 8. Extract customer names
echo "Customer Names:"
cut -d',' -f2 customers.txt

# 9. Count Hyderabad customers
echo "Hyderabad Customer Count:"
grep -c "Hyderabad" customers.txt

# 10. Remove duplicate lines
echo "Unique Records:"
sort -u customers.txt

echo "===== Text Processing Completed ====="

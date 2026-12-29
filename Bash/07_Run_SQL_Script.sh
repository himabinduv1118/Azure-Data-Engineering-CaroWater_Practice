
#!/bin/bash

echo "================================"
echo "   Running SQL Script Practice"
echo "================================"

# Find the project directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Define SQL file path
SQL_FILE="$PROJECT_DIR/SQL/Basic_SQL.sql"

echo "Checking SQL file..."

# Check whether SQL file exists
if [ -f "$SQL_FILE" ]; then
    echo "SQL file found successfully!"

    # Display SQL file name
    echo "File: $SQL_FILE"

    # Display number of lines
    echo "Total lines:"
    wc -l "$SQL_FILE"

    # Display SQL content
    echo "SQL Script Content:"
    cat "$SQL_FILE"

else
    echo "SQL file not found!"
fi

echo "================================"
echo "   Practice Completed"
echo "================================"



#!/bin/bash

echo "================================"
echo "   Running SQL Script Practice"
echo "================================"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

SQL_FILE="$PROJECT_DIR/SQL/01_Catalog_Schema_Setup.sql"

echo "Checking SQL file..."

if [ -f "$SQL_FILE" ]; then
    echo "SQL file found successfully!"

    echo "File: $SQL_FILE"

    echo "Total lines:"
    wc -l "$SQL_FILE"

    echo "SQL Script Content:"
    cat "$SQL_FILE"

else
    echo "SQL file not found!"
fi

echo "================================"
echo "   Practice Completed"
echo "================================"



#!/bin/bash

echo "================================"
echo "   SQL Script Practice"
echo "================================"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

SQL_DIR="$PROJECT_DIR/SQL"

for SQL_FILE in "$SQL_DIR"/*.sql
do
    if [ -f "$SQL_FILE" ]; then
        echo ""
        echo "SQL file found: $(basename "$SQL_FILE")"

        echo "Total lines:"
        wc -l "$SQL_FILE"

        echo "SQL Content:"
        cat "$SQL_FILE"

        echo "--------------------------------"
    fi
done

echo "================================"
echo "   Practice Completed"
echo "================================"

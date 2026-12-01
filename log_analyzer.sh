#!/bin/bash
# Module 3: Log Analyzer
echo "======================================"
echo "          LOG ANALYZER"
echo "======================================"
if [ "$#" -eq 0 ]; then
    echo "Usage: ./log_analyzer.sh file_or_directory"
    exit 1
fi

for TARGET in "$@"; do

    if [ -d "$TARGET" ]; then
        FILES=("$TARGET"/*.log)
    elif [ -f "$TARGET" ]; then
        FILES=("$TARGET")
    else
        echo "Error: File or directory not found: $TARGET"
        continue
    fi

    for FILE in "${FILES[@]}"; do

        if [ ! -f "$FILE" ]; then
            continue
        fi

        echo ""
        echo "Analyzing: $FILE"

        ERROR_COUNT=$(grep -ic "ERROR" "$FILE" || true)
        WARNING_COUNT=$(grep -ic "WARNING" "$FILE" || true)
        INFO_COUNT=$(grep -ic "INFO" "$FILE" || true)

        echo "Total Errors: $ERROR_COUNT"
        echo "Total Warnings: $WARNING_COUNT"
        echo "Total Info Messages: $INFO_COUNT"

        echo ""
        echo "Error Details:"

        grep -i "ERROR" "$FILE" || echo "No errors found."

    done
done

echo ""
echo "======================================"
echo "       LOG ANALYSIS COMPLETED"
echo "======================================"

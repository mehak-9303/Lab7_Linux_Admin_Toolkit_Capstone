#!/bin/bash
# Linux Administration and Automation Toolkit
# Main Dashboard
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "Starting Linux Administration Toolkit..."

while true
do
    echo ""
    echo "============================================"
    echo " LINUX SYSTEM ADMINISTRATION TOOLKIT"
    echo "============================================"
    echo "1. System Monitoring Report"
    echo "2. Run Backup"
    echo "3. Analyze Logs"
    echo "4. Full Status Report"
    echo "5. Restore Backup"
    echo "6. Exit"
    echo "============================================"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            "$BASE_DIR/monitor.sh"
            ;;

        2)
            read -p "Enter source directory: " source
            read -p "Enter destination directory: " destination
            "$BASE_DIR/backup.sh" "$source" "$destination"
            ;;

        3)
            read -p "Enter log file or directory: " logfile
            "$BASE_DIR/log_analyzer.sh" "$logfile"
            ;;

        4)
            echo "===== SYSTEM STATUS ====="
            "$BASE_DIR/monitor.sh"
            echo "===== LOG STATUS ====="
            "$BASE_DIR/log_analyzer.sh" "$BASE_DIR/sample_logs"
            ;;

        5)
            read -p "Enter backup archive path: " archive
            read -p "Enter restore destination: " destination
            "$BASE_DIR/backup.sh" restore "$archive" "$destination"
            ;;

        6)
            echo "Exiting Linux Administration Toolkit..."
            break
            ;;

        *)
            echo "Invalid choice! Please select 1 to 6."
            ;;
    esac

done

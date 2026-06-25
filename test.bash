#!/bin/bash

PROJECT="$HOME/IT_Onboarding_Project"

echo "========================================"
echo " IT ONBOARDING PROJECT VERIFICATION"
echo "========================================"

TOTAL=0

# ----------------------------------------------------
# Project Folder Check (0.5)
# ----------------------------------------------------
echo
echo "[1] Project Folder Check (0.5 Marks)"

if [ -d "$PROJECT" ]; then
    echo "PASS - IT_Onboarding_Project exists"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
else
    echo "FAIL - IT_Onboarding_Project not found"
    echo
    echo "FINAL SCORE: $TOTAL / 5"
    exit 1
fi

# ----------------------------------------------------
# Subfolder Check (1 Mark)
# ----------------------------------------------------
echo
echo "[2] Subfolder Check (1 Mark)"

DIRS=("Employees" "Policies" "Reports" "Archive")
DIR_COUNT=0

for DIR in "${DIRS[@]}"
do
    if [ -d "$PROJECT/$DIR" ]; then
        echo "PASS - $DIR"
        ((DIR_COUNT++))
    else
        echo "FAIL - $DIR missing"
    fi
done

if [ $DIR_COUNT -eq 4 ]; then
    TOTAL=$(echo "$TOTAL + 1" | bc)
fi

# ----------------------------------------------------
# Required Files Check (1 Mark)
# ----------------------------------------------------
echo
echo "[3] Required Files Check (1 Mark)"

FILES=(
"$PROJECT/Employees/employee_list.txt"
"$PROJECT/Employees/new_hires.txt"
"$PROJECT/Policies/security_policy.txt"
"$PROJECT/Policies/password_policy.txt"
"$PROJECT/Reports/weekly_report.txt"
)

FILE_COUNT=0

for FILE in "${FILES[@]}"
do
    if [ -f "$FILE" ]; then
        echo "PASS - $(basename "$FILE")"
        ((FILE_COUNT++))
    else
        echo "FAIL - $(basename "$FILE") missing"
    fi
done

if [ $FILE_COUNT -eq 5 ]; then
    TOTAL=$(echo "$TOTAL + 1" | bc)
fi

# ----------------------------------------------------
# Content Check (0.5 Mark)
# ----------------------------------------------------
echo
echo "[4] File Content Check (0.5 Mark)"

CONTENT_PASS=1

for FILE in "${FILES[@]}"
do
    if [ -f "$FILE" ]; then
        LINES=$(wc -l < "$FILE")
        echo "$(basename "$FILE") : $LINES lines"

        if [ "$LINES" -lt 5 ]; then
            CONTENT_PASS=0
        fi
    fi
done

if [ $CONTENT_PASS -eq 1 ]; then
    echo "PASS - All files contain at least 5 lines"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
else
    echo "FAIL - One or more files contain fewer than 5 lines"
fi

# ----------------------------------------------------
# Backup Files Check (0.5 Mark)
# ----------------------------------------------------
echo
echo "[5] Backup Files Check (0.5 Mark)"

BACKUP1="$PROJECT/Archive/employee_list_backup.txt"
BACKUP2="$PROJECT/Archive/weekly_report_backup.txt"

if [ -f "$BACKUP1" ] && [ -f "$BACKUP2" ]; then
    echo "PASS - Backup files found"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
else
    echo "FAIL - Missing backup files"
fi

# ----------------------------------------------------
# Deleted Temp File Check (0.5 Mark)
# ----------------------------------------------------
echo
echo "[6] Temporary File Deletion Check (0.5 Mark)"

TEMPFILE="$PROJECT/Reports/temp_notes.txt"

if [ -f "$TEMPFILE" ]; then
    echo "FAIL - temp_notes.txt still exists"
else
    echo "PASS - temp_notes.txt successfully removed"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
fi

# ----------------------------------------------------
# Password Search Check (0.5 Mark)
# ----------------------------------------------------
echo
echo "[7] Password Search Check (0.5 Mark)"

PASS_COUNT=$(grep -Riw "password" "$PROJECT" 2>/dev/null | wc -l)

echo "Occurrences Found: $PASS_COUNT"

if [ "$PASS_COUNT" -gt 0 ]; then
    echo "PASS"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
else
    echo "FAIL"
fi

# ----------------------------------------------------
# Employee Names Check (0.5 Mark)
# ----------------------------------------------------
echo
echo "[8] Employee Information Check (0.5 Mark)"

EMP_COUNT=$(grep -RiE "John Smith|Sarah Lee|Ahmed Khan|Maria Garcia" "$PROJECT" 2>/dev/null | wc -l)

echo "Employee Records Found: $EMP_COUNT"

if [ "$EMP_COUNT" -ge 4 ]; then
    echo "PASS"
    TOTAL=$(echo "$TOTAL + 0.5" | bc)
else
    echo "FAIL"
fi

# ----------------------------------------------------
# Project Summary
# ----------------------------------------------------
echo
echo "========================================"
echo "PROJECT SUMMARY"
echo "========================================"

echo "Directory Structure:"
find "$PROJECT" -type d

echo
echo "Files:"
find "$PROJECT" -type f

echo
echo "Total Files: $(find "$PROJECT" -type f | wc -l)"
echo "Total Directories: $(find "$PROJECT" -type d | wc -l)"

echo
echo "========================================"
echo "FINAL SCORE: $TOTAL / 5"
echo "========================================"
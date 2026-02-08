#!/bin/bash
# Step 4: Monitor vault security

echo "=== VAULT SECURITY CHECK ==="

# Check if vault exists
if [ ! -d "$HOME/secure_vault" ]; then
    echo "Error: Vault not found! Run step 1 first."
    exit 1
fi

# Create report file
report="$HOME/secure_vault/vault_report.txt"
echo "SECURITY REPORT" > "$report"
echo "Date: $(date)" >> "$report"
echo "========================" >> "$report"
echo "" >> "$report"

# Go to vault folder
cd "$HOME/secure_vault" || exit

echo "Checking files in vault..."
echo ""

# Check each file
for file in *; do
    echo "File: $file"
    echo "Size: $(wc -c < "$file") bytes"
    echo "Permissions: $(ls -l "$file" | cut -d' ' -f1)"
    echo "Last changed: $(stat -c %y "$file")"
    echo "---"
    
    # Save to report
    echo "File: $file" >> "$report"
    echo "Size: $(wc -c < "$file") bytes" >> "$report"
    echo "Permissions: $(ls -l "$file" | cut -d' ' -f1)" >> "$report"
    echo "Last changed: $(stat -c %y "$file")" >> "$report"
    echo "" >> "$report"
done

# Check for risky permissions (more open than 644)
echo ""
echo "Checking for security risks..."
risky_files=$(find . -type f -perm /g+w,o+w 2>/dev/null)

if [ -n "$risky_files" ]; then
    echo "⚠️  SECURITY RISK DETECTED!"
    echo "These files have risky permissions:"
    echo "$risky_files"
    echo ""
    echo "⚠️ SECURITY RISK DETECTED" >> "$report"
    echo "Risky files: $risky_files" >> "$report"
else
    echo "✅ No security risks found!"
    echo "✅ No security risks found!" >> "$report"
fi

echo ""
echo "✅ Report saved to: vault_report.txt"

#!/bin/bash
# This script runs vault_permissions.sh and saves results to vault_report.txt

echo "=== Running Vault Permissions and Generating Report ==="

# Step 1: Create vault if it doesn't exist
if [ ! -d "$HOME/secure_vault" ]; then
    echo "Creating vault first..."
    ./vault_setup.sh > /dev/null 2>&1
fi

# Step 2: Run vault_permissions.sh and capture output
echo "Running permissions script..."
echo "VAULT PERMISSIONS REPORT" > vault_report.txt
echo "Generated: $(date)" >> vault_report.txt
echo "==============================" >> vault_report.txt
echo "" >> vault_report.txt

# Run the script and save ALL output to report
{
    echo "=== Script Output ==="
    ./vault_permissions.sh
    echo ""
    echo "=== Final File Status ==="
    ls -l ~/secure_vault/
} >> vault_report.txt 2>&1

# Step 3: Show confirmation
echo "✅ Report generated: vault_report.txt"
echo ""
echo "=== Preview of Report ==="
head -20 vault_report.txt

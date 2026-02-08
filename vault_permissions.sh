#!/usr/bin/env bash
# vault_permissions.sh - Step 2: Manage Vault Permissions

VAULT_DIR="$HOME/secure_vault"

# Function to check if vault exists
check_vault() {
    if [ ! -d "$VAULT_DIR" ]; then
            echo "❌ Error: secure_vault directory not found!"
                    echo "Run vault_setup.sh first."
                            exit 1
     fi
     }

                                # Function to update file permissions
                                update_permission() {
                                    local file="$1"
                                        local default_perm="$2"
                                            
                                                echo ""
                                                    echo "File: $file"
                                                       echo "Current permissions:"
                                                            ls -l "$VAULT_DIR/$file"
                                                                
                                                                    read -p "Update permissions? (y/n, or press Enter for default): " choice
                                                                        
                                                                            if [[ "$choice" =~ ^[Yy]$ ]]; then
                                                                                    read -p "Enter new permissions (e.g., 600, 644): " new_perm
                                                                                            chmod "$new_perm" "$VAULT_DIR/$file"
                                                                                                    echo "✅ Updated $file to permissions: $new_perm"
                                                                                                        elif [[ -z "$choice" ]]; then
                                                                                                                chmod "$default_perm" "$VAULT_DIR/$file"
                                                                                                                        echo "✅ Applied default permissions $default_perm to $file"
                                                                                                                            else
                                                                                                                                    echo "⚠️  Keeping current permissions for $file"
                                                                             fi
                                                                             }

                                                                                                                                        echo "=== Vault Permissions Manager ==="
                                                                                                                                        check_vault

                                                                                                                                        # Process each file with its default permissions
                                                                                                                                        update_permission "keys.txt" "600"
                                                                                                                                        update_permission "secrets.txt" "640"
                                                                                                                                        update_permission "logs.txt" "644"

                                                                                                                                        echo ""
                                                                                                                                        echo "=== Final Permission Summary ==="
                                                                                                                                        ls -l "$VAULT_DIR"

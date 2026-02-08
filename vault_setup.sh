#!/usr/bin/env bash
## vault_setup.sh - Step 1: Create Secure Vault System

echo "=== Secure Vault Setup ==="

VAULT_DIR="$HOME/secure_vault"
mkdir -p "$VAULT_DIR"

echo "Creating vault directory at: $VAULT_DIR"

FILES=("keys.txt" "secrets.txt" "logs.txt")

for file in "${FILES[@]}"
do
    touch "$VAULT_DIR/$file"
        echo "Created $file"
done

        
        echo "=== ENCRYPTION KEYS ===" > "$VAULT_DIR/keys.txt"
        echo "DO NOT STORE PLAINTEXT KEYS HERE" >> "$VAULT_DIR/keys.txt"
        echo "Last initialized: $(date)" >> "$VAULT_DIR/keys.txt"

        echo "=== CONFIDENTIAL SECRETS ===" > "$VAULT_DIR/secrets.txt"
        echo "Store encrypted secrets only" >> "$VAULT_DIR/secrets.txt"
        echo "Vault created: $(date)" >> "$VAULT_DIR/secrets.txt"

        echo "=== SYSTEM LOGS ===" > "$VAULT_DIR/logs.txt"
        echo "Vault initialization log" >> "$VAULT_DIR/logs.txt"
        echo "Created: $(date)" >> "$VAULT_DIR/logs.txt"

        echo ""
        echo "✅ Vault setup completed successfully!"
        echo ""
        echo "Listing vault contents:"
        ls -l "$VAULT_DIR"

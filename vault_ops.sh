
# 2. Paste ALL the code below (from #!/bin/bash to the end)
#!/bin/bash
# Step 3: Vault operations menu

if [ ! -d "$HOME/secure_vault" ]; then
    echo "Error: Vault not found! Run step 1 first."
    exit 1
fi

secrets="$HOME/secure_vault/secrets.txt"
logs="$HOME/secure_vault/logs.txt"

while true; do
    echo ""
    echo "=== VAULT MENU ==="
    echo "1. Add Secret"
    echo "2. View Secrets"
    echo "3. Add Log"
    echo "4. View Logs"
    echo "5. Try to Access Keys (DENIED)"
    echo "6. Exit"
    echo ""
    read -p "Choose (1-6): " choice
    
    case $choice in
        1)
            read -p "Enter secret: " secret
            echo "$secret" >> "$secrets"
            echo "✅ Secret added!"
            ;;
        2)
            echo ""
            echo "=== SECRETS ==="
            cat "$secrets"
            ;;
        3)
            read -p "Enter log message: " logmsg
            date_now=$(date)
            echo "$date_now: $logmsg" >> "$logs"
            echo "✅ Log added!"
            ;;
        4)
            echo ""
            echo "=== LOGS ==="
            cat "$logs"
            ;;
        5)
            echo ""
            echo "🚫 ACCESS DENIED!"
            echo "You cannot access the keys file!"
            ;;
        6)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Please choose 1-6"
            ;;
    esac
done

EOF  # This MUST be on its own line with no spaces before it
# 1. Run this command
cat > vault_ops.sh << 'EOF'

# 2. Paste ALL the code below (from #!/bin/bash to the end)
#!/bin/bash
# Step 3: Vault operations menu

if [ ! -d "$HOME/secure_vault" ]; then
    echo "Error: Vault not found! Run step 1 first."
    exit 1
fi

secrets="$HOME/secure_vault/secrets.txt"
logs="$HOME/secure_vault/logs.txt"

while true; do
    echo ""
    echo "=== VAULT MENU ==="
    echo "1. Add Secret"
    echo "2. View Secrets"
    echo "3. Add Log"
    echo "4. View Logs"
    echo "5. Try to Access Keys (DENIED)"
    echo "6. Exit"
    echo ""
    read -p "Choose (1-6): " choice
    
    case $choice in
        1)
            read -p "Enter secret: " secret
            echo "$secret" >> "$secrets"
            echo "✅ Secret added!"
            ;;
        2)
            echo ""
            echo "=== SECRETS ==="
            cat "$secrets"
            ;;
        3)
            read -p "Enter log message: " logmsg
            date_now=$(date)
            echo "$date_now: $logmsg" >> "$logs"
            echo "✅ Log added!"
            ;;
        4)
            echo ""
            echo "=== LOGS ==="
            cat "$logs"
            ;;
        5)
            echo ""
            echo "🚫 ACCESS DENIED!"
            echo "You cannot access the keys file!"
            ;;
        6)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Please choose 1-6"
            ;;
    esac
done


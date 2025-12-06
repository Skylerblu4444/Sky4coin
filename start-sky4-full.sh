#!/bin/bash

# Sky 4 Full Automation Script

FRONTEND_SRC="frontend/src"
BACKUP_SRC="frontend_backup/src"

echo "🚀 Setting up frontend folder structure..."

# Create utils folder
mkdir -p $FRONTEND_SRC/utils

# Move files from backup if they exist
for file in blockchain.js TokenBalance.js StakingDashboard.js; do
    if [ -f "$BACKUP_SRC/$file" ]; then
        mv "$BACKUP_SRC/$file" "$FRONTEND_SRC/${file}"
        echo "✅ Moved $file"
    else
        echo "⚠️ $file not found in backup"
    fi
done

# Start Hardhat node in the background
echo "🚀 Starting local Hardhat blockchain..."
npx hardhat node > hardhat.log 2>&1 &
NODE_PID=$!
sleep 5  # wait for node to start
echo "✅ Hardhat node running (PID: $NODE_PID)"

# Deploy contracts
echo "🚀 Deploying Sky 4 contracts..."
DEPLOY_OUTPUT=$(npx hardhat run scripts/deploy.js --network localhost)
echo "$DEPLOY_OUTPUT"

# Extract contract addresses
INN_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "INNToken deployed at" | awk '{print $5}')
STAKING_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "Staking contract deployed at" | awk '{print $6}')

echo "✅ INNToken: $INN_ADDRESS"
echo "✅ Staking: $STAKING_ADDRESS"

# Update frontend config.js
cat > "$FRONTEND_SRC/config.js" << EOF
export const INNTokenAddress = "$INN_ADDRESS";
export const StakingAddress = "$STAKING_ADDRESS";
EOF

echo "✅ frontend/src/config.js updated with deployed addresses"

# Go to frontend folder
cd frontend

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    npm install ethers @mui/material @emotion/react @emotion/styled react-router-dom
fi

# Start React frontend
echo "🚀 Launching React frontend..."
npm start

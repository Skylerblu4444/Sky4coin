#!/bin/bash

# Sky 4 Frontend Setup Automation

FRONTEND_SRC="frontend/src"
BACKUP_SRC="frontend_backup/src"

echo "🚀 Setting up frontend..."

# Create utils folder
mkdir -p $FRONTEND_SRC/utils

# Move files from backup if they exist
if [ -f "$BACKUP_SRC/blockchain.js" ]; then
    mv "$BACKUP_SRC/blockchain.js" "$FRONTEND_SRC/utils/blockchain.js"
    echo "✅ Moved blockchain.js"
else
    echo "⚠️ blockchain.js not found in backup"
fi

if [ -f "$BACKUP_SRC/TokenBalance.js" ]; then
    mv "$BACKUP_SRC/TokenBalance.js" "$FRONTEND_SRC/"
    echo "✅ Moved TokenBalance.js"
else
    echo "⚠️ TokenBalance.js not found in backup"
fi

if [ -f "$BACKUP_SRC/StakingDashboard.js" ]; then
    mv "$BACKUP_SRC/StakingDashboard.js" "$FRONTEND_SRC/"
    echo "✅ Moved StakingDashboard.js"
else
    echo "⚠️ StakingDashboard.js not found in backup"
fi

# Create config.js with placeholder addresses
cat > "$FRONTEND_SRC/config.js" << EOF
export const INNTokenAddress = "<INNToken_address_here>";
export const StakingAddress = "<Staking_address_here>";
EOF

echo "✅ Created config.js"

# Go to frontend folder
cd frontend

# Install dependencies if node_modules not present
if [ ! -d "node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    npm install ethers @mui/material @emotion/react @emotion/styled react-router-dom
fi

# Start React frontend
echo "🚀 Starting React frontend..."
npm start

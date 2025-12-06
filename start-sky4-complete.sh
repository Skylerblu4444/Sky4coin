#!/bin/bash

# Sky 4 Full Stack Mega Automation
# One command: deploy blockchain, setup frontend & mobile, launch apps

FRONTEND_SRC="frontend/src"
BACKUP_SRC="frontend_backup/src"
MOBILE_DIR="mobile"
MOBILE_SRC="$MOBILE_DIR/src"

# --- Step 1: Setup frontend ---
echo "🚀 Setting up frontend..."
mkdir -p $FRONTEND_SRC/utils

for file in blockchain.js TokenBalance.js StakingDashboard.js; do
    if [ -f "$BACKUP_SRC/$file" ]; then
        mv "$BACKUP_SRC/$file" "$FRONTEND_SRC/$file"
        echo "✅ Moved $file to frontend/src/"
    else
        echo "⚠️ $file not found in backup"
    fi
done

# Install frontend dependencies
cd frontend
if [ ! -d "node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    npm install ethers @mui/material @emotion/react @emotion/styled react-router-dom
fi
cd ..

# --- Step 2: Setup Expo mobile app ---
if [ ! -d "$MOBILE_DIR" ]; then
    echo "📱 Creating Expo mobile app..."
    npx create-expo-app mobile --template blank
fi

mkdir -p $MOBILE_SRC

# Copy frontend ABIs to mobile
for abi in INNTokenABI.json StakingABI.json; do
    if [ -f "$FRONTEND_SRC/$abi" ]; then
        cp "$FRONTEND_SRC/$abi" "$MOBILE_SRC/$abi"
        echo "✅ Copied $abi to mobile/src/"
    fi
done

# Create mobile blockchain utils and config placeholders
cat > "$MOBILE_SRC/config.js" << EOF
export const INNTokenAddress = "<INNToken_address_here>";
export const StakingAddress = "<Staking_address_here>";
EOF

cat > "$MOBILE_SRC/blockchain.js" << 'EOF'
import { ethers } from 'ethers';

let provider;
if (typeof window !== 'undefined' && window.ethereum) {
  provider = new ethers.BrowserProvider(window.ethereum);
} else {
  provider = new ethers.JsonRpcProvider('http://127.0.0.1:8545');
}

export async function connectWallet() {
  if (!window.ethereum) return null;
  const accounts = await window.ethereum.request({ method: 'eth_requestAccounts' });
  return accounts[0];
}

export function innToken(address, abi) {
  return new ethers.Contract(address, abi, provider.getSigner());
}

export function stakingContract(address, abi) {
  return new ethers.Contract(address, abi, provider.getSigner());
}
EOF

# --- Step 3: Start Hardhat node ---
echo "🚀 Starting Hardhat blockchain..."
npx hardhat node > hardhat.log 2>&1 &
NODE_PID=$!
sleep 5
echo "✅ Hardhat node running (PID: $NODE_PID)"

# --- Step 4: Deploy contracts ---
echo "🚀 Deploying Sky 4 contracts..."
DEPLOY_OUTPUT=$(npx hardhat run scripts/deploy.js --network localhost)
echo "$DEPLOY_OUTPUT"

INN_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "INNToken deployed at" | awk '{print $5}')
STAKING_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "Staking contract deployed at" | awk '{print $6}')

echo "✅ INNToken: $INN_ADDRESS"
echo "✅ Staking: $STAKING_ADDRESS"

# --- Step 5: Update frontend & mobile config ---
cat > "$FRONTEND_SRC/config.js" << EOF
export const INNTokenAddress = "$INN_ADDRESS";
export const StakingAddress = "$STAKING_ADDRESS";
EOF

cat > "$MOBILE_SRC/config.js" << EOF
export const INNTokenAddress = "$INN_ADDRESS";
export const StakingAddress = "$STAKING_ADDRESS";
EOF

echo "✅ Config files updated with deployed addresses"

# --- Step 6: Start web frontend ---
cd frontend
echo "🚀 Starting React web frontend..."
npm start &

# --- Step 7: Start Expo mobile app ---
cd ../mobile
if [ ! -d "node_modules" ]; then
    echo "📦 Installing mobile dependencies..."
    npm install
fi

echo "🚀 Starting Expo mobile app (tunnel)..."
expo start --tunnel

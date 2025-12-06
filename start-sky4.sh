#!/bin/bash

# Sky 4 Automation Script
# Run this in Termux

echo "🚀 Starting Sky 4 local blockchain..."

# Start Hardhat node in the background
npx hardhat node > hardhat.log 2>&1 &
NODE_PID=$!
sleep 5  # wait for node to start

echo "✅ Hardhat node started (PID: $NODE_PID)"

# Deploy contracts
echo "🚀 Deploying contracts..."
DEPLOY_OUTPUT=$(npx hardhat run scripts/deploy.js --network localhost)
echo "$DEPLOY_OUTPUT"

# Extract addresses from deploy output (assumes standard deploy script console.logs)
INN_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "INNToken deployed at" | awk '{print $5}')
STAKING_ADDRESS=$(echo "$DEPLOY_OUTPUT" | grep "Staking contract deployed at" | awk '{print $6}')

echo "✅ INNToken: $INN_ADDRESS"
echo "✅ Staking: $STAKING_ADDRESS"

# Create config file for frontend
cat > frontend/src/config.js << EOF
export const INNTokenAddress = "$INN_ADDRESS";
export const StakingAddress = "$STAKING_ADDRESS";
EOF

echo "✅ Frontend config.js created"

# Start React frontend
echo "🚀 Starting React frontend..."
cd frontend
npm start

#!/bin/bash
echo "🚀 Deploying TokenStandardLibrary Contract"
echo "=========================================="

# Navigate to project directory
cd "$(dirname "$0")"

# Compile the contract
echo "📝 Compiling Move contract..."
aptos move compile --named-addresses TokenStandardLibrary=default

if [ $? -eq 0 ]; then
    echo "✅ Compilation successful!"
    
    # Deploy the contract
    echo "🚀 Deploying contract to devnet..."
    aptos move publish --named-addresses TokenStandardLibrary=default --profile default
    
    if [ $? -eq 0 ]; then
        echo "✅ Contract deployed successfully!"
        echo "📡 You can now use your wallet address as the contract address"
        echo "🎯 Next: Refresh your browser and initialize the token"
    else
        echo "❌ Deployment failed!"
    fi
else
    echo "❌ Compilation failed!"
fi

read -p "Press Enter to continue..."

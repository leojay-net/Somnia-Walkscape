#!/bin/bash

# Deploy WalkScape contracts to Somnia Testnet
# Usage: ./deploy_somnia.sh

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Deploying WalkScape contracts to Somnia Testnet${NC}"
echo "================================================"

# Check if .env file exists
if [ ! -f .env ]; then
    echo -e "${RED}❌ .env file not found. Please create one with your PRIVATE_KEY${NC}"
    exit 1
fi

# Load environment variables
source .env

# Check if private key is set
if [ -z "$PRIVATE_KEY" ]; then
    echo -e "${RED}❌ PRIVATE_KEY not found in .env file${NC}"
    exit 1
fi

# Check if RPC URL is set
if [ -z "$SOMNIA_TESTNET_RPC_URL" ]; then
    echo -e "${RED}❌ SOMNIA_TESTNET_RPC_URL not found in .env file${NC}"
    exit 1
fi

echo -e "${YELLOW}📋 Deployment Configuration:${NC}"
echo "Network: Somnia Testnet"
echo "Chain ID: 50312"
echo "RPC URL: $SOMNIA_TESTNET_RPC_URL"
echo "Deployer: (will be displayed during deployment)"
echo ""

# Build the contracts
echo -e "${YELLOW}🔨 Building contracts...${NC}"
forge build

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Build failed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Build successful${NC}"
echo ""

# Deploy the contract
echo -e "${YELLOW}🚀 Deploying WalkScapeCore to Somnia Testnet...${NC}"
echo ""

forge script script/Deploy.s.sol:DeployWalkScapeCore \
    --rpc-url $SOMNIA_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    -vvvv
    # --verify \
    # --etherscan-api-key notneeded \
    # --verifier-url https://shannon-explorer.somnia.network/ \
    

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}🎉 Deployment successful!${NC}"
    echo ""
    echo -e "${YELLOW}📊 Next Steps:${NC}"
    echo "1. Check the deployment on Somnia Explorer: https://shannon-explorer.somnia.network/"
    echo "2. Copy the contract address from the output above"
    echo "3. Update your frontend configuration with the new contract address"
    echo "4. Test the contract functions using the explorer or your frontend"
    echo ""
    echo -e "${YELLOW}💡 Useful Links:${NC}"
    echo "• Somnia Testnet Explorer: https://shannon-explorer.somnia.network/"
    echo "• Somnia Testnet Faucet: https://testnet.somnia.network/"
    echo "• Alternative Faucet: https://thirdweb.com/somnia-shannon-testnet"
    echo ""
else
    echo -e "${RED}❌ Deployment failed${NC}"
    echo "Please check the error messages above and try again"
    exit 1
fi

# WalkScape Deployment Information

## Somnia Testnet Deployment

### Network Details
- **Network Name**: Somnia Testnet (Shannon)
- **Chain ID**: 50312
- **RPC URL**: https://dream-rpc.somnia.network/
- **Block Explorer**: https://shannon-explorer.somnia.network/
- **Symbol**: STT
- **Faucet**: https://testnet.somnia.network/

### Contract Addresses
<!-- This will be updated after deployment -->
- **WalkScapeCore**: TBD

### Deployment Commands

#### Using the deployment script (Recommended):
```bash
./deploy_somnia.sh
```

#### Manual deployment using forge:
```bash
forge script script/Deploy.s.sol:DeployWalkScapeCore \
    --rpc-url $SOMNIA_TESTNET_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    -vvvv
```

#### Direct contract deployment:
```bash
forge create --rpc-url https://dream-rpc.somnia.network \
    --private-key $PRIVATE_KEY \
    src/WalkScapeCore.sol:WalkScapeCore \
    --constructor-args <ADMIN_ADDRESS>
```

### Pre-deployment Checklist
- [ ] Ensure you have STT tokens in your wallet (get from faucet)
- [ ] Verify PRIVATE_KEY is set in .env file
- [ ] Verify SOMNIA_TESTNET_RPC_URL is set in .env file
- [ ] Run `forge build` to compile contracts
- [ ] Test locally if needed

### Post-deployment Tasks
- [ ] Verify contract on block explorer
- [ ] Update frontend configuration with contract address
- [ ] Test contract functions
- [ ] Document contract address in this file
- [ ] Update README with deployment info

### Verification Commands (if needed manually)
```bash
forge verify-contract <CONTRACT_ADDRESS> \
    src/WalkScapeCore.sol:WalkScapeCore \
    --etherscan-api-key notneeded \
    --verifier-url https://shannon-explorer.somnia.network/ \
    --constructor-args $(cast abi-encode "constructor(address)" <ADMIN_ADDRESS>)
```

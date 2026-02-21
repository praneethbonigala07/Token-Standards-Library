# Manual Deployment Instructions

Since the Aptos CLI is requesting configuration confirmation, here are the manual steps to deploy the contract:

## Option 1: Fresh CLI Setup (Recommended)

1. **Delete existing configuration** (if you want a clean start):
   ```powershell
   Remove-Item -Path "$env:USERPROFILE\.aptos" -Recurse -Force
   ```

2. **Initialize Aptos CLI with your account**:
   ```powershell
   aptos init --network devnet
   ```
   - When prompted, use your private key or create a new account
   - Make sure to note the account address

3. **Fund your account**:
   ```powershell
   aptos account fund-with-faucet --account YOUR_ACCOUNT_ADDRESS
   ```

4. **Deploy the contract**:
   ```powershell
   cd "c:\Users\Sajida\Desktop\New Project"
   aptos move publish --named-addresses TokenStandardLibrary=YOUR_ACCOUNT_ADDRESS
   ```

## Option 2: Use Existing Configuration

1. **Answer the CLI prompt**:
   ```powershell
   cd "c:\Users\Sajida\Desktop\New Project"
   aptos move publish --named-addresses TokenStandardLibrary=0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
   ```
   - When prompted "do you want to overwrite the existing config?", type **no**

2. **If the account needs funding**:
   ```powershell
   aptos account fund-with-faucet --account 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
   ```

## Option 3: Web-based Deployment (Alternative)

You can also deploy using the Aptos Explorer:
1. Go to https://explorer.aptoslabs.com/
2. Connect your wallet
3. Use the "Publish Module" feature with the compiled bytecode

## After Deployment

1. **Update the frontend contract address** in `frontend/src/App.tsx` if you used a different address
2. **Run the frontend**:
   ```powershell
   cd frontend
   npm start
   ```
3. **Initialize the token** using the frontend interface

## Troubleshooting

- If you get "insufficient funds" error, run the faucet command again
- If you get "module already exists", the contract is already deployed
- Check the account address matches between Move.toml and the deployment command

# 🚀 TokenStandardLibrary - Complete Launch Guide

## 🎯 Quick Start (Choose Any Method)

### Method 1: Double-Click Launch (Easiest)
```
Double-click: LAUNCH-UI.bat
```

### Method 2: PowerShell Script
```powershell
# Right-click Launch-Frontend.ps1 → "Run with PowerShell"
# OR in PowerShell terminal:
.\Launch-Frontend.ps1
```

### Method 3: Manual Terminal Commands
```powershell
cd "c:\Users\Sajida\Desktop\New Project\frontend"
npm start
# OR
npm run dev
```

## 🌐 Browser Access
Once started, your application will be available at:
- **Local:** http://localhost:3000
- **Network:** http://[your-ip]:3000

## 📋 What You'll See

### 🎨 Beautiful UI Features
- **Glassmorphism Design** with gradient backgrounds
- **Wallet Integration** (Petra/Pontem/Martian)
- **Admin Dashboard** for token management
- **Real-time Balance Updates**
- **Token Transfer Interface**
- **Minting & Burning Controls** (Admin only)

### 🔧 Smart Contract Integration
- **Contract Address:** `0x42` (default for development)
- **Token Operations:** Initialize, Mint, Burn, Transfer
- **Event Monitoring:** All transactions logged
- **Error Handling:** Comprehensive error messages

## 🎮 How to Use the Application

### 1. Connect Your Wallet
- Click "Connect Wallet" button
- Choose your preferred wallet (Petra recommended)
- Approve the connection

### 2. Admin Functions (if you're the admin)
- **Initialize Token:** Set up token metadata
- **Mint Tokens:** Create new tokens for any address
- **Burn Tokens:** Remove tokens from circulation

### 3. User Functions
- **Check Balance:** View your token balance
- **Transfer Tokens:** Send tokens to other addresses
- **Register Balance:** Initialize your token account

### 4. View Token Stats
- Total Supply
- Admin Address
- Your Balance
- Transaction History

## 🔧 Development Commands

```powershell
# Start development server
npm start

# Build for production
npm run build

# Run tests
npm test

# Install dependencies (if needed)
npm install
```

## 📁 Project Structure
```
New Project/
├── LAUNCH-UI.bat              # Quick launcher
├── Launch-Frontend.ps1        # PowerShell launcher
├── Move.toml                  # Move project config
├── sources/
│   └── TokenStandards.move    # Smart contract
├── tests/                     # Contract tests
└── frontend/                  # React application
    ├── src/
    │   ├── App.tsx           # Main application
    │   ├── contexts/         # Wallet context
    │   └── components/       # UI components
    ├── public/               # Static files
    └── package.json          # Dependencies
```

## 🎯 Features Overview

### Smart Contract (TokenStandards.move)
- ✅ Fungible token standard
- ✅ Admin-controlled minting
- ✅ Secure token transfers
- ✅ Balance management
- ✅ Event emission
- ✅ Error handling

### Frontend (React + TypeScript)
- ✅ Modern React 18 with hooks
- ✅ TypeScript for type safety
- ✅ Ant Design UI components
- ✅ Styled Components for custom styling
- ✅ Aptos SDK integration
- ✅ Multi-wallet support
- ✅ Responsive design

## 🚨 Troubleshooting

### If the app doesn't start:
1. Make sure you're in the frontend directory
2. Run `npm install` to install dependencies
3. Try `npm start` instead of `npm run dev`

### If wallet connection fails:
1. Install Petra wallet extension
2. Create/import your wallet
3. Switch to Aptos devnet
4. Refresh the page

### If transactions fail:
1. Check your wallet has APT for gas fees
2. Verify the contract address is correct
3. Make sure you're connected to the right network

## 🎉 Ready to Launch!

Your TokenStandardLibrary is ready! Simply run any of the launch methods above and start managing tokens on the Aptos blockchain.

**Happy Token Management! 🚀**

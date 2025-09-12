# Decentralized Notepad

A blockchain-powered note-taking application that ensures your data remains truly yours. Built on decentralized infrastructure, this notepad provides censorship-resistant, tamper-proof note storage with complete user ownership.

## 🌟 Features

- **Decentralized Storage**: Notes are stored on the blockchain, ensuring permanence and censorship resistance
- **User Ownership**: You control your data with private key authentication
- **Version History**: Immutable record of all note revisions
- **Cross-Platform Sync**: Access your notes from anywhere with your wallet
- **End-to-End Encryption**: Notes are encrypted before being stored on-chain
- **Gas-Optimized**: Efficient smart contract design to minimize transaction costs
- **IPFS Integration**: Large content stored on IPFS with blockchain references

## 🚀 Quick Start

### Prerequisites

- Node.js (v16 or higher)
- npm or yarn
- MetaMask or compatible Web3 wallet
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/decentralized-notepad.git
cd decentralized-notepad

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env
# Edit .env with your configuration

# Start the development server
npm run dev
```

### Environment Setup

Create a `.env` file in the root directory:

```env
REACT_APP_INFURA_PROJECT_ID=your_infura_project_id
REACT_APP_CONTRACT_ADDRESS=deployed_contract_address
REACT_APP_IPFS_GATEWAY=https://gateway.pinata.cloud/ipfs/
PRIVATE_KEY=your_private_key_for_deployment
```

## 🏗️ Architecture

### Smart Contract Layer
- **NotepadContract.sol**: Core contract handling note CRUD operations
- **AccessControl.sol**: Manages user permissions and ownership
- **Storage.sol**: Optimized storage patterns for gas efficiency

### Frontend Layer
- **React.js**: Modern UI framework
- **Web3.js/Ethers.js**: Blockchain interaction
- **IPFS Client**: Decentralized file storage
- **Tailwind CSS**: Responsive styling

### Blockchain Networks

Currently supported networks:
- Ethereum Mainnet
- Polygon
- Arbitrum
- Optimism
- Sepolia Testnet (for development)

## 📝 Usage

### Creating Your First Note

1. Connect your Web3 wallet
2. Click "New Note" 
3. Write your content
4. Click "Save to Blockchain"
5. Confirm the transaction in your wallet

### Managing Notes

- **Edit**: Click on any note to modify (creates new version)
- **Delete**: Mark notes as deleted (data remains on-chain)
- **Search**: Full-text search across all your notes
- **Export**: Download notes as JSON or markdown

### Sharing Notes

- Generate shareable links with read-only access
- Set expiration dates for shared content
- Grant specific wallet addresses editing permissions

## 🛠️ Development

### Project Structure

```
decentralized-notepad/
├── contracts/          # Solidity smart contracts
├── src/               # Frontend React application
│   ├── components/    # React components
│   ├── hooks/         # Custom React hooks
│   ├── services/      # Blockchain and IPFS services
│   └── utils/         # Helper functions
├── test/              # Smart contract tests
├── scripts/           # Deployment scripts
└── docs/              # Documentation
```

### Running Tests

```bash
# Smart contract tests
npm run test:contracts

# Frontend tests
npm run test:frontend

# Integration tests
npm run test:e2e
```

### Deployment

```bash
# Deploy to testnet
npm run deploy:testnet

# Deploy to mainnet
npm run deploy:mainnet

# Verify contract
npm run verify
```

## 🔐 Security

### Privacy Features
- Client-side encryption before blockchain storage
- Optional private notes (encrypted, metadata only on-chain)
- Wallet-based authentication (no email/password required)

### Security Considerations
- Smart contracts audited by [Audit Firm Name]
- Bug bounty program active
- Regular security updates

### Best Practices
- Use hardware wallets for enhanced security
- Regular backups of your recovery phrase
- Enable 2FA where supported

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

### Development Workflow

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass (`npm test`)
6. Commit your changes (`git commit -m 'Add amazing feature'`)
7. Push to your branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

### Code Standards
- ESLint configuration enforced
- Prettier for code formatting
- Solidity style guide compliance
- Comprehensive test coverage required

## 📊 Roadmap

### Phase 1 - Core Features ✅
- [x] Basic note CRUD operations
- [x] Web3 wallet integration
- [x] IPFS storage integration
- [x] Smart contract deployment

### Phase 2 - Enhanced Features 🚧
- [ ] Rich text editor
- [ ] Note categories and tags
- [ ] Collaborative editing
- [ ] Mobile application

### Phase 3 - Advanced Features 📋
- [ ] Cross-chain compatibility
- [ ] AI-powered note suggestions
- [ ] Advanced sharing permissions
- [ ] Integration with other dApps

## 💰 Tokenomics

### Gas Costs (Ethereum)
- Create note: ~50,000 gas
- Update note: ~35,000 gas
- Delete note: ~25,000 gas

### Optimization Features
- Batch operations for multiple notes
- Layer 2 support for reduced costs
- IPFS for large content storage

## 🔧 Troubleshooting

### Common Issues

**Wallet Connection Issues**
- Ensure MetaMask is installed and unlocked
- Check network configuration
- Clear browser cache if needed

**Transaction Failures**
- Verify sufficient gas fee
- Check network congestion
- Ensure contract address is correct

**IPFS Upload Errors**
- Verify IPFS node connectivity
- Check API key configuration
- Try alternative gateways

## 📚 Documentation

- [API Documentation](docs/API.md)
- [Smart Contract Documentation](docs/CONTRACTS.md)
- [User Guide](docs/USER_GUIDE.md)
- [Developer Guide](docs/DEVELOPER_GUIDE.md)

## 🙏 Acknowledgments

- OpenZeppelin for secure smart contract libraries
- IPFS team for decentralized storage solutions
- Ethereum community for the foundational infrastructure
- All contributors and beta testers

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🌐 Links

- **Website**: https://decentralized-notepad.io
- **Documentation**: https://docs.decentralized-notepad.io
- **Discord**: https://discord.gg/decentralized-notepad
- **Twitter**: https://twitter.com/DecentralizedNP



**contract address : 0x642c860FE1aA9d57bdB97ED67cb1cF790338E4eb**
---
<img width="1882" height="817" alt="Screenshot 2025-09-10 135650" src="https://github.com/user-attachments/assets/228fbc9d-a825-4fe9-a87c-136ff6167f51" />





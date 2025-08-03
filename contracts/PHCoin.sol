# 📌 PH Coin Project

## 📁 Project Structure

```
ph-coin/
├── README.md
├── whitepaper/
│   └── whitepaper.md
├── contracts/
│   └── PHCoin.sol
├── frontend/
│   └── index.html
├── docs/
│   └── pitch-deck.pdf
└── scripts/
    └── deploy.js
```

## 📄 README.md (Initial Draft)

```markdown
# PH Coin

**A decentralized digital currency for every Filipino.**

## 🌟 Vision
Empowering Filipinos with accessible, secure, and transparent digital finance through blockchain technology.

## 📦 Features
- Micro-investment support
- ERC/BEP-compatible token
- Secure smart contracts
- Governance and community-driven development

## 🛠️ Stack
- Solidity (Smart Contracts)
- React or Vanilla JS (Frontend)
- Hardhat or Truffle (Development Framework)
- IPFS / Firebase / GitHub Pages (Hosting)

## 📄 Docs
- [Whitepaper](./whitepaper/whitepaper.md)
- [Smart Contract](./contracts/PHCoin.sol)
- [Pitch Deck](./docs/pitch-deck.pdf)

## 📬 Contact
Created by and for Filipinos 🇵🇭

---
> "Gawa ng Pinoy, para sa Pinoy."
```

## 📜 Whitepaper.md (Outline Only)

```markdown
# PH Coin Whitepaper

## 1. Introduction
- The problem of financial exclusion in the Philippines
- Why digital currency matters

## 2. Vision & Mission
- Vision: A decentralized financial tool for Filipinos
- Mission: Enable low-barrier investing and micro-ownership

## 3. Token Overview
- Token Name: PH Coin (PHC)
- Type: ERC-20 / BEP-20
- Supply: Fixed or Mintable

## 4. Use Cases
- Micro-investments
- Remittances
- Savings with yield

## 5. Technology Stack
- Smart Contracts (Solidity)
- Web App (React/Firebase)
- IPFS or decentralized storage

## 6. Tokenomics
- Distribution plan
- Governance model
- Burn & reserve policy

## 7. Legal & Compliance
- Philippines and global crypto context
- Initial research on legal options

## 8. Roadmap
- Q3 2025: Concept, team formation
- Q4 2025: MVP & smart contract
- 2026: Beta launch, public audit, expansion

## 9. Conclusion
- Call to action
- Open to partnerships

---
> "Para sa Bayan, Para sa Bawat Pilipino."
```

## 💻 Smart Contract: contracts/PHCoin.sol

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PHCoin is ERC20, Ownable {
    constructor(uint256 initialSupply) ERC20("PH Coin", "PHC") {
        _mint(msg.sender, initialSupply * (10 ** decimals()));
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function burn(uint256 amount) public {
        _burn(msg.sender, amount);
    }
}
```

### 📦 Features:
- Token name: `PH Coin`
- Symbol: `PHC`
- Mintable by contract owner
- Users can burn their own tokens

> Next steps: deploy via Hardhat or Truffle

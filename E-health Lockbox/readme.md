# 🏥 E-Health LockBox

A **decentralized health record management system** built using **Ethereum, Smart Contracts, MetaMask**, and **Lighthouse (IPFS)** for secure, transparent, and privacy-preserving medical data sharing between patients and doctors.

---

## 🚀 Overview

Traditional healthcare systems store patient data in centralized databases — which can be hacked, altered, or lost.  
E-Health LockBox solves this by storing **encrypted health records** on a **decentralized network (IPFS)** and managing **access control** through **Ethereum smart contracts**.

Patients can upload records securely, grant/revoke access to doctors, and ensure only authorized users can view their data.

---

## 🧠 Features

- 🔐 **Patient-controlled access:** Grant or revoke doctor permissions anytime.  
- 📂 **Decentralized storage:** Files stored on IPFS via Lighthouse.  
- 💎 **Blockchain transparency:** Access logs and permissions handled by a smart contract.  
- 👨‍⚕️ **Doctor dashboard:** View only authorized patient records.  
- 🦊 **MetaMask integration:** For secure Ethereum wallet connection and transactions.  

---

## 🧩 Technologies Used

| Component | Technology |
|------------|-------------|
| Frontend | HTML, CSS, JavaScript |
| Blockchain | Ethereum Smart Contract (Solidity) |
| Wallet | MetaMask |
| Storage | Lighthouse / IPFS |
| Compiler & Deployment | Remix IDE |
| Network | Sepolia / Polygon Testnet |
| Web3 Library | Web3.js |

---

## ⚙️ Workflow

1. **Patient Uploads Record**  
   - User selects a `.pdf` or `.txt` file.  
   - File is uploaded to **Lighthouse (IPFS)** and returns a **unique hash (CID)**.

2. **Smart Contract Interaction**  
   - The hash is saved on the **Ethereum blockchain** using the patient’s wallet.  
   - The smart contract controls which doctor can access the file.

3. **Doctor Accesses Data**  
   - When granted permission, the doctor retrieves the hash from blockchain.  
   - The file is fetched directly from **IPFS** using the hash.  
   - The doctor views the **real record**, not just the hash code.

4. **Access Revocation**  
   - Patients can revoke doctor access anytime.  
   - Once revoked, the doctor cannot fetch the IPFS record link.

---

## 📜 Smart Contract Details

```solidity
// Replace with your deployed contract details
const CONTRACT_ADDRESS = "YOUR_SMART_CONTRACT_ADDRESS";
const CONTRACT_ABI = [ /* ABI JSON Here */ ];
const LIGHTHOUSE_API_KEY = "YOUR_LIGHTHOUSE_API_KEY";

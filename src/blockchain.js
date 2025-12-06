import { ethers } from 'ethers';

let provider;
if (typeof window !== 'undefined' && window.ethereum) {
  provider = new ethers.BrowserProvider(window.ethereum);
} else {
  provider = new ethers.JsonRpcProvider('http://127.0.0.1:8545'); // Hardhat local node
}

// Connect wallet
export async function connectWallet() {
  if (!window.ethereum) return null;
  const accounts = await window.ethereum.request({ method: 'eth_requestAccounts' });
  return accounts[0];
}

// Token contract instance
export function innToken(address, abi) {
  return new ethers.Contract(address, abi, provider.getSigner());
}

// Staking contract instance
export function stakingContract(address, abi) {
  return new ethers.Contract(address, abi, provider.getSigner());
}

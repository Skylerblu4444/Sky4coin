import { ethers } from "ethers";
import INNTokenAbi from "../abis/INNToken.json";
import StakingAbi from "../abis/StakingRewards.json";

export const provider = new ethers.BrowserProvider(window.ethereum);

export const connectWallet = async () => {
  const accounts = await window.ethereum.request({ method: "eth_requestAccounts" });
  return accounts[0];
};

export const innToken = (address) => {
  return new ethers.Contract(address, INNTokenAbi, provider.getSigner());
};

export const stakingContract = (address) => {
  return new ethers.Contract(address, StakingAbi, provider.getSigner());
};

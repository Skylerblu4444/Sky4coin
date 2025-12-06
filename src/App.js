import React, { useState, useEffect } from 'react';
import { connectWallet } from './blockchain';
import TokenBalance from './TokenBalance';
import StakingDashboard from './StakingDashboard';
import { INNTokenAddress, StakingAddress } from './config';

// Replace these with your contract ABIs
import INN_ABI from './INNTokenABI.json';
import STAKE_ABI from './StakingABI.json';

export default function App() {
  const [account, setAccount] = useState(null);

  useEffect(() => {
    if (window.ethereum) {
      window.ethereum.request({ method: 'eth_accounts' })
        .then(accounts => { if(accounts.length) setAccount(accounts[0]); })
        .catch(console.error);
    }
  }, []);

  return (
    <div style={{ padding: 20 }}>
      <h1>Sky 4 Mobile Wallet</h1>
      {account ? (
        <>
          <p>Connected: {account}</p>
          <TokenBalance tokenAddress={INNTokenAddress} account={account} abi={INN_ABI} />
          <StakingDashboard stakingAddress={StakingAddress} account={account} abi={STAKE_ABI} />
        </>
      ) : (
        <button onClick={async () => setAccount(await connectWallet())}>
          Connect Wallet
        </button>
      )}
    </div>
  );
}

import React, { useState, useEffect } from 'react';
import { connectWallet } from './utils/blockchain';
import TokenBalance from './TokenBalance';
import StakingDashboard from './StakingDashboard';
import { INNTokenAddress, StakingAddress } from './config';

function App() {
  const [account, setAccount] = useState(null);

  useEffect(() => {
    if (window.ethereum) {
      window.ethereum.request({ method: 'eth_accounts' })
        .then(accounts => { if(accounts.length) setAccount(accounts[0]); })
        .catch(console.error);
    }
  }, []);

  return (
    <div style={{ padding: '20px' }}>
      <h1>Sky 4 Wallet</h1>
      {account ? (
        <>
          <p>Connected: {account}</p>
          <TokenBalance tokenAddress={INNTokenAddress} account={account} />
          <StakingDashboard stakingAddress={StakingAddress} account={account} />
        </>
      ) : (
        <button onClick={async () => setAccount(await connectWallet())}>
          Connect Wallet
        </button>
      )}
    </div>
  );
}

export default App;

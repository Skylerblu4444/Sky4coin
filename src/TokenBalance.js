import React, { useEffect, useState } from 'react';
import { innToken } from './blockchain';

export default function TokenBalance({ tokenAddress, account, abi }) {
  const [balance, setBalance] = useState(0);

  useEffect(() => {
    if (account && tokenAddress && abi) {
      const token = innToken(tokenAddress, abi);
      token.balanceOf(account).then(b => setBalance(b.toString()));
    }
  }, [account, tokenAddress, abi]);

  return (
    <div>
      <p>Balance: {balance}</p>
    </div>
  );
}

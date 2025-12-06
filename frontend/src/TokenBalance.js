import React, { useState, useEffect } from 'react';
import { innToken } from '../utils/blockchain';

const TokenBalance = ({ tokenAddress, account }) => {
  const [balance, setBalance] = useState(0);

  useEffect(() => {
    if (account) {
      const token = innToken(tokenAddress);
      token.balanceOf(account).then(b => setBalance(b.toString()));
    }
  }, [account]);

  return <div>Balance: {balance}</div>;
};

export default TokenBalance;

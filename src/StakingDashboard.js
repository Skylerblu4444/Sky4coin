import React, { useEffect, useState } from 'react';
import { stakingContract } from './blockchain';

export default function StakingDashboard({ stakingAddress, account, abi }) {
  const [staked, setStaked] = useState(0);

  useEffect(() => {
    if (account && stakingAddress && abi) {
      const staking = stakingContract(stakingAddress, abi);
      staking.balanceOf(account).then(b => setStaked(b.toString()));
    }
  }, [account, stakingAddress, abi]);

  return (
    <div>
      <p>Staked Tokens: {staked}</p>
    </div>
  );
}

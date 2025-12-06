import React from 'react';

const Navbar = ({ account, connectWallet }) => (
  <nav>
    <h1>Sky 4</h1>
    {account ? <span>{account}</span> : <button onClick={connectWallet}>Connect Wallet</button>}
  </nav>
);

export default Navbar;


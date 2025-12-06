const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("StakingRewards", function() {
  it("should allow staking and rewards", async function() {
    const [owner] = await ethers.getSigners();
    const Token = await ethers.getContractFactory("INNToken");
    const token = await Token.deploy(owner.address);
    await token.deployed();

    const Staking = await ethers.getContractFactory("StakingRewards");
    const staking = await Staking.deploy(token.address, token.address);
    await staking.deployed();

    await token.approve(staking.address, 1000);
    await staking.stake(1000);
    expect(await staking.balances(owner.address)).to.equal(1000);
  });
});

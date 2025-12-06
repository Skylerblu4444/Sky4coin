const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("INNToken", function() {
  it("should deploy and have total supply", async function() {
    const [owner] = await ethers.getSigners();
    const Token = await ethers.getContractFactory("INNToken");
    const token = await Token.deploy(owner.address);
    await token.deployed();
    expect(await token.balanceOf(owner.address)).to.equal(await token.totalSupply());
  });
});

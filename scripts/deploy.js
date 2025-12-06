async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying with:", deployer.address);

  const INN = await ethers.getContractFactory("INNToken");
  const inn = await INN.deploy();
  await inn.deployed();
  console.log("INNToken deployed at:", inn.address);

  const Staking = await ethers.getContractFactory("StakingRewards");
  const staking = await Staking.deploy(inn.address);
  await staking.deployed();
  console.log("Staking contract deployed at:", staking.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});

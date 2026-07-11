import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { ethers, network } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  if (!deployer) {
    throw new Error("No hay cuenta configurada. Define BLOCKCHAIN_PRIVATE_KEY en el .env.");
  }

  const owner = process.env.CONTRACT_OWNER_ADDRESS?.trim() || deployer.address;

  const balance = await ethers.provider.getBalance(deployer.address);
  console.log(`Red:        ${network.name}`);
  console.log(`Deployer:   ${deployer.address}`);
  console.log(`Balance:    ${ethers.formatEther(balance)} ETH`);
  console.log(`Owner:      ${owner}`);

  if (balance === 0n) {
    throw new Error("El deployer no tiene fondos. Consigue ETH de testnet antes de desplegar.");
  }

  console.log("\nDesplegando BookingPayments...");
  const factory = await ethers.getContractFactory("BookingPayments");
  const contract = await factory.deploy(owner);
  await contract.waitForDeployment();

  const address = await contract.getAddress();
  const tx = contract.deploymentTransaction();
  console.log(`\n✅ Desplegado en: ${address}`);
  console.log(`   Tx hash:      ${tx?.hash ?? "n/d"}`);

  const record = {
    network: network.name,
    address,
    owner,
    deployer: deployer.address,
    transactionHash: tx?.hash ?? null,
    deployedAt: new Date().toISOString()
  };

  const dir = join(process.cwd(), "deployments");
  mkdirSync(dir, { recursive: true });
  const file = join(dir, `${network.name}.json`);
  writeFileSync(file, `${JSON.stringify(record, null, 2)}\n`);
  console.log(`\nInformación guardada en deployments/${network.name}.json`);
  console.log("\nActualiza tu apps/web/.env.local con:");
  console.log(`NEXT_PUBLIC_CONTRACT_ADDRESS="${address}"`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});

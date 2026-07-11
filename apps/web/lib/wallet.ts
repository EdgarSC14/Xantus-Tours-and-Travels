import { ethers } from "ethers";
import { ADD_CHAIN_PARAMS, CHAIN_ID, CHAIN_ID_HEX } from "@/lib/crypto";

export type EthereumProvider = {
  request: (args: { method: string; params?: unknown[] }) => Promise<unknown>;
  on?: (event: string, handler: (...args: unknown[]) => void) => void;
  removeListener?: (event: string, handler: (...args: unknown[]) => void) => void;
};

declare global {
  interface Window {
    ethereum?: EthereumProvider;
  }
}

export function getEthereum(): EthereumProvider | null {
  if (typeof window === "undefined") return null;
  return window.ethereum ?? null;
}

export async function ensureChain(eth: EthereumProvider): Promise<void> {
  const current = (await eth.request({ method: "eth_chainId" })) as string;
  if (parseInt(current, 16) === CHAIN_ID) return;
  try {
    await eth.request({ method: "wallet_switchEthereumChain", params: [{ chainId: CHAIN_ID_HEX }] });
  } catch (switchError) {
    const code = (switchError as { code?: number }).code;
    if (code === 4902) {
      await eth.request({ method: "wallet_addEthereumChain", params: [ADD_CHAIN_PARAMS] });
    } else {
      throw switchError;
    }
  }
}

export async function connectWallet(): Promise<string> {
  const eth = getEthereum();
  if (!eth) throw new Error("No se detectó una wallet. Instala MetaMask.");
  const accounts = (await eth.request({ method: "eth_requestAccounts" })) as string[];
  await ensureChain(eth);
  const account = accounts[0];
  if (!account) throw new Error("No se pudo obtener la cuenta");
  return account;
}

/** Calcula overrides de gas con margen para evitar "max fee per gas less than block base fee". */
export async function gasOverrides(provider: ethers.BrowserProvider): Promise<{ maxFeePerGas?: bigint; maxPriorityFeePerGas?: bigint }> {
  try {
    const feeData = await provider.getFeeData();
    const priority = feeData.maxPriorityFeePerGas ?? ethers.parseUnits("0.1", "gwei");
    const baseMax = feeData.maxFeePerGas ?? feeData.gasPrice ?? ethers.parseUnits("0.2", "gwei");
    return { maxPriorityFeePerGas: priority, maxFeePerGas: baseMax * 3n + priority };
  } catch {
    return {};
  }
}

export function walletErrorMessage(error: unknown): string {
  return (
    (error as { shortMessage?: string }).shortMessage ??
    (error as { reason?: string }).reason ??
    (error as Error).message ??
    "La transacción no se completó"
  );
}

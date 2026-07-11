import { NextResponse } from "next/server";
import { CHAIN_ID, FALLBACK_ETH_PRICE_MXN } from "@/lib/crypto";

type Cache = { priceMxn: number; fetchedAt: number };
let cache: Cache | null = null;
const TTL_MS = 2 * 60 * 1000;

async function fetchEthPriceMxn(): Promise<{ priceMxn: number; source: string }> {
  if (cache && Date.now() - cache.fetchedAt < TTL_MS) {
    return { priceMxn: cache.priceMxn, source: "cache" };
  }

  try {
    const response = await fetch("https://api.coingecko.com/api/v3/simple/price?ids=ethereum&vs_currencies=mxn", {
      next: { revalidate: 120 }
    });
    if (response.ok) {
      const data = (await response.json()) as { ethereum?: { mxn?: number } };
      const priceMxn = data.ethereum?.mxn;
      if (typeof priceMxn === "number" && priceMxn > 0) {
        cache = { priceMxn, fetchedAt: Date.now() };
        return { priceMxn, source: "coingecko" };
      }
    }
  } catch {
    // ignorado: se usa el fallback
  }

  return { priceMxn: FALLBACK_ETH_PRICE_MXN, source: "fallback" };
}

export async function GET() {
  const { priceMxn, source } = await fetchEthPriceMxn();
  return NextResponse.json({
    ethPriceMxn: priceMxn,
    currency: "ETH",
    chainId: CHAIN_ID,
    source,
    updatedAt: new Date().toISOString()
  });
}

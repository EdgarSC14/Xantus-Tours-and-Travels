export const CHAIN_ID = Number(process.env.NEXT_PUBLIC_CHAIN_ID ?? "421614");
export const RPC_URL = process.env.NEXT_PUBLIC_RPC_URL || "https://sepolia-rollup.arbitrum.io/rpc";
export const BLOCK_EXPLORER_URL = process.env.NEXT_PUBLIC_BLOCK_EXPLORER_URL || "https://sepolia.arbiscan.io";
export const CONTRACT_ADDRESS = process.env.NEXT_PUBLIC_CONTRACT_ADDRESS ?? "";

export const NATIVE_CURRENCY = { name: "Ether de prueba", symbol: "ETH", decimals: 18 };
export const CHAIN_LABEL = "Arbitrum Sepolia (testnet)";

export const CHAIN_ID_HEX = `0x${CHAIN_ID.toString(16)}`;

export const ADD_CHAIN_PARAMS = {
  chainId: CHAIN_ID_HEX,
  chainName: CHAIN_LABEL,
  nativeCurrency: NATIVE_CURRENCY,
  rpcUrls: [RPC_URL],
  blockExplorerUrls: [BLOCK_EXPLORER_URL]
};

export const BOOKING_PAYMENTS_ABI = [
  "function payBooking(bytes32 bookingId) external payable",
  "function refundBooking(bytes32 bookingId) external",
  "function owner() external view returns (address)",
  "function getBookingPayment(bytes32 bookingId) external view returns (tuple(bytes32 bookingId, address customer, uint256 amount, uint8 status, uint256 createdAt))",
  "event BookingPaid(bytes32 indexed bookingId, address indexed customer, uint256 amount)",
  "event BookingRefunded(bytes32 indexed bookingId, address indexed customer, uint256 amount)",
  "error EmptyBookingId()",
  "error EmptyPayment()",
  "error BookingAlreadyPaid()",
  "error BookingNotPaid()",
  "error RefundFailed()",
  "error OwnableUnauthorizedAccount(address account)",
  "error OwnableInvalidOwner(address owner)",
  "error EnforcedPause()",
  "error ExpectedPause()",
  "error ReentrancyGuardReentrantCall()"
];

/** Estado on-chain del pago: 0 = None, 1 = Paid, 2 = Refunded. */
export const PAYMENT_STATUS = { NONE: 0, PAID: 1, REFUNDED: 2 } as const;

/** Fallback usado solo si la API de precios no responde. */
export const FALLBACK_ETH_PRICE_MXN = 60000;

export function mxnToEth(amountMxn: number, ethPriceMxn: number): number {
  if (!ethPriceMxn || ethPriceMxn <= 0) return 0;
  return amountMxn / ethPriceMxn;
}

export function txExplorerUrl(txHash: string): string {
  return `${BLOCK_EXPLORER_URL}/tx/${txHash}`;
}

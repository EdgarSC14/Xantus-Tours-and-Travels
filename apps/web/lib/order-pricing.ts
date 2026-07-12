export const PLATFORM_FEE_RATE = 0.12;

export function computeOrderTotals(unitPrice: number, numberOfPeople: number) {
  const subtotal = unitPrice * numberOfPeople;
  const platformFee = Math.round(subtotal * PLATFORM_FEE_RATE);
  const total = subtotal + platformFee;
  return { subtotal, platformFee, total };
}

export function createOrderCode(): string {
  return `XEX-${Date.now().toString(36).toUpperCase()}-${Math.floor(Math.random() * 1e4)
    .toString(36)
    .toUpperCase()}`;
}

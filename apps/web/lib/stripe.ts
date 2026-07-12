import Stripe from "stripe";

let client: Stripe | null = null;

export function isStripeConfigured(): boolean {
  return Boolean(process.env.PAYMENT_SECRET_KEY?.startsWith("sk_"));
}

export function getStripe(): Stripe {
  const key = process.env.PAYMENT_SECRET_KEY;
  if (!key?.startsWith("sk_")) {
    throw new Error("PAYMENT_SECRET_KEY no configurada (usa sk_test_... de Stripe)");
  }
  if (!client) {
    client = new Stripe(key);
  }
  return client;
}

export function appBaseUrl(): string {
  return process.env.NEXT_PUBLIC_APP_URL?.replace(/\/$/, "") || "http://localhost:3000";
}

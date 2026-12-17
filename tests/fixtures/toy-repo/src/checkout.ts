import Stripe from "stripe";
const stripe = new Stripe(process.env.STRIPE_SECRET_KEY ?? "");
export async function createCheckout(customerEmail: string) {
  return stripe.checkout.sessions.create({
    mode: "subscription",
    customer_email: customerEmail,
    line_items: [{ price: "price_monthly_8", quantity: 1 }],
    success_url: "https://focusjar.example/thanks",
    cancel_url: "https://focusjar.example/pricing",
  });
}

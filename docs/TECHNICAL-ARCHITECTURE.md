# FASTBUY — Technical architecture

## Application

A standalone Next.js App Router application. No WordPress, WooCommerce or third-party store platform is required.

## Data boundaries

- Supabase Postgres: categories, products, inventory, profiles, orders, order items, delivery zones, contact messages and payment events.
- Supabase Auth: customer sign-up/sign-in. A database trigger creates a customer profile; admin role assignment is a manual owner-only operation.
- Supabase Storage: public product images in the product-images bucket. Uploads are authenticated and admin-authorized through a server route.
- Paystack: hosted checkout. The browser receives only the hosted authorization URL. The secret key stays server-side.

## Checkout transaction

1. Browser sends product IDs and quantities, never authoritative prices.
2. Server loads current product prices and stock from Supabase and resolves a configured delivery zone.
3. Postgres RPC locks product rows, rechecks stock and price, creates order snapshots, and reserves stock in one transaction.
4. Server initializes Paystack using the server-side secret.
5. If initialization fails, the server cancels the pending order and restores stock.
6. Payment callback verification queries Paystack server-to-server and compares reference, NGN currency and exact amount.
7. Signed Paystack webhooks provide a second confirmation path. Payment event rows are idempotent by reference and event type.
8. Pending orders expire after 30 minutes. A scheduled external caller invokes the protected expiry endpoint every 10–15 minutes to release reserved stock.
9. A payment arriving after an order expired is recorded as paid but remains cancelled for manual customer-support/refund handling; it is not silently fulfilled without stock.

## Authorization

- Customer order history is filtered by the authenticated user ID and protected by RLS.
- Admin pages and every admin API verify the authenticated user's profiles.role server-side.
- Service-role Supabase access is server-only and bypasses RLS; it is never sent to the browser.
- Public users can read active products/categories and active delivery zones only.
- Contact messages and payment events have no public read policies.

## Operational routes

- / — home
- /shop — catalogue and search
- /product/[slug] — product detail
- /cart, /checkout — basket and checkout
- /account — authentication and order history
- /track-order — guest order lookup using order number plus checkout email
- /admin — protected product, category, inventory, order and delivery-zone console
- /api/payments/webhook — Paystack webhook
- /api/cron/expire-orders — secret-protected pending order cleanup

## Known production dependencies

Correct product data, company details, delivery coverage, legal policies, payment credentials, transactional notifications, deployment environment and scheduled order cleanup must be supplied/configured before launch.

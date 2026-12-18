# FASTBUY — Standalone application architecture

FASTBUY is a custom, single-vendor e-commerce application. It does not require WordPress, WooCommerce, Shopify or another store platform.

## Stack
- Next.js App Router, React and TypeScript for the customer website and server routes.
- Supabase PostgreSQL for products, categories, customer profiles, orders and order items; Supabase Auth for customer sessions; Storage for product imagery.
- Paystack integration belongs in trusted server routes. The browser may receive only the public key; secret keys stay in server environment variables. Verify payment references server-side before marking an order paid.
- Delivery pricing, inventory reservation, order status and admin permissions are application business logic.

## Experience references
- Jumia: prominent search, account/cart/help access, department navigation, sale and product discovery patterns.
- Konga: structured departments, product detail information, filters and clear customer order journeys.
- Supermart: grocery-first category depth, fresh food, pantry, household restocking and practical basket building.
- FASTBUY must keep its own brand and must not copy reference-site assets or exact design.

## Scope
Customer: homepage, department navigation, catalogue/search, category filtering, product detail, persistent basket, checkout, customer account, order confirmation/tracking and corporate pages.
Operations: protected admin, product/category CRUD, inventory, order processing, delivery zones/fees, customer/order support and reporting.

## Current implementation status
The current PR replaces the WordPress theme with a Next.js storefront foundation. The catalogue is demonstration data. Persistent cart, Supabase wiring/auth, protected admin mutations, order persistence, delivery rules, Paystack initialization/verification, notifications and production acceptance tests remain outstanding. Do not take live payments until these flows are implemented and tested.
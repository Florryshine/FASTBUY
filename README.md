# FASTBUY

**SHOP SMART. LIVE BETTER.** Your Everyday Shopping Partner.

FASTBUY is a standalone single-vendor e-commerce application for FASTBUY SUPERMARKET LIMITED. It does not use WordPress or WooCommerce.

## Stack
Next.js App Router, React, TypeScript and Supabase PostgreSQL/Auth/Storage. Paystack will be integrated through trusted server routes; secret keys must never be exposed to the browser.

## Local development
1. Install Node.js 20.9+.
2. Run npm install.
3. Copy .env.example to .env.local and configure Supabase when provisioned.
4. Run npm run dev.

## Design direction
Jumia informs navigation and product discovery; Konga informs structured shopping; Supermart informs grocery department depth and household restocking. FASTBUY keeps its own white-first identity, navy #0A192F and orange #FF9F1C.

## Current status
This commit replaces the WordPress theme with a standalone Next.js storefront foundation: homepage, department browsing, product detail routes, corporate pages and initial database schema. The displayed product catalogue is demonstration data. Persistent cart, Supabase data/auth/admin operations, server-side order creation, delivery pricing, Paystack initialization and verification, notifications and production tests are not complete. Do not accept live orders or payments yet.
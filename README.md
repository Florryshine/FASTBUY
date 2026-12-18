# FASTBUY

**SHOP SMART. LIVE BETTER.** — Your Everyday Shopping Partner.

FASTBUY is a custom, standalone, single-vendor supermarket application built with Next.js, React, TypeScript, Supabase and Paystack. It does not use WordPress, WooCommerce or a multi-vendor marketplace engine.

## Features implemented in this branch

- Responsive customer storefront, product catalogue, category browsing, search and product details.
- Browser-persisted shopping basket and checkout form.
- Server-side checkout validation against live product prices and inventory.
- Delivery-zone lookup and delivery fee calculation.
- Atomic order creation and stock reservation in Supabase Postgres.
- Paystack transaction initialization, server-side verification and signed webhook handling.
- Customer sign-up/sign-in and account order history.
- Guest order tracking using order number plus checkout email.
- Protected admin area for product CRUD, stock, category creation, order status and delivery zones.
- Product image upload to Supabase Storage.
- Contact enquiry storage, corporate pages, privacy and terms draft pages.
- Vitest unit tests and GitHub Actions typecheck/test/build workflow.

## Stack

- Next.js 15 App Router, React 19, TypeScript
- Supabase PostgreSQL, Auth and Storage
- Paystack hosted checkout
- Vitest

## Local development

1. Install Node.js 20 or newer.
2. Run `npm install`.
3. Copy `.env.example` to `.env.local` and fill the values.
4. Run both migrations in `supabase/migrations/` against the dedicated FASTBUY Supabase project, in numeric order.
5. Run `npm run dev`.

## Environment variables

- `NEXT_PUBLIC_SITE_URL`: public website URL.
- `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`: public Supabase project values.
- `SUPABASE_SERVICE_ROLE_KEY`: server-only key; never prefix with NEXT_PUBLIC or expose to the browser.
- `PAYSTACK_SECRET_KEY`: server-only Paystack secret key.
- `CRON_SECRET`: secret for the pending-order expiry endpoint.

Do not use the Shiney Brain Academy Supabase project for FASTBUY. Provision a separate FASTBUY project and keep all credentials in the FASTBUY deployment environment.

## First administrator

1. Create the owner's account through `/account`.
2. In the FASTBUY Supabase SQL editor, find the user's UUID in Authentication → Users.
3. Run: `update public.profiles set role='admin' where id='<AUTH_USER_UUID>';`
4. Sign in and open `/admin`.

The signup trigger creates a customer profile automatically. Users cannot set their own role. In Supabase Auth settings, set the Site URL to your live website and add the local and production account URLs to the allowed redirect URLs. Keep email confirmation enabled for production.

## Store setup before accepting orders

- Apply the migrations.
- Configure environment variables and deploy.
- Add active delivery zones and fees in `/admin`. Checkout is intentionally blocked for unconfigured cities.
- Replace the sample catalogue with FASTBUY's approved product list, correct prices, units, stock and photos.
- Supply and approve company profile, official phone/email/address, fulfilment rules, returns/refunds and privacy/terms wording.
- Configure Paystack test credentials, webhook URL `https://www.fastbuy.ng/api/payments/webhook`, then complete test payments and failure/cancellation tests.
- Configure a scheduled external request to `GET /api/cron/expire-orders` with `Authorization: Bearer <CRON_SECRET>` every 10–15 minutes. This releases stock reserved by unpaid orders after 30 minutes.
- Before launch, test real devices, admin permissions, email confirmation, payment reconciliation, stock, delivery and backups.

## Important

The sample products shown when Supabase is not configured are preview data only. The website must not accept orders until the dedicated database, catalogue, delivery zones and Paystack credentials are configured and tested. Draft corporate and legal copy must be approved by FASTBUY management before publication.

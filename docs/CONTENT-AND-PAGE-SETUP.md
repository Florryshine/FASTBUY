# FASTBUY — Content and setup

FASTBUY is a standalone Next.js website. There is no WordPress page builder or WooCommerce setup.

## Pages

- Home, Shop, product details, Cart and Checkout
- Customer account and order history
- Guest order tracking
- About FASTBUY
- Vision, Mission & Goals
- Businesses & Services
- Contact
- Privacy Policy and Terms & Conditions (draft copy; approval required)
- Protected store admin

## Required content from FASTBUY

- Approved logo and brand assets
- Company profile/history and approved vision, mission and goals
- Official phone, email, WhatsApp and physical address
- Full product catalogue: SKU, name, category, price, unit, stock, description and image
- Delivery cities/states, fees, minimum order and fulfilment hours
- Returns, refunds, cancellations and unavailable-item policy
- Customer support hours and contact channels
- Paystack merchant account and production credentials

## Admin configuration

The owner creates an account at /account and manually grants that account role=admin in the FASTBUY Supabase project. The admin console can create products/categories, upload product images, set stock and manage orders/delivery zones.

Checkout only accepts locations configured in Delivery Zones. Product prices and stock are read from the database at checkout; client-side cart values are never trusted.

## Launch checks

- Apply both Supabase migrations.
- Set environment variables on local and production deployment.
- Create first admin and delivery zones.
- Replace sample products with verified catalogue and real images.
- Configure Paystack test mode and webhook URL.
- Configure external order-expiry scheduler.
- Test signup, sign-in, admin authorization, guest and customer order flows, payment success/failure/late payment, stock restoration, mobile usability and backups.
- Obtain management/legal approval for corporate and legal copy.

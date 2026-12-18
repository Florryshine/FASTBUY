# FASTBUY — Product Requirements

## Product summary

A responsive Nigerian online supermarket for FASTBUY SUPERMARKET LIMITED. Customers browse FASTBUY's catalogue, build a basket, submit an order and receive clear order updates.

## Brand

- Name: FASTBUY
- Tagline: SHOP SMART. LIVE BETTER.
- Supporting line: Your Everyday Shopping Partner.
- Navy: #0A192F
- Orange: #FF9F1C
- White: #FFFFFF
- Visual rule: white is the dominant surface; navy provides structure; orange is a restrained accent.

## Release 1 — customer experience

1. Home
2. Shop / all products
3. Product category archives
4. Product details
5. Search results
6. Cart
7. Checkout
8. Customer account, login and registration
9. Order confirmation and order details
10. Order tracking/status
11. About FASTBUY
12. Vision, mission and goals
13. Businesses and services
14. Contact

The five corporate pages in the client brief (Home, About, Vision/Mission/Goals, Businesses/Services and Contact) remain included. E-commerce routes are additional functional pages.

## Release 1 — store operations

- Product and category management
- Product images, descriptions, prices and stock status
- Order management and status updates
- Customer records and order history
- Coupons and featured products
- Delivery zones, methods and fees
- Payment status visibility
- Basic sales and order reporting
- Editable homepage banners and corporate content

## Non-functional requirements

- Mobile-first and responsive
- Accessible navigation, forms, labels and controls
- Good performance and optimized imagery
- Search-engine-friendly page structure and metadata
- HTTPS on production
- Secure admin accounts and least-privilege staff roles
- Backups and documented restore process
- No secrets or customer information in Git

## Explicitly out of initial scope

- Multi-vendor seller onboarding
- Native Android/iOS applications
- Automated fleet/driver dispatch
- Branch-specific inventory
- Advanced loyalty wallet
- Supplier marketplace integrations

These can be added after the first release once operational needs are confirmed.

## Open business decisions

Do not hard-code assumptions for these items:

- Stock-owned, supplier-sourced or hybrid fulfilment
- Delivery handled by FASTBUY, third parties or both
- Delivery coverage and serviceable postcodes/areas
- Online payment, transfer and/or pay-on-delivery rules
- Payment provider and merchant-account readiness
- Product catalogue source, quantity and who uploads it
- Returns, refunds, substitutions and unavailable-item policy
- Delivery pricing and minimum order rules
- Customer support contacts and operating hours

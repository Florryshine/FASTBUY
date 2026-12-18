# FASTBUY

**Shop Smart. Live Better.**  
Your Everyday Shopping Partner.

FASTBUY is a Nigerian online supermarket project for FASTBUY SUPERMARKET LIMITED.

## Product direction

Build a modern, mobile-first, single-vendor online supermarket inspired by the shopping clarity and product-discovery patterns of Supermart.ng, with an original FASTBUY identity.

- Brand navy: `#0A192F`
- Brand orange: `#FF9F1C`
- White: `#FFFFFF` (dominant interface colour)
- Domain target: `www.fastbuy.ng`

## Initial technical direction

- WordPress for content management
- WooCommerce for products, cart, checkout and order management
- A custom FASTBUY storefront theme for the brand-specific shopping experience
- A supported Nigerian payment gateway, selected after merchant-account and business requirements are confirmed

## Initial scope

- Responsive storefront and corporate pages
- Product catalogue, categories, search and product details
- Shopping cart and checkout
- Customer accounts and order history
- Store administration and inventory management
- Delivery zones, fees and fulfilment settings
- Payment integration and order notifications
- SEO foundations, analytics readiness and launch handover

## Important project decisions

The first release is a **single-vendor store**. FASTBUY manages its own catalogue and fulfils customer orders. Multi-vendor marketplace functionality, mobile apps, branch-specific stock and advanced loyalty features are outside the initial release unless separately approved.

Business rules that still require client confirmation (fulfilment model, delivery coverage, payment methods, catalogue source and delivery operations) must be treated as configurable decisions, not assumptions.

## Repository structure

- `docs/` — requirements, architecture, decisions and delivery notes
- `theme/fastbuy-storefront/` — custom WordPress theme
- `assets/` — brand and design assets
- `tests/` — automated checks and test fixtures

## Security

Never commit credentials, payment secrets, customer data, production database exports or private configuration. Use environment-specific configuration and keep secrets outside version control.

## Status

Project foundation. Implementation begins after requirements and hosting/deployment constraints are confirmed.

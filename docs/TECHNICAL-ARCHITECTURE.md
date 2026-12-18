# FASTBUY — Technical Architecture

## Recommended platform

- WordPress: CMS, corporate pages, navigation and editorial content
- WooCommerce: product catalogue, cart, checkout, customer accounts and orders
- Custom theme: FASTBUY presentation layer and responsive storefront
- Payment gateway: integrate one provider after the client confirms merchant readiness and payment policy
- Hosting: managed WordPress-compatible hosting with HTTPS, backups, staging and PHP/MySQL support

## Why this approach

The first release is a single-vendor supermarket. WordPress + WooCommerce provides mature product and order administration without the cost and maintenance burden of a bespoke commerce backend.

The custom theme keeps FASTBUY's visual identity and shopping experience under version control. WooCommerce remains responsible for commerce workflows instead of reimplementing payment/order logic in theme code.

## Repository responsibilities

This repository stores:
- Custom theme source
- Project documentation and decision records
- Brand assets approved for use
- Automated/static checks where practical

The WordPress installation, database, uploads and secrets belong in the client's hosting environment, not in Git.

## Theme conventions

- Keep presentation in the theme; avoid putting business-critical commerce logic in theme templates.
- Use WooCommerce APIs and template hooks for product/cart/checkout output.
- Enqueue local assets through WordPress.
- Escape output and sanitize input.
- Use nonces and capability checks for any custom state-changing actions.
- Never store payment credentials in source files.
- Avoid unnecessary plugins; document each required plugin and why it exists.

## Deployment outline

1. Provision hosting and HTTPS.
2. Install supported WordPress and WooCommerce versions.
3. Deploy the FASTBUY theme.
4. Configure store currency, tax and business details with the client.
5. Configure payment provider in the protected admin settings.
6. Configure delivery zones and methods.
7. Add approved products and content.
8. Test the complete order lifecycle in sandbox/test mode.
9. Complete security, backup, mobile and SEO checks.
10. Launch after client acceptance.

## Open technical decisions

- Hosting provider, PHP version and database version
- WordPress and WooCommerce versions available on hosting
- Payment gateway
- Email delivery provider / SMTP
- WhatsApp destination and notification requirements
- Analytics property and Search Console ownership
- Product catalogue import format

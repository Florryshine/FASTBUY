# FASTBUY product requirements

FASTBUY is a single-vendor Nigerian online supermarket. FASTBUY manages the catalogue, pricing, inventory, fulfilment and customer support. Third-party seller onboarding is not part of this release.

## Customer experience

Home, search, department/category browsing, product detail, persistent basket, delivery checkout, Paystack payment, account registration/login, order history, guest order tracking, About, Vision/Mission/Goals, Businesses/Services, Contact, Privacy and Terms.

## Store operations

Protected admin, product/category management, image uploads, pricing, inventory, featured products, order processing, delivery zones and fees, customer/order support and basic operational visibility.

## External dependencies

A dedicated Supabase project for database/Auth/Storage; Paystack merchant account; deployment environment; external scheduled caller for pending order cleanup. Transactional email and WhatsApp notifications remain optional follow-on integrations.

## Decisions/content required before production

Official product catalogue, stock accuracy, delivery coverage and pricing, minimum order, fulfilment and substitution policy, returns/refunds, contact details, approved brand assets and final legal copy.

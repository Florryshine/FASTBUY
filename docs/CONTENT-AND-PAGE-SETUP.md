# FASTBUY — Route and content setup

FASTBUY is a standalone Next.js application. There is no WordPress page builder and no WooCommerce setup step.

## Customer routes
- / — homepage and merchandising
- /shop — all products, category filters and search
- /product/[slug] — product details
- /cart — persistent browser basket
- /checkout — delivery details and payment handoff (not live until backend integration)
- /account — customer authentication and order history (Supabase integration pending)
- /about and /contact — corporate information

## Store administration (to implement)
A protected admin area must manage categories, product details, images, prices, stock, featured products, orders, delivery zones and homepage content. Access must be enforced server-side using trusted roles; hiding an admin link is not authorization.

## Required business content
- Approved logo and brand assets
- Company profile, history, vision, mission, goals and values
- Official phone, email, WhatsApp and address
- Product catalogue with SKU, category, price, stock, unit, description and images
- Delivery areas, charges, minimum order and fulfilment policy
- Returns, refunds and unavailable-product policy
- Payment merchant account (credentials entered only in server environment)
- Social links and analytics property access

## Launch requirements
- Configure Supabase project, schema and Auth providers
- Connect product catalogue and product image storage
- Implement customer sign-in and protected admin
- Implement trusted order creation and inventory reservation
- Configure delivery pricing and serviceable locations
- Integrate Paystack initialization and server-side verification
- Configure transactional email and optional WhatsApp updates
- Test payment success, failure, cancellation and duplicate callbacks
- Test stock reduction, order status, mobile layouts, accessibility and backups
- Configure privacy, terms, HTTPS, analytics and Search Console

Do not accept real orders or payments until the server-side transaction lifecycle is implemented and tested.
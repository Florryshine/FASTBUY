<?php
if (!defined('ABSPATH')) { exit; }
get_header(); ?>
<div class="fb-container">
<section class="fb-hero"><div class="fb-hero-copy"><span class="fb-eyebrow"><?php esc_html_e('SHOP SMART. LIVE BETTER.','fastbuy'); ?></span>
<h1><?php esc_html_e('Everyday shopping, made easier.','fastbuy'); ?></h1>
<p><?php esc_html_e('Discover groceries and everyday essentials in one convenient place. Shop with FASTBUY and make more room for what matters.','fastbuy'); ?></p>
<a class="fb-button" href="<?php echo esc_url(function_exists('wc_get_page_permalink') ? wc_get_page_permalink('shop') : home_url('/shop/')); ?>"><?php esc_html_e('Shop now','fastbuy'); ?> →</a></div>
<div class="fb-hero-media"><div style="text-align:center;color:#0A192F"><div style="font-size:76px" aria-hidden="true">🛒</div><strong style="font-size:20px">FASTBUY</strong><div style="color:#687386">Your Everyday Shopping Partner</div></div></div></section>
<section class="fb-trust" aria-label="Shopping benefits">
<div class="fb-trust-item"><span class="fb-trust-icon">🛍️</span><div><strong>Easy shopping</strong><small>Browse at your pace</small></div></div>
<div class="fb-trust-item"><span class="fb-trust-icon">🔒</span><div><strong>Secure checkout</strong><small>Protected payment flow</small></div></div>
<div class="fb-trust-item"><span class="fb-trust-icon">🚚</span><div><strong>Delivery options</strong><small>Based on your location</small></div></div>
<div class="fb-trust-item"><span class="fb-trust-icon">💬</span><div><strong>Customer support</strong><small>Here to help</small></div></div></section>
<?php if (class_exists('WooCommerce')) : ?>
<section class="fb-section"><div class="fb-section-head"><div><span class="fb-eyebrow">Find what you need</span><h2>Shop by category</h2></div><a href="<?php echo esc_url(wc_get_page_permalink('shop')); ?>">View all products →</a></div><div class="fb-categories">
<?php $cats=get_terms(array('taxonomy'=>'product_cat','hide_empty'=>true,'number'=>6,'parent'=>0)); if (!is_wp_error($cats) && $cats) : foreach ($cats as $cat) : $thumb=get_term_meta($cat->term_id,'thumbnail_id',true); ?>
<a class="fb-category" href="<?php echo esc_url(get_term_link($cat)); ?>"><?php if ($thumb) { echo wp_get_attachment_image($thumb,'woocommerce_thumbnail',false,array('style'=>'width:54px;height:54px;object-fit:contain')); } else { echo '<span class="fb-category-icon" aria-hidden="true">🛒</span>'; } ?><strong><?php echo esc_html($cat->name); ?></strong></a>
<?php endforeach; else : foreach (array('Food & Staples','Fresh Food','Drinks','Snacks','Personal Care','Home Care') as $name) : ?><div class="fb-category"><span class="fb-category-icon">🛒</span><strong><?php echo esc_html($name); ?></strong></div><?php endforeach; endif; ?></div></section>
<section class="fb-section"><div class="fb-section-head"><div><span class="fb-eyebrow">Customer favourites</span><h2>Popular products</h2></div><a href="<?php echo esc_url(wc_get_page_permalink('shop')); ?>">Shop all →</a></div>
<div class="fb-products"><?php $popular=wc_get_products(array('status'=>'publish','limit'=>8,'orderby'=>'popularity','order'=>'DESC')); if ($popular) : foreach ($popular as $product) : ?>
<article class="fb-product"><a class="fb-product-image" href="<?php echo esc_url(get_permalink($product->get_id())); ?>"><?php echo wp_kses_post($product->get_image('woocommerce_thumbnail')); ?></a>
<h3><a href="<?php echo esc_url(get_permalink($product->get_id())); ?>"><?php echo esc_html($product->get_name()); ?></a></h3>
<div class="fb-price"><?php echo wp_kses_post($product->get_price_html()); ?></div>
<?php echo wp_kses_post(sprintf('<a href="%s" data-quantity="1" class="%s" %s>%s</a>',esc_url($product->add_to_cart_url()),esc_attr(implode(' ',array_filter(array('button','product_type_'.$product->get_type(),$product->is_purchasable() && $product->is_in_stock() ? 'add_to_cart_button' : '')))),wc_implode_html_attributes(array('data-product_id'=>$product->get_id(),'aria-label'=>$product->add_to_cart_description(),'rel'=>'nofollow')),esc_html($product->add_to_cart_text()))); ?>
</article>
<?php endforeach; else : ?><p class="fb-muted">Our products are being prepared. Please check back soon.</p><?php endif; ?></div></section>
<?php else : ?><section class="fb-section"><h2>Our store is getting ready</h2><p class="fb-muted">The product catalogue will appear here once the store is configured.</p></section><?php endif; ?>
<section class="fb-banner"><div><h2>Your everyday essentials, all in one place.</h2><p>Start exploring the FASTBUY store.</p></div><a class="fb-button" href="<?php echo esc_url(function_exists('wc_get_page_permalink') ? wc_get_page_permalink('shop') : home_url('/shop/')); ?>">Explore the store →</a></section>
</div><?php get_footer(); ?>

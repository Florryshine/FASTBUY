<?php if (!defined('ABSPATH')) { exit; } ?><!doctype html><html <?php language_attributes(); ?>><head><meta charset="<?php bloginfo('charset'); ?>"><meta name="viewport" content="width=device-width, initial-scale=1"><?php wp_head(); ?></head><body <?php body_class(); ?>><?php wp_body_open(); ?>
<div class="fb-topbar"><div class="fb-container"><span><?php esc_html_e('Your Everyday Shopping Partner','fastbuy'); ?></span><span><?php esc_html_e('Shop Smart. Live Better.','fastbuy'); ?></span></div></div>
<header class="fb-header"><div class="fb-container fb-header-main">
<a class="fb-logo" href="<?php echo esc_url(home_url('/')); ?>">FAST<span>BUY</span></a><?php fastbuy_search_form(); ?>
<div class="fb-actions"><a href="<?php echo esc_url(function_exists('wc_get_page_permalink') ? wc_get_page_permalink('myaccount') : wp_login_url()); ?>"><?php esc_html_e('Account','fastbuy'); ?></a><?php if (function_exists('wc_get_cart_url')) : ?><a href="<?php echo esc_url(wc_get_cart_url()); ?>"><?php printf(esc_html__('Cart (%d)','fastbuy'),fastbuy_cart_count()); ?></a><?php endif; ?></div>
<button class="fb-mobile-toggle" type="button" aria-expanded="false" aria-controls="fb-primary-nav"><?php esc_html_e('Menu','fastbuy'); ?></button></div>
<nav class="fb-nav" id="fb-primary-nav" aria-label="<?php esc_attr_e('Primary navigation','fastbuy'); ?>"><div class="fb-container">
<a href="<?php echo esc_url(function_exists('wc_get_page_permalink') ? wc_get_page_permalink('shop') : home_url('/shop/')); ?>"><?php esc_html_e('Shop All','fastbuy'); ?></a>
<a href="<?php echo esc_url(home_url('/about-fastbuy/')); ?>"><?php esc_html_e('About','fastbuy'); ?></a>
<a href="<?php echo esc_url(home_url('/vision-mission-goals/')); ?>"><?php esc_html_e('Our Vision','fastbuy'); ?></a>
<a href="<?php echo esc_url(home_url('/businesses-services/')); ?>"><?php esc_html_e('Businesses & Services','fastbuy'); ?></a>
<a href="<?php echo esc_url(home_url('/contact/')); ?>"><?php esc_html_e('Contact','fastbuy'); ?></a></div></nav></header><main id="main-content">

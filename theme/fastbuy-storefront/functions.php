<?php
if (!defined('ABSPATH')) { exit; }
function fastbuy_setup() {
    load_theme_textdomain('fastbuy', get_template_directory() . '/languages');
    add_theme_support('title-tag'); add_theme_support('post-thumbnails');
    add_theme_support('custom-logo', array('height'=>80,'width'=>240,'flex-height'=>true,'flex-width'=>true));
    add_theme_support('html5', array('search-form','comment-form','comment-list','gallery','caption','style','script'));
    add_theme_support('woocommerce'); add_theme_support('wc-product-gallery-zoom'); add_theme_support('wc-product-gallery-lightbox'); add_theme_support('wc-product-gallery-slider');
    register_nav_menus(array('primary'=>__('Primary navigation','fastbuy'),'footer'=>__('Footer navigation','fastbuy')));
}
add_action('after_setup_theme','fastbuy_setup');
function fastbuy_assets() { $theme=wp_get_theme(); wp_enqueue_style('fastbuy-style',get_stylesheet_uri(),array(),$theme->get('Version')); wp_enqueue_script('fastbuy-navigation',get_template_directory_uri().'/assets/js/navigation.js',array(),$theme->get('Version'),true); }
add_action('wp_enqueue_scripts','fastbuy_assets');
function fastbuy_search_form() { ?>
<form class="fb-search" role="search" method="get" action="<?php echo esc_url(home_url('/')); ?>">
<input type="search" name="s" placeholder="<?php esc_attr_e('Search groceries and everyday essentials…','fastbuy'); ?>" value="<?php echo esc_attr(get_search_query()); ?>">
<?php if (class_exists('WooCommerce')) : ?><input type="hidden" name="post_type" value="product"><?php endif; ?>
<button type="submit"><?php esc_html_e('Search','fastbuy'); ?></button></form><?php }
function fastbuy_cart_count() { return function_exists('WC') && WC()->cart ? (int) WC()->cart->get_cart_contents_count() : 0; }

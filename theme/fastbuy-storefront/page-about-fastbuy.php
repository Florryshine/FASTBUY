<?php
/**
 * Template Name: FASTBUY — About
 */
if (!defined('ABSPATH')) { exit; }
get_header(); ?>
<div class="fb-container fb-page"><span class="fb-eyebrow">WHO WE ARE</span><h1><?php the_title(); ?></h1>
<p class="fb-muted">Get to know FASTBUY SUPERMARKET LIMITED.</p>
<?php while (have_posts()) : the_post(); ?><div class="entry-content"><?php the_content(); ?></div><?php endwhile; ?>
<section class="fb-banner"><div><h2>Shop Smart. Live Better.</h2><p>Your Everyday Shopping Partner.</p></div><a class="fb-button" href="<?php echo esc_url(home_url('/shop/')); ?>">Explore the store →</a></section></div>
<?php get_footer(); ?>

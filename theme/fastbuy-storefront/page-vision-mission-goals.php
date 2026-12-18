<?php
/**
 * Template Name: FASTBUY — Vision, Mission & Goals
 */
if (!defined('ABSPATH')) { exit; }
get_header(); ?>
<div class="fb-container fb-page"><span class="fb-eyebrow">OUR DIRECTION</span><h1><?php the_title(); ?></h1>
<div class="fb-trust">
<div class="fb-trust-item"><div><strong>Our Vision</strong><small>Add FASTBUY's approved vision statement in the page editor.</small></div></div>
<div class="fb-trust-item"><div><strong>Our Mission</strong><small>Add FASTBUY's approved mission statement in the page editor.</small></div></div>
<div class="fb-trust-item"><div><strong>Our Goals</strong><small>Add FASTBUY's approved strategic goals in the page editor.</small></div></div>
<div class="fb-trust-item"><div><strong>Our Values</strong><small>Add FASTBUY's approved core values in the page editor.</small></div></div>
</div>
<?php while (have_posts()) : the_post(); ?><div class="entry-content fb-section"><?php the_content(); ?></div><?php endwhile; ?></div>
<?php get_footer(); ?>

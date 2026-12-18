<?php
/**
 * Template Name: FASTBUY — Businesses & Services
 */
if (!defined('ABSPATH')) { exit; }
get_header(); ?>
<div class="fb-container fb-page"><span class="fb-eyebrow">WHAT WE DO</span><h1><?php the_title(); ?></h1>
<p class="fb-muted">Explore FASTBUY's business divisions and services.</p>
<?php while (have_posts()) : the_post(); ?><div class="entry-content"><?php the_content(); ?></div><?php endwhile; ?>
</div><?php get_footer(); ?>

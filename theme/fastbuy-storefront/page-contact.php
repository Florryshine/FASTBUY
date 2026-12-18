<?php
/**
 * Template Name: FASTBUY — Contact
 */
if (!defined('ABSPATH')) { exit; }
get_header(); ?>
<div class="fb-container fb-page"><span class="fb-eyebrow">WE ARE HERE TO HELP</span><h1><?php the_title(); ?></h1>
<p class="fb-muted">Use the contact details and enquiry form configured by FASTBUY.</p>
<?php while (have_posts()) : the_post(); ?><div class="entry-content"><?php the_content(); ?></div><?php endwhile; ?>
<p class="fb-muted">For a secure, spam-protected enquiry form, install and configure a maintained WordPress form plugin. Add the approved business email, telephone, WhatsApp number and address to this page before launch.</p>
</div><?php get_footer(); ?>

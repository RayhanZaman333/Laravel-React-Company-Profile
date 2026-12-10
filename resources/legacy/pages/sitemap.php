<main id="main-content">
<?php tse_page_hero('Sitemap','Explore the TSE website.','Find company information, project scopes, contact details and website policies.','bi-diagram-3'); ?>
<section class="section"><div class="container">
  <?php tse_section_head('Website Directory','Find the information you need.'); ?>
  <div class="row g-4 justify-content-center">
    <div class="col-md-6"><div class="tse-sitemap-card reveal"><h2>Main Pages</h2><ul><?php foreach([''=>'Home','about'=>'About Us','services'=>'Services','projects'=>'Projects & Solutions','clients'=>'Clients & Industries','contact'=>'Contact Us','news'=>'News & Insights'] as $sitemapRoute=>$name): ?><li><a href="<?= tse_page($sitemapRoute) ?>"><?= tse_e($name) ?><i class="bi bi-arrow-up-right"></i></a></li><?php endforeach; ?></ul></div></div>
    <div class="col-md-6"><div class="tse-sitemap-card reveal"><h2>Services</h2><ul>
      <?php foreach($TSE_SERVICES as $slug=>$service): ?>
        <li><a href="<?= tse_page('services/'.$slug) ?>"><?= tse_e($service['title']) ?><i class="bi bi-arrow-up-right"></i></a></li>
      <?php endforeach; ?>
    </ul></div></div>
    <div class="col-md-6"><div class="tse-sitemap-card reveal"><h2>Project Details</h2><ul><?php foreach($TSE_PROJECTS as $project): ?><li><a href="<?= tse_page('projects/'.$project['slug']) ?>"><?= tse_e($project['title']) ?><i class="bi bi-arrow-up-right"></i></a></li><?php endforeach; ?></ul></div></div>
    <div class="col-md-6"><div class="tse-sitemap-card reveal"><h2>Website Information</h2><ul><li><a href="<?= tse_page('privacy') ?>">Privacy Policy<i class="bi bi-arrow-up-right"></i></a></li><li><a href="<?= tse_page('terms') ?>">Terms of Use<i class="bi bi-arrow-up-right"></i></a></li><li><a href="<?= tse_page('sitemap') ?>">Sitemap<i class="bi bi-arrow-up-right"></i></a></li></ul></div></div>
  </div>
</div></section></main>

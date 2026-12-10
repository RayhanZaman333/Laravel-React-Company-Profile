<main id="main-content">
<?php tse_page_hero('Projects', 'Digital products built for purpose.', 'Explore business applications, mobile platforms, workflow automation, digital commerce and analytics solutions.', 'bi-window-stack'); ?>
<section class="section tse-product-section">
  <div class="container">
    <?php tse_section_head('Projects & Solutions', 'Digital solutions for modern business.', 'Explore solutions designed around reliable workflows, intuitive experiences and useful business information.'); ?>
    <div class="tse-project-principles row g-3 mb-5">
      <div class="col-md-4"><div class="tse-project-principle reveal"><span><i class="bi bi-bounding-box"></i></span><div><strong>Purposeful Architecture</strong><p>Software structures aligned with users, data and workflows.</p></div></div></div>
      <div class="col-md-4"><div class="tse-project-principle reveal"><span><i class="bi bi-window-stack"></i></span><div><strong>Clear Digital Experience</strong><p>Simple, accessible interfaces for efficient everyday work.</p></div></div></div>
      <div class="col-md-4"><div class="tse-project-principle reveal"><span><i class="bi bi-arrows-angle-expand"></i></span><div><strong>Ready to Evolve</strong><p>Maintainable platforms that can grow with business needs.</p></div></div></div>
    </div>
    <?php $requested = $_GET['service'] ?? ''; $activeService = is_string($requested) && isset($TSE_SERVICES[$requested]) ? $requested : 'All'; ?>
    <div id="project-catalog" class="tse-service-filter-shell">
      <div class="tse-service-filter-heading"><div><span class="eyebrow"><span></span>EXPLORE BY SERVICE</span><h3>Find your next digital solution.</h3></div><p id="solution-count" aria-live="polite"><?= count($activeService === 'All' ? $TSE_PROJECTS : tse_service_projects($activeService)) ?> projects</p></div>
      <div class="project-filter tse-product-filters tse-service-filters" role="group" aria-label="Filter projects by service">
        <?php $categories = ['All'=>['title'=>'All Projects','icon'=>'bi-grid','projects'=>array_column($TSE_PROJECTS,'slug')]] + $TSE_SERVICES; foreach($categories as $key=>$category): $selected=$activeService===$key; ?>
          <a href="<?= tse_e(tse_projects_url($key==='All'?'':$key)) ?>" class="filter-btn <?= $selected?'active':'' ?>" data-filter="<?= tse_e($key) ?>" aria-pressed="<?= $selected?'true':'false' ?>" role="button"><i class="bi <?= tse_e($category['icon']) ?>" aria-hidden="true"></i><span><?= tse_e($category['title']) ?></span><small><?= count($category['projects']) ?></small></a>
        <?php endforeach; ?>
      </div>
    </div>
    <div class="tse-product-list" id="project-grid" data-active-service="<?= tse_e($activeService) ?>">
      <?php foreach($TSE_PROJECTS as $i=>$p): $serviceKeys=tse_project_services($p['slug']); $shown=$activeService==='All'||in_array($activeService,$serviceKeys,true); ?>
      <div class="tse-isotope-item" data-filter-item="<?= tse_e(implode(' ',$serviceKeys)) ?>" <?= $shown?'':'hidden' ?>>
      <article class="tse-product-row">
        <span class="tse-product-index" aria-hidden="true"><?= sprintf('%02d', $i+1) ?></span>
        <div class="row align-items-stretch g-4 g-lg-5">
          <div class="col-lg-5 <?= $i % 2 ? 'order-lg-2':'' ?>">
            <a class="tse-product-art" href="<?= tse_page('projects/'.$p['slug']) ?>" aria-label="Explore <?= tse_e($p['title']) ?>">
              <img src="<?= tse_asset('images/'.$p['image']) ?>" alt="<?= tse_e($p['title']) ?> — software and business technology" loading="lazy">
              <span class="product-art-action"><i class="bi bi-arrow-up-right"></i></span>
            </a>
          </div>
          <div class="col-lg-7 <?= $i % 2 ? 'order-lg-1':'' ?>">
            <div class="tse-product-copy h-100 d-flex flex-column justify-content-center"><span class="eyebrow"><span></span><?= tse_e($p['label'] ?? $p['category']) ?></span>
              <h3><?= tse_e($p['title']) ?></h3><p><?= tse_e($p['summary']) ?></p>
              <div class="tse-product-features">
                <?php foreach(array_slice($p['scope'],0,4) as $feature): ?>
                  <span><i class="bi bi-check-circle-fill"></i><?= tse_e(ucfirst($feature)) ?></span>
                <?php endforeach; ?>
              </div>
              <a class="btn btn-primary-tse align-self-start" href="<?= tse_page('projects/'.$p['slug']) ?>">View Project Details <i class="bi bi-arrow-up-right"></i></a>
            </div>
          </div>
        </div>
      </article>
      </div>
      <?php endforeach; ?>
    </div>
    <div class="no-results" id="no-projects" hidden>No matching solutions. Try a different category.</div>
  </div>
</section>
<?php tse_cta('Your business challenge deserves a tailored solution.', 'Explore the possibilities with TSE’s team, from the initial brief to a defined implementation approach.'); ?>
</main>

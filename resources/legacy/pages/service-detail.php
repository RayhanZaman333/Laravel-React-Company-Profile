<main id="main-content">
<?php
$slug = $serviceMatch[1] ?? '';
$service = $serviceDetail;
tse_page_hero('Services', $service['title'], $service['short'], $service['icon']);
?>
<section class="section tse-service-detail-intro">
  <div class="container">
    <div class="row g-5 align-items-center">
      <div class="col-lg-6 reveal">
        <span class="eyebrow"><span></span><?= tse_e($service['kicker']) ?></span>
        <h2 class="tse-editorial-title">Purposeful technology. Thoughtful engineering.</h2>
        <p class="tse-editorial-lead"><?= tse_e($service['intro']) ?></p>
        <p>From the initial brief through product design and testing, our focus is on building technology that supports clear business goals and stays practical for the people using it.</p>
        <div class="tse-service-detail-actions">
          <a class="btn btn-primary-tse" href="<?= tse_page('contact') ?>">Discuss This Service <i class="bi bi-arrow-up-right"></i></a>
          <a class="inline-link" href="#service-projects">See Related Projects <i class="bi bi-arrow-right"></i></a>
        </div>
      </div>
      <div class="col-lg-6 reveal">
        <figure class="tse-service-detail-media">
          <img src="<?= tse_asset('images/services/'.$service['image']) ?>" alt="Illustration of <?= tse_e($service['title']) ?>" loading="lazy">
          <figcaption>Built around business requirements, user experience and dependable delivery.</figcaption>
        </figure>
      </div>
    </div>
  </div>
</section>

<section class="section section-tint">
  <div class="container">
    <?php tse_section_head('Core Capabilities','What this service can include.', 'Every delivery is scoped to the operational needs, users and systems involved.'); ?>
    <div class="row g-4 justify-content-center">
      <?php foreach($service['focus'] as $focus): ?>
        <div class="col-md-6 col-xl-3">
          <article class="tse-service-feature reveal h-100">
            <div class="tse-feature-icon"><i class="bi <?= tse_e($focus[2]) ?>"></i></div>
            <h3><?= tse_e($focus[0]) ?></h3>
            <p><?= tse_e($focus[1]) ?></p>
          </article>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <?php tse_section_head('Potential Applications','Digital experiences for real operating needs.', 'Business applications and workflows supported through this service.'); ?>
    <div class="row g-3 justify-content-center">
      <?php foreach($service['usecases'] as $case): ?>
        <div class="col-sm-6 col-lg-3"><div class="tse-service-usecase reveal h-100"><i class="bi bi-check-circle"></i><strong><?= tse_e($case) ?></strong></div></div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section tse-service-process-section section-tint">
  <div class="container">
    <?php tse_section_head('How We Deliver','A clear approach to better outcomes.', 'From requirements through a supported rollout, TSE takes a structured and collaborative approach.'); ?>
    <div class="tse-service-process-grid">
      <?php foreach($service['process'] as $i=>$step): ?>
        <article class="tse-service-process-step reveal">
          <span><?= sprintf('%02d',$i+1) ?></span><strong><?= tse_e($step) ?></strong>
        </article>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<?php $relatedProjects = tse_service_projects($slug); ?>
<section class="section tse-service-projects" id="service-projects">
  <div class="container">
    <div class="tse-related-project-heading">
      <div><span class="eyebrow"><span></span>RELATED PROJECTS</span><h2>Explore <?= tse_e($service['title']) ?> projects.</h2><p>Discover the software solutions connected to this service and explore their features, interface previews and technology.</p></div>
      <div class="tse-slider-controls" data-slider-controls hidden><button type="button" data-project-prev aria-label="Previous projects" aria-controls="service-project-track"><i class="bi bi-arrow-left" aria-hidden="true"></i><span class="tse-slider-symbol" aria-hidden="true">←</span></button><button type="button" data-project-next aria-label="Next projects" aria-controls="service-project-track"><i class="bi bi-arrow-right" aria-hidden="true"></i><span class="tse-slider-symbol" aria-hidden="true">→</span></button></div>
    </div>
    <?php if($relatedProjects): ?>
      <div class="tse-service-project-track" id="service-project-track" data-project-slider role="region" aria-label="Related projects carousel" tabindex="0">
        <?php foreach($relatedProjects as $related): ?>
          <div class="tse-service-project-slide"><?php tse_project_card($related); ?></div>
        <?php endforeach; ?>
      </div>
      <div class="tse-service-slider-footer"><span class="tse-slider-position" data-slider-position aria-live="polite"><?= count($relatedProjects) ?> related projects</span><a class="btn btn-primary-tse" href="<?= tse_e(tse_projects_url($slug)) ?>">View All Projects <i class="bi bi-arrow-up-right"></i></a></div>
    <?php else: ?><p>Explore our complete project catalogue for other solution areas.</p><a class="btn btn-primary-tse" href="<?= tse_page('projects') ?>">View All Projects <i class="bi bi-arrow-up-right"></i></a><?php endif; ?>
  </div>
</section>

<section class="section section-tint">
  <div class="container">
    <?php tse_section_head('Explore More TSE Services','Connected capabilities for connected businesses.'); ?>
    <div class="row g-3">
      <?php foreach($TSE_SERVICES as $otherSlug=>$other): if($otherSlug === $slug) continue; ?>
        <div class="col-md-6 col-xl-4">
          <a href="<?= tse_page('services/'.$otherSlug) ?>" class="tse-service-related reveal">
            <span><i class="bi <?= tse_e($other['icon']) ?>"></i></span><strong><?= tse_e($other['title']) ?></strong><i class="bi bi-arrow-up-right"></i>
          </a>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<?php tse_cta('Let’s build the right solution for your team.', 'Share your goals and TSE can help outline a practical digital delivery approach.'); ?>
</main>
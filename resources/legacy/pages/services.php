<main id="main-content">
<?php tse_page_hero('Services', 'Practical digital solutions for modern businesses.', 'TSE helps teams plan, build and improve the mobile apps, software systems, automation tools and web platforms they use every day.', 'bi-layers'); ?>

<section class="section tse-services-intro">
  <div class="container">
    <?php tse_section_head('OUR SERVICES', 'Engineering your next digital advantage.', 'Explore TSE’s four primary service areas, each designed around clear requirements, intuitive experiences and long-term usefulness.'); ?>
    <div class="row g-4 justify-content-center">
      <?php foreach($TSE_SERVICES as $slug=>$service): ?>
        <div class="col-md-6">
          <article class="tse-service-showcase reveal h-100">
            <a class="tse-service-art" href="<?= tse_page('services/'.$slug) ?>" aria-label="<?= tse_e($service['title']) ?>">
              <img src="<?= tse_asset('images/services/'.$service['image']) ?>" alt="Technology illustration representing <?= tse_e($service['title']) ?>" loading="lazy">
              <span class="tse-service-art-icon"><i class="bi <?= tse_e($service['icon']) ?>"></i></span>
            </a>
            <div class="tse-service-content">
              <span class="eyebrow"><span></span><?= tse_e($service['kicker']) ?></span>
              <h3><a href="<?= tse_page('services/'.$slug) ?>"><?= tse_e($service['title']) ?></a></h3>
              <p><?= tse_e($service['intro']) ?></p>
              <div class="tse-service-topics">
                <?php foreach(array_slice($service['usecases'],0,3) as $use): ?><span><?= tse_e($use) ?></span><?php endforeach; ?>
              </div>
              <a class="inline-link" href="<?= tse_page('services/'.$slug) ?>">Explore Service <i class="bi bi-arrow-right"></i></a>
            </div>
          </article>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section section-tint">
  <div class="container">
    <?php tse_section_head('Our Process','A structured path from idea to launch.', 'A practical delivery sequence based on TSE’s published Plan → Build → Launch approach.'); ?>
    <div class="row g-4 justify-content-center">
      <?php foreach([
        ['bi-search','Discover','Understand users, workflows and the real business problem.'],
        ['bi-diagram-3','Map','Define screens, data, modules and operational priorities.'],
        ['bi-code-slash','Build','Develop the selected app, software platform or automation tool.'],
        ['bi-check2-circle','Test','Validate usability, data flow and key real-world scenarios.'],
        ['bi-rocket-takeoff','Launch','Deploy, support and improve the product after release.']
      ] as $step): ?>
        <div class="col-sm-6 col-xl">
          <article class="tse-service-step reveal h-100">
            <span><i class="bi <?= $step[0] ?>"></i></span><h3><?= $step[1] ?></h3><p><?= $step[2] ?></p>
          </article>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>
<?php tse_cta('Need a solution designed for your workflow?', 'Tell us the challenge and we can explore the right digital product approach.'); ?>
</main>
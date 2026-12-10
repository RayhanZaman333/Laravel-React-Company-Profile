<?php
/** Data-driven, original product showcase inspired by REVE's section-based layout. */
$gallery = $project['gallery'] ?? [];
$modules = $project['modules'] ?? [];
$stories = $project['stories'] ?? [];
$tech = $project['technologies'] ?? [];
$phases = $project['process'] ?? [];
?>
<main id="main-content" class="tse-solution-page">
  <section class="tse-solution-hero" style="--solution-color:<?= tse_e($project['accent']) ?>;--solution-accent:<?= tse_e($project['accent2']) ?>">
    <div class="container">
      <nav class="breadcrumb-line tse-solution-crumb" aria-label="Breadcrumb">
        <a href="<?= tse_page() ?>">Home</a><i class="bi bi-chevron-right"></i>
        <a href="<?= tse_page('projects') ?>">Projects</a><i class="bi bi-chevron-right"></i>
        <span aria-current="page"><?= tse_e($project['short']) ?></span>
      </nav>
      <div class="row g-5 align-items-center">
        <div class="col-lg-6">
          <div class="tse-solution-hero-copy reveal">
            <div class="tse-solution-category"><i class="bi <?= tse_e($project['icon']) ?>"></i><?= tse_e($project['label']) ?></div>
            <h1><?= tse_e($project['title']) ?></h1>
            <h2><?= tse_e($project['tagline']) ?></h2>
            <p><?= tse_e($project['summary']) ?></p><?php if(!empty($project['client'])): ?><p>Client: <?= tse_e($project['client']) ?></p><?php endif; ?><?php if(!empty($project['url'])&&\App\Support\Content::safeLink($project['url'])): ?><a href="<?= tse_e($project['url']) ?>" target="_blank" rel="noopener noreferrer">Visit project website</a><?php endif; ?>
            <div class="tse-project-service-links" aria-label="Related services"><?php foreach(tse_project_services($project['slug']) as $key): ?><a href="<?= tse_page('services/'.$key) ?>"><?= tse_e($TSE_SERVICES[$key]['title']) ?></a><?php endforeach; ?></div><div class="tse-solution-audience"><i class="bi bi-people"></i><span>Designed for <?= tse_e(lcfirst($project['audience'])) ?></span></div>
            <div class="tse-solution-actions">
              <a href="<?= tse_page('contact') ?>" class="btn btn-primary-tse">Request a Demo <i class="bi bi-arrow-up-right"></i></a>
              <a href="#solution-features" class="btn btn-ghost-tse">Explore Features <i class="bi bi-arrow-down"></i></a>
            </div>
          </div>
        </div>
        <div class="col-lg-6">
          <figure class="tse-solution-hero-visual reveal">
            <div class="tse-solution-image-wrap"><img src="<?= tse_asset('images/'.$project['image']) ?>" alt="Illustrative <?= tse_e($project['title']) ?> dashboard interface" width="1200" height="760" fetchpriority="high"></div>
            <figcaption><i class="bi bi-stars"></i> Concept interface preview — actual screens vary by implementation</figcaption>
          </figure>
        </div>
      </div>
    </div>
  </section>
  <nav class="tse-solution-subnav" aria-label="Solution page sections">
    <div class="container tse-solution-subnav-inner">
      <a href="#solution-overview">Overview</a>
      <a href="#solution-features">Core Modules</a>
      <a href="#solution-interface">Interface Preview</a>
      <a href="#solution-capabilities">Capabilities</a>
      <a href="#solution-technology">Technology</a>
      <a href="#solution-delivery">Delivery</a>
    </div>
  </nav>
  <section class="section tse-solution-overview" id="solution-overview">
    <div class="container">
      <div class="row align-items-center g-5">
        <div class="col-lg-6 order-lg-2">
          <div class="tse-solution-section-copy reveal"><span class="eyebrow"><span></span>THE SOLUTION AT A GLANCE</span><h2>About <?= tse_e($project['short']) ?></h2><p class="tse-solution-lead"><?= tse_e($project['description']) ?></p><div class="tse-solution-checks">
          <?php foreach($project['outcomes'] as $value): ?><div><i class="bi bi-check-circle-fill"></i><span><?= tse_e($value) ?></span></div><?php endforeach; ?>
          </div></div>
        </div>
        <div class="col-lg-6 order-lg-1"><figure class="tse-solution-visual-card reveal"><img src="<?= tse_asset('images/'.($gallery[1]['image']??$project['image'])) ?>" width="1200" height="760" loading="lazy" alt="Illustrative workspace view for <?= tse_e($project['title']) ?>"><figcaption>One connected workspace, illustrated</figcaption></figure></div>
      </div>
    </div>
  </section>
  <section class="section tse-solution-modules section-tint" id="solution-features">
    <div class="container">
      <?php tse_section_head('FEATURED SOLUTIONS & MODULES','A connected set of capabilities.','Explore the areas that can be configured for your team, processes and business priorities.'); ?>
      <div class="row g-4">
        <?php foreach($modules as $n=>$module): ?>
          <div class="col-md-6 col-xl-4"><article class="tse-solution-module reveal">
            <div class="tse-solution-module-icon"><i class="bi <?= tse_e($module[2]) ?>"></i></div>
            <span class="tse-module-number"><?= sprintf('%02d',$n+1) ?></span>
            <h3><?= tse_e($module[0]) ?></h3><p><?= tse_e($module[1]) ?></p>
          </article></div>
        <?php endforeach; ?>
      </div>
    </div>
  </section>
  <section class="section tse-solution-showcase" id="solution-interface">
    <div class="container">
      <?php tse_section_head('A CLOSER LOOK','Explore the product experience.','Switch between sample interface views to see how information can be organized across the solution.'); ?>
      <div class="tse-solution-tabs reveal" role="tablist" aria-label="<?= tse_e($project['short']) ?> interface preview">
        <?php foreach($gallery as $i=>$shot): ?>
          <button type="button" role="tab" id="product-tab-<?= $i ?>" class="tse-solution-tab <?= $i===0?'is-active':'' ?>" data-shot-tab="<?= $i ?>" aria-selected="<?= $i===0?'true':'false' ?>" aria-controls="product-panel-<?= $i ?>" tabindex="<?= $i===0?'0':'-1' ?>"><span><?= sprintf('%02d',$i+1) ?></span><?= tse_e($shot['title']) ?></button>
        <?php endforeach; ?>
      </div>
      <div class="tse-solution-gallery reveal">
        <?php foreach($gallery as $i=>$shot): ?>
          <div class="tse-solution-gallery-panel <?= $i===0?'is-active':'' ?>" role="tabpanel" id="product-panel-<?= $i ?>" aria-labelledby="product-tab-<?= $i ?>" <?= $i===0?'':'hidden' ?>>
            <div class="tse-solution-gallery-media"><img src="<?= tse_asset('images/'.$shot['image']) ?>" width="1200" height="760" loading="lazy" alt="Illustrative <?= tse_e($shot['title']) ?> interface for <?= tse_e($project['short']) ?>"></div>
            <div class="tse-solution-gallery-description"><div><span>SCREEN <?= sprintf('%02d',$i+1) ?> / <?= sprintf('%02d',count($gallery)) ?></span><h3><?= tse_e($shot['title']) ?></h3><p><?= tse_e($shot['description']) ?></p></div><small>Illustrative UI — not an actual client system screenshot</small></div>
          </div>
        <?php endforeach; ?>
      </div>
    </div>
  </section>
  <section class="section tse-solution-stories section-tint" id="solution-capabilities">
    <div class="container">
      <div class="tse-solution-stories-heading text-center reveal"><span class="eyebrow"><span></span>BUILT FOR DAY-TO-DAY OPERATIONS</span><h2>Designed around the work behind the screen.</h2><p>Useful software connects clear interfaces with practical processes, governance and actionable information.</p></div>
      <?php foreach($stories as $i=>$story): ?>
        <div class="row g-5 align-items-center tse-solution-story <?= $i%2?'tse-solution-story-reverse':'' ?>">
          <div class="col-lg-6 <?= $i%2?'order-lg-2':'' ?>"><figure class="tse-solution-visual-card reveal"><img src="<?= tse_asset('images/'.($gallery?($gallery[($i+1)%count($gallery)]['image']??$project['image']):$project['image'])) ?>" width="1200" height="760" loading="lazy" alt="Illustration of <?= tse_e($story[0]) ?>"><figcaption><?= tse_e($story[0]) ?> — concept illustration</figcaption></figure></div>
          <div class="col-lg-6 <?= $i%2?'order-lg-1':'' ?>"><div class="tse-solution-story-copy reveal"><span class="tse-story-number">0<?= $i+1 ?> / WHY IT MATTERS</span><h3><?= tse_e($story[0]) ?></h3><p><?= tse_e($story[1]) ?></p><ul><?php foreach($story[2] as $benefit): ?><li><i class="bi bi-arrow-right-circle-fill"></i><?= tse_e($benefit) ?></li><?php endforeach; ?></ul></div></div>
        </div>
      <?php endforeach; ?>
    </div>
  </section>
  <section class="section tse-solution-tech" id="solution-technology">
    <div class="container">
      <div class="row g-4 align-items-start">
        <div class="col-lg-4"><div class="tse-solution-tech-intro reveal"><span class="eyebrow"><span></span>TECHNOLOGY & ARCHITECTURE</span><h2>Built on a flexible technical foundation.</h2><p>A representative technology stack shows possible frontend, backend, data and integration choices. The final stack should be confirmed during technical assessment.</p><span class="tse-tech-disclaimer"><i class="bi bi-info-circle"></i> Reference options, not verified technologies from a delivered client project.</span></div></div>
        <div class="col-lg-8"><div class="row g-3">
          <?php $techIcons=['Frontend'=>'bi-window-stack','Backend'=>'bi-hdd-network','Data'=>'bi-database','Integration'=>'bi-plug']; foreach($tech as $group=>$items): ?>
            <div class="col-md-6"><article class="tse-solution-tech-card reveal"><div class="tse-tech-card-header"><span><i class="bi <?= tse_e($techIcons[$group]??'bi-layers') ?>"></i></span><h3><?= tse_e($group) ?></h3></div><div class="tse-tech-tags"><?php foreach($items as $item): ?><span><?= tse_e($item) ?></span><?php endforeach; ?></div></article></div>
          <?php endforeach; ?>
        </div></div>
      </div>
    </div>
  </section>
  <section class="section section-tint tse-solution-delivery" id="solution-delivery">
    <div class="container">
      <?php tse_section_head('IMPLEMENTATION APPROACH','From business requirements to a working solution.','A practical delivery path keeps stakeholders involved as the software is scoped, built and introduced.'); ?>
      <div class="row g-4 tse-solution-steps">
        <?php foreach($phases as $i=>$phase): ?><div class="col-md-6 col-xl-3"><article class="tse-solution-step reveal"><span><?= sprintf('%02d',$i+1) ?></span><h3><?= tse_e($phase) ?></h3><p><?= tse_e(['Clarify users, objectives and success criteria.','Translate agreed needs into tested workflows.','Validate data, integrations, security and usability.','Support adoption and continuous improvement.'][$i] ?? 'Review and validate the next step.') ?></p></article></div><?php endforeach; ?>
      </div>
    </div>
  </section>
  <section class="section tse-solution-related"><div class="container">
    <?php tse_section_head('EXPLORE MORE','Related business solutions.','Explore other platforms that can complement your requirements.'); ?>
    <div class="row g-4">
    <?php $others=0; foreach($TSE_PROJECTS as $other): if($other['slug']===$project['slug']) continue; ?>
      <div class="col-md-6 col-xl-4"><?php tse_project_card($other); ?></div>
      <?php if(++$others>=3) break; endforeach; ?>
    </div>
    <div class="text-center mt-5"><a class="tse-solution-all-link" href="<?= tse_page('projects') ?>">View all solutions <i class="bi bi-arrow-up-right"></i></a></div>
  </div></section>
  <?php tse_cta('Ready to discuss '. $project['short'] .' for your organization?', 'Share your requirements and we can explore the right modules, integration approach and delivery plan together.'); ?>
</main>

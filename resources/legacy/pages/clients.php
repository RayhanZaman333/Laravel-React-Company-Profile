<main id="main-content">
<?php tse_page_hero('Clients', 'Technology shaped by people and organizations.', 'From growing businesses to established operational teams, we build solutions around the requirements of the people who use them.', 'bi-people'); ?>
<section class="section tse-clients-section"><div class="container">
  <?php tse_section_head('Client Sectors', 'Different industries. Shared ambition.', 'Business environments where reliable software, digital platforms and efficient workflows can make a difference.'); ?>
  <div class="tse-client-wall row g-3 g-lg-4">
  <?php foreach($TSE_SECTORS as $sector): ?>
    <div class="col-6 col-md-4 col-lg-3">
      <article class="tse-client-tile reveal h-100">
        <span class="tse-client-mark"><i class="bi <?= tse_e($sector['icon']) ?>"></i></span>
        <h3><?= tse_e($sector['title']) ?></h3>
      </article>
    </div>
  <?php endforeach; ?>
  </div>
  
</div></section>
<section class="section section-tint"><div class="container">
  <?php tse_section_head('How We Collaborate','Partnership is a process, not a hand-off.','Collaborative discovery, transparent milestones and useful feedback help transform an idea into a dependable digital product.'); ?>
  <div class="row g-4">
  <?php foreach([
    ['bi-chat-square-text','Listen First','Clarify goals and review the existing processes before deciding on technology.'],
    ['bi-diagram-3','Plan Together','Map screens, workflows, integrations and delivery priorities with stakeholders.'],
    ['bi-kanban','Build with Visibility','Review progress and test practical scenarios as the solution develops.'],
    ['bi-arrow-repeat','Support Long-Term','Plan enhancements and respond to changing business and user needs.']
  ] as $x): ?>
    <div class="col-md-6 col-xl-3"><article class="feature-card reveal h-100"><span class="feature-icon"><i class="bi <?= $x[0] ?>"></i></span><h3><?= $x[1] ?></h3><p><?= $x[2] ?></p></article></div>
  <?php endforeach; ?>
  </div>
</div></section>
<section class="section"><div class="container">
  <div class="row g-5 align-items-center">
    <div class="col-lg-6 reveal">
      <div class="tse-clients-graphic"><img src="<?= tse_asset('images/services/web-platforms.jpg') ?>" alt="Illustration of connected digital teams and business systems" loading="lazy"></div>
    </div>
    <div class="col-lg-6 reveal">
      <span class="eyebrow"><span></span>WORKING WITH TSE</span>
      <h2 class="tse-editorial-title">Solutions aligned to your organization’s way of working.</h2>
      <p class="tse-editorial-lead">No two organizations work exactly alike. The right digital product should account for workflows, teams, data and goals from the beginning.</p>
      <p>Whether your team needs a service portal, a mobile tool or a connected business system, our approach emphasizes clear requirements, practical features and dependable support.</p>
      <a href="<?= tse_page('contact') ?>" class="btn btn-primary-tse mt-3">Discuss an Opportunity <i class="bi bi-arrow-up-right"></i></a>
    </div>
  </div>
</div></section>
<?php tse_cta('Let’s build what your team needs next.', 'Share the business goal, and TSE can help explore a suitable solution approach.'); ?>
</main>
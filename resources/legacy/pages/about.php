<main id="main-content">
<?php tse_page_hero('About TSE', 'Designing software around business reality.', 'Since 2014, TSE has developed software systems and digital experiences with a focus on usability, practical delivery and long-term value.', 'bi-buildings'); ?>

<section class="section tse-about-story">
  <div class="container">
    <div class="row align-items-center g-5">
      <div class="col-lg-6">
        <div class="tse-media-stage reveal">
          <img src="<?= tse_asset('images/services/custom-software.jpg') ?>" alt="Software engineering and platform architecture" loading="lazy">
          <div class="media-stage-caption"><strong>2014</strong><span>Established in Dhaka<br>Building purposeful digital solutions</span></div>
        </div>
      </div>
      <div class="col-lg-6">
        <div class="reveal">
          <span class="eyebrow"><span></span>WHO WE ARE</span>
          <h2 class="tse-editorial-title">Engineering solutions for people and processes.</h2>
          <p class="tse-editorial-lead">The Software Engineers Ltd. develops mobile applications, custom software, business automation and web platforms for organizations seeking useful, scalable digital experiences.</p>
          <p>Our approach begins with the people and processes behind an application. We look at how information travels, which decisions matter and what needs to improve—then shape the technology around those realities.</p>
          <p>Our work connects discovery, workflow mapping, design, engineering and ongoing improvement. Each step keeps the end user's needs and the organization's goals in focus.</p>
          <a class="btn btn-primary-tse mt-3" href="<?= tse_page('projects') ?>">Explore our solutions <i class="bi bi-arrow-up-right"></i></a>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section section-tint tse-about-trust">
  <div class="container">
    <?php tse_section_head('What We Do', 'Digital expertise with a business-first mindset.', 'Connected capabilities for dependable software experiences, clear digital communication and long-term operational progress.'); ?>
    <div class="row g-4 justify-content-center align-items-stretch">
      <?php foreach([
        ['bi-code-slash','Custom Software','Maintainable software systems tailored to business workflows, structured data and reporting.'],
        ['bi-phone','Mobile Applications','User-focused mobile experiences for customers, field teams and everyday services.'],
        ['bi-window-stack','Web Platforms','Responsive websites, business portals and selected digital commerce experiences.'],
        ['bi-gear-wide-connected','Business Automation','Smarter day-to-day operations with digital workflows, approvals and integrated information.']
      ] as $x): ?>
      <div class="col-md-6 col-xl-3 d-flex"><article class="tse-capability-card reveal h-100"><span class="tse-capability-icon"><i class="bi <?= $x[0] ?>"></i></span><h3><?= $x[1] ?></h3><p><?= $x[2] ?></p></article></div>
      <?php endforeach; ?>
    </div>
  </div>
</section>

<section class="section tse-about-essentials">
  <div class="container">
    <div class="tse-essentials-shell">
      <div class="tse-essentials-intro">
        <span class="eyebrow"><span></span>THE TSE APPROACH</span>
        <h2>Plan deliberately.<br>Build reliably.<br>Improve continuously.</h2>
      </div>
      <div class="tse-essentials-items">
        <div><i class="bi bi-diagram-3"></i><strong>Connected Thinking</strong><p>Business goals, workflows and technical decisions considered together.</p></div>
        <div><i class="bi bi-code-slash"></i><strong>Practical Engineering</strong><p>Clean application structure, useful interfaces and integrated information.</p></div>
        <div><i class="bi bi-arrow-repeat"></i><strong>Long-term Value</strong><p>Products designed for continued refinement as needs change.</p></div>
      </div>
    </div>
  </div>
</section>

<section class="section tse-about-approach">
  <div class="container">
    <div class="row g-5 align-items-center">
      <div class="col-lg-5 reveal"><span class="eyebrow"><span></span>HOW WE WORK</span><h2 class="tse-editorial-title">From a clear brief to a dependable product.</h2><p>Software is most useful when teams understand what they need and why they need it. TSE's delivery method is structured to support collaboration at every stage.</p><a class="inline-link" href="<?= tse_page('contact') ?>">Discuss your requirements <i class="bi bi-arrow-right"></i></a></div>
      <div class="col-lg-7"><div class="tse-step-list">
      <?php foreach([
        ['01','Discover','Understand the users, operating environment, goals and constraints.'],
        ['02','Design','Translate requirements into workflows, interfaces and a practical implementation plan.'],
        ['03','Develop','Build clean, maintainable software and integrate relevant systems.'],
        ['04','Validate','Review real workflows, test quality and refine the experience.'],
        ['05','Improve','Support rollout and plan improvements based on real usage.']
      ] as $step): ?>
        <article class="tse-step-row reveal"><span><?= $step[0] ?></span><div><h3><?= $step[1] ?></h3><p><?= $step[2] ?></p></div><i class="bi bi-arrow-up-right"></i></article>
      <?php endforeach; ?>
      </div></div>
    </div>
  </div>
</section>

<section class="section section-dark tse-about-direction">
  <div class="container">
    <?php tse_section_head('Our Direction', 'Clarity, craftsmanship and continuous improvement.', 'A reliable digital product should make day-to-day work simpler while remaining ready for future needs.'); ?>
    <div class="row g-4">
      <div class="col-lg-6"><article class="tse-direction-card reveal h-100"><div class="direction-icon"><i class="bi bi-stars"></i></div><span>VISION</span><h3>Useful technology that people can trust.</h3><p>Help organizations work with greater clarity and confidence through thoughtfully built digital products.</p></article></div>
      <div class="col-lg-6"><article class="tse-direction-card reveal h-100"><div class="direction-icon"><i class="bi bi-bullseye"></i></div><span>MISSION</span><h3>Turn business challenges into practical systems.</h3><p>Bring planning, engineering and support together to create maintainable solutions that serve real users.</p></article></div>
    </div>
  </div>
</section>
<?php tse_cta('Let’s shape your next digital solution.', 'Share your business goals and let us explore what the right product could look like.'); ?>
</main>

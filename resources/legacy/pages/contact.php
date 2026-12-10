<main id="main-content">
<?php tse_page_hero('Contact', 'Let’s start a conversation.', 'Connect with The Software Engineers Ltd. to discuss your next software system, mobile application or digital experience.', 'bi-chat-square-dots'); ?>
<section class="section tse-contact-section"><div class="container">
  <div class="row g-4 align-items-stretch">
    <div class="col-lg-5"><aside class="contact-aside reveal h-100">
      <span class="eyebrow"><span></span>LET'S CONNECT</span>
      <h2>Ideas are better when we build them together.</h2>
      <p>Tell us about your goals, existing process or product requirements. We’ll help you identify a useful way forward.</p>
      <div class="contact-line"><span><i class="bi bi-telephone"></i></span><div><small>Telephone</small><a href="tel:<?= tse_e(preg_replace('/[^+0-9]/','',tse_phone())) ?>"><?= tse_e(tse_phone()) ?></a></div></div>
      <div class="contact-line"><span><i class="bi bi-envelope"></i></span><div><small>Email</small><a href="mailto:<?= tse_e(tse_email()) ?>"><?= tse_e(tse_email()) ?></a></div></div>
      <div class="contact-line"><span><i class="bi bi-geo-alt"></i></span><div><small>Office</small><strong><?= tse_e(tse_place()) ?></strong></div></div>
      <div class="contact-social">
        <span>Connect with TSE</span>
        <div class="footer-social" aria-label="Find TSE on social platforms">
          <?php foreach(tse_social_links() as $social): ?>
            <a href="<?= tse_e($social[2]) ?>" rel="noopener noreferrer" target="_blank" title="Find TSE on <?= tse_e($social[1]) ?>" aria-label="Find TSE on <?= tse_e($social[1]) ?>"><i class="bi <?= tse_e($social[0]) ?>"></i></a>
          <?php endforeach; ?>
        </div>
      </div>
    </aside></div>
    <div class="col-lg-7"><div class="contact-form-wrap reveal h-100">
      <span class="eyebrow"><span></span>PROJECT ENQUIRY</span><h2>Tell us about your project.</h2>
      <?php if (!empty($formSuccess)): ?><div class="alert alert-success" role="status">Your enquiry was submitted. We’ll review it and respond using the details you provided.</div><?php endif; ?>
      <?php if (!empty($formError)): ?><div class="alert alert-warning" role="alert"><?= tse_e($formError) ?></div><?php endif; ?>
      <form method="post" action="<?= tse_page('site/enquiry') ?>" class="row g-3" id="contact-form">
        <input type="hidden" name="_token" value="<?= tse_e(csrf_token()) ?>">
        <div class="visually-hidden"><label>Website<input name="website" type="text" tabindex="-1" autocomplete="off"></label></div>
        <div class="col-md-6"><label class="form-label" for="tse-name">Your name *</label><input id="tse-name" name="name" required maxlength="120" class="form-control" placeholder="Full name" value="<?= tse_e($_POST['name']??'') ?>"></div>
        <div class="col-md-6"><label class="form-label" for="tse-email">Email address *</label><input id="tse-email" name="email" required type="email" class="form-control" placeholder="you@company.com" value="<?= tse_e($_POST['email']??'') ?>"></div>
        <div class="col-md-6"><label class="form-label" for="tse-company">Company</label><input id="tse-company" name="company" maxlength="150" class="form-control" placeholder="Organization name" value="<?= tse_e($_POST['company']??'') ?>"></div>
        <div class="col-md-6"><label class="form-label" for="tse-service">Interested in</label><select id="tse-service" name="service" class="form-select"><option value="">Select a service</option><?php foreach(['Custom Software Development','Mobile App Development','Business Process Automation','Web Platforms & Digital Experiences','Other'] as $x): ?><option value="<?= tse_e($x) ?>" <?= ($_POST['service']??'')===$x?'selected':'' ?>><?= tse_e($x) ?></option><?php endforeach; ?></select></div>
        <div class="col-12"><label class="form-label" for="tse-message">Project overview *</label><textarea id="tse-message" name="message" required minlength="15" maxlength="4000" class="form-control" rows="6" placeholder="Describe your workflow, goals or project requirements..."><?= tse_e($_POST['message']??'') ?></textarea></div>
        <div class="col-12"><button class="btn btn-primary-tse" type="submit">Send Enquiry <i class="bi bi-arrow-right"></i></button><p class="form-help">Your enquiry is saved securely for our team. You can also email us directly.</p></div>
      </form>
    </div></div>
  </div>
</div></section>
<section class="section section-tint tse-location-section" id="location"><div class="container">
  <?php tse_section_head('Visit Our Office','Find The Software Engineers in Dhaka.','Our Banasree, Rampura location is shown using a Google Maps address search.'); ?>
  <div class="row g-4 align-items-stretch">
    <div class="col-lg-4"><aside class="tse-location-info reveal h-100"><span class="eyebrow"><span></span>TSE HEAD OFFICE</span><h3>Dhaka, Bangladesh</h3><p><?= tse_e(tse_place()) ?></p><a class="btn btn-primary-tse" href="https://www.google.com/maps/search/?api=1&query=<?= rawurlencode(tse_setting('map_location',tse_place())) ?>" target="_blank" rel="noopener noreferrer">Open in Google Maps <i class="bi bi-box-arrow-up-right"></i></a></aside></div>
    <div class="col-lg-8"><div class="tse-map-frame reveal"><iframe title="Map of The Software Engineers Ltd. at Banasree, Rampura, Dhaka" src="https://www.google.com/maps?q=<?= rawurlencode(tse_setting('map_location',tse_place())) ?>&amp;output=embed" width="100%" height="425" style="border:0" loading="lazy" referrerpolicy="no-referrer-when-downgrade" allowfullscreen></iframe></div></div>
  </div>
</div></section>
</main>

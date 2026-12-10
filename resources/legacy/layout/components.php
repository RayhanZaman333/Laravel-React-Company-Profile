<?php
function tse_page_hero(string $eyebrow,string $title,string $summary,string $icon='bi-boxes'): void {
  global $pageKey, $project, $serviceDetail, $CMS_PAGE;
  $cfg=$CMS_PAGE??[];
  if(empty($serviceDetail)&&empty($project)){ $eyebrow=$cfg['eyebrow']?:$eyebrow; $title=$cfg['heading']?:$title; $summary=$cfg['summary']?:$summary; }
  $artMap = [
    'about'=>'hero/tse-custom-software.jpg',
    'services'=>'hero/tse-custom-software.jpg',
    'projects'=>'hero/tse-business-automation.jpg',
    'clients'=>'hero/tse-web-platforms.jpg',
    'contact'=>'hero/tse-mobile-apps.jpg',
    'privacy'=>'hero/tse-web-platforms.jpg',
    'terms'=>'hero/tse-custom-software.jpg',
    'sitemap'=>'hero/tse-business-automation.jpg'
  ];
  $art = $artMap[$pageKey ?? ''] ?? 'hero/tse-custom-software.jpg';
  if (!empty($serviceDetail)) $art = 'hero/'.$serviceDetail['banner'];
  if (!empty($project)) {
    $projectMap = [
      'mobile'=>'hero/tse-mobile-apps.jpg',
      'software'=>'hero/tse-custom-software.jpg',
      'web'=>'hero/tse-web-platforms.jpg',
      'automation'=>'hero/tse-business-automation.jpg',
      'analytics'=>'hero/tse-custom-software.jpg'
    ];
    $art = $projectMap[$project['category']] ?? 'hero/tse-custom-software.jpg';
  }
  if(empty($serviceDetail)&&empty($project)&&!empty($cfg['banner']))$art=$cfg['banner'];
  ?>
  <section class="page-hero tse-inner-banner" style="--inner-banner:url('<?= tse_asset('images/'.$art) ?>')">
    <div class="container tse-banner-container">
      <?php if($cfg['show_breadcrumb']??true): ?><div class="breadcrumb-line">
        <a href="<?= tse_page() ?>">Home</a><i class="bi bi-chevron-right"></i>
        <?php if (!empty($project)): ?><a href="<?= tse_page('projects') ?>">Projects</a><i class="bi bi-chevron-right"></i><?php endif; ?>
        <?php if (!empty($serviceDetail)): ?><a href="<?= tse_page('services') ?>">Services</a><i class="bi bi-chevron-right"></i><?php endif; ?>
        <span><?= tse_e($eyebrow) ?></span>
      </div>
      <?php endif; ?><div class="row align-items-center g-4">
        <div class="col-lg-7 col-xl-6 tse-banner-copy">
          <span class="eyebrow"><span></span><?= tse_e($eyebrow) ?></span>
          <?php if($cfg['show_title']??true): ?><h1><?= tse_e($title) ?></h1><?php endif; ?><?php if($cfg['show_summary']??true): ?><p><?= tse_e($summary) ?></p><?php endif; ?><?php if($cfg['show_button']??false): [$href,$target]=tse_link($cfg); ?><a class="btn btn-primary-tse" href="<?= tse_e($href) ?>"<?= $target ?>><?= tse_e($cfg['button_title']) ?></a><?php endif; ?>
        </div>
      </div>
    </div>
  </section>
<?php }
function tse_section_head(string $eyebrow,string $title,string $summary=''): void { ?>
<div class="section-heading reveal"><span class="eyebrow"><span></span><?= tse_e($eyebrow) ?></span><h2><?= tse_e($title) ?></h2><?php if($summary): ?><p><?= tse_e($summary) ?></p><?php endif; ?></div>
<?php }
function tse_project_card(array $p): void { ?>
<article class="project-card reveal" data-category="<?= tse_e($p['category']) ?>">
  <a class="project-img" href="<?= tse_page('projects/'.$p['slug']) ?>" aria-label="View <?= tse_e($p['title']) ?> details"><img src="<?= tse_asset('images/'.$p['image']) ?>" alt="Illustration of <?= tse_e($p['title']) ?>" loading="lazy"><span class="img-arrow"><i class="bi bi-arrow-up-right"></i></span></a>
  <div class="project-content"><span class="project-tag"><?= tse_e($p['label'] ?? $p['category']) ?></span><h3><a href="<?= tse_page('projects/'.$p['slug']) ?>"><?= tse_e($p['title']) ?></a></h3><p><?= tse_e($p['summary']) ?></p><a class="inline-link" href="<?= tse_page('projects/'.$p['slug']) ?>">View Project Details <i class="bi bi-arrow-right"></i></a></div>
</article>
<?php }
function tse_cta(string $title,string $desc): void { ?>
<section class="cta-section"><div class="container"><div class="cta-inner reveal"><div><span class="eyebrow"><span></span>LET'S BUILD BETTER</span><h2><?= tse_e($title) ?></h2><p><?= tse_e($desc) ?></p></div><a class="btn btn-white" href="<?= tse_page('contact') ?>">Discuss Your Project <i class="bi bi-arrow-up-right"></i></a></div></div></section>
<?php }

function tse_social_links(): array {return array_values(array_filter(tse_setting('socials',[]),fn($s)=>is_array($s)&&count($s)>=3&&\App\Support\Content::safeLink($s[2])));}

function tse_news_card(array $n,bool $featured=false):void { ?>
<article class="v2-news-card <?= $featured?'v2-featured-news':'' ?> reveal"><a class="v2-news-image" href="<?= tse_page('news/'.$n['slug']) ?>"><img src="<?= tse_image($n['image']) ?>" alt="<?= tse_e($n['title']) ?>" loading="lazy"><span class="v2-news-arrow"><i class="bi bi-arrow-up-right"></i></span></a><div class="v2-news-copy"><div class="v2-news-meta"><span class="v2-news-category"><?= tse_e($n['category']) ?></span><time datetime="<?= tse_e($n['published_on']) ?>"><?= tse_e(date('M d, Y',strtotime($n['published_on']))) ?></time></div><h3><a href="<?= tse_page('news/'.$n['slug']) ?>"><?= tse_e($n['title']) ?></a></h3><p><?= tse_e($n['excerpt']) ?></p><div class="v2-tags"><?php foreach($n['tags']??[] as $tag): ?><span><?= tse_e($tag) ?></span><?php endforeach; ?></div><a class="inline-link mt-auto" href="<?= tse_page('news/'.$n['slug']) ?>">Read full article <i class="bi bi-arrow-right"></i></a></div></article>
<?php }

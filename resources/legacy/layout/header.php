<?php
require __DIR__ . '/seo.php';
$isHome = ($pageKey ?? '') === 'home';
$isMissing = ($pageKey ?? '') === '404';
?>
<!DOCTYPE html>
<html lang="en-BD">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= tse_e($seoTitle) ?></title>
<meta name="description" content="<?= tse_e($seoDesc) ?>">
<meta name="robots" content="<?= ($isMissing||($CMS_PAGE['noindex']??false)) ? 'noindex,follow' : 'index,follow,max-image-preview:large' ?>">
<meta name="theme-color" content="#0759d4">
<link rel="icon" type="image/png" href="<?= tse_image(tse_setting('favicon')) ?>">
<?php if ($isHome): ?><link rel="preload" as="image" href="<?= tse_asset('images/hero/tse-custom-software.jpg') ?>" fetchpriority="high"><?php endif; ?>
<link rel="canonical" href="<?= tse_e($seoUrl) ?>">
<meta property="og:type" content="<?= !empty($newsDetail)?'article':'website' ?>">
<meta property="og:site_name" content="<?= tse_e(tse_name()) ?>">
<meta property="og:title" content="<?= tse_e($seoTitle) ?>">
<meta property="og:description" content="<?= tse_e($seoDesc) ?>">
<meta property="og:url" content="<?= tse_e($seoUrl) ?>">
<meta property="og:image" content="<?= tse_e($seoOgImage) ?>">
<meta property="og:image:alt" content="<?= tse_e($pageTitle ?: 'TSE software and digital technology services') ?>">
<meta property="og:locale" content="en_BD">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="<?= tse_e($seoTitle) ?>">
<meta name="twitter:description" content="<?= tse_e($seoDesc) ?>">
<meta name="twitter:image" content="<?= tse_e($seoOgImage) ?>">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="<?= tse_asset('css/style.css') ?>?v=4.0.0" rel="stylesheet">
<link href="<?= tse_asset('css/tse-rev2.css') ?>?v=4.1.0" rel="stylesheet">
<link href="<?= tse_asset('css/tse-rev3.css') ?>?v=4.0.0" rel="stylesheet">
<link href="<?= tse_asset('css/tse-rev4.css') ?>?v=4.0.0" rel="stylesheet">
<link href="<?= tse_asset('css/tse-products.css') ?>?v=6.0.0" rel="stylesheet">
<link href="<?= tse_asset('css/tse-cms-v2.css') ?>?v=2.0" rel="stylesheet">
<noscript><style>.tse-preloader{display:none!important}.reveal{opacity:1!important;transform:none!important}</style></noscript>
<script type="application/ld+json"><?= $seoJson ?></script>
</head>
<body class="<?= $isHome?'is-home':'is-inner' ?>">
<?php if(tse_layout('header')['show_preloader']??true): ?><div class="tse-preloader" id="preloader" aria-label="Loading website" role="status">
  <span class="tse-preloader-mark"><img src="<?= tse_image(tse_setting('logo')) ?>" alt="" width="190" height="105"></span>
  <span class="loading-ring" aria-hidden="true"></span>
</div>
<?php endif; ?><a class="skip-link" href="#main-content">Skip to main content</a>
<?php require __DIR__.'/navbar.php'; ?>

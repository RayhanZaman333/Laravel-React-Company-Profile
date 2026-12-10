<?php
/**
 * SEO/AEO metadata and truthful structured data for visible TSE content.
 * Do not add ratings, reviews, named clients, completed engagements or FAQ
 * structured data without verifiable, publicly displayed evidence.
 */
$seoPageDescriptions = [
    'home' => 'The Software Engineers Ltd. (TSE) develops custom business software, mobile applications, workflow automation and web platforms in Bangladesh.',
    'about' => 'Learn about The Software Engineers Ltd., its software engineering approach, service capabilities and focus on practical, maintainable digital products.',
    'services' => 'Explore TSE software development services: custom software, mobile apps, business process automation and web platform development.',
    'projects' => 'Explore TSE solution categories including ERP, HRM and payroll, CRM, accounting, inventory, POS, DMS, e-commerce, project management and business intelligence.',
    'clients' => 'Explore the industries and business teams that benefit from TSE mobile applications, custom software, web platforms and process automation.',
    'contact' => 'Contact The Software Engineers Ltd. in Dhaka about mobile app development, custom software, business automation or web platforms.',
    'privacy' => 'Learn what information the TSE website enquiry form collects and how to contact The Software Engineers Ltd. about data questions.',
    'terms' => 'Terms governing the use of The Software Engineers Ltd. website, service information and enquiries.',
    'sitemap' => 'Browse the main pages, services and solution areas of The Software Engineers Ltd. website.',
    '404' => 'The requested page could not be found on The Software Engineers Ltd. website.'
];
$seoDesc = $seoPageDescriptions[$pageKey ?? 'home'] ?? $seoPageDescriptions['home'];
if (!empty($serviceDetail)) {
    $seoDesc = $serviceDetail['title'] . ' by TSE: ' . $serviceDetail['short'] . ' Learn about capabilities, applications and delivery.';
}
if (!empty($project)) {
    $seoDesc = $project['title'] . ': ' . $project['summary'] . ' Explore modules, interface previews, technology options and delivery approach.';
}
if(!empty($newsDetail))$seoDesc=$newsDetail['excerpt'];
$seoSite = rtrim(tse_setting('site_url','https://tsebd.com/'),'/').'/';
if(empty($serviceDetail)&&empty($project)&&empty($newsDetail)&&!empty($CMS_PAGE['seo_description']))$seoDesc=$CMS_PAGE['seo_description'];
$seoRoute = ($route ?? 'home') === 'home' ? '' : trim((string)$route, '/');
$seoUrl = $seoSite . $seoRoute;
$seoTitle = (($pageTitle ?? '') !== '') ? $pageTitle . ' | ' . tse_name() : tse_name() . ' | Custom Software, Mobile Apps & Digital Platforms';
if(!empty($CMS_PAGE['seo_title'])&&empty($serviceDetail)&&empty($project)&&empty($newsDetail))$seoTitle=$CMS_PAGE['seo_title'];
$seoImagePath = 'images/hero/tse-custom-software.jpg';
if (($pageKey ?? '') === 'home') $seoImagePath = 'images/hero/tse-custom-software.jpg';
if (($pageKey ?? '') === 'clients') $seoImagePath = 'images/hero/tse-web-platforms.jpg';
if (($pageKey ?? '') === 'projects') $seoImagePath = 'images/hero/tse-business-automation.jpg';
if (($pageKey ?? '') === 'contact') $seoImagePath = 'images/hero/tse-mobile-apps.jpg';
if (!empty($serviceDetail['banner'])) $seoImagePath = 'images/hero/' . $serviceDetail['banner'];
if (!empty($project['image'])) $seoImagePath = 'images/' . $project['image'];
$seoOgImage = $seoSite . 'assets/' . $seoImagePath;
if(!empty($newsDetail))$seoOgImage=tse_image($newsDetail['image']);
$schemaOrg = [
    '@type' => 'Organization',
    '@id' => $seoSite . '#organization',
    'name' => tse_name(),
    'alternateName' => 'TSE',
    'url' => $seoSite,
    'logo' => tse_image(tse_setting('logo')),
    'description' => tse_setting('seo_description',$seoPageDescriptions['home']),
    'foundingDate' => '2014',
    'email' => tse_email(),
    'telephone' => tse_phone(),
    'address' => ['@type' => 'PostalAddress', 'addressLocality' => 'Dhaka', 'addressCountry' => 'BD']
];
$schemaWebSite = [
    '@type' => 'WebSite',
    '@id' => $seoSite . '#website',
    'name' => tse_name(),
    'url' => $seoSite,
    'publisher' => ['@id' => $seoSite . '#organization'],
    'inLanguage' => 'en'
];
$schemaWebPage = [
    '@type' => ($pageKey ?? '') === 'contact' ? 'ContactPage' : 'WebPage',
    '@id' => $seoUrl . '#webpage',
    'url' => $seoUrl,
    'name' => $seoTitle,
    'description' => $seoDesc,
    'inLanguage' => 'en',
    'isPartOf' => ['@id' => $seoSite . '#website'],
    'about' => ['@id' => $seoSite . '#organization'],
    'primaryImageOfPage' => $seoOgImage
];
$schemaGraph = [$schemaOrg, $schemaWebSite, $schemaWebPage];
if(!empty($newsDetail))$schemaGraph[]=['@type'=>'Article','headline'=>$newsDetail['title'],'description'=>$newsDetail['excerpt'],'datePublished'=>$newsDetail['published_on'],'image'=>$seoOgImage,'mainEntityOfPage'=>$seoUrl,'author'=>['@id'=>$seoSite.'#organization'],'publisher'=>['@id'=>$seoSite.'#organization']];
$crumbs = [['name' => 'Home', 'url' => $seoSite]];
if (!empty($serviceDetail)) {
    $crumbs[] = ['name' => 'Services', 'url' => $seoSite . 'services'];
    $crumbs[] = ['name' => $serviceDetail['title'], 'url' => $seoUrl];
} elseif (!empty($project)) {
    $crumbs[] = ['name' => 'Projects', 'url' => $seoSite . 'projects'];
    $crumbs[] = ['name' => $project['title'], 'url' => $seoUrl];
} elseif (!empty($newsDetail)) {
 $crumbs[]=['name'=>'News & Insights','url'=>tse_page('news')];$crumbs[]=['name'=>$newsDetail['title'],'url'=>$seoUrl];
} elseif ($seoRoute !== '') {
    $crumbs[] = ['name' => $pageTitle ?: ucwords(str_replace('-', ' ', $seoRoute)), 'url' => $seoUrl];
}
if (count($crumbs) > 1) {
    $schemaGraph[] = [
        '@type' => 'BreadcrumbList',
        '@id' => $seoUrl . '#breadcrumb',
        'itemListElement' => array_map(
            static fn($c, $i) => ['@type'=>'ListItem','position'=>$i+1,'name'=>$c['name'],'item'=>$c['url']],
            $crumbs, array_keys($crumbs)
        )
    ];
}
if (!empty($serviceDetail)) {
    $schemaGraph[] = [
        '@type' => 'Service',
        '@id' => $seoUrl . '#service',
        'name' => $serviceDetail['title'],
        'serviceType' => $serviceDetail['title'],
        'description' => $serviceDetail['intro'],
        'url' => $seoUrl,
        'provider' => ['@id' => $seoSite . '#organization'],
        'areaServed' => ['@type' => 'Country', 'name' => 'Bangladesh']
    ];
}
if (($pageKey ?? '') === 'projects' && empty($project)) {
    $schemaGraph[] = [
        '@type' => 'ItemList',
        'name' => 'TSE Business Software Solutions',
        'itemListElement' => array_map(
            static fn($p, $i) => [
                '@type' => 'ListItem',
                'position' => $i + 1,
                'name' => $p['title'],
                'url' => $seoSite . 'projects/' . $p['slug']
            ],
            $TSE_PROJECTS,
            array_keys($TSE_PROJECTS)
        )
    ];
}
if (($pageKey ?? '') === 'services' && empty($serviceDetail)) {
    $schemaGraph[] = [
        '@type' => 'ItemList',
        'name' => 'TSE Software Services',
        'itemListElement' => array_map(
            static fn($slug, $item, $i) => [
                '@type'=>'ListItem','position'=>$i+1, 'name'=>$item['title'], 'url'=>$seoSite . 'services/' . $slug
            ],
            array_keys($TSE_SERVICES), array_values($TSE_SERVICES), array_keys(array_values($TSE_SERVICES))
        )
    ];
}
$seoJson = json_encode(
    ['@context'=>'https://schema.org', '@graph'=>$schemaGraph],
    JSON_UNESCAPED_SLASHES|JSON_UNESCAPED_UNICODE|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT
);

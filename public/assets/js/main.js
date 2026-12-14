(() => {
 const start=()=>{
 if(window.__TSE_LEGACY_STARTED)return;
 window.__TSE_LEGACY_STARTED=true;
  'use strict';
  const $ = (selector, root = document) => root.querySelector(selector);
  const $$ = (selector, root = document) => [...root.querySelectorAll(selector)];
  const preloader = $('#preloader');
  const hideLoader = () => preloader?.classList.add('is-hidden');
  window.addEventListener('load', hideLoader, { once: true });
  setTimeout(hideLoader, 2000);

  const header = $('#site-header');
  const backTop = $('#back-to-top');
  const onScroll = () => {
    header?.classList.toggle('scrolled', window.scrollY > 30);
    backTop?.classList.toggle('visible', window.scrollY > 350);
  };
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();
  backTop?.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));

  // Responsive Services menu: desktop flyout, mobile in-flow accordion.
  const toggle = $('#menu-toggle');
  const nav = $('#main-navigation');
  const megaWrap = $('#services-nav');
  const megaToggle = $('#services-toggle');
  const mobileNav = window.matchMedia('(max-width: 991.98px)');
  const closeMega = () => {
    megaWrap?.classList.remove('is-open');
    megaToggle?.setAttribute('aria-expanded', 'false');
  };
  const syncNavAccessibility = () => {
    if (!nav) return;
    nav.inert = mobileNav.matches && !nav.classList.contains('open');
  };
  const closeNav = () => {
    nav?.classList.remove('open');
    toggle?.setAttribute('aria-expanded', 'false');
    toggle?.setAttribute('aria-label', 'Open navigation');
    document.body.classList.remove('tse-nav-is-open');
    closeMega();
    syncNavAccessibility();
  };
  const openNav = () => {
    if (!nav) return;
    nav.classList.add('open');
    toggle?.setAttribute('aria-expanded', 'true');
    toggle?.setAttribute('aria-label', 'Close navigation');
    document.body.classList.add('tse-nav-is-open');
    syncNavAccessibility();
    nav.scrollTop = 0;
  };
  megaToggle?.addEventListener('click', event => {
    event.preventDefault();
    const willOpen = !megaWrap?.classList.contains('is-open');
    megaWrap?.classList.toggle('is-open', willOpen);
    megaToggle?.setAttribute('aria-expanded', String(willOpen));
  });
  toggle?.addEventListener('click', () => {
    if (nav?.classList.contains('open')) closeNav();
    else openNav();
  });
  $$('a[href]', nav || document).forEach(a => a.addEventListener('click', closeNav));
  document.addEventListener('pointerdown', event => {
    if (megaWrap && !megaWrap.contains(event.target)) closeMega();
    if (mobileNav.matches && nav?.classList.contains('open') &&
        !nav.contains(event.target) && !toggle?.contains(event.target)) closeNav();
  });
  document.addEventListener('keydown', event => {
    if (event.key !== 'Escape') return;
    const wasOpen = nav?.classList.contains('open');
    closeNav();
    if (wasOpen) toggle?.focus();
  });
  megaWrap?.addEventListener('mouseleave', () => {
    if (!mobileNav.matches && !megaWrap.contains(document.activeElement)) closeMega();
  });
  const handleBreakpoint = () => {
    closeNav();
    syncNavAccessibility();
  };
  if (typeof mobileNav.addEventListener === 'function') mobileNav.addEventListener('change', handleBreakpoint);
  else mobileNav.addListener(handleBreakpoint);
  syncNavAccessibility();

  // Shared scroll reveal. Do not animate on reduced-motion devices.
  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const reveals = $$('.reveal');
  if (!reduceMotion && 'IntersectionObserver' in window) {
    const observer = new IntersectionObserver(entries => entries.forEach(entry => {
      if (entry.isIntersecting) { entry.target.classList.add('is-visible'); observer.unobserve(entry.target); }
    }), { threshold: .11, rootMargin: '0px 0px -32px 0px' });
    reveals.forEach(el => observer.observe(el));
  } else reveals.forEach(el => el.classList.add('is-visible'));

  // Homepage full-screen slider: no other sections on the homepage.
  const hero = $('[data-hero-slider]');
  if (hero) {
    const slides = $$('.hero-slide', hero);
    const dots = $$('[data-slide]', hero);
    const next = $('#hero-next');
    const prev = $('#hero-prev');
    const number = $('#slide-now');
    const progress = $('#progress-fill');
    const delay = 5300;
    let current = 0, timer = null, progressStart = 0, paused = false, elapsed = 0, animFrame = null;
    const setSlide = (i, reset = true) => {
      current = (i + slides.length) % slides.length;
      slides.forEach((slide, index) => {
        const selected = index === current;
        slide.classList.toggle('is-active', selected);
        slide.setAttribute('aria-hidden', String(!selected));
        if (selected) slide.removeAttribute('inert'); else slide.setAttribute('inert', '');
      });
      dots.forEach((dot, index) => {
        const selected = index === current;
        dot.classList.toggle('active', selected);
        dot.setAttribute('aria-selected', String(selected));
      });
      if (number) number.textContent = String(current + 1).padStart(2, '0');
      if (reset) { elapsed = 0; progressStart = performance.now(); }
      if (progress && reduceMotion) progress.style.width = `${(current + 1) * 100 / slides.length}%`;
    };
    const advance = () => { setSlide(current + 1); };
    const animation = time => {
      if (!paused && !reduceMotion) {
        const completed = (elapsed + (time - progressStart)) / delay;
        if (progress) progress.style.width = `${Math.min(completed, 1) * 100}%`;
        if (completed >= 1) advance();
      }
      animFrame = requestAnimationFrame(animation);
    };
    const pause = () => {
      if (paused) return;
      paused = true;
      elapsed += performance.now() - progressStart;
    };
    const resume = () => {
      if (!paused) return;
      paused = false;
      progressStart = performance.now();
    };
    dots.forEach(dot => dot.addEventListener('click', () => setSlide(Number(dot.dataset.slide))));
    next?.addEventListener('click', () => setSlide(current + 1));
    prev?.addEventListener('click', () => setSlide(current - 1));
    hero.addEventListener('mouseenter', pause);
    hero.addEventListener('mouseleave', resume);
    hero.addEventListener('focusin', pause);
    hero.addEventListener('focusout', e => { if (!hero.contains(e.relatedTarget)) resume(); });
    hero.addEventListener('keydown', e => {
      if (e.key === 'ArrowLeft') setSlide(current - 1);
      if (e.key === 'ArrowRight') setSlide(current + 1);
    });
    document.addEventListener('visibilitychange', () => { if (document.hidden) pause(); else resume(); });
    setSlide(0);
    if (!reduceMotion) animFrame = requestAnimationFrame(animation);
  }

  // Service filters: preserve original project rows, with optional licensed Isotope.
  const grid = $('#project-grid');
  const filters = $$('.tse-service-filters [data-filter]');
  if (grid && filters.length) {
    const items = $$('[data-filter-item]', grid);
    const empty = $('#no-projects');
    const count = $('#solution-count');
    let active = grid.dataset.activeService || 'All';
    const matches = item => active === 'All' || item.dataset.filterItem.split(/\s+/).includes(active);
    let iso = null;
    if (typeof window.Isotope === 'function') {
      items.forEach(item => { item.hidden = false; });
      grid.classList.add('is-isotope');
      iso = new window.Isotope(grid, { itemSelector: '.tse-isotope-item', layoutMode: 'vertical', transitionDuration: reduceMotion ? 0 : '0.35s', filter: matches });
      if ('ResizeObserver' in window) {
        const resize = new ResizeObserver(() => iso.layout());
        items.forEach(item => resize.observe(item));
      }
      window.addEventListener('load', () => iso.layout());
    }
    const render = (animate = false) => {
      const shown = items.filter(matches);
      filters.forEach(filter => {
        const selected = filter.dataset.filter === active;
        filter.classList.toggle('active', selected);
        filter.setAttribute('aria-pressed', String(selected));
      });
      if (iso) iso.arrange({ filter: matches });
      else items.forEach(item => {
        const show = matches(item);
        const wasHidden = item.hidden;
        item.hidden = !show;
        if (show && animate && wasHidden && !reduceMotion && item.animate) item.animate([{opacity:0, transform:'translateY(12px)'},{opacity:1,transform:'translateY(0)'}],{duration:300,easing:'ease-out'});
      });
      count.textContent = `${shown.length} of ${items.length} projects`;
      empty.hidden = shown.length > 0;
    };
    const select = (filter, push = true) => {
      active = filter.dataset.filter;
      render(true);
      if (push) history.pushState(null, '', filter.href);
    };
    filters.forEach(filter => {
      filter.addEventListener('click', event => {
        if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
        event.preventDefault();
        select(filter);
      });
      filter.addEventListener('keydown', event => { if (event.key === ' ') { event.preventDefault(); select(filter); } });
    });
    window.addEventListener('popstate', () => {
      const value = new URLSearchParams(location.search).get('service');
      select(filters.find(filter => filter.dataset.filter === value) || filters[0], false);
    });
    render();
  }

  // Native horizontal project carousel, with swipe, arrows and keyboard support.
  $$('[data-project-slider]').forEach(track => {
    const section = track.closest('.tse-service-projects');
    const slides = $$('.tse-service-project-slide', track);
    const controls = $('[data-slider-controls]', section);
    const prev = $('[data-project-prev]', section);
    const next = $('[data-project-next]', section);
    const position = $('[data-slider-position]', section);
    if (!slides.length) return;
    const stride = () => slides.length > 1 ? slides[1].offsetLeft - slides[0].offsetLeft : slides[0].offsetWidth;
    const refresh = () => {
      const max = Math.max(0,track.scrollWidth - track.clientWidth);
      controls.hidden = max <= 2;
      prev.disabled = track.scrollLeft <= 2;
      next.disabled = track.scrollLeft >= max - 2;
      const first = Math.max(0, Math.round(track.scrollLeft / Math.max(1,stride())));
      const visible = slides.filter(slide => slide.offsetLeft - slides[0].offsetLeft < track.scrollLeft + track.clientWidth - 4 && slide.offsetLeft - slides[0].offsetLeft + slide.offsetWidth > track.scrollLeft + 4);
      position.textContent = `${first+1}–${Math.min(slides.length,first+visible.length)} of ${slides.length} projects`;
    };
    const move = direction => track.scrollBy({left:direction*stride(),behavior:reduceMotion?'instant':'smooth'});
    prev.addEventListener('click',()=>move(-1));
    next.addEventListener('click',()=>move(1));
    track.addEventListener('scroll',refresh,{passive:true});
    track.addEventListener('keydown',event => {
      if (event.target !== track || !['ArrowLeft','ArrowRight','Home','End'].includes(event.key)) return;
      event.preventDefault();
      if (event.key==='Home'||event.key==='End') track.scrollTo({left:event.key==='Home'?0:track.scrollWidth,behavior:reduceMotion?'instant':'smooth'});
      else move(event.key==='ArrowLeft'?-1:1);
    });
    if ('ResizeObserver' in window) new ResizeObserver(refresh).observe(track);
    else window.addEventListener('resize',refresh);
    refresh();
  });

  // Accessible product interface tabs, with roving keyboard focus.
  const shotTabs = $$('[data-shot-tab]');
  if (shotTabs.length) {
    const changeShot = (nextIndex, focus = false) => {
      const count = shotTabs.length;
      const selectedIndex = ((nextIndex % count) + count) % count;
      shotTabs.forEach((tab, index) => {
        const active = index === selectedIndex;
        tab.classList.toggle('is-active', active);
        tab.setAttribute('aria-selected', String(active));
        tab.tabIndex = active ? 0 : -1;
        const panel = document.getElementById(tab.getAttribute('aria-controls'));
        if (panel) { panel.hidden = !active; panel.classList.toggle('is-active', active); }
      });
      if (focus) shotTabs[selectedIndex].focus();
    };
    shotTabs.forEach((tab, index) => {
      tab.addEventListener('click', () => changeShot(index));
      tab.addEventListener('keydown', event => {
        if (!['ArrowRight', 'ArrowLeft', 'ArrowUp', 'ArrowDown', 'Home', 'End'].includes(event.key)) return;
        event.preventDefault();
        const target = event.key === 'Home' ? 0 : event.key === 'End' ? shotTabs.length - 1 : index + (event.key === 'ArrowRight' ? 1 : -1);
        changeShot(target, true);
      });
    });
  }


 };
 if(!document.getElementById('react-public')||window.__TSE_PUBLIC_READY)start();
 else {document.addEventListener('tse:public-ready',start,{once:true});setTimeout(start,8000);}
})();

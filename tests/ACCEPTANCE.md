# Live acceptance checklist (not executed in authoring environment)

1. Install dependencies, build, import SQL into empty MySQL or migrate/seed on an alternate empty DB; run `php artisan migrate:status`; verify counts and login.
2. Sign in with email, username and mobile; wrong captcha/password, expiry and throttling; check failed/login/logout records. Change all temporary passwords. Attempt direct forbidden endpoints as Employee/Admin and verify 403; ensure Admin cannot create role or grant protected roles.
3. Create/edit/list/view/delete sample records of each content module; verify uniqueness, validation, order movement 2→1 and 2→3, insertion at 5, status toggle, missing assets, and project child galleries/features. Restore source data after tests.
4. Check all public pages and service/project routes, compare them to supplied template at widths 320, 768, 1024, 1440 px. Test nav, mega menu, homepage controls, service filters, slides, project tabs and contact form. Verify hidden records disappear, renamed slugs and sitemap update, custom page with reordered sections.
5. Test dynamic module query, multiple where conditions, two sorts, limits, template item cloning, mapping, style changes, hidden section, custom rich content sanitizer and blocked unsafe links. Ensure admin cannot expose private models.
6. Test every link type and target behavior, website settings, layout tabs, profile picture, multiple phone/email, footer columns and all image fallbacks.
7. Test visitor chat, canned answer, unmatched message notification, reply from a separate browser, session isolation, SMTP failure and actual configured SMTP delivery.
8. Test DataTables search/filter/pagination, dashboard counts/charts, page-view increments, log date filters and multi-delete. Download backup and restore in a disposable database.
9. Audit SEO metadata, XML sitemap, robots, performance and accessibility. Review security, privacy policy, actual business contacts and production hosting settings before release.

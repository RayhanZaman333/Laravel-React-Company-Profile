# TSE CMS — Laravel + React + MySQL

Source-level CMS conversion of the supplied `tse-template.zip`. This package includes the existing design assets, database seed and SQL import, Laravel backend, React administration interface, public React chat and hydrated server-rendered public template. **It is an implementation candidate, not a verified production release.** The build could not be installed against external registries or tested on a running MySQL database in the authoring environment.

## Stack
- Laravel 13 (`^13.0`), PHP 8.3+ (8.4 or 8.5 recommended), Composer 2.
- React 19.3.x, Bootstrap 5.3, DataTables React/Bootstrap integration, Vite 8, Laravel Vite plugin 3.2.x. Node 22.12+ or supported Node 24 LTS.
- MySQL 9.7 LTS target, MySQL 8.4 LTS compatible DDL. Actual MySQL import needs verification. The latest innovation release is not selected for production stability.
- Google Charts from Google CDN, Font Awesome, Bootstrap Icons. The admin switches are accessible React/CSS Switchery-style controls, not the third-party Switchery plugin.

## 1. Install locally (Windows / XAMPP or Linux)

Use a PHP installation with `pdo_mysql`, `mbstring`, `dom`, `xml`, `curl`, `fileinfo`, `openssl`, `ctype`, `tokenizer`, `zip`, `session` and other Laravel-required extensions. Your web root must be **public/**, never the repository root. Install Composer and Node separately. If XAMPP includes an older PHP version, update it or use a compatible standalone PHP version. MariaDB bundled with XAMPP is not a verified replacement for MySQL here.

```bash
composer install
npm install
```

Copy `.env.example` to `.env` (`cp .env.example .env` on Linux / Git Bash, `copy .env.example .env` in CMD). Set your database credentials and `APP_URL=http://localhost:8000`.

```bash
php artisan key:generate
php artisan storage:link
```

Create an **empty** database in MySQL, e.g.:

```sql
CREATE DATABASE tse_cms CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Choose **one** method only:

**A: SQL import** — select `tse_cms` in phpMyAdmin, then import `database/tse_cms.sql`. Or use MySQL client:

```bash
mysql -u root -p tse_cms < database/tse_cms.sql
```

The dump already includes migration history and all seed records. Do not run `migrate:fresh` afterward.

**B: Laravel migrations and seed** — alternative to importing the SQL:

```bash
php artisan migrate --seed
```

Build frontend assets and start the application:

```bash
npm run build
php artisan serve
```

Visit `http://localhost:8000/` and `http://localhost:8000/admin`. For frontend development use `npm run dev` in another terminal instead of the production build. Run the commands from the project root. The package does not include `vendor`, `node_modules`, built Vite bundles or lockfiles; installation resolves dependency versions from the declared semver ranges. Commit generated lockfiles after successful installation and review dependencies before deployment.

## 2. Initial demo accounts

| Username | Email | Initial password |
|---|---|---|
| superadmin | superadmin@example.test | `Tsea81dfedd579763c49` |
| admin | admin@example.test | `Tsed26092ff8398fc309` |
| employee | employee@example.test | `Tsef0e9b8fe990d73799` |

Mobile numbers: Superadmin `01700000001`, Admin `01700000002`, Employee `01700000003`. The email addresses and phone numbers are demo data, not actual staff contacts. A password change is required on first sign-in. These are temporary bootstrap credentials; replace all three accounts' credentials and contact information before exposing the site publicly. The SQL contains bcrypt hashes, not plaintext passwords. Do not publish this README or `resources/cms/demo-accounts.json` through a web server.

## 3. Content imported

- 9 main pages: Home, About, Services, Projects, Clients, Contact, Privacy, Terms, Sitemap.
- 4 service entries and 10 project entries (ERP, HRM, CRM, inventory, accounting, POS, DMS, business intelligence, e-commerce, project management).
- 30 demo project images and 60 functional features in separate tables. The same four service categories filter the project listing and drive the service detail sliders. Gallery/features can also be edited on the project form.
- 4 hero slides, 38 section designs, header/footer/menu settings, company contacts, industries and predefined chat questions.
- Original 64 asset files retained, including the original project art. Images are demonstration concepts, not confirmed live client systems. Client names, team member identities, company certificates and actual documents were not in the source and are not fabricated; these modules start empty.
- Existing footer slogan, process steps and footer-free home page retained by default. Social links are source search links, not verified official accounts. Replace these and verify all company details before launch.

## 4. Administration and permissions

28 registered modules, separate Eloquent model/controller/migration per module with shared validated CRUD base. Auth uses Laravel's session guard, one-use expiring server math captcha, rate limiting, session rotation, bcrypt hashes, unique identifiers and a minimum eight-character letter/number password. User profile, password change, logout, upload, login event history and filtering are included.

Every route checks the requested action on the server, independent of sidebar visibility. Superadmin has all runtime permissions. Admin receives broad management permissions except role creation and cannot elevate itself or alter Superadmin accounts. Built-in roles and permission slugs are protected against destructive changes, including by Superadmin; this is a deliberate safety constraint. Employee can manage public content/settings and predefined chat content but cannot administer accounts or access control. Assign permissions via the Assign Permissions module (one role/permission association per record). Custom permission codes are records; a new application action still requires developer code and an authorization check. Dynamic module registration is restricted to installed and explicitly public models/tables, not arbitrary database tables.

## 5. Page builder

1. Pages: add unique editable slug, title/breadcrumb/banner, optional button and SEO fields. Use `custom` for new pages. Built-in service and project detail pages share a page-template record. The original home uses a full-screen hero.
2. Page Sections: choose page, order, type, active status. `template` renders original section with live model data; `static` uses seeded HTML; `custom` accepts sanitized rich HTML. Static/custom HTML editing has source and basic visual editor modes; unsafe HTML is filtered on save.
3. `dynamic` selects an enabled public module. Add field/operator/value filters, two sorts, and an optional limit; query uses validated columns and bound values, not executable SQL. Map title, image, description, link and icon. Generic cards/list/image-text are available. To reuse an original design, select its template type, enter the CSS selector of repeated item (e.g. `.tse-client-tile`), and map inner selectors to column names and property (`text`, `src`, `href`). The original fragment is cloned for each returned row. For custom and original section styling, add element selectors with allowed CSS properties including `:hover` (e.g. `.btn:hover`), color/gradient/background and text typography. Style and element override selectors are intentionally constrained. Example: selector `h2`, property `text`, value `New heading`.
4. Header, Footer and Menu tabs manage logo visibility, CTA, preloader, slider controls, identity mode (logo/text/none), process steps, footer columns/links, contact/social blocks and mega menu text. Website Settings manages identity, phones, emails, social icons, address and map query. One two-level mega menu is supported (matches supplied design).
5. Module ordering is maintained transactionally for the module (or per page/project for child sections/images/features). Insert/move reassigns positions; update in place preserves order. API constrains order numbers to valid ranges. Active status controls database-backed rendering. References in independently authored static HTML are not automatically rewritten when a target is renamed or unpublished; review links after changes.

This builder is selector- and schema-driven rather than a WYSIWYG pixel editor. Complex original sections retain their PHP rendering code and original JavaScript; nested project/service arrays can be edited with JSON or dedicated repeaters. It does not offer universal drag-and-drop editing or guarantee every original hardcoded string is independently editable by a dedicated form field. Some legal copy, system labels and complex component markup remain in templates or static HTML. The public site is a hybrid: Laravel server renders indexable HTML, React hydrates a content island and operates chat; existing PHP views and vanilla JavaScript are intentionally preserved for visual fidelity. It is not a fully rewritten native JSX public frontend.

## 6. Chat, analytics and backup

Chat questions use exact case-insensitive keyword/title matching. Unmatched messages are persisted and trigger a notification email attempt. Staff open Chat Inbox and reply. Visitor and admin poll every ~2.5–3.5 seconds for messages or notifications; this is near-real-time polling, not WebSocket push. A session-bound random conversation token prevents guests accessing other visitors' chats. Configure real SMTP in `.env` (default `MAIL_MAILER=log` stores email in logs; no real delivery). Page views count successful public requests by date/path, not unique visitors. Google Charts require network access.

Database Backup downloads a mysqldump SQL file to the browser using server-configured MySQL client. Set `MYSQLEDUMP_PATH` if not on PATH, e.g. `C:/mysql/bin/mysqldump.exe`. It uses a random private temporary file and deletes it after response. A separate private retained backup feature and media-file backup are not implemented. Schedule secure automated server backups separately. The SQL dump contains sensitive account and chat data; protect it.

## 7. Production deployment

Set `APP_ENV=production`, `APP_DEBUG=false`, `APP_URL=https://tsebd.com`, `SESSION_SECURE_COOKIE=true`, configure MySQL, SMTP, HTTPS, non-root DB user, upload limits and rate limits. Point Apache/Nginx document root to `public/`; route non-file requests to `public/index.php`. `php artisan storage:link` and write permission to `storage` / `bootstrap/cache` are required. On shared hosting deploy locally built assets and Composer dependencies if the host cannot build. Run `php artisan config:cache` and `php artisan view:cache` after environment configuration. `php artisan route:cache` should be checked on the actual framework before use. Use cron for backups, monitor logs, restrict admin access with appropriate policies, and perform security and acceptance testing before production.

Original project filters use native animation. Optional Isotope mode (`TSE_ENABLE_ISOTOPE=true`) loads Isotope 3 CDN; ensure the correct commercial license and test CDN loading before enabling.

## 8. SEO / AEO

Server-rendered content, original title/description/OG/Twitter metadata, dynamic canonical URL, Organization/WebSite/WebPage/Service/Breadcrumb/ItemList structured data, editable page SEO title/description, robots and generated XML sitemap. Publish real case studies, verified company profiles, useful ERP/HRM/attendance pages and authentic FAQs; submit sitemap in Google Search Console, set up Bing Webmaster Tools, and measure Core Web Vitals. No implementation can guarantee a specific search ranking or that an AI answer engine will cite TSE. Avoid keyword stuffing or unverified ratings.

## 9. Verification and known limitations

Static tests run in the authoring environment: PHP lint, JSX syntax transpilation, original JavaScript syntax, 23 seed-backed source template renders (using a dependency-free PHP harness), seed/schema/reference integrity, 64 original asset filenames retained. This is not a full Laravel HTTP integration, actual database import, React runtime test, visual regression or responsive device test. Composer, npm registry, MySQL server/client and required PHP DOM/PDO drivers were unavailable, so dependencies were not installed, migrations were not executed and Vite build could not be run. SQL is generated from the same metadata/seed schema, but must be imported into real MySQL for validation. User acceptance/security testing is required before publishing, especially auth/RBAC, row ordering under concurrency, CMS HTML/style controls, file upload, SMTP, backups, public React hydration, DataTables and responsive layout.

Manual acceptance plan: `tests/ACCEPTANCE.md`. Smoke-test script: `php tests/render_seed_templates.php`. Results: `tests/template-test.txt` and `tests/php-lint.txt`.

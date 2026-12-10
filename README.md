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
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 08:43 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tse`
--

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `issuer` varchar(255) DEFAULT NULL,
  `issued_on` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_categories`
--

CREATE TABLE `chat_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_categories`
--

INSERT INTO `chat_categories` (`id`, `title`, `description`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Custom software', '', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 'Mobile apps', '', 2, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 'Web platforms', '', 3, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 'Contact TSE', '', 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `chat_conversations`
--

CREATE TABLE `chat_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `visitor_hash` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `last_message_at` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_conversations`
--

INSERT INTO `chat_conversations` (`id`, `title`, `visitor_hash`, `state`, `last_message_at`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Website visitor', 'be37e0c1454369d5b23de851fbacfeae126e024d9a50d74c81f57ef42b00a0e1', 'closed', '2026-12-10 13:26:43', 1, 1, '2026-12-10 07:24:51', '2026-12-10 07:26:43');

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) DEFAULT NULL,
  `sender` varchar(255) DEFAULT NULL,
  `body` text DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `conversation_id`, `sender`, `body`, `user_id`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'visitor', 'Custom software', NULL, 1, 1, '2026-12-10 07:24:51', '2026-12-10 07:24:51'),
(2, 1, 'bot', 'TSE builds custom software for business workflows, reporting and data management. Visit Projects or send a requirement through Contact.', NULL, 1, 1, '2026-12-10 07:24:51', '2026-12-10 07:24:51'),
(3, 1, 'visitor', 'Can you describe in details?', NULL, 1, 1, '2026-12-10 07:25:55', '2026-12-10 07:25:55'),
(4, 1, 'staff', 'Sure. We build all kinds of solution.', 1, 1, 1, '2026-12-10 07:26:43', '2026-12-10 07:26:43');

-- --------------------------------------------------------

--
-- Table structure for table `chat_questions`
--

CREATE TABLE `chat_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `answer` text DEFAULT NULL,
  `keywords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`keywords`)),
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_questions`
--

INSERT INTO `chat_questions` (`id`, `category_id`, `title`, `answer`, `keywords`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Custom software', 'TSE builds custom software for business workflows, reporting and data management. Visit Projects or send a requirement through Contact.', '[\"custom software\",\"software\"]', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 2, 'Mobile apps', 'TSE develops mobile experiences for customers and teams, with a focus on practical workflows and usability.', '[\"mobile apps\",\"mobile\"]', 2, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 3, 'Web platforms', 'TSE offers responsive web platforms, service portals, and selected e-commerce experiences.', '[\"web platforms\",\"web\"]', 3, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 4, 'Contact TSE', 'Phone: +880 1974 885570. Email: infos@tsebd.com. You can also submit a contact form.', '[\"contact tse\",\"contact\"]', 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `folder_id` bigint(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_folders`
--

CREATE TABLE `document_folders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `service` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hero_sliders`
--

CREATE TABLE `hero_sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `eyebrow` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `button_title` varchar(255) DEFAULT NULL,
  `link_type` varchar(255) DEFAULT NULL,
  `link_page` varchar(255) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `link_file` varchar(255) DEFAULT NULL,
  `secondary_title` varchar(255) DEFAULT NULL,
  `secondary_type` varchar(255) DEFAULT NULL,
  `secondary_page` varchar(255) DEFAULT NULL,
  `secondary_url` varchar(255) DEFAULT NULL,
  `secondary_file` varchar(255) DEFAULT NULL,
  `proof` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`proof`)),
  `show_eyebrow` tinyint(1) DEFAULT NULL,
  `show_description` tinyint(1) DEFAULT NULL,
  `show_button` tinyint(1) DEFAULT NULL,
  `show_secondary` tinyint(1) DEFAULT NULL,
  `show_proof` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hero_sliders`
--

INSERT INTO `hero_sliders` (`id`, `title`, `eyebrow`, `description`, `image`, `button_title`, `link_type`, `link_page`, `link_url`, `link_file`, `secondary_title`, `secondary_type`, `secondary_page`, `secondary_url`, `secondary_file`, `proof`, `show_eyebrow`, `show_description`, `show_button`, `show_secondary`, `show_proof`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Software That Moves Your Business Forward.', 'CUSTOM SOFTWARE DEVELOPMENT', 'Purpose-built systems that connect people, information and everyday workflows.', 'hero/tse-custom-software.jpg', 'Explore Custom Software', 'page', 'services/custom-software-development', '', '', 'View All Services', 'page', 'services', '', '', '[\"Discover & Plan\",\"Design & Build\",\"Launch & Improve\"]', 1, 1, 1, 1, 1, 1, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(2, 'Digital Experiences Made for Every Screen.', 'MOBILE APPLICATION ENGINEERING', 'Intuitive, connected mobile applications designed around your customers and teams.', 'hero/tse-mobile-apps.jpg', 'Explore Mobile Apps', 'page', 'services/mobile-app-development', '', '', 'View All Services', 'page', 'services', '', '', '[\"Discover & Plan\",\"Design & Build\",\"Launch & Improve\"]', 1, 1, 1, 1, 1, 2, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(3, 'Smarter Processes. Clearer Operations.', 'BUSINESS PROCESS AUTOMATION', 'Turn repeated manual activities into structured, trackable digital workflows.', 'hero/tse-business-automation.jpg', 'Explore Automation', 'page', 'services/business-automation', '', '', 'View All Services', 'page', 'services', '', '', '[\"Discover & Plan\",\"Design & Build\",\"Launch & Improve\"]', 1, 1, 1, 1, 1, 3, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(4, 'Elegant Platforms for Real Business Needs.', 'WEB PLATFORMS & DIGITAL SERVICES', 'Modern web experiences that make services, information and customer journeys easier.', 'hero/tse-web-platforms.jpg', 'Explore Web Platforms', 'page', 'services/web-platform-development', '', '', 'View All Services', 'page', 'services', '', '', '[\"Discover & Plan\",\"Design & Build\",\"Launch & Improve\"]', 1, 1, 1, 1, 1, 4, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47');

-- --------------------------------------------------------

--
-- Table structure for table `layout_settings`
--

CREATE TABLE `layout_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `header` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`header`)),
  `footer` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`footer`)),
  `menu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`menu`)),
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `layout_settings`
--

INSERT INTO `layout_settings` (`id`, `title`, `header`, `footer`, `menu`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Default layout', '{\"show_logo\":true,\"show_preloader\":true,\"show_navbar\":true,\"show_cta\":true,\"cta_title\":\"Let\'s Talk\",\"cta_page\":\"contact\",\"show_slider_dots\":true,\"show_slider_arrows\":true,\"show_slider_progress\":true,\"styles\":{}}', '{\"show\":true,\"show_home\":false,\"identity\":\"text\",\"headline\":\"Engineering what’s\",\"accent\":\"next.\",\"description\":\"Since 2014, turning business challenges into practical software, digital platforms and thoughtful technology experiences.\",\"process\":[\"Discover\",\"Engineer\",\"Evolve\"],\"show_social\":true,\"show_contact\":true,\"contact_title\":\"Reach TSE\",\"cta_title\":\"Let\'s discuss a project\",\"columns\":[{\"title\":\"Company\",\"links\":[[\"About TSE\",\"about\"],[\"Clients & Industries\",\"clients\"],[\"Contact Us\",\"contact\"]]},{\"title\":\"Our Solutions\",\"links\":[[\"All Services\",\"services\"],[\"Project Portfolio\",\"projects\"],[\"Custom Software\",\"services/custom-software-development\"],[\"Mobile Applications\",\"services/mobile-app-development\"],[\"Business Automation\",\"services/business-automation\"],[\"Web Platforms\",\"services/web-platform-development\"]]}],\"legal\":[[\"Privacy Policy\",\"privacy\"],[\"Terms of Use\",\"terms\"],[\"Sitemap\",\"sitemap\"]],\"styles\":{}}', '{\"mega_eyebrow\":\"TSE / SERVICES\",\"mega_title\":\"Technology designed for the way you work.\",\"mega_description\":\"Explore the four digital capabilities at the core of TSE\'s business.\",\"mega_link_title\":\"All Services\",\"styles\":{}}', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event` varchar(255) DEFAULT NULL,
  `identifier` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `device` text DEFAULT NULL,
  `occurred_at` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`id`, `event`, `identifier`, `user_id`, `ip`, `device`, `occurred_at`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Login', 'superadmin@example.test', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 13:23:40', 1, 1, '2026-12-10 07:23:40', '2026-12-10 07:23:40');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_12_01_000001_create_roles_table', 1),
(2, '2026_12_01_000002_create_permissions_table', 1),
(3, '2026_12_01_000003_create_role_permissions_table', 1),
(4, '2026_12_01_000004_create_users_table', 1),
(5, '2026_12_01_000005_create_modules_table', 1),
(6, '2026_12_01_000006_create_hero_sliders_table', 1),
(7, '2026_12_01_000007_create_certificates_table', 1),
(8, '2026_12_01_000008_create_document_folders_table', 1),
(9, '2026_12_01_000009_create_documents_table', 1),
(10, '2026_12_01_000010_create_clients_table', 1),
(11, '2026_12_01_000011_create_team_members_table', 1),
(12, '2026_12_01_000012_create_sectors_table', 1),
(13, '2026_12_01_000013_create_services_table', 1),
(14, '2026_12_01_000014_create_projects_table', 1),
(15, '2026_12_01_000015_create_project_images_table', 1),
(16, '2026_12_01_000016_create_project_features_table', 1),
(17, '2026_12_01_000017_create_pages_table', 1),
(18, '2026_12_01_000018_create_page_sections_table', 1),
(19, '2026_12_01_000019_create_website_menus_table', 1),
(20, '2026_12_01_000020_create_website_settings_table', 1),
(21, '2026_12_01_000021_create_layout_settings_table', 1),
(22, '2026_12_01_000022_create_chat_categories_table', 1),
(23, '2026_12_01_000023_create_chat_questions_table', 1),
(24, '2026_12_01_000024_create_chat_conversations_table', 1),
(25, '2026_12_01_000025_create_chat_messages_table', 1),
(26, '2026_12_01_000026_create_enquiries_table', 1),
(27, '2026_12_01_000027_create_login_logs_table', 1),
(28, '2026_12_01_000028_create_page_views_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `module_key` varchar(255) DEFAULT NULL,
  `model_name` varchar(255) DEFAULT NULL,
  `database_table` varchar(255) DEFAULT NULL,
  `dynamic_module` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `title`, `module_key`, `model_name`, `database_table`, `dynamic_module`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Roles', 'roles', 'App\\Models\\Role', 'roles', 0, 1, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(2, 'Permissions', 'permissions', 'App\\Models\\Permission', 'permissions', 0, 2, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(3, 'Assign Permissions', 'role_permissions', 'App\\Models\\RolePermission', 'role_permissions', 0, 3, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(4, 'Users', 'users', 'App\\Models\\User', 'users', 0, 4, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(5, 'Module Registry', 'modules', 'App\\Models\\CmsModule', 'modules', 0, 5, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(6, 'Hero Slider', 'hero_sliders', 'App\\Models\\HeroSlider', 'hero_sliders', 1, 6, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(7, 'Company Certificates', 'certificates', 'App\\Models\\CompanyCertificate', 'certificates', 1, 7, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(8, 'Document Folders', 'document_folders', 'App\\Models\\DocumentFolder', 'document_folders', 1, 8, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(9, 'Documents', 'documents', 'App\\Models\\Document', 'documents', 1, 9, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(10, 'Clients', 'clients', 'App\\Models\\Client', 'clients', 1, 10, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(11, 'Team Members', 'team_members', 'App\\Models\\TeamMember', 'team_members', 1, 11, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(12, 'Client Industries', 'sectors', 'App\\Models\\Sector', 'sectors', 1, 12, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(13, 'Services', 'services', 'App\\Models\\Service', 'services', 1, 13, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(14, 'Projects', 'projects', 'App\\Models\\Project', 'projects', 1, 14, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(15, 'Project Images', 'project_images', 'App\\Models\\ProjectImage', 'project_images', 1, 15, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(16, 'Project Features', 'project_features', 'App\\Models\\ProjectFeature', 'project_features', 1, 16, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(17, 'Pages', 'pages', 'App\\Models\\Page', 'pages', 1, 17, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(18, 'Page Sections', 'page_sections', 'App\\Models\\PageSection', 'page_sections', 1, 18, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(19, 'Website Menu', 'website_menus', 'App\\Models\\WebsiteMenu', 'website_menus', 1, 19, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(20, 'Website Settings', 'website_settings', 'App\\Models\\WebsiteSetting', 'website_settings', 0, 20, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(21, 'Layout Settings', 'layout_settings', 'App\\Models\\LayoutSetting', 'layout_settings', 0, 21, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(22, 'Chat Categories', 'chat_categories', 'App\\Models\\ChatCategory', 'chat_categories', 1, 22, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(23, 'Chat Questions & Answers', 'chat_questions', 'App\\Models\\ChatQuestion', 'chat_questions', 1, 23, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(24, 'Chat Inbox', 'chat_conversations', 'App\\Models\\ChatConversation', 'chat_conversations', 0, 24, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(25, 'Chat Messages', 'chat_messages', 'App\\Models\\ChatMessage', 'chat_messages', 0, 25, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(26, 'Enquiries', 'enquiries', 'App\\Models\\Enquiry', 'enquiries', 0, 26, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(27, 'Login Reports', 'login_logs', 'App\\Models\\LoginLog', 'login_logs', 0, 27, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(28, 'Page Views', 'page_views', 'App\\Models\\PageView', 'page_views', 0, 28, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `template` varchar(255) DEFAULT NULL,
  `eyebrow` varchar(255) DEFAULT NULL,
  `heading` varchar(255) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `show_breadcrumb` tinyint(1) DEFAULT NULL,
  `show_title` tinyint(1) DEFAULT NULL,
  `show_summary` tinyint(1) DEFAULT NULL,
  `button_title` varchar(255) DEFAULT NULL,
  `link_type` varchar(255) DEFAULT NULL,
  `link_page` varchar(255) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `link_file` varchar(255) DEFAULT NULL,
  `show_button` tinyint(1) DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `noindex` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `template`, `eyebrow`, `heading`, `summary`, `banner`, `show_breadcrumb`, `show_title`, `show_summary`, `button_title`, `link_type`, `link_page`, `link_url`, `link_file`, `show_button`, `seo_title`, `seo_description`, `noindex`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Home', 'home', 'home', '', '', '', '', 1, 1, 1, '', 'page', '', '', '', 0, '', 'The Software Engineers Ltd. (TSE) develops custom business software, mobile applications, workflow automation and web platforms in Bangladesh.', 0, 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 'About Us', 'about', 'about', 'About TSE', 'Designing software around business reality.', 'Since 2014, TSE has developed software systems and digital experiences with a focus on usability, practical delivery and long-term value.', 'hero/tse-custom-software.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Learn about The Software Engineers Ltd., its software engineering approach, service capabilities and focus on practical, maintainable digital products.', 0, 2, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 'Software Development Services', 'services', 'services', 'Services', 'Practical digital solutions for modern businesses.', 'TSE helps teams plan, build and improve the mobile apps, software systems, automation tools and web platforms they use every day.', 'hero/tse-custom-software.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Explore TSE software development services: custom software, mobile apps, business process automation and web platform development.', 0, 3, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 'Projects & Solutions', 'projects', 'projects', 'Projects', 'Digital products built for purpose.', 'Explore business applications, mobile platforms, workflow automation, digital commerce and analytics solutions.', 'hero/tse-business-automation.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Explore TSE solution categories including ERP, HRM and payroll, CRM, accounting, inventory, POS, DMS, e-commerce, project management and business intelligence.', 0, 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(5, 'Clients & Industries', 'clients', 'clients', 'Clients', 'Technology shaped by people and organizations.', 'From growing businesses to established operational teams, we build solutions around the requirements of the people who use them.', 'hero/tse-web-platforms.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Explore the industries and business teams that benefit from TSE mobile applications, custom software, web platforms and process automation.', 0, 5, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(6, 'Contact Us', 'contact', 'contact', 'Contact', 'Let’s start a conversation.', 'Connect with The Software Engineers Ltd. to discuss your next software system, mobile application or digital experience.', 'hero/tse-mobile-apps.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Contact The Software Engineers Ltd. in Dhaka about mobile app development, custom software, business automation or web platforms.', 0, 6, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(7, 'Privacy Policy', 'privacy', 'privacy', 'Privacy Policy', 'How website enquiries are handled.', 'An overview of the information submitted through the TSE website and the technologies used to present it.', 'hero/tse-web-platforms.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Learn what information the TSE website enquiry form collects and how to contact The Software Engineers Ltd. about data questions.', 0, 7, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(8, 'Terms of Use', 'terms', 'terms', 'Terms of Use', 'Using the TSE website.', 'Information about the use of the TSE website, service pages and enquiry features.', 'hero/tse-custom-software.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Terms governing the use of The Software Engineers Ltd. website, service information and enquiries.', 0, 8, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(9, 'Sitemap', 'sitemap', 'sitemap', 'Sitemap', 'Explore the TSE website.', 'Find company information, project scopes, contact details and website policies.', 'hero/tse-business-automation.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Browse the main pages, services and solution areas of The Software Engineers Ltd. website.', 0, 9, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(10, 'Service Detail Template', 'service-detail', 'service-detail', 'Services', 'Mobile App Development', 'Apps people can use, built around how they work.', 'hero/tse-mobile-apps.jpg', 1, 1, 1, '', 'page', '', '', '', 0, '', 'Mobile App Development by TSE: Apps people can use, built around how they work. Learn about capabilities, applications and delivery.', 0, 10, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(11, 'Project Detail Template', 'project-detail', 'project-detail', '', '', '', '', 1, 1, 1, '', 'page', '', '', '', 0, '', 'ERP Software: Unify finance, procurement, inventory, sales and operations in a modular enterprise platform. Explore modules, interface previews, technology options and delivery approach.', 0, 11, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `page_sections`
--

CREATE TABLE `page_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page_id` bigint(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `section_type` varchar(255) DEFAULT NULL,
  `content_type` varchar(255) DEFAULT NULL,
  `html` longtext DEFAULT NULL,
  `dynamic_module_id` bigint(20) DEFAULT NULL,
  `conditions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`conditions`)),
  `sorts` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sorts`)),
  `limit_count` bigint(20) DEFAULT NULL,
  `mapping` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`mapping`)),
  `styles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`styles`)),
  `show_heading` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `elements` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`elements`)),
  `item_selector` varchar(255) DEFAULT NULL,
  `bindings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bindings`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_sections`
--

INSERT INTO `page_sections` (`id`, `page_id`, `title`, `subtitle`, `section_type`, `content_type`, `html`, `dynamic_module_id`, `conditions`, `sorts`, `limit_count`, `mapping`, `styles`, `show_heading`, `order_no`, `status`, `elements`, `item_selector`, `bindings`, `created_at`, `updated_at`) VALUES
(1, 1, 'Software That Moves Your Business Forward.', '', 'home:0', 'template', '<div aria-label=\"TSE services and solutions\" class=\"hero-carousel\" data-hero-slider=\"\">\n<section aria-hidden=\"false\" class=\"hero-slide is-active\" id=\"slide-1\" style=\"--slide-bg:url(\'/assets/images/hero/tse-custom-software.jpg\')\">\n<div class=\"container hero-content\">\n<div class=\"hero-copy\">\n<span class=\"hero-eyebrow\"><span class=\"eyebrow-dash\"></span>CUSTOM SOFTWARE DEVELOPMENT</span>\n<h1>Software That Moves Your Business Forward.</h1>\n<p>Purpose-built systems that connect people, information and everyday workflows.</p>\n<div class=\"hero-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/services/custom-software-development\">Explore Custom Software<i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"btn btn-ghost-tse\" href=\"/services\">View All Services<i class=\"bi bi-arrow-right\"></i></a>\n</div>\n<div class=\"hero-proof\">\n<span><i class=\"bi bi-check-circle-fill\"></i> Discover &amp; Plan</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Design &amp; Build</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Launch &amp; Improve</span>\n</div>\n</div>\n</div>\n</section>\n<section aria-hidden=\"true\" class=\"hero-slide\" id=\"slide-2\" style=\"--slide-bg:url(\'/assets/images/hero/tse-mobile-apps.jpg\')\">\n<div class=\"container hero-content\">\n<div class=\"hero-copy\">\n<span class=\"hero-eyebrow\"><span class=\"eyebrow-dash\"></span>MOBILE APPLICATION ENGINEERING</span>\n<h2>Digital Experiences Made for Every Screen.</h2>\n<p>Intuitive, connected mobile applications designed around your customers and teams.</p>\n<div class=\"hero-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/services/mobile-app-development\">Explore Mobile Apps<i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"btn btn-ghost-tse\" href=\"/services\">View All Services<i class=\"bi bi-arrow-right\"></i></a>\n</div>\n<div class=\"hero-proof\">\n<span><i class=\"bi bi-check-circle-fill\"></i> Discover &amp; Plan</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Design &amp; Build</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Launch &amp; Improve</span>\n</div>\n</div>\n</div>\n</section>\n<section aria-hidden=\"true\" class=\"hero-slide\" id=\"slide-3\" style=\"--slide-bg:url(\'/assets/images/hero/tse-business-automation.jpg\')\">\n<div class=\"container hero-content\">\n<div class=\"hero-copy\">\n<span class=\"hero-eyebrow\"><span class=\"eyebrow-dash\"></span>BUSINESS PROCESS AUTOMATION</span>\n<h2>Smarter Processes. Clearer Operations.</h2>\n<p>Turn repeated manual activities into structured, trackable digital workflows.</p>\n<div class=\"hero-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/services/business-automation\">Explore Automation<i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"btn btn-ghost-tse\" href=\"/services\">View All Services<i class=\"bi bi-arrow-right\"></i></a>\n</div>\n<div class=\"hero-proof\">\n<span><i class=\"bi bi-check-circle-fill\"></i> Discover &amp; Plan</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Design &amp; Build</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Launch &amp; Improve</span>\n</div>\n</div>\n</div>\n</section>\n<section aria-hidden=\"true\" class=\"hero-slide\" id=\"slide-4\" style=\"--slide-bg:url(\'/assets/images/hero/tse-web-platforms.jpg\')\">\n<div class=\"container hero-content\">\n<div class=\"hero-copy\">\n<span class=\"hero-eyebrow\"><span class=\"eyebrow-dash\"></span>WEB PLATFORMS &amp; DIGITAL SERVICES</span>\n<h2>Elegant Platforms for Real Business Needs.</h2>\n<p>Modern web experiences that make services, information and customer journeys easier.</p>\n<div class=\"hero-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/services/web-platform-development\">Explore Web Platforms<i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"btn btn-ghost-tse\" href=\"/services\">View All Services<i class=\"bi bi-arrow-right\"></i></a>\n</div>\n<div class=\"hero-proof\">\n<span><i class=\"bi bi-check-circle-fill\"></i> Discover &amp; Plan</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Design &amp; Build</span>\n<span><i class=\"bi bi-check-circle-fill\"></i> Launch &amp; Improve</span>\n</div>\n</div>\n</div>\n</section>\n<div class=\"hero-slide-controls container\">\n<div class=\"slider-progress\">\n<span class=\"slide-now\" id=\"slide-now\">01</span>\n<div class=\"progress-track\"><div class=\"progress-fill\" id=\"progress-fill\"></div></div>\n<span>04</span>\n</div>\n<div aria-label=\"Select slide\" class=\"slider-dots\" role=\"tablist\">\n<button aria-label=\"Slide 1\" aria-selected=\"true\" class=\"active\" data-slide=\"0\" role=\"tab\" type=\"button\"></button>\n<button aria-label=\"Slide 2\" aria-selected=\"false\" class=\"\" data-slide=\"1\" role=\"tab\" type=\"button\"></button>\n<button aria-label=\"Slide 3\" aria-selected=\"false\" class=\"\" data-slide=\"2\" role=\"tab\" type=\"button\"></button>\n<button aria-label=\"Slide 4\" aria-selected=\"false\" class=\"\" data-slide=\"3\" role=\"tab\" type=\"button\"></button>\n</div>\n<div class=\"slider-arrows\">\n<button aria-label=\"Previous slide\" id=\"hero-prev\" type=\"button\"><i class=\"bi bi-arrow-left\"></i></button>\n<button aria-label=\"Next slide\" id=\"hero-next\" type=\"button\"><i class=\"bi bi-arrow-right\"></i></button>\n</div>\n</div>\n</div>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 1, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 2, 'Engineering solutions for people and processes.', '', 'about:1', 'static', '<section class=\"section tse-about-story\">\n<div class=\"container\">\n<div class=\"row align-items-center g-5\">\n<div class=\"col-lg-6\">\n<div class=\"tse-media-stage reveal\">\n<img alt=\"Software engineering and platform architecture\" loading=\"lazy\" src=\"/assets/images/services/custom-software.jpg\"/>\n<div class=\"media-stage-caption\"><strong>2014</strong><span>Established in Dhaka<br/>Building purposeful digital solutions</span></div>\n</div>\n</div>\n<div class=\"col-lg-6\">\n<div class=\"reveal\">\n<span class=\"eyebrow\"><span></span>WHO WE ARE</span>\n<h2 class=\"tse-editorial-title\">Engineering solutions for people and processes.</h2>\n<p class=\"tse-editorial-lead\">The Software Engineers Ltd. develops mobile applications, custom software, business automation and web platforms for organizations seeking useful, scalable digital experiences.</p>\n<p>Our approach begins with the people and processes behind an application. We look at how information travels, which decisions matter and what needs to improve—then shape the technology around those realities.</p>\n<p>Our work connects discovery, workflow mapping, design, engineering and ongoing improvement. Each step keeps the end user\'s needs and the organization\'s goals in focus.</p>\n<a class=\"btn btn-primary-tse mt-3\" href=\"/projects\">Explore our solutions <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 2, 'Digital expertise with a business-first mindset.', '', 'about:2', 'static', '<section class=\"section section-tint tse-about-trust\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>What We Do</span><h2>Digital expertise with a business-first mindset.</h2><p>Connected capabilities for dependable software experiences, clear digital communication and long-term operational progress.</p></div>\n<div class=\"row g-4 justify-content-center align-items-stretch\">\n<div class=\"col-md-6 col-xl-3 d-flex\"><article class=\"tse-capability-card reveal h-100\"><span class=\"tse-capability-icon\"><i class=\"bi bi-code-slash\"></i></span><h3>Custom Software</h3><p>Maintainable software systems tailored to business workflows, structured data and reporting.</p></article></div>\n<div class=\"col-md-6 col-xl-3 d-flex\"><article class=\"tse-capability-card reveal h-100\"><span class=\"tse-capability-icon\"><i class=\"bi bi-phone\"></i></span><h3>Mobile Applications</h3><p>User-focused mobile experiences for customers, field teams and everyday services.</p></article></div>\n<div class=\"col-md-6 col-xl-3 d-flex\"><article class=\"tse-capability-card reveal h-100\"><span class=\"tse-capability-icon\"><i class=\"bi bi-window-stack\"></i></span><h3>Web Platforms</h3><p>Responsive websites, business portals and selected digital commerce experiences.</p></article></div>\n<div class=\"col-md-6 col-xl-3 d-flex\"><article class=\"tse-capability-card reveal h-100\"><span class=\"tse-capability-icon\"><i class=\"bi bi-gear-wide-connected\"></i></span><h3>Business Automation</h3><p>Smarter day-to-day operations with digital workflows, approvals and integrated information.</p></article></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 2, 'Plan deliberately. Build reliably. Improve continuously.', '', 'about:3', 'static', '<section class=\"section tse-about-essentials\">\n<div class=\"container\">\n<div class=\"tse-essentials-shell\">\n<div class=\"tse-essentials-intro\">\n<span class=\"eyebrow\"><span></span>THE TSE APPROACH</span>\n<h2>Plan deliberately.<br/>Build reliably.<br/>Improve continuously.</h2>\n</div>\n<div class=\"tse-essentials-items\">\n<div><i class=\"bi bi-diagram-3\"></i><strong>Connected Thinking</strong><p>Business goals, workflows and technical decisions considered together.</p></div>\n<div><i class=\"bi bi-code-slash\"></i><strong>Practical Engineering</strong><p>Clean application structure, useful interfaces and integrated information.</p></div>\n<div><i class=\"bi bi-arrow-repeat\"></i><strong>Long-term Value</strong><p>Products designed for continued refinement as needs change.</p></div>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 4, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(5, 2, 'From a clear brief to a dependable product.', '', 'about:4', 'static', '<section class=\"section tse-about-approach\">\n<div class=\"container\">\n<div class=\"row g-5 align-items-center\">\n<div class=\"col-lg-5 reveal\"><span class=\"eyebrow\"><span></span>HOW WE WORK</span><h2 class=\"tse-editorial-title\">From a clear brief to a dependable product.</h2><p>Software is most useful when teams understand what they need and why they need it. TSE\'s delivery method is structured to support collaboration at every stage.</p><a class=\"inline-link\" href=\"/contact\">Discuss your requirements <i class=\"bi bi-arrow-right\"></i></a></div>\n<div class=\"col-lg-7\"><div class=\"tse-step-list\">\n<article class=\"tse-step-row reveal\"><span>01</span><div><h3>Discover</h3><p>Understand the users, operating environment, goals and constraints.</p></div><i class=\"bi bi-arrow-up-right\"></i></article>\n<article class=\"tse-step-row reveal\"><span>02</span><div><h3>Design</h3><p>Translate requirements into workflows, interfaces and a practical implementation plan.</p></div><i class=\"bi bi-arrow-up-right\"></i></article>\n<article class=\"tse-step-row reveal\"><span>03</span><div><h3>Develop</h3><p>Build clean, maintainable software and integrate relevant systems.</p></div><i class=\"bi bi-arrow-up-right\"></i></article>\n<article class=\"tse-step-row reveal\"><span>04</span><div><h3>Validate</h3><p>Review real workflows, test quality and refine the experience.</p></div><i class=\"bi bi-arrow-up-right\"></i></article>\n<article class=\"tse-step-row reveal\"><span>05</span><div><h3>Improve</h3><p>Support rollout and plan improvements based on real usage.</p></div><i class=\"bi bi-arrow-up-right\"></i></article>\n</div></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 5, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(6, 2, 'Clarity, craftsmanship and continuous improvement.', '', 'about:5', 'static', '<section class=\"section section-dark tse-about-direction\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Our Direction</span><h2>Clarity, craftsmanship and continuous improvement.</h2><p>A reliable digital product should make day-to-day work simpler while remaining ready for future needs.</p></div>\n<div class=\"row g-4\">\n<div class=\"col-lg-6\"><article class=\"tse-direction-card reveal h-100\"><div class=\"direction-icon\"><i class=\"bi bi-stars\"></i></div><span>VISION</span><h3>Useful technology that people can trust.</h3><p>Help organizations work with greater clarity and confidence through thoughtfully built digital products.</p></article></div>\n<div class=\"col-lg-6\"><article class=\"tse-direction-card reveal h-100\"><div class=\"direction-icon\"><i class=\"bi bi-bullseye\"></i></div><span>MISSION</span><h3>Turn business challenges into practical systems.</h3><p>Bring planning, engineering and support together to create maintainable solutions that serve real users.</p></article></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 6, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(7, 2, 'Let’s shape your next digital solution.', '', 'about:6', 'static', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Let’s shape your next digital solution.</h2><p>Share your business goals and let us explore what the right product could look like.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 7, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(8, 3, 'Engineering your next digital advantage.', '', 'services:1', 'template', '<section class=\"section tse-services-intro\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>OUR SERVICES</span><h2>Engineering your next digital advantage.</h2><p>Explore TSE’s four primary service areas, each designed around clear requirements, intuitive experiences and long-term usefulness.</p></div>\n<div class=\"row g-4 justify-content-center\">\n<div class=\"col-md-6\">\n<article class=\"tse-service-showcase reveal h-100\">\n<a aria-label=\"Mobile App Development\" class=\"tse-service-art\" href=\"/services/mobile-app-development\">\n<img alt=\"Technology illustration representing Mobile App Development\" loading=\"lazy\" src=\"/assets/images/services/mobile-apps.jpg\"/>\n<span class=\"tse-service-art-icon\"><i class=\"bi bi-phone\"></i></span>\n</a>\n<div class=\"tse-service-content\">\n<span class=\"eyebrow\"><span></span>MOBILE EXPERIENCES</span>\n<h3><a href=\"/services/mobile-app-development\">Mobile App Development</a></h3>\n<p>TSE develops mobile applications that bring customer and team workflows into a fast, convenient digital experience. Planning begins with real users, common tasks and a clear product goal.</p>\n<div class=\"tse-service-topics\">\n<span>Customer self-service applications</span><span>Field team and task management</span><span>Mobile forms and status updates</span> </div>\n<a class=\"inline-link\" href=\"/services/mobile-app-development\">Explore Service <i class=\"bi bi-arrow-right\"></i></a>\n</div>\n</article>\n</div>\n<div class=\"col-md-6\">\n<article class=\"tse-service-showcase reveal h-100\">\n<a aria-label=\"Custom Software Development\" class=\"tse-service-art\" href=\"/services/custom-software-development\">\n<img alt=\"Technology illustration representing Custom Software Development\" loading=\"lazy\" src=\"/assets/images/services/custom-software.jpg\"/>\n<span class=\"tse-service-art-icon\"><i class=\"bi bi-code-square\"></i></span>\n</a>\n<div class=\"tse-service-content\">\n<span class=\"eyebrow\"><span></span>ENGINEERED FOR BUSINESS</span>\n<h3><a href=\"/services/custom-software-development\">Custom Software Development</a></h3>\n<p>TSE designs and develops custom software for teams that need more structure than spreadsheets, scattered tools or manual processes can provide. The emphasis is on maintainable architecture and practical everyday use.</p>\n<div class=\"tse-service-topics\">\n<span>Business information management</span><span>Custom operations tools</span><span>Internal team platforms</span> </div>\n<a class=\"inline-link\" href=\"/services/custom-software-development\">Explore Service <i class=\"bi bi-arrow-right\"></i></a>\n</div>\n</article>\n</div>\n<div class=\"col-md-6\">\n<article class=\"tse-service-showcase reveal h-100\">\n<a aria-label=\"Business Process Automation\" class=\"tse-service-art\" href=\"/services/business-automation\">\n<img alt=\"Technology illustration representing Business Process Automation\" loading=\"lazy\" src=\"/assets/images/services/business-automation.jpg\"/>\n<span class=\"tse-service-art-icon\"><i class=\"bi bi-gear-wide-connected\"></i></span>\n</a>\n<div class=\"tse-service-content\">\n<span class=\"eyebrow\"><span></span>WORK SMARTER</span>\n<h3><a href=\"/services/business-automation\">Business Process Automation</a></h3>\n<p>TSE helps organizations improve repeated manual work through structured digital workflows, task coordination, approvals and accessible operational information.</p>\n<div class=\"tse-service-topics\">\n<span>Request and approval flows</span><span>Operations task tracking</span><span>Digital forms and notifications</span> </div>\n<a class=\"inline-link\" href=\"/services/business-automation\">Explore Service <i class=\"bi bi-arrow-right\"></i></a>\n</div>\n</article>\n</div>\n<div class=\"col-md-6\">\n<article class=\"tse-service-showcase reveal h-100\">\n<a aria-label=\"Web Platforms &amp; Digital Experiences\" class=\"tse-service-art\" href=\"/services/web-platform-development\">\n<img alt=\"Technology illustration representing Web Platforms &amp; Digital Experiences\" loading=\"lazy\" src=\"/assets/images/services/web-platforms.jpg\"/>\n<span class=\"tse-service-art-icon\"><i class=\"bi bi-window-stack\"></i></span>\n</a>\n<div class=\"tse-service-content\">\n<span class=\"eyebrow\"><span></span>WEB &amp; DIGITAL</span>\n<h3><a href=\"/services/web-platform-development\">Web Platforms &amp; Digital Experiences</a></h3>\n<p>TSE builds selected web platforms and professional digital experiences that help organizations present their services, communicate clearly and enable useful interactions with customers and teams.</p>\n<div class=\"tse-service-topics\">\n<span>Corporate and service websites</span><span>Customer-facing web portals</span><span>Selected e-commerce experiences</span> </div>\n<a class=\"inline-link\" href=\"/services/web-platform-development\">Explore Service <i class=\"bi bi-arrow-right\"></i></a>\n</div>\n</article>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(9, 3, 'A structured path from idea to launch.', '', 'services:2', 'static', '<section class=\"section section-tint\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Our Process</span><h2>A structured path from idea to launch.</h2><p>A practical delivery sequence based on TSE’s published Plan → Build → Launch approach.</p></div>\n<div class=\"row g-4 justify-content-center\">\n<div class=\"col-sm-6 col-xl\">\n<article class=\"tse-service-step reveal h-100\">\n<span><i class=\"bi bi-search\"></i></span><h3>Discover</h3><p>Understand users, workflows and the real business problem.</p>\n</article>\n</div>\n<div class=\"col-sm-6 col-xl\">\n<article class=\"tse-service-step reveal h-100\">\n<span><i class=\"bi bi-diagram-3\"></i></span><h3>Map</h3><p>Define screens, data, modules and operational priorities.</p>\n</article>\n</div>\n<div class=\"col-sm-6 col-xl\">\n<article class=\"tse-service-step reveal h-100\">\n<span><i class=\"bi bi-code-slash\"></i></span><h3>Build</h3><p>Develop the selected app, software platform or automation tool.</p>\n</article>\n</div>\n<div class=\"col-sm-6 col-xl\">\n<article class=\"tse-service-step reveal h-100\">\n<span><i class=\"bi bi-check2-circle\"></i></span><h3>Test</h3><p>Validate usability, data flow and key real-world scenarios.</p>\n</article>\n</div>\n<div class=\"col-sm-6 col-xl\">\n<article class=\"tse-service-step reveal h-100\">\n<span><i class=\"bi bi-rocket-takeoff\"></i></span><h3>Launch</h3><p>Deploy, support and improve the product after release.</p>\n</article>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(10, 3, 'Need a solution designed for your workflow?', '', 'services:3', 'static', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Need a solution designed for your workflow?</h2><p>Tell us the challenge and we can explore the right digital product approach.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 4, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(11, 4, 'Digital solutions for modern business.', '', 'projects:1', 'template', '<section class=\"section tse-product-section\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Projects &amp; Solutions</span><h2>Digital solutions for modern business.</h2><p>Explore solutions designed around reliable workflows, intuitive experiences and useful business information.</p></div>\n<div class=\"tse-project-principles row g-3 mb-5\">\n<div class=\"col-md-4\"><div class=\"tse-project-principle reveal\"><span><i class=\"bi bi-bounding-box\"></i></span><div><strong>Purposeful Architecture</strong><p>Software structures aligned with users, data and workflows.</p></div></div></div>\n<div class=\"col-md-4\"><div class=\"tse-project-principle reveal\"><span><i class=\"bi bi-window-stack\"></i></span><div><strong>Clear Digital Experience</strong><p>Simple, accessible interfaces for efficient everyday work.</p></div></div></div>\n<div class=\"col-md-4\"><div class=\"tse-project-principle reveal\"><span><i class=\"bi bi-arrows-angle-expand\"></i></span><div><strong>Ready to Evolve</strong><p>Maintainable platforms that can grow with business needs.</p></div></div></div>\n</div>\n<div class=\"tse-service-filter-shell\" id=\"project-catalog\">\n<div class=\"tse-service-filter-heading\"><div><span class=\"eyebrow\"><span></span>EXPLORE BY SERVICE</span><h3>Find your next digital solution.</h3></div><p aria-live=\"polite\" id=\"solution-count\">10 projects</p></div>\n<div aria-label=\"Filter projects by service\" class=\"project-filter tse-product-filters tse-service-filters\" role=\"group\">\n<a aria-pressed=\"true\" class=\"filter-btn active\" data-filter=\"All\" href=\"/projects#project-catalog\" role=\"button\"><i aria-hidden=\"true\" class=\"bi bi-grid\"></i><span>All Projects</span><small>10</small></a>\n<a aria-pressed=\"false\" class=\"filter-btn\" data-filter=\"mobile-app-development\" href=\"/projects?service=mobile-app-development#project-catalog\" role=\"button\"><i aria-hidden=\"true\" class=\"bi bi-phone\"></i><span>Mobile App Development</span><small>5</small></a>\n<a aria-pressed=\"false\" class=\"filter-btn\" data-filter=\"custom-software-development\" href=\"/projects?service=custom-software-development#project-catalog\" role=\"button\"><i aria-hidden=\"true\" class=\"bi bi-code-square\"></i><span>Custom Software Development</span><small>9</small></a>\n<a aria-pressed=\"false\" class=\"filter-btn\" data-filter=\"business-automation\" href=\"/projects?service=business-automation#project-catalog\" role=\"button\"><i aria-hidden=\"true\" class=\"bi bi-gear-wide-connected\"></i><span>Business Process Automation</span><small>9</small></a>\n<a aria-pressed=\"false\" class=\"filter-btn\" data-filter=\"web-platform-development\" href=\"/projects?service=web-platform-development#project-catalog\" role=\"button\"><i aria-hidden=\"true\" class=\"bi bi-window-stack\"></i><span>Web Platforms &amp; Digital Experiences</span><small>6</small></a>\n</div>\n</div>\n<div class=\"tse-product-list\" data-active-service=\"All\" id=\"project-grid\">\n<div class=\"tse-isotope-item\" data-filter-item=\"custom-software-development business-automation web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">01</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5\">\n<a aria-label=\"Explore ERP Software\" class=\"tse-product-art\" href=\"/projects/erp\">\n<img alt=\"ERP Software — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/erp/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Enterprise Resource Planning</span>\n<h3>ERP Software</h3><p>Unify finance, procurement, inventory, sales and operations in a modular enterprise platform.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Financial Management</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Procurement</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Inventory Control</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Sales Operations</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/erp\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"mobile-app-development custom-software-development business-automation\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">02</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5 order-lg-2\">\n<a aria-label=\"Explore HRM &amp; Payroll\" class=\"tse-product-art\" href=\"/projects/hrm\">\n<img alt=\"HRM &amp; Payroll — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/hrm/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7 order-lg-1\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Human Resource Management</span>\n<h3>HRM &amp; Payroll</h3><p>Simplify employee records, attendance, leave, payroll and performance workflows.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Employee Profiles</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Attendance &amp; Shifts</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Leave Management</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Payroll &amp; Benefits</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/hrm\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"mobile-app-development custom-software-development business-automation web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">03</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5\">\n<a aria-label=\"Explore CRM Platform\" class=\"tse-product-art\" href=\"/projects/crm\">\n<img alt=\"CRM Platform — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/crm/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Customer Relationship Management</span>\n<h3>CRM Platform</h3><p>Manage leads, opportunities, accounts, follow-ups and customer service in one shared workspace.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Lead Management</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Sales Pipeline</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Accounts &amp; Contacts</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Activities &amp; Tasks</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/crm\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"custom-software-development business-automation\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">04</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5 order-lg-2\">\n<a aria-label=\"Explore Inventory Management\" class=\"tse-product-art\" href=\"/projects/inventory\">\n<img alt=\"Inventory Management — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/inventory/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7 order-lg-1\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Stock &amp; Supply Chain</span>\n<h3>Inventory Management</h3><p>Control stock, warehouses, purchases, transfers and inventory movement with real-time visibility.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Item Catalog</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Multi-Warehouse</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Purchasing</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Stock Transfers</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/inventory\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"custom-software-development business-automation\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">05</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5\">\n<a aria-label=\"Explore Accounting &amp; Finance\" class=\"tse-product-art\" href=\"/projects/accounting\">\n<img alt=\"Accounting &amp; Finance — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/accounting/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Financial Operations</span>\n<h3>Accounting &amp; Finance</h3><p>Support bookkeeping, receivables, payables, expenses and finance reporting.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Chart of Accounts</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Journal Entries</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Accounts Receivable</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Accounts Payable</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/accounting\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"mobile-app-development custom-software-development business-automation\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">06</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5 order-lg-2\">\n<a aria-label=\"Explore POS &amp; Retail\" class=\"tse-product-art\" href=\"/projects/pos\">\n<img alt=\"POS &amp; Retail — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/pos/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7 order-lg-1\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Point of Sale</span>\n<h3>POS &amp; Retail</h3><p>Manage sales, billing, discounts, products and store performance from a practical retail interface.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Quick Checkout</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Product Catalog</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Offers &amp; Discounts</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Store Management</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/pos\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"custom-software-development business-automation web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">07</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5\">\n<a aria-label=\"Explore Document Management\" class=\"tse-product-art\" href=\"/projects/dms\">\n<img alt=\"Document Management — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/dms/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Digital Records &amp; Archive</span>\n<h3>Document Management</h3><p>Organize digital files with search, versioning, approval workflows and permission-based access.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Digital Repository</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Search &amp; Filters</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Versions &amp; History</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Approval Workflows</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/dms\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"custom-software-development business-automation web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">08</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5 order-lg-2\">\n<a aria-label=\"Explore Business Intelligence\" class=\"tse-product-art\" href=\"/projects/business-intelligence\">\n<img alt=\"Business Intelligence — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/business-intelligence/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7 order-lg-1\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Analytics &amp; Reporting</span>\n<h3>Business Intelligence</h3><p>Convert operational information into interactive dashboards, trends and decision-ready insights.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Executive Dashboards</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Data Integration</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Interactive Reports</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>KPI Monitoring</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/business-intelligence\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"mobile-app-development web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">09</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5\">\n<a aria-label=\"Explore E-Commerce Platform\" class=\"tse-product-art\" href=\"/projects/ecommerce\">\n<img alt=\"E-Commerce Platform — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/ecommerce/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Online Commerce</span>\n<h3>E-Commerce Platform</h3><p>Connect product discovery, checkout, orders, promotions and fulfillment in one online storefront.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Product Catalog</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Search &amp; Filtering</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Cart &amp; Checkout</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Order Operations</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/ecommerce\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n<div class=\"tse-isotope-item\" data-filter-item=\"mobile-app-development custom-software-development business-automation web-platform-development\">\n<article class=\"tse-product-row\">\n<span aria-hidden=\"true\" class=\"tse-product-index\">10</span>\n<div class=\"row align-items-stretch g-4 g-lg-5\">\n<div class=\"col-lg-5 order-lg-2\">\n<a aria-label=\"Explore Project Management\" class=\"tse-product-art\" href=\"/projects/project-management\">\n<img alt=\"Project Management — software and business technology\" loading=\"lazy\" src=\"/assets/images/projects/project-management/overview.svg\"/>\n<span class=\"product-art-action\"><i class=\"bi bi-arrow-up-right\"></i></span>\n</a>\n</div>\n<div class=\"col-lg-7 order-lg-1\">\n<div class=\"tse-product-copy h-100 d-flex flex-column justify-content-center\"><span class=\"eyebrow\"><span></span>Team Collaboration</span>\n<h3>Project Management</h3><p>Coordinate project milestones, workloads, approvals, documents and reporting.</p>\n<div class=\"tse-product-features\">\n<span><i class=\"bi bi-check-circle-fill\"></i>Project Workspaces</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Task &amp; Kanban Boards</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Milestones &amp; Timeline</span>\n<span><i class=\"bi bi-check-circle-fill\"></i>Approvals &amp; Comments</span>\n</div>\n<a class=\"btn btn-primary-tse align-self-start\" href=\"/projects/project-management\">View Project Details <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div>\n</article>\n</div>\n</div>\n<div class=\"no-results\" hidden=\"\" id=\"no-projects\">No matching solutions. Try a different category.</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(12, 4, 'Your business challenge deserves a tailored solution.', '', 'projects:2', 'static', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Your business challenge deserves a tailored solution.</h2><p>Explore the possibilities with TSE’s team, from the initial brief to a defined implementation approach.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(13, 5, 'Different industries. Shared ambition.', '', 'clients:1', 'template', '<section class=\"section tse-clients-section\"><div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Client Sectors</span><h2>Different industries. Shared ambition.</h2><p>Business environments where reliable software, digital platforms and efficient workflows can make a difference.</p></div>\n<div class=\"tse-client-wall row g-3 g-lg-4\">\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-buildings\"></i></span>\n<h3>Corporate &amp; Operations</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-bag-check\"></i></span>\n<h3>Retail &amp; Commerce</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-mortarboard\"></i></span>\n<h3>Education &amp; Training</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-briefcase\"></i></span>\n<h3>Professional Services</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-graph-up-arrow\"></i></span>\n<h3>Growing Enterprises</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\">\n<article class=\"tse-client-tile reveal h-100\">\n<span class=\"tse-client-mark\"><i class=\"bi bi-phone\"></i></span>\n<h3>Field &amp; Service Teams</h3>\n</article>\n</div>\n<div class=\"col-6 col-md-4 col-lg-3\"><article class=\"tse-client-tile reveal h-100\"><span class=\"tse-client-mark\"><i class=\"bi bi-code-square\"></i></span><h3>Digital Product Teams</h3></article></div>\n<div class=\"col-6 col-md-4 col-lg-3\"><article class=\"tse-client-tile reveal h-100\"><span class=\"tse-client-mark\"><i class=\"bi bi-chat-left-dots\"></i></span><h3>Customer Service Operations</h3></article></div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(14, 5, 'Partnership is a process, not a hand-off.', '', 'clients:2', 'static', '<section class=\"section section-tint\"><div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>How We Collaborate</span><h2>Partnership is a process, not a hand-off.</h2><p>Collaborative discovery, transparent milestones and useful feedback help transform an idea into a dependable digital product.</p></div>\n<div class=\"row g-4\">\n<div class=\"col-md-6 col-xl-3\"><article class=\"feature-card reveal h-100\"><span class=\"feature-icon\"><i class=\"bi bi-chat-square-text\"></i></span><h3>Listen First</h3><p>Clarify goals and review the existing processes before deciding on technology.</p></article></div>\n<div class=\"col-md-6 col-xl-3\"><article class=\"feature-card reveal h-100\"><span class=\"feature-icon\"><i class=\"bi bi-diagram-3\"></i></span><h3>Plan Together</h3><p>Map screens, workflows, integrations and delivery priorities with stakeholders.</p></article></div>\n<div class=\"col-md-6 col-xl-3\"><article class=\"feature-card reveal h-100\"><span class=\"feature-icon\"><i class=\"bi bi-kanban\"></i></span><h3>Build with Visibility</h3><p>Review progress and test practical scenarios as the solution develops.</p></article></div>\n<div class=\"col-md-6 col-xl-3\"><article class=\"feature-card reveal h-100\"><span class=\"feature-icon\"><i class=\"bi bi-arrow-repeat\"></i></span><h3>Support Long-Term</h3><p>Plan enhancements and respond to changing business and user needs.</p></article></div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(15, 5, 'Solutions aligned to your organization’s way of working.', '', 'clients:3', 'static', '<section class=\"section\"><div class=\"container\">\n<div class=\"row g-5 align-items-center\">\n<div class=\"col-lg-6 reveal\">\n<div class=\"tse-clients-graphic\"><img alt=\"Illustration of connected digital teams and business systems\" loading=\"lazy\" src=\"/assets/images/services/web-platforms.jpg\"/></div>\n</div>\n<div class=\"col-lg-6 reveal\">\n<span class=\"eyebrow\"><span></span>WORKING WITH TSE</span>\n<h2 class=\"tse-editorial-title\">Solutions aligned to your organization’s way of working.</h2>\n<p class=\"tse-editorial-lead\">No two organizations work exactly alike. The right digital product should account for workflows, teams, data and goals from the beginning.</p>\n<p>Whether your team needs a service portal, a mobile tool or a connected business system, our approach emphasizes clear requirements, practical features and dependable support.</p>\n<a class=\"btn btn-primary-tse mt-3\" href=\"/contact\">Discuss an Opportunity <i class=\"bi bi-arrow-up-right\"></i></a>\n</div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 4, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(16, 5, 'Let’s build what your team needs next.', '', 'clients:4', 'static', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Let’s build what your team needs next.</h2><p>Share the business goal, and TSE can help explore a suitable solution approach.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 5, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49');
INSERT INTO `page_sections` (`id`, `page_id`, `title`, `subtitle`, `section_type`, `content_type`, `html`, `dynamic_module_id`, `conditions`, `sorts`, `limit_count`, `mapping`, `styles`, `show_heading`, `order_no`, `status`, `elements`, `item_selector`, `bindings`, `created_at`, `updated_at`) VALUES
(17, 6, 'Ideas are better when we build them together.', '', 'contact:1', 'template', '<section class=\"section tse-contact-section\"><div class=\"container\">\n<div class=\"row g-4 align-items-stretch\">\n<div class=\"col-lg-5\"><aside class=\"contact-aside reveal h-100\">\n<span class=\"eyebrow\"><span></span>LET\'S CONNECT</span>\n<h2>Ideas are better when we build them together.</h2>\n<p>Tell us about your goals, existing process or product requirements. We’ll help you identify a useful way forward.</p>\n<div class=\"contact-line\"><span><i class=\"bi bi-telephone\"></i></span><div><small>Telephone</small><a href=\"tel:+8801974885570\">+880 1974 885570</a></div></div>\n<div class=\"contact-line\"><span><i class=\"bi bi-envelope\"></i></span><div><small>Email</small><a href=\"mailto:infos@tsebd.com\">infos@tsebd.com</a></div></div>\n<div class=\"contact-line\"><span><i class=\"bi bi-geo-alt\"></i></span><div><small>Office</small><strong>House 6, Road 2, Block D, Banasree, Rampura, Dhaka 1218, Bangladesh</strong></div></div>\n<div class=\"contact-social\">\n<span>Connect with TSE</span>\n<div aria-label=\"Find TSE on social platforms\" class=\"footer-social\">\n<a aria-label=\"Find TSE on Facebook\" href=\"https://www.facebook.com/search/top?q=The%20Software%20Engineers%20Ltd\" rel=\"noopener noreferrer\" target=\"_blank\" title=\"Find TSE on Facebook\"><i class=\"bi bi-facebook\"></i></a>\n<a aria-label=\"Find TSE on LinkedIn\" href=\"https://www.linkedin.com/search/results/companies/?keywords=The%20Software%20Engineers%20Ltd\" rel=\"noopener noreferrer\" target=\"_blank\" title=\"Find TSE on LinkedIn\"><i class=\"bi bi-linkedin\"></i></a>\n<a aria-label=\"Find TSE on YouTube\" href=\"https://www.youtube.com/results?search_query=The+Software+Engineers+Ltd\" rel=\"noopener noreferrer\" target=\"_blank\" title=\"Find TSE on YouTube\"><i class=\"bi bi-youtube\"></i></a>\n<a aria-label=\"Find TSE on Instagram\" href=\"https://www.instagram.com/\" rel=\"noopener noreferrer\" target=\"_blank\" title=\"Find TSE on Instagram\"><i class=\"bi bi-instagram\"></i></a>\n</div>\n</div>\n</aside></div>\n<div class=\"col-lg-7\"><div class=\"contact-form-wrap reveal h-100\">\n<span class=\"eyebrow\"><span></span>PROJECT ENQUIRY</span><h2>Tell us about your project.</h2>\n<form action=\"/contact\" class=\"row g-3\" id=\"contact-form\" method=\"post\">\n<input name=\"csrf\" type=\"hidden\" value=\"3ffeabfa883ff5028392debb3542d218\"/>\n<div class=\"visually-hidden\"><label>Website<input autocomplete=\"off\" name=\"website\" tabindex=\"-1\" type=\"text\"/></label></div>\n<div class=\"col-md-6\"><label class=\"form-label\" for=\"tse-name\">Your name *</label><input class=\"form-control\" id=\"tse-name\" maxlength=\"120\" name=\"name\" placeholder=\"Full name\" required=\"\" value=\"\"/></div>\n<div class=\"col-md-6\"><label class=\"form-label\" for=\"tse-email\">Email address *</label><input class=\"form-control\" id=\"tse-email\" name=\"email\" placeholder=\"you@company.com\" required=\"\" type=\"email\" value=\"\"/></div>\n<div class=\"col-md-6\"><label class=\"form-label\" for=\"tse-company\">Company</label><input class=\"form-control\" id=\"tse-company\" maxlength=\"150\" name=\"company\" placeholder=\"Organization name\" value=\"\"/></div>\n<div class=\"col-md-6\"><label class=\"form-label\" for=\"tse-service\">Interested in</label><select class=\"form-select\" id=\"tse-service\" name=\"service\"><option value=\"\">Select a service</option><option value=\"Custom Software Development\">Custom Software Development</option><option value=\"Mobile App Development\">Mobile App Development</option><option value=\"Business Process Automation\">Business Process Automation</option><option value=\"Web Platforms &amp; Digital Experiences\">Web Platforms &amp; Digital Experiences</option><option value=\"Other\">Other</option></select></div>\n<div class=\"col-12\"><label class=\"form-label\" for=\"tse-message\">Project overview *</label><textarea class=\"form-control\" id=\"tse-message\" maxlength=\"4000\" minlength=\"15\" name=\"message\" placeholder=\"Describe your workflow, goals or project requirements...\" required=\"\" rows=\"6\"></textarea></div>\n<div class=\"col-12\"><button class=\"btn btn-primary-tse\" type=\"submit\">Send Enquiry <i class=\"bi bi-arrow-right\"></i></button><p class=\"form-help\">Email delivery requires PHP mail configuration. You can also email us directly.</p></div>\n</form>\n</div></div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(18, 6, 'Find The Software Engineers in Dhaka.', '', 'contact:2', 'template', '<section class=\"section section-tint tse-location-section\" id=\"location\"><div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Visit Our Office</span><h2>Find The Software Engineers in Dhaka.</h2><p>Our Banasree, Rampura location is shown using a Google Maps address search.</p></div>\n<div class=\"row g-4 align-items-stretch\">\n<div class=\"col-lg-4\"><aside class=\"tse-location-info reveal h-100\"><span class=\"eyebrow\"><span></span>TSE HEAD OFFICE</span><h3>Dhaka, Bangladesh</h3><p>House 6, Road 2, Block D, Banasree, Rampura, Dhaka 1218, Bangladesh</p><a class=\"btn btn-primary-tse\" href=\"https://www.google.com/maps/search/?api=1&amp;query=House%206%2C%20Road%202%2C%20Block%20D%2C%20Banasree%2C%20Rampura%2C%20Dhaka%201218%2C%20Bangladesh\" rel=\"noopener noreferrer\" target=\"_blank\">Open in Google Maps <i class=\"bi bi-box-arrow-up-right\"></i></a></aside></div>\n<div class=\"col-lg-8\"><div class=\"tse-map-frame reveal\"><iframe allowfullscreen=\"\" height=\"425\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\" src=\"https://www.google.com/maps?q=House%206%2C%20Road%202%2C%20Block%20D%2C%20Banasree%2C%20Rampura%2C%20Dhaka%201218%2C%20Bangladesh&amp;output=embed\" style=\"border:0\" title=\"Map of The Software Engineers Ltd. at Banasree, Rampura, Dhaka\" width=\"100%\"></iframe></div></div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(19, 7, 'Information submitted through forms', '', 'privacy:1', 'static', '<section class=\"section\"><div class=\"container tse-legal-container\">\n<h2>Information submitted through forms</h2><p>When you send an enquiry, the form may collect your name, email address, company name, service interest and the message you provide. These details are intended to support communication about your request.</p>\n<h2>Website services</h2><p>The website uses externally hosted font and interface libraries. The Contact page embeds Google Maps, which is operated by Google and may process information according to its own policies.</p>\n<h2>Contact and requests</h2><p>If you have questions about information sent through this website, contact <a href=\"mailto:infos@tsebd.com\">infos@tsebd.com</a>. For data requests, contact our team at the email address above.</p>\n<h2>Updates</h2><p>We update this page when website forms and integrations change.</p>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(20, 8, 'Website information', '', 'terms:1', 'static', '<section class=\"section\"><div class=\"container tse-legal-container\">\n<h2>Website information</h2><p>Information on this website describes TSE services, technical capabilities and areas of software development. Project requirements, deliverables and commercial terms are defined through the relevant engagement.</p>\n<h2>Intellectual property</h2><p>The website\'s original branding and TSE-specific content should not be republished without appropriate permission. Third-party technology brands remain the property of their respective owners.</p>\n<h2>Enquiries and agreements</h2><p>Submitting an enquiry does not establish a service agreement or guarantee the availability of any specific product, timeline or commercial offer. A project begins after the parties agree on its scope and terms.</p>\n<h2>External links</h2><p>The site may link to mapping services and external platforms. TSE does not control their content or privacy practices.</p>\n<h2>Contact</h2><p>For questions about this website, contact <a href=\"mailto:infos@tsebd.com\">infos@tsebd.com</a>.</p>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(21, 9, 'Find the information you need.', '', 'sitemap:1', 'template', '<section class=\"section\"><div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Website Directory</span><h2>Find the information you need.</h2></div>\n<div class=\"row g-4 justify-content-center\">\n<div class=\"col-md-6\"><div class=\"tse-sitemap-card reveal\"><h2>Main Pages</h2><ul><li><a href=\"/\">Home<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/about\">About Us<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/services\">Services<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects\">Projects &amp; Solutions<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/clients\">Clients &amp; Industries<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/contact\">Contact Us<i class=\"bi bi-arrow-up-right\"></i></a></li></ul></div></div>\n<div class=\"col-md-6\"><div class=\"tse-sitemap-card reveal\"><h2>Services</h2><ul>\n<li><a href=\"/services/mobile-app-development\">Mobile App Development<i class=\"bi bi-arrow-up-right\"></i></a></li>\n<li><a href=\"/services/custom-software-development\">Custom Software Development<i class=\"bi bi-arrow-up-right\"></i></a></li>\n<li><a href=\"/services/business-automation\">Business Process Automation<i class=\"bi bi-arrow-up-right\"></i></a></li>\n<li><a href=\"/services/web-platform-development\">Web Platforms &amp; Digital Experiences<i class=\"bi bi-arrow-up-right\"></i></a></li>\n</ul></div></div>\n<div class=\"col-md-6\"><div class=\"tse-sitemap-card reveal\"><h2>Project Details</h2><ul><li><a href=\"/projects/erp\">ERP Software<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/hrm\">HRM &amp; Payroll<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/crm\">CRM Platform<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/inventory\">Inventory Management<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/accounting\">Accounting &amp; Finance<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/pos\">POS &amp; Retail<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/dms\">Document Management<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/business-intelligence\">Business Intelligence<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/ecommerce\">E-Commerce Platform<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/projects/project-management\">Project Management<i class=\"bi bi-arrow-up-right\"></i></a></li></ul></div></div>\n<div class=\"col-md-6\"><div class=\"tse-sitemap-card reveal\"><h2>Website Information</h2><ul><li><a href=\"/privacy\">Privacy Policy<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/terms\">Terms of Use<i class=\"bi bi-arrow-up-right\"></i></a></li><li><a href=\"/sitemap\">Sitemap<i class=\"bi bi-arrow-up-right\"></i></a></li></ul></div></div>\n</div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(22, 10, 'Purposeful technology. Thoughtful engineering.', '', 'service-detail:1', 'template', '<section class=\"section tse-service-detail-intro\">\n<div class=\"container\">\n<div class=\"row g-5 align-items-center\">\n<div class=\"col-lg-6 reveal\">\n<span class=\"eyebrow\"><span></span>MOBILE EXPERIENCES</span>\n<h2 class=\"tse-editorial-title\">Purposeful technology. Thoughtful engineering.</h2>\n<p class=\"tse-editorial-lead\">TSE develops mobile applications that bring customer and team workflows into a fast, convenient digital experience. Planning begins with real users, common tasks and a clear product goal.</p>\n<p>From the initial brief through product design and testing, our focus is on building technology that supports clear business goals and stays practical for the people using it.</p>\n<div class=\"tse-service-detail-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/contact\">Discuss This Service <i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"inline-link\" href=\"#service-projects\">See Related Projects <i class=\"bi bi-arrow-right\"></i></a>\n</div>\n</div>\n<div class=\"col-lg-6 reveal\">\n<figure class=\"tse-service-detail-media\">\n<img alt=\"Illustration of Mobile App Development\" loading=\"lazy\" src=\"/assets/images/services/mobile-apps.jpg\"/>\n<figcaption>Built around business requirements, user experience and dependable delivery.</figcaption>\n</figure>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(23, 10, 'What this service can include.', '', 'service-detail:2', 'template', '<section class=\"section section-tint\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Core Capabilities</span><h2>What this service can include.</h2><p>Every delivery is scoped to the operational needs, users and systems involved.</p></div>\n<div class=\"row g-4 justify-content-center\">\n<div class=\"col-md-6 col-xl-3\">\n<article class=\"tse-service-feature reveal h-100\">\n<div class=\"tse-feature-icon\"><i class=\"bi bi-signpost-split\"></i></div>\n<h3>Product Discovery</h3>\n<p>Map user journeys, essential screens and business requirements before development begins.</p>\n</article>\n</div>\n<div class=\"col-md-6 col-xl-3\">\n<article class=\"tse-service-feature reveal h-100\">\n<div class=\"tse-feature-icon\"><i class=\"bi bi-phone\"></i></div>\n<h3>User-Centered Interfaces</h3>\n<p>Build understandable mobile interfaces that prioritize frequent tasks and accessible navigation.</p>\n</article>\n</div>\n<div class=\"col-md-6 col-xl-3\">\n<article class=\"tse-service-feature reveal h-100\">\n<div class=\"tse-feature-icon\"><i class=\"bi bi-diagram-3\"></i></div>\n<h3>Connected Workflows</h3>\n<p>Link the application to relevant data, business systems, APIs and service processes.</p>\n</article>\n</div>\n<div class=\"col-md-6 col-xl-3\">\n<article class=\"tse-service-feature reveal h-100\">\n<div class=\"tse-feature-icon\"><i class=\"bi bi-patch-check\"></i></div>\n<h3>Quality &amp; Launch Readiness</h3>\n<p>Review practical scenarios, performance, usability and production-launch needs.</p>\n</article>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(24, 10, 'Digital experiences for real operating needs.', '', 'service-detail:3', 'template', '<section class=\"section\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Potential Applications</span><h2>Digital experiences for real operating needs.</h2><p>Business applications and workflows supported through this service.</p></div>\n<div class=\"row g-3 justify-content-center\">\n<div class=\"col-sm-6 col-lg-3\"><div class=\"tse-service-usecase reveal h-100\"><i class=\"bi bi-check-circle\"></i><strong>Customer self-service applications</strong></div></div>\n<div class=\"col-sm-6 col-lg-3\"><div class=\"tse-service-usecase reveal h-100\"><i class=\"bi bi-check-circle\"></i><strong>Field team and task management</strong></div></div>\n<div class=\"col-sm-6 col-lg-3\"><div class=\"tse-service-usecase reveal h-100\"><i class=\"bi bi-check-circle\"></i><strong>Mobile forms and status updates</strong></div></div>\n<div class=\"col-sm-6 col-lg-3\"><div class=\"tse-service-usecase reveal h-100\"><i class=\"bi bi-check-circle\"></i><strong>Business app interfaces</strong></div></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 4, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(25, 10, 'A clear approach to better outcomes.', '', 'service-detail:4', 'template', '<section class=\"section tse-service-process-section section-tint\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>How We Deliver</span><h2>A clear approach to better outcomes.</h2><p>From requirements through a supported rollout, TSE takes a structured and collaborative approach.</p></div>\n<div class=\"tse-service-process-grid\">\n<article class=\"tse-service-process-step reveal\">\n<span>01</span><strong>Define the mobile use case</strong>\n</article>\n<article class=\"tse-service-process-step reveal\">\n<span>02</span><strong>Map screens and data flows</strong>\n</article>\n<article class=\"tse-service-process-step reveal\">\n<span>03</span><strong>Build and integrate</strong>\n</article>\n<article class=\"tse-service-process-step reveal\">\n<span>04</span><strong>Validate across devices</strong>\n</article>\n<article class=\"tse-service-process-step reveal\">\n<span>05</span><strong>Launch and improve</strong>\n</article>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 5, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(26, 10, 'Explore Mobile App Development projects.', '', 'service-detail:5', 'template', '<section class=\"section tse-service-projects\" id=\"service-projects\">\n<div class=\"container\">\n<div class=\"tse-related-project-heading\">\n<div><span class=\"eyebrow\"><span></span>RELATED PROJECTS</span><h2>Explore Mobile App Development projects.</h2><p>Discover the software solutions connected to this service and explore their features, interface previews and technology.</p></div>\n<div class=\"tse-slider-controls\" data-slider-controls=\"\" hidden=\"\"><button aria-controls=\"service-project-track\" aria-label=\"Previous projects\" data-project-prev=\"\" type=\"button\"><i aria-hidden=\"true\" class=\"bi bi-arrow-left\"></i><span aria-hidden=\"true\" class=\"tse-slider-symbol\">←</span></button><button aria-controls=\"service-project-track\" aria-label=\"Next projects\" data-project-next=\"\" type=\"button\"><i aria-hidden=\"true\" class=\"bi bi-arrow-right\"></i><span aria-hidden=\"true\" class=\"tse-slider-symbol\">→</span></button></div>\n</div>\n<div aria-label=\"Related projects carousel\" class=\"tse-service-project-track\" data-project-slider=\"\" id=\"service-project-track\" role=\"region\" tabindex=\"0\">\n<div class=\"tse-service-project-slide\"><article class=\"project-card reveal\" data-category=\"people\">\n<a aria-label=\"View HRM &amp; Payroll details\" class=\"project-img\" href=\"/projects/hrm\"><img alt=\"Illustration of HRM &amp; Payroll\" loading=\"lazy\" src=\"/assets/images/projects/hrm/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Human Resource Management</span><h3><a href=\"/projects/hrm\">HRM &amp; Payroll</a></h3><p>Simplify employee records, attendance, leave, payroll and performance workflows.</p><a class=\"inline-link\" href=\"/projects/hrm\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"tse-service-project-slide\"><article class=\"project-card reveal\" data-category=\"business\">\n<a aria-label=\"View CRM Platform details\" class=\"project-img\" href=\"/projects/crm\"><img alt=\"Illustration of CRM Platform\" loading=\"lazy\" src=\"/assets/images/projects/crm/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Customer Relationship Management</span><h3><a href=\"/projects/crm\">CRM Platform</a></h3><p>Manage leads, opportunities, accounts, follow-ups and customer service in one shared workspace.</p><a class=\"inline-link\" href=\"/projects/crm\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"tse-service-project-slide\"><article class=\"project-card reveal\" data-category=\"commerce\">\n<a aria-label=\"View POS &amp; Retail details\" class=\"project-img\" href=\"/projects/pos\"><img alt=\"Illustration of POS &amp; Retail\" loading=\"lazy\" src=\"/assets/images/projects/pos/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Point of Sale</span><h3><a href=\"/projects/pos\">POS &amp; Retail</a></h3><p>Manage sales, billing, discounts, products and store performance from a practical retail interface.</p><a class=\"inline-link\" href=\"/projects/pos\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"tse-service-project-slide\"><article class=\"project-card reveal\" data-category=\"commerce\">\n<a aria-label=\"View E-Commerce Platform details\" class=\"project-img\" href=\"/projects/ecommerce\"><img alt=\"Illustration of E-Commerce Platform\" loading=\"lazy\" src=\"/assets/images/projects/ecommerce/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Online Commerce</span><h3><a href=\"/projects/ecommerce\">E-Commerce Platform</a></h3><p>Connect product discovery, checkout, orders, promotions and fulfillment in one online storefront.</p><a class=\"inline-link\" href=\"/projects/ecommerce\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"tse-service-project-slide\"><article class=\"project-card reveal\" data-category=\"operations\">\n<a aria-label=\"View Project Management details\" class=\"project-img\" href=\"/projects/project-management\"><img alt=\"Illustration of Project Management\" loading=\"lazy\" src=\"/assets/images/projects/project-management/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Team Collaboration</span><h3><a href=\"/projects/project-management\">Project Management</a></h3><p>Coordinate project milestones, workloads, approvals, documents and reporting.</p><a class=\"inline-link\" href=\"/projects/project-management\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n</div>\n<div class=\"tse-service-slider-footer\"><span aria-live=\"polite\" class=\"tse-slider-position\" data-slider-position=\"\">5 related projects</span><a class=\"btn btn-primary-tse\" href=\"/projects?service=mobile-app-development#project-catalog\">View All Projects <i class=\"bi bi-arrow-up-right\"></i></a></div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 6, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(27, 10, 'Connected capabilities for connected businesses.', '', 'service-detail:6', 'template', '<section class=\"section section-tint\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>Explore More TSE Services</span><h2>Connected capabilities for connected businesses.</h2></div>\n<div class=\"row g-3\">\n<div class=\"col-md-6 col-xl-4\">\n<a class=\"tse-service-related reveal\" href=\"/services/custom-software-development\">\n<span><i class=\"bi bi-code-square\"></i></span><strong>Custom Software Development</strong><i class=\"bi bi-arrow-up-right\"></i>\n</a>\n</div>\n<div class=\"col-md-6 col-xl-4\">\n<a class=\"tse-service-related reveal\" href=\"/services/business-automation\">\n<span><i class=\"bi bi-gear-wide-connected\"></i></span><strong>Business Process Automation</strong><i class=\"bi bi-arrow-up-right\"></i>\n</a>\n</div>\n<div class=\"col-md-6 col-xl-4\">\n<a class=\"tse-service-related reveal\" href=\"/services/web-platform-development\">\n<span><i class=\"bi bi-window-stack\"></i></span><strong>Web Platforms &amp; Digital Experiences</strong><i class=\"bi bi-arrow-up-right\"></i>\n</a>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 7, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(28, 10, 'Let’s build the right solution for your team.', '', 'service-detail:7', 'template', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Let’s build the right solution for your team.</h2><p>Share your goals and TSE can help outline a practical digital delivery approach.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 8, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(29, 11, 'ERP Software', '', 'project-detail:0', 'template', '<section class=\"tse-solution-hero\" style=\"--solution-color:#2563eb;--solution-accent:#0ea5e9\">\n<div class=\"container\">\n<nav aria-label=\"Breadcrumb\" class=\"breadcrumb-line tse-solution-crumb\">\n<a href=\"/\">Home</a><i class=\"bi bi-chevron-right\"></i>\n<a href=\"/projects\">Projects</a><i class=\"bi bi-chevron-right\"></i>\n<span aria-current=\"page\">ERP</span>\n</nav>\n<div class=\"row g-5 align-items-center\">\n<div class=\"col-lg-6\">\n<div class=\"tse-solution-hero-copy reveal\">\n<div class=\"tse-solution-category\"><i class=\"bi bi-grid-1x2\"></i>Enterprise Resource Planning</div>\n<h1>ERP Software</h1>\n<h2>One connected view of your entire business.</h2>\n<p>Unify finance, procurement, inventory, sales and operations in a modular enterprise platform.</p>\n<div aria-label=\"Related services\" class=\"tse-project-service-links\"><a href=\"/services/custom-software-development\">Custom Software Development</a><a href=\"/services/business-automation\">Business Process Automation</a><a href=\"/services/web-platform-development\">Web Platforms &amp; Digital Experiences</a></div><div class=\"tse-solution-audience\"><i class=\"bi bi-people\"></i><span>Designed for growing companies and multi-department organizations</span></div>\n<div class=\"tse-solution-actions\">\n<a class=\"btn btn-primary-tse\" href=\"/contact\">Request a Demo <i class=\"bi bi-arrow-up-right\"></i></a>\n<a class=\"btn btn-ghost-tse\" href=\"#solution-features\">Explore Features <i class=\"bi bi-arrow-down\"></i></a>\n</div>\n</div>\n</div>\n<div class=\"col-lg-6\">\n<figure class=\"tse-solution-hero-visual reveal\">\n<div class=\"tse-solution-image-wrap\"><img alt=\"Illustrative ERP Software dashboard interface\" fetchpriority=\"high\" height=\"760\" src=\"/assets/images/projects/erp/overview.svg\" width=\"1200\"/></div>\n<figcaption><i class=\"bi bi-stars\"></i> Concept interface preview — actual screens vary by implementation</figcaption>\n</figure>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 1, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(30, 11, 'tse-solution-subnav', '', 'project-detail:1', 'template', '<nav aria-label=\"Solution page sections\" class=\"tse-solution-subnav\">\n<div class=\"container tse-solution-subnav-inner\">\n<a href=\"#solution-overview\">Overview</a>\n<a href=\"#solution-features\">Core Modules</a>\n<a href=\"#solution-interface\">Interface Preview</a>\n<a href=\"#solution-capabilities\">Capabilities</a>\n<a href=\"#solution-technology\">Technology</a>\n<a href=\"#solution-delivery\">Delivery</a>\n</div>\n</nav>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 2, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(31, 11, 'About ERP', '', 'project-detail:2', 'template', '<section class=\"section tse-solution-overview\" id=\"solution-overview\">\n<div class=\"container\">\n<div class=\"row align-items-center g-5\">\n<div class=\"col-lg-6 order-lg-2\">\n<div class=\"tse-solution-section-copy reveal\"><span class=\"eyebrow\"><span></span>THE SOLUTION AT A GLANCE</span><h2>About ERP</h2><p class=\"tse-solution-lead\">Bring disconnected departments onto one dependable operational system. An ERP solution helps teams work from consistent records, coordinate approvals and view the state of the business without chasing multiple spreadsheets.</p><div class=\"tse-solution-checks\">\n<div><i class=\"bi bi-check-circle-fill\"></i><span>A single source of operational information</span></div><div><i class=\"bi bi-check-circle-fill\"></i><span>Better visibility across departments</span></div><div><i class=\"bi bi-check-circle-fill\"></i><span>Consistent approvals and accountability</span></div><div><i class=\"bi bi-check-circle-fill\"></i><span>A foundation for future integrations</span></div> </div></div>\n</div>\n<div class=\"col-lg-6 order-lg-1\"><figure class=\"tse-solution-visual-card reveal\"><img alt=\"Illustrative workspace view for ERP Software\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/workspace.svg\" width=\"1200\"/><figcaption>One connected workspace, illustrated</figcaption></figure></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 3, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(32, 11, 'A connected set of capabilities.', '', 'project-detail:3', 'template', '<section class=\"section tse-solution-modules section-tint\" id=\"solution-features\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>FEATURED SOLUTIONS &amp; MODULES</span><h2>A connected set of capabilities.</h2><p>Explore the areas that can be configured for your team, processes and business priorities.</p></div>\n<div class=\"row g-4\">\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-cash-stack\"></i></div>\n<span class=\"tse-module-number\">01</span>\n<h3>Financial Management</h3><p>Manage ledgers, receivables, payments and financial summaries.</p>\n</article></div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-bag-check\"></i></div>\n<span class=\"tse-module-number\">02</span>\n<h3>Procurement</h3><p>Run purchase requests, approvals, purchase orders and vendor records.</p>\n</article></div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-box-seam\"></i></div>\n<span class=\"tse-module-number\">03</span>\n<h3>Inventory Control</h3><p>Track stock movement, warehouses, reorder needs and transfers.</p>\n</article></div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-cart-check\"></i></div>\n<span class=\"tse-module-number\">04</span>\n<h3>Sales Operations</h3><p>Connect customer quotations, orders and billing activity.</p>\n</article></div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-shield-lock\"></i></div>\n<span class=\"tse-module-number\">05</span>\n<h3>Role &amp; Approval Setup</h3><p>Set permissions, review stages and responsibility by department.</p>\n</article></div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"tse-solution-module reveal\">\n<div class=\"tse-solution-module-icon\"><i class=\"bi bi-bar-chart-line\"></i></div>\n<span class=\"tse-module-number\">06</span>\n<h3>Management Reporting</h3><p>Explore consolidated operational indicators and drill-down reports.</p>\n</article></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 4, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(33, 11, 'Explore the product experience.', '', 'project-detail:4', 'template', '<section class=\"section tse-solution-showcase\" id=\"solution-interface\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>A CLOSER LOOK</span><h2>Explore the product experience.</h2><p>Switch between sample interface views to see how information can be organized across the solution.</p></div>\n<div aria-label=\"ERP interface preview\" class=\"tse-solution-tabs reveal\" role=\"tablist\">\n<button aria-controls=\"product-panel-0\" aria-selected=\"true\" class=\"tse-solution-tab is-active\" data-shot-tab=\"0\" id=\"product-tab-0\" role=\"tab\" tabindex=\"0\" type=\"button\"><span>01</span>Command Center</button>\n<button aria-controls=\"product-panel-1\" aria-selected=\"false\" class=\"tse-solution-tab\" data-shot-tab=\"1\" id=\"product-tab-1\" role=\"tab\" tabindex=\"-1\" type=\"button\"><span>02</span>Operations Workspace</button>\n<button aria-controls=\"product-panel-2\" aria-selected=\"false\" class=\"tse-solution-tab\" data-shot-tab=\"2\" id=\"product-tab-2\" role=\"tab\" tabindex=\"-1\" type=\"button\"><span>03</span>Business Reporting</button>\n</div>\n<div class=\"tse-solution-gallery reveal\">\n<div aria-labelledby=\"product-tab-0\" class=\"tse-solution-gallery-panel is-active\" id=\"product-panel-0\" role=\"tabpanel\">\n<div class=\"tse-solution-gallery-media\"><img alt=\"Illustrative Command Center interface for ERP\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/overview.svg\" width=\"1200\"/></div>\n<div class=\"tse-solution-gallery-description\"><div><span>SCREEN 01 / 03</span><h3>Command Center</h3><p>A high-level picture of operational activity, key tasks and trends.</p></div><small>Illustrative UI — not an actual client system screenshot</small></div>\n</div>\n<div aria-labelledby=\"product-tab-1\" class=\"tse-solution-gallery-panel\" hidden=\"\" id=\"product-panel-1\" role=\"tabpanel\">\n<div class=\"tse-solution-gallery-media\"><img alt=\"Illustrative Operations Workspace interface for ERP\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/workspace.svg\" width=\"1200\"/></div>\n<div class=\"tse-solution-gallery-description\"><div><span>SCREEN 02 / 03</span><h3>Operations Workspace</h3><p>Structured records, approvals and module-specific work queues.</p></div><small>Illustrative UI — not an actual client system screenshot</small></div>\n</div>\n<div aria-labelledby=\"product-tab-2\" class=\"tse-solution-gallery-panel\" hidden=\"\" id=\"product-panel-2\" role=\"tabpanel\">\n<div class=\"tse-solution-gallery-media\"><img alt=\"Illustrative Business Reporting interface for ERP\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/reports.svg\" width=\"1200\"/></div>\n<div class=\"tse-solution-gallery-description\"><div><span>SCREEN 03 / 03</span><h3>Business Reporting</h3><p>Track department performance and investigate the underlying data.</p></div><small>Illustrative UI — not an actual client system screenshot</small></div>\n</div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 5, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(34, 11, 'Designed around the work behind the screen.', '', 'project-detail:5', 'template', '<section class=\"section tse-solution-stories section-tint\" id=\"solution-capabilities\">\n<div class=\"container\">\n<div class=\"tse-solution-stories-heading text-center reveal\"><span class=\"eyebrow\"><span></span>BUILT FOR DAY-TO-DAY OPERATIONS</span><h2>Designed around the work behind the screen.</h2><p>Useful software connects clear interfaces with practical processes, governance and actionable information.</p></div>\n<div class=\"row g-5 align-items-center tse-solution-story\">\n<div class=\"col-lg-6\"><figure class=\"tse-solution-visual-card reveal\"><img alt=\"Illustration of Connect the moving parts\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/workspace.svg\" width=\"1200\"/><figcaption>Connect the moving parts — concept illustration</figcaption></figure></div>\n<div class=\"col-lg-6\"><div class=\"tse-solution-story-copy reveal\"><span class=\"tse-story-number\">01 / WHY IT MATTERS</span><h3>Connect the moving parts</h3><p>Finance, purchasing, stock and sales can share the same reference data. This reduces re-entry and provides a clearer view of day-to-day activity.</p><ul><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Shared master data</li><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Configurable process routes</li><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Cross-module visibility</li></ul></div></div>\n</div>\n<div class=\"row g-5 align-items-center tse-solution-story tse-solution-story-reverse\">\n<div class=\"col-lg-6 order-lg-2\"><figure class=\"tse-solution-visual-card reveal\"><img alt=\"Illustration of Make decisions with better context\" height=\"760\" loading=\"lazy\" src=\"/assets/images/projects/erp/reports.svg\" width=\"1200\"/><figcaption>Make decisions with better context — concept illustration</figcaption></figure></div>\n<div class=\"col-lg-6 order-lg-1\"><div class=\"tse-solution-story-copy reveal\"><span class=\"tse-story-number\">02 / WHY IT MATTERS</span><h3>Make decisions with better context</h3><p>Dashboards and detailed reports help managers follow changes, identify bottlenecks and take action with supporting information.</p><ul><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Actionable dashboards</li><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Role-sensitive reporting</li><li><i class=\"bi bi-arrow-right-circle-fill\"></i>Traceable activity history</li></ul></div></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 6, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(35, 11, 'Built on a flexible technical foundation.', '', 'project-detail:6', 'template', '<section class=\"section tse-solution-tech\" id=\"solution-technology\">\n<div class=\"container\">\n<div class=\"row g-4 align-items-start\">\n<div class=\"col-lg-4\"><div class=\"tse-solution-tech-intro reveal\"><span class=\"eyebrow\"><span></span>TECHNOLOGY &amp; ARCHITECTURE</span><h2>Built on a flexible technical foundation.</h2><p>A representative technology stack shows possible frontend, backend, data and integration choices. The final stack should be confirmed during technical assessment.</p><span class=\"tse-tech-disclaimer\"><i class=\"bi bi-info-circle\"></i> Reference options, not verified technologies from a delivered client project.</span></div></div>\n<div class=\"col-lg-8\"><div class=\"row g-3\">\n<div class=\"col-md-6\"><article class=\"tse-solution-tech-card reveal\"><div class=\"tse-tech-card-header\"><span><i class=\"bi bi-window-stack\"></i></span><h3>Frontend</h3></div><div class=\"tse-tech-tags\"><span>React</span><span>TypeScript</span><span>Bootstrap</span></div></article></div>\n<div class=\"col-md-6\"><article class=\"tse-solution-tech-card reveal\"><div class=\"tse-tech-card-header\"><span><i class=\"bi bi-hdd-network\"></i></span><h3>Backend</h3></div><div class=\"tse-tech-tags\"><span>Laravel / PHP</span><span>REST APIs</span><span>Queue workers</span></div></article></div>\n<div class=\"col-md-6\"><article class=\"tse-solution-tech-card reveal\"><div class=\"tse-tech-card-header\"><span><i class=\"bi bi-database\"></i></span><h3>Data</h3></div><div class=\"tse-tech-tags\"><span>PostgreSQL / MySQL</span><span>Redis cache</span><span>Backup strategy</span></div></article></div>\n<div class=\"col-md-6\"><article class=\"tse-solution-tech-card reveal\"><div class=\"tse-tech-card-header\"><span><i class=\"bi bi-plug\"></i></span><h3>Integration</h3></div><div class=\"tse-tech-tags\"><span>Accounting APIs</span><span>Payment gateways</span><span>ERP integrations</span></div></article></div>\n</div></div>\n</div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 7, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(36, 11, 'From business requirements to a working solution.', '', 'project-detail:7', 'template', '<section class=\"section section-tint tse-solution-delivery\" id=\"solution-delivery\">\n<div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>IMPLEMENTATION APPROACH</span><h2>From business requirements to a working solution.</h2><p>A practical delivery path keeps stakeholders involved as the software is scoped, built and introduced.</p></div>\n<div class=\"row g-4 tse-solution-steps\">\n<div class=\"col-md-6 col-xl-3\"><article class=\"tse-solution-step reveal\"><span>01</span><h3>Map departments and business rules</h3><p>Clarify users, objectives and success criteria.</p></article></div><div class=\"col-md-6 col-xl-3\"><article class=\"tse-solution-step reveal\"><span>02</span><h3>Configure core modules and access roles</h3><p>Translate agreed needs into tested workflows.</p></article></div><div class=\"col-md-6 col-xl-3\"><article class=\"tse-solution-step reveal\"><span>03</span><h3>Migrate and validate operational data</h3><p>Validate data, integrations, security and usability.</p></article></div><div class=\"col-md-6 col-xl-3\"><article class=\"tse-solution-step reveal\"><span>04</span><h3>Launch, train users and improve</h3><p>Support adoption and continuous improvement.</p></article></div> </div>\n</div>\n</section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 8, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(37, 11, 'Related business solutions.', '', 'project-detail:8', 'template', '<section class=\"section tse-solution-related\"><div class=\"container\">\n<div class=\"section-heading reveal\"><span class=\"eyebrow\"><span></span>EXPLORE MORE</span><h2>Related business solutions.</h2><p>Explore other platforms that can complement your requirements.</p></div>\n<div class=\"row g-4\">\n<div class=\"col-md-6 col-xl-4\"><article class=\"project-card reveal\" data-category=\"people\">\n<a aria-label=\"View HRM &amp; Payroll details\" class=\"project-img\" href=\"/projects/hrm\"><img alt=\"Illustration of HRM &amp; Payroll\" loading=\"lazy\" src=\"/assets/images/projects/hrm/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Human Resource Management</span><h3><a href=\"/projects/hrm\">HRM &amp; Payroll</a></h3><p>Simplify employee records, attendance, leave, payroll and performance workflows.</p><a class=\"inline-link\" href=\"/projects/hrm\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"project-card reveal\" data-category=\"business\">\n<a aria-label=\"View CRM Platform details\" class=\"project-img\" href=\"/projects/crm\"><img alt=\"Illustration of CRM Platform\" loading=\"lazy\" src=\"/assets/images/projects/crm/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Customer Relationship Management</span><h3><a href=\"/projects/crm\">CRM Platform</a></h3><p>Manage leads, opportunities, accounts, follow-ups and customer service in one shared workspace.</p><a class=\"inline-link\" href=\"/projects/crm\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n<div class=\"col-md-6 col-xl-4\"><article class=\"project-card reveal\" data-category=\"operations\">\n<a aria-label=\"View Inventory Management details\" class=\"project-img\" href=\"/projects/inventory\"><img alt=\"Illustration of Inventory Management\" loading=\"lazy\" src=\"/assets/images/projects/inventory/overview.svg\"/><span class=\"img-arrow\"><i class=\"bi bi-arrow-up-right\"></i></span></a>\n<div class=\"project-content\"><span class=\"project-tag\">Stock &amp; Supply Chain</span><h3><a href=\"/projects/inventory\">Inventory Management</a></h3><p>Control stock, warehouses, purchases, transfers and inventory movement with real-time visibility.</p><a class=\"inline-link\" href=\"/projects/inventory\">View Project Details <i class=\"bi bi-arrow-right\"></i></a></div>\n</article>\n</div>\n</div>\n<div class=\"text-center mt-5\"><a class=\"tse-solution-all-link\" href=\"/projects\">View all solutions <i class=\"bi bi-arrow-up-right\"></i></a></div>\n</div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 9, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(38, 11, 'Ready to discuss ERP for your organization?', '', 'project-detail:9', 'template', '<section class=\"cta-section\"><div class=\"container\"><div class=\"cta-inner reveal\"><div><span class=\"eyebrow\"><span></span>LET\'S BUILD BETTER</span><h2>Ready to discuss ERP for your organization?</h2><p>Share your requirements and we can explore the right modules, integration approach and delivery plan together.</p></div><a class=\"btn btn-white\" href=\"/contact\">Discuss Your Project <i class=\"bi bi-arrow-up-right\"></i></a></div></div></section>', NULL, '[]', '[]', NULL, '{}', '{}', 0, 10, 1, '[]', '', '[]', '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `page_views`
--

CREATE TABLE `page_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `path` varchar(255) DEFAULT NULL,
  `day` varchar(255) DEFAULT NULL,
  `views` bigint(20) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_views`
--

INSERT INTO `page_views` (`id`, `path`, `day`, `views`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, '/home', '2026-12-10', 2, 1, 1, '2026-12-10 07:21:22', '2026-12-10 07:21:22'),
(2, '/about', '2026-12-10', 1, 1, 1, '2026-12-10 07:21:32', '2026-12-10 07:21:32'),
(3, '/services/mobile-app-development', '2026-12-10', 1, 1, 1, '2026-12-10 07:21:41', '2026-12-10 07:21:41'),
(4, '/projects', '2026-12-10', 1, 1, 1, '2026-12-10 07:21:44', '2026-12-10 07:21:44'),
(5, '/clients', '2026-12-10', 1, 1, 1, '2026-12-10 07:21:49', '2026-12-10 07:21:49'),
(6, '/contact', '2026-12-10', 1, 1, 1, '2026-12-10 07:21:53', '2026-12-10 07:21:53');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `title`, `slug`, `description`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Roles / View', 'roles.view', '', 1, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(2, 'Roles / Create', 'roles.create', '', 2, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(3, 'Roles / Update', 'roles.update', '', 3, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(4, 'Roles / Delete', 'roles.delete', '', 4, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(5, 'Permissions / View', 'permissions.view', '', 5, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(6, 'Permissions / Create', 'permissions.create', '', 6, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(7, 'Permissions / Update', 'permissions.update', '', 7, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(8, 'Permissions / Delete', 'permissions.delete', '', 8, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(9, 'Assign Permissions / View', 'role_permissions.view', '', 9, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(10, 'Assign Permissions / Create', 'role_permissions.create', '', 10, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(11, 'Assign Permissions / Update', 'role_permissions.update', '', 11, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(12, 'Assign Permissions / Delete', 'role_permissions.delete', '', 12, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(13, 'Users / View', 'users.view', '', 13, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(14, 'Users / Create', 'users.create', '', 14, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(15, 'Users / Update', 'users.update', '', 15, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(16, 'Users / Delete', 'users.delete', '', 16, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(17, 'Module Registry / View', 'modules.view', '', 17, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(18, 'Module Registry / Create', 'modules.create', '', 18, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(19, 'Module Registry / Update', 'modules.update', '', 19, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(20, 'Module Registry / Delete', 'modules.delete', '', 20, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(21, 'Hero Slider / View', 'hero_sliders.view', '', 21, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(22, 'Hero Slider / Create', 'hero_sliders.create', '', 22, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(23, 'Hero Slider / Update', 'hero_sliders.update', '', 23, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(24, 'Hero Slider / Delete', 'hero_sliders.delete', '', 24, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(25, 'Company Certificates / View', 'certificates.view', '', 25, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(26, 'Company Certificates / Create', 'certificates.create', '', 26, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(27, 'Company Certificates / Update', 'certificates.update', '', 27, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(28, 'Company Certificates / Delete', 'certificates.delete', '', 28, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(29, 'Document Folders / View', 'document_folders.view', '', 29, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(30, 'Document Folders / Create', 'document_folders.create', '', 30, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(31, 'Document Folders / Update', 'document_folders.update', '', 31, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(32, 'Document Folders / Delete', 'document_folders.delete', '', 32, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(33, 'Documents / View', 'documents.view', '', 33, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(34, 'Documents / Create', 'documents.create', '', 34, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(35, 'Documents / Update', 'documents.update', '', 35, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(36, 'Documents / Delete', 'documents.delete', '', 36, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(37, 'Clients / View', 'clients.view', '', 37, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(38, 'Clients / Create', 'clients.create', '', 38, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(39, 'Clients / Update', 'clients.update', '', 39, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(40, 'Clients / Delete', 'clients.delete', '', 40, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(41, 'Team Members / View', 'team_members.view', '', 41, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(42, 'Team Members / Create', 'team_members.create', '', 42, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(43, 'Team Members / Update', 'team_members.update', '', 43, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(44, 'Team Members / Delete', 'team_members.delete', '', 44, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(45, 'Client Industries / View', 'sectors.view', '', 45, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(46, 'Client Industries / Create', 'sectors.create', '', 46, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(47, 'Client Industries / Update', 'sectors.update', '', 47, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(48, 'Client Industries / Delete', 'sectors.delete', '', 48, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(49, 'Services / View', 'services.view', '', 49, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(50, 'Services / Create', 'services.create', '', 50, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(51, 'Services / Update', 'services.update', '', 51, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(52, 'Services / Delete', 'services.delete', '', 52, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(53, 'Projects / View', 'projects.view', '', 53, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(54, 'Projects / Create', 'projects.create', '', 54, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(55, 'Projects / Update', 'projects.update', '', 55, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(56, 'Projects / Delete', 'projects.delete', '', 56, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(57, 'Project Images / View', 'project_images.view', '', 57, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(58, 'Project Images / Create', 'project_images.create', '', 58, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(59, 'Project Images / Update', 'project_images.update', '', 59, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(60, 'Project Images / Delete', 'project_images.delete', '', 60, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(61, 'Project Features / View', 'project_features.view', '', 61, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(62, 'Project Features / Create', 'project_features.create', '', 62, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(63, 'Project Features / Update', 'project_features.update', '', 63, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(64, 'Project Features / Delete', 'project_features.delete', '', 64, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(65, 'Pages / View', 'pages.view', '', 65, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(66, 'Pages / Create', 'pages.create', '', 66, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(67, 'Pages / Update', 'pages.update', '', 67, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(68, 'Pages / Delete', 'pages.delete', '', 68, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(69, 'Page Sections / View', 'page_sections.view', '', 69, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(70, 'Page Sections / Create', 'page_sections.create', '', 70, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(71, 'Page Sections / Update', 'page_sections.update', '', 71, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(72, 'Page Sections / Delete', 'page_sections.delete', '', 72, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(73, 'Website Menu / View', 'website_menus.view', '', 73, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(74, 'Website Menu / Create', 'website_menus.create', '', 74, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(75, 'Website Menu / Update', 'website_menus.update', '', 75, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(76, 'Website Menu / Delete', 'website_menus.delete', '', 76, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(77, 'Website Settings / View', 'website_settings.view', '', 77, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(78, 'Website Settings / Create', 'website_settings.create', '', 78, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(79, 'Website Settings / Update', 'website_settings.update', '', 79, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(80, 'Website Settings / Delete', 'website_settings.delete', '', 80, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(81, 'Layout Settings / View', 'layout_settings.view', '', 81, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(82, 'Layout Settings / Create', 'layout_settings.create', '', 82, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(83, 'Layout Settings / Update', 'layout_settings.update', '', 83, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(84, 'Layout Settings / Delete', 'layout_settings.delete', '', 84, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(85, 'Chat Categories / View', 'chat_categories.view', '', 85, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(86, 'Chat Categories / Create', 'chat_categories.create', '', 86, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(87, 'Chat Categories / Update', 'chat_categories.update', '', 87, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(88, 'Chat Categories / Delete', 'chat_categories.delete', '', 88, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(89, 'Chat Questions & Answers / View', 'chat_questions.view', '', 89, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(90, 'Chat Questions & Answers / Create', 'chat_questions.create', '', 90, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(91, 'Chat Questions & Answers / Update', 'chat_questions.update', '', 91, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(92, 'Chat Questions & Answers / Delete', 'chat_questions.delete', '', 92, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(93, 'Chat Inbox / View', 'chat_conversations.view', '', 93, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(94, 'Chat Inbox / Create', 'chat_conversations.create', '', 94, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(95, 'Chat Inbox / Update', 'chat_conversations.update', '', 95, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(96, 'Chat Inbox / Delete', 'chat_conversations.delete', '', 96, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(97, 'Chat Messages / View', 'chat_messages.view', '', 97, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(98, 'Chat Messages / Create', 'chat_messages.create', '', 98, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(99, 'Chat Messages / Update', 'chat_messages.update', '', 99, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(100, 'Chat Messages / Delete', 'chat_messages.delete', '', 100, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(101, 'Enquiries / View', 'enquiries.view', '', 101, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(102, 'Enquiries / Create', 'enquiries.create', '', 102, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(103, 'Enquiries / Update', 'enquiries.update', '', 103, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(104, 'Enquiries / Delete', 'enquiries.delete', '', 104, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(105, 'Login Reports / View', 'login_logs.view', '', 105, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(106, 'Login Reports / Create', 'login_logs.create', '', 106, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(107, 'Login Reports / Update', 'login_logs.update', '', 107, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(108, 'Login Reports / Delete', 'login_logs.delete', '', 108, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(109, 'Page Views / View', 'page_views.view', '', 109, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(110, 'Page Views / Create', 'page_views.create', '', 110, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(111, 'Page Views / Update', 'page_views.update', '', 111, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(112, 'Page Views / Delete', 'page_views.delete', '', 112, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(113, 'Dashboard', 'dashboard.view', '', 113, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(114, 'Database backup', 'backup.download', '', 114, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(115, 'Reply to conversations', 'chat.reply', '', 115, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `short` varchar(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `accent` varchar(255) DEFAULT NULL,
  `accent2` varchar(255) DEFAULT NULL,
  `tagline` text DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `audience` varchar(255) DEFAULT NULL,
  `outcomes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`outcomes`)),
  `stories` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`stories`)),
  `technologies` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`technologies`)),
  `process` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`process`)),
  `image` varchar(255) DEFAULT NULL,
  `illustrative` tinyint(1) DEFAULT NULL,
  `client_id` bigint(20) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT NULL,
  `service_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`service_ids`)),
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title`, `slug`, `short`, `label`, `category`, `icon`, `accent`, `accent2`, `tagline`, `summary`, `description`, `audience`, `outcomes`, `stories`, `technologies`, `process`, `image`, `illustrative`, `client_id`, `url`, `is_featured`, `service_ids`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ERP Software', 'erp', 'ERP', 'Enterprise Resource Planning', 'business', 'bi-grid-1x2', '#2563eb', '#0ea5e9', 'One connected view of your entire business.', 'Unify finance, procurement, inventory, sales and operations in a modular enterprise platform.', 'Bring disconnected departments onto one dependable operational system. An ERP solution helps teams work from consistent records, coordinate approvals and view the state of the business without chasing multiple spreadsheets.', 'Growing companies and multi-department organizations', '[\"A single source of operational information\",\"Better visibility across departments\",\"Consistent approvals and accountability\",\"A foundation for future integrations\"]', '[[\"Connect the moving parts\",\"Finance, purchasing, stock and sales can share the same reference data. This reduces re-entry and provides a clearer view of day-to-day activity.\",[\"Shared master data\",\"Configurable process routes\",\"Cross-module visibility\"]],[\"Make decisions with better context\",\"Dashboards and detailed reports help managers follow changes, identify bottlenecks and take action with supporting information.\",[\"Actionable dashboards\",\"Role-sensitive reporting\",\"Traceable activity history\"]]]', '{\"Frontend\":[\"React\",\"TypeScript\",\"Bootstrap\"],\"Backend\":[\"Laravel / PHP\",\"REST APIs\",\"Queue workers\"],\"Data\":[\"PostgreSQL / MySQL\",\"Redis cache\",\"Backup strategy\"],\"Integration\":[\"Accounting APIs\",\"Payment gateways\",\"ERP integrations\"]}', '[\"Map departments and business rules\",\"Configure core modules and access roles\",\"Migrate and validate operational data\",\"Launch, train users and improve\"]', 'projects/erp/overview.svg', 1, NULL, '', 0, '[2,3,4]', 1, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(2, 'HRM & Payroll', 'hrm', 'HRM', 'Human Resource Management', 'people', 'bi-people', '#7c3aed', '#a78bfa', 'Every employee process, in one place.', 'Simplify employee records, attendance, leave, payroll and performance workflows.', 'A structured HRM platform gives people teams more time to support employees instead of moving information between files. Employee records, attendance rules and payroll processes can be connected with clear access controls.', 'Human resources teams and workforce managers', '[\"More consistent employee records\",\"Less repetitive payroll preparation\",\"Transparent leave and approval tracking\",\"Accessible people-focused reporting\"]', '[[\"Bring the employee lifecycle together\",\"Organize recruitment handover, onboarding records, attendance and payroll activity with one set of reference records.\",[\"Central employee directory\",\"Documented approval history\",\"Consistent employment data\"]],[\"Support HR and employees\",\"Self-service access and rule-based calculations can reduce routine enquiries and let HR teams focus on higher-value work.\",[\"Leave and attendance visibility\",\"Payslip delivery\",\"Flexible policy configuration\"]]]', '{\"Frontend\":[\"Vue / React\",\"TypeScript\",\"Responsive UI\"],\"Backend\":[\"Laravel / PHP\",\"REST APIs\",\"Scheduled jobs\"],\"Data\":[\"MySQL / PostgreSQL\",\"Audit logs\",\"Encrypted backups\"],\"Integration\":[\"Biometric devices\",\"Email / SMS APIs\",\"Payroll export\"]}', '[\"Study HR policies and salary rules\",\"Configure records, leave and attendance\",\"Test payroll scenarios and access rights\",\"Train HR users and roll out\"]', 'projects/hrm/overview.svg', 1, NULL, '', 0, '[1,2,3]', 2, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(3, 'CRM Platform', 'crm', 'CRM', 'Customer Relationship Management', 'business', 'bi-person-lines-fill', '#0891b2', '#22d3ee', 'Turn conversations into stronger customer relationships.', 'Manage leads, opportunities, accounts, follow-ups and customer service in one shared workspace.', 'CRM software makes important customer information accessible to the right people. Sales and service teams can track interactions, plan follow-ups and follow opportunities through each stage of the customer journey.', 'Sales, marketing and customer success teams', '[\"Clearer visibility of active opportunities\",\"Timely follow-up and ownership\",\"Shared context for customer support\",\"Better sales pipeline reporting\"]', '[[\"Keep every customer conversation connected\",\"A shared account timeline reduces context loss when teams hand off leads or service requests.\",[\"Contact timeline\",\"Team ownership\",\"Follow-up reminders\"]],[\"Build a more predictable sales process\",\"Pipeline stages, activity views and reporting help teams forecast work and focus on the right next action.\",[\"Configurable opportunity stages\",\"Pipeline analytics\",\"Task-based follow-through\"]]]', '{\"Frontend\":[\"React / Vue\",\"TypeScript\",\"Charts\"],\"Backend\":[\"Laravel / Node.js\",\"REST APIs\",\"Background jobs\"],\"Data\":[\"PostgreSQL / MySQL\",\"Search indexes\",\"Audit trails\"],\"Integration\":[\"Email / SMS\",\"Web forms\",\"Customer support tools\"]}', '[\"Map lead sources and customer journeys\",\"Configure stages, tasks and permissions\",\"Connect intake and communication channels\",\"Train users and refine dashboards\"]', 'projects/crm/overview.svg', 1, NULL, '', 0, '[1,2,3,4]', 3, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(4, 'Inventory Management', 'inventory', 'Inventory', 'Stock & Supply Chain', 'operations', 'bi-box-seam', '#059669', '#34d399', 'Know what you have, where it is and what moves next.', 'Control stock, warehouses, purchases, transfers and inventory movement with real-time visibility.', 'Inventory management connects stock records with everyday purchasing and delivery operations. Teams can see movement history, organize warehouse activities and plan replenishment from a more reliable data foundation.', 'Retail, distribution and warehouse operations', '[\"More reliable stock records\",\"Clear movement and transfer history\",\"Faster replenishment decisions\",\"Better coordination across locations\"]', '[[\"Create traceable stock movement\",\"Goods receipt, transfers, issue and adjustment actions can be documented with clear responsibilities.\",[\"Transaction history\",\"Warehouse-level balances\",\"Reason-coded adjustments\"]],[\"Support smarter replenishment\",\"Use stock summaries, minimum levels and trend views to make purchasing and allocation decisions.\",[\"Threshold alerts\",\"Movement reporting\",\"Better purchasing context\"]]]', '{\"Frontend\":[\"React / Vue\",\"TypeScript\",\"Mobile-friendly UI\"],\"Backend\":[\"Laravel / PHP\",\"REST APIs\",\"Queue workers\"],\"Data\":[\"PostgreSQL / MySQL\",\"Transaction logs\",\"Regular backups\"],\"Integration\":[\"Barcode scanners\",\"POS / ERP APIs\",\"Supplier systems\"]}', '[\"Map stock locations and item taxonomy\",\"Define receiving and transfer workflows\",\"Reconcile opening inventory balances\",\"Pilot and train warehouse teams\"]', 'projects/inventory/overview.svg', 1, NULL, '', 0, '[2,3]', 4, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(5, 'Accounting & Finance', 'accounting', 'Accounting', 'Financial Operations', 'business', 'bi-calculator', '#1d4ed8', '#60a5fa', 'Organized numbers. Confident financial decisions.', 'Support bookkeeping, receivables, payables, expenses and finance reporting.', 'An accounting system brings routine financial activity into a consistent framework. Structured ledgers, approval processes and reporting views help teams work with clearer records and stronger financial controls.', 'Finance departments and growing businesses', '[\"Consistent transaction records\",\"Simpler payment and expense review\",\"Clearer receivable and payable tracking\",\"Exportable financial summaries\"]', '[[\"Keep records structured and reviewable\",\"Clear account mappings, documentation and authorization rules help finance teams manage daily posting work.\",[\"Controlled journal entry\",\"Traceable approvals\",\"Consistent references\"]],[\"See financial activity sooner\",\"Reporting views can bring invoices, expenses and cash movement into one operational picture.\",[\"Receivables visibility\",\"Budget context\",\"Export-ready reports\"]]]', '{\"Frontend\":[\"Vue / React\",\"TypeScript\",\"Data tables\"],\"Backend\":[\"Laravel / PHP\",\"REST APIs\",\"Scheduled tasks\"],\"Data\":[\"PostgreSQL / MySQL\",\"Audit history\",\"Backup controls\"],\"Integration\":[\"Payment gateways\",\"Bank file imports\",\"ERP APIs\"]}', '[\"Map chart of accounts and posting rules\",\"Define vouchers, workflows and access\",\"Validate test transactions and reports\",\"Run parallel checks before deployment\"]', 'projects/accounting/overview.svg', 1, NULL, '', 0, '[2,3]', 5, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(6, 'POS & Retail', 'pos', 'POS', 'Point of Sale', 'commerce', 'bi-shop', '#ea580c', '#fb923c', 'Make every checkout more connected.', 'Manage sales, billing, discounts, products and store performance from a practical retail interface.', 'A POS platform helps busy retail teams handle transactions while keeping product and store information organized. Linked reporting makes it easier to understand day-to-day sales and stock movement.', 'Retail stores and multi-location sellers', '[\"Faster in-store transaction handling\",\"Consistent store-level stock movement\",\"Flexible sales and discount rules\",\"Simple retail performance visibility\"]', '[[\"Help staff move through checkout\",\"A focused interface can reduce steps at the counter and connect each sale with the right store and inventory records.\",[\"Barcode-friendly workflows\",\"Receipt generation\",\"Configurable checkout rules\"]],[\"Manage more than one location\",\"Store-level access, price rules and reports help leaders coordinate outlets without losing local control.\",[\"Location-wise records\",\"Central product catalog\",\"Consolidated dashboards\"]]]', '{\"Frontend\":[\"React / Vue\",\"PWA interfaces\",\"Responsive UI\"],\"Backend\":[\"Laravel / Node.js\",\"REST APIs\",\"Queue processing\"],\"Data\":[\"MySQL / PostgreSQL\",\"Local cache design\",\"Transaction logs\"],\"Integration\":[\"Barcode / receipt printers\",\"Payment gateways\",\"Stock APIs\"]}', '[\"Review store processes and devices\",\"Configure catalog, discounts and taxes\",\"Test checkout, returns and receipts\",\"Pilot store and deploy incrementally\"]', 'projects/pos/overview.svg', 1, NULL, '', 0, '[1,2,3]', 6, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(7, 'Document Management', 'dms', 'DMS', 'Digital Records & Archive', 'operations', 'bi-file-earmark-lock2', '#4f46e5', '#818cf8', 'Find, secure and manage critical information.', 'Organize digital files with search, versioning, approval workflows and permission-based access.', 'A document management solution gives organizations a structured place to store and retrieve important records. Metadata, access rules and review processes can make documents easier to find and safer to manage.', 'Document-heavy organizations and administrative teams', '[\"Faster retrieval with structured search\",\"Controlled access to sensitive records\",\"Traceable changes and approvals\",\"A practical path to digital archiving\"]', '[[\"Turn files into searchable information\",\"Structured metadata and optional OCR help users locate records without browsing disconnected folders.\",[\"Metadata-based classification\",\"Searchable document text\",\"Document preview support\"]],[\"Protect records throughout their lifecycle\",\"Role-aware access, version history and review steps make information governance easier to operate.\",[\"Permission-aware access\",\"Tracked versions\",\"Approval audit history\"]]]', '{\"Frontend\":[\"React / TypeScript\",\"Responsive preview\",\"Accessible UI\"],\"Backend\":[\"Java / Python options\",\"REST APIs\",\"Background processing\"],\"Data\":[\"PostgreSQL\",\"Object storage\",\"Search engine\"],\"Integration\":[\"OCR engines\",\"Email alerts\",\"Enterprise APIs\"]}', '[\"Define document classes and retention rules\",\"Design indexing, access and review flow\",\"Test ingest, OCR and search quality\",\"Migrate, train and monitor adoption\"]', 'projects/dms/overview.svg', 1, NULL, '', 0, '[2,3,4]', 7, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(8, 'Business Intelligence', 'business-intelligence', 'BI', 'Analytics & Reporting', 'intelligence', 'bi-pie-chart', '#9333ea', '#c084fc', 'Put your business data in perspective.', 'Convert operational information into interactive dashboards, trends and decision-ready insights.', 'Business intelligence solutions organize information into clear visual reports. From KPI definitions to source mapping, the goal is to make important patterns easier to understand and share across teams.', 'Decision-makers and operations analysts', '[\"Clearer shared business indicators\",\"Less manual report consolidation\",\"Faster access to trends and exceptions\",\"More accessible data exploration\"]', '[[\"Turn scattered data into shared context\",\"A defined KPI vocabulary and consistent source mapping help teams discuss decisions using the same information.\",[\"Data source mapping\",\"KPI definitions\",\"Consistent calculations\"]],[\"Explore what changed and why\",\"Interactive filtering and drill-down can help users move from a summary signal to an informed next step.\",[\"Time-based comparisons\",\"Drill-down tables\",\"Role-based report access\"]]]', '{\"Frontend\":[\"React\",\"Chart libraries\",\"TypeScript\"],\"Backend\":[\"Python / Django\",\"REST APIs\",\"ETL tasks\"],\"Data\":[\"PostgreSQL\",\"Data warehouse options\",\"Query optimization\"],\"Integration\":[\"ERP / CRM APIs\",\"CSV / Excel imports\",\"Scheduled pipelines\"]}', '[\"Agree KPI definitions and data ownership\",\"Map sources and validate quality\",\"Prototype dashboards with stakeholders\",\"Publish, train and refine reporting\"]', 'projects/business-intelligence/overview.svg', 1, NULL, '', 0, '[2,3,4]', 8, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(9, 'E-Commerce Platform', 'ecommerce', 'Commerce', 'Online Commerce', 'commerce', 'bi-bag-heart', '#db2777', '#fb7185', 'A better journey from browse to buy.', 'Connect product discovery, checkout, orders, promotions and fulfillment in one online storefront.', 'E-commerce platforms bring the customer journey and order operations together. A strong storefront balances fast browsing with dependable order management and integration-ready architecture.', 'Retail brands and direct-to-consumer businesses', '[\"A smoother digital shopping experience\",\"Organized order and fulfillment records\",\"Flexible campaigns and promotions\",\"Clearer sales and product insights\"]', '[[\"Create a customer-friendly storefront\",\"Simple navigation, responsive product views and thoughtful checkout help buyers complete the journey with confidence.\",[\"Mobile-first shopping UI\",\"Search and product filters\",\"Clear order experience\"]],[\"Make selling easier to operate\",\"Connect inventory availability, orders, payments and delivery statuses to reduce coordination gaps.\",[\"Order lifecycle tracking\",\"Promotion management\",\"Fulfillment visibility\"]]]', '{\"Frontend\":[\"Laravel Blade / Vue\",\"Bootstrap 5\",\"Responsive UI\"],\"Backend\":[\"Laravel / PHP\",\"REST APIs\",\"Queue workers\"],\"Data\":[\"MySQL\",\"Redis cache\",\"Order audit trails\"],\"Integration\":[\"Payment gateways\",\"Courier APIs\",\"Email / SMS\"]}', '[\"Map product structure and buyer journey\",\"Design catalog, payment and order rules\",\"Validate checkout and fulfillment paths\",\"Launch, observe and optimize conversion\"]', 'projects/ecommerce/overview.svg', 1, NULL, '', 0, '[1,4]', 9, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(10, 'Project Management', 'project-management', 'Projects', 'Team Collaboration', 'operations', 'bi-kanban', '#0f766e', '#2dd4bf', 'Keep people, tasks and delivery on the same page.', 'Coordinate project milestones, workloads, approvals, documents and reporting.', 'A project management platform helps distributed teams see what needs attention. Tasks, dependencies and milestones can be arranged into manageable views with consistent reporting and clear responsibilities.', 'Project delivery teams and service organizations', '[\"Shared understanding of progress\",\"Clear task and milestone ownership\",\"Faster visibility into blockers\",\"More consistent progress reporting\"]', '[[\"Make work visible across teams\",\"Shared workspaces and task ownership make handoffs clearer and reduce fragmented progress updates.\",[\"Assigned responsibility\",\"Task conversation history\",\"Milestone visibility\"]],[\"Improve planning and review\",\"Status dashboards and project timelines can help teams focus on dependencies, deadlines and unresolved issues.\",[\"Timeline planning\",\"Blocker identification\",\"Progress summaries\"]]]', '{\"Frontend\":[\"React / Vue\",\"TypeScript\",\"Responsive UI\"],\"Backend\":[\"Laravel / Django\",\"REST APIs\",\"Notification jobs\"],\"Data\":[\"PostgreSQL / MySQL\",\"Activity logs\",\"Backups\"],\"Integration\":[\"Email notifications\",\"Calendar APIs\",\"File storage\"]}', '[\"Define project types and role permissions\",\"Configure boards, milestones and workflows\",\"Pilot with real team processes\",\"Refine reporting and roll out\"]', 'projects/project-management/overview.svg', 1, NULL, '', 0, '[1,2,3,4]', 10, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48');

-- --------------------------------------------------------

--
-- Table structure for table `project_features`
--

CREATE TABLE `project_features` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_features`
--

INSERT INTO `project_features` (`id`, `project_id`, `title`, `description`, `icon`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Financial Management', 'Manage ledgers, receivables, payments and financial summaries.', 'bi-cash-stack', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 1, 'Procurement', 'Run purchase requests, approvals, purchase orders and vendor records.', 'bi-bag-check', 2, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 1, 'Inventory Control', 'Track stock movement, warehouses, reorder needs and transfers.', 'bi-box-seam', 3, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 1, 'Sales Operations', 'Connect customer quotations, orders and billing activity.', 'bi-cart-check', 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(5, 1, 'Role & Approval Setup', 'Set permissions, review stages and responsibility by department.', 'bi-shield-lock', 5, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(6, 1, 'Management Reporting', 'Explore consolidated operational indicators and drill-down reports.', 'bi-bar-chart-line', 6, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(7, 2, 'Employee Profiles', 'Maintain structured employee, department and employment records.', 'bi-person-vcard', 7, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(8, 2, 'Attendance & Shifts', 'Capture time records, schedules and exception handling.', 'bi-clock-history', 8, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(9, 2, 'Leave Management', 'Route leave applications through configurable approval steps.', 'bi-calendar-check', 9, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(10, 2, 'Payroll & Benefits', 'Prepare salary components, allowances, deductions and payslips.', 'bi-wallet2', 10, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(11, 2, 'Performance Reviews', 'Coordinate goals, assessments and review cycles.', 'bi-clipboard-data', 11, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(12, 2, 'Employee Self-Service', 'Give employees secure access to requests and personal information.', 'bi-person-workspace', 12, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(13, 3, 'Lead Management', 'Capture, qualify and assign incoming prospects.', 'bi-person-plus', 13, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(14, 3, 'Sales Pipeline', 'Track opportunities through customizable stages.', 'bi-kanban', 14, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(15, 3, 'Accounts & Contacts', 'Build a searchable history of customer relationships.', 'bi-person-rolodex', 15, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(16, 3, 'Activities & Tasks', 'Schedule follow-ups, reminders and meetings.', 'bi-list-check', 16, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(17, 3, 'Service Tickets', 'Organize customer requests, escalation and resolution.', 'bi-headset', 17, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(18, 3, 'Sales Analytics', 'Monitor pipeline movement and team activity.', 'bi-graph-up-arrow', 18, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(19, 4, 'Item Catalog', 'Maintain item, category, unit and barcode information.', 'bi-upc-scan', 19, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(20, 4, 'Multi-Warehouse', 'Manage locations, stores and stock balances.', 'bi-buildings', 20, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(21, 4, 'Purchasing', 'Track requisitions, purchase orders and receipts.', 'bi-bag-check', 21, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(22, 4, 'Stock Transfers', 'Record inter-store and inter-location movement.', 'bi-arrow-left-right', 22, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(23, 4, 'Adjustments & Counts', 'Control stock reconciliation and exception reasons.', 'bi-clipboard-check', 23, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(24, 4, 'Inventory Reports', 'Review valuation, movement and stock alerts.', 'bi-bar-chart', 24, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(25, 5, 'Chart of Accounts', 'Define account groups, ledgers and posting structures.', 'bi-diagram-3', 25, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(26, 5, 'Journal Entries', 'Capture and review transactions with references.', 'bi-journal-text', 26, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(27, 5, 'Accounts Receivable', 'Follow invoices, collections and outstanding amounts.', 'bi-receipt', 27, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(28, 5, 'Accounts Payable', 'Manage bills, approvals and vendor payments.', 'bi-credit-card', 28, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(29, 5, 'Expenses & Budgets', 'Organize cost centers, requests and expense categories.', 'bi-wallet2', 29, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(30, 5, 'Financial Statements', 'Prepare ledger extracts and management reporting.', 'bi-file-earmark-bar-graph', 30, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(31, 6, 'Quick Checkout', 'Support barcode lookup, cart totals and receipts.', 'bi-basket', 31, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(32, 6, 'Product Catalog', 'Manage products, variants and categories.', 'bi-tags', 32, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(33, 6, 'Offers & Discounts', 'Configure eligible promotions and pricing rules.', 'bi-percent', 33, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(34, 6, 'Store Management', 'Organize outlets, counters and staff permissions.', 'bi-shop-window', 34, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(35, 6, 'Returns & Refunds', 'Handle authorized returns and corrections.', 'bi-arrow-counterclockwise', 35, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(36, 6, 'Sales Reporting', 'See store summaries and transaction breakdowns.', 'bi-graph-up', 36, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(37, 7, 'Digital Repository', 'Store records with categories and metadata.', 'bi-folder2-open', 37, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(38, 7, 'Search & Filters', 'Find records using text and structured fields.', 'bi-search', 38, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(39, 7, 'Versions & History', 'Track revision sequences and document activity.', 'bi-clock-history', 39, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(40, 7, 'Approval Workflows', 'Route review and approval requests.', 'bi-check2-square', 40, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(41, 7, 'Access Management', 'Restrict access by roles and document context.', 'bi-shield-check', 41, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(42, 7, 'Scanning & OCR Options', 'Incorporate document capture and searchable text.', 'bi-file-earmark-text', 42, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(43, 8, 'Executive Dashboards', 'Bring prioritized KPIs into a single view.', 'bi-speedometer2', 43, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(44, 8, 'Data Integration', 'Connect agreed data sources and refresh rules.', 'bi-diagram-2', 44, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(45, 8, 'Interactive Reports', 'Filter, drill down and compare business periods.', 'bi-bar-chart-line', 45, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(46, 8, 'KPI Monitoring', 'Track targets, thresholds and exceptions.', 'bi-bullseye', 46, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(47, 8, 'Scheduled Exports', 'Share reports in approved formats.', 'bi-file-earmark-arrow-down', 47, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(48, 8, 'User & Data Access', 'Set roles and data visibility rules.', 'bi-lock', 48, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(49, 9, 'Product Catalog', 'Build categories, variants, media and product details.', 'bi-grid', 49, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(50, 9, 'Search & Filtering', 'Help customers discover relevant products.', 'bi-funnel', 50, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(51, 9, 'Cart & Checkout', 'Support order confirmation and payment options.', 'bi-bag-check', 51, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(52, 9, 'Order Operations', 'Track order states, invoices and deliveries.', 'bi-truck', 52, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(53, 9, 'Campaigns & Coupons', 'Configure promotions and customer incentives.', 'bi-ticket-perforated', 53, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(54, 9, 'Commerce Analytics', 'Monitor sales, product and customer trends.', 'bi-bar-chart', 54, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(55, 10, 'Project Workspaces', 'Create projects, teams and access roles.', 'bi-folder', 55, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(56, 10, 'Task & Kanban Boards', 'Manage assignments, states and priorities.', 'bi-kanban', 56, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(57, 10, 'Milestones & Timeline', 'Visualize phases, deadlines and dependencies.', 'bi-calendar-range', 57, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(58, 10, 'Approvals & Comments', 'Record decisions and feedback in context.', 'bi-chat-square-text', 58, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(59, 10, 'Documents & Files', 'Attach relevant artifacts to work items.', 'bi-paperclip', 59, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(60, 10, 'Progress Reporting', 'Produce status, workload and milestone summaries.', 'bi-clipboard-data', 60, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `project_images`
--

CREATE TABLE `project_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_images`
--

INSERT INTO `project_images` (`id`, `project_id`, `title`, `description`, `image`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Command Center', 'A high-level picture of operational activity, key tasks and trends.', 'projects/erp/overview.svg', 1, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(2, 1, 'Operations Workspace', 'Structured records, approvals and module-specific work queues.', 'projects/erp/workspace.svg', 2, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(3, 1, 'Business Reporting', 'Track department performance and investigate the underlying data.', 'projects/erp/reports.svg', 3, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(4, 2, 'People Overview', 'A clear picture of workforce activity, approvals and attendance.', 'projects/hrm/overview.svg', 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(5, 2, 'Employee Workspace', 'Organized people records, leave requests and payroll controls.', 'projects/hrm/workspace.svg', 5, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(6, 2, 'Workforce Insights', 'Review staffing patterns and HR operational summaries.', 'projects/hrm/reports.svg', 6, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(7, 3, 'Sales Overview', 'A consolidated view of leads, activities and opportunities.', 'projects/crm/overview.svg', 7, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(8, 3, 'Pipeline Workspace', 'A practical place to manage deals and customer interactions.', 'projects/crm/workspace.svg', 8, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(9, 3, 'Sales Insights', 'Explore performance patterns across pipeline stages.', 'projects/crm/reports.svg', 9, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(10, 4, 'Inventory Overview', 'Monitor stock health and movement across locations.', 'projects/inventory/overview.svg', 10, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(11, 4, 'Stock Operations', 'Manage item movement, goods receipt and transfers.', 'projects/inventory/workspace.svg', 11, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(12, 4, 'Inventory Intelligence', 'Explore stock trends, alerts and operational reports.', 'projects/inventory/reports.svg', 12, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(13, 5, 'Finance Overview', 'View finance-related tasks, balances and approvals.', 'projects/accounting/overview.svg', 13, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(14, 5, 'Accounting Workspace', 'Manage entries, invoices and transaction records.', 'projects/accounting/workspace.svg', 14, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(15, 5, 'Finance Reporting', 'Review categorized financial movements and summaries.', 'projects/accounting/reports.svg', 15, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(16, 6, 'Retail Overview', 'A snapshot of store performance and key activity.', 'projects/pos/overview.svg', 16, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(17, 6, 'Sales Counter', 'A focused workspace for checkout and retail operations.', 'projects/pos/workspace.svg', 17, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(18, 6, 'Store Reports', 'Understand product movement and sales performance.', 'projects/pos/reports.svg', 18, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(19, 7, 'Archive Overview', 'Explore recent records, tasks and storage activity.', 'projects/dms/overview.svg', 19, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(20, 7, 'Document Workspace', 'A searchable repository with clear document metadata.', 'projects/dms/workspace.svg', 20, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(21, 7, 'Document Insights', 'Review document flow, access and approval activity.', 'projects/dms/reports.svg', 21, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(22, 8, 'Insights Overview', 'Review important indicators in a focused dashboard.', 'projects/business-intelligence/overview.svg', 22, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(23, 8, 'Data Explorer', 'Investigate records and make business comparisons.', 'projects/business-intelligence/workspace.svg', 23, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(24, 8, 'Trend Analysis', 'Visualize changes and patterns over time.', 'projects/business-intelligence/reports.svg', 24, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(25, 9, 'Store Dashboard', 'Review order activity and store operations.', 'projects/ecommerce/overview.svg', 25, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(26, 9, 'Catalog & Orders', 'Manage product listings and incoming orders.', 'projects/ecommerce/workspace.svg', 26, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(27, 9, 'Commerce Trends', 'Examine sales and product performance patterns.', 'projects/ecommerce/reports.svg', 27, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(28, 10, 'Delivery Overview', 'Monitor initiatives, deadlines and team priorities.', 'projects/project-management/overview.svg', 28, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(29, 10, 'Task Workspace', 'Manage cards, assignments and status changes.', 'projects/project-management/workspace.svg', 29, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(30, 10, 'Progress Reports', 'Review completion patterns and current blockers.', 'projects/project-management/reports.svg', 30, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `title`, `slug`, `description`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Superadmin', 'superadmin', 'Superadmin access', 1, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(2, 'Admin', 'admin', 'Admin access', 2, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(3, 'Employee', 'employee', 'Employee access', 3, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) DEFAULT NULL,
  `permission_id` bigint(20) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `permission_id`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(2, 1, 2, 2, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(3, 1, 3, 3, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(4, 1, 4, 4, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(5, 1, 5, 5, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(6, 1, 6, 6, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(7, 1, 7, 7, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(8, 1, 8, 8, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(9, 1, 9, 9, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(10, 1, 10, 10, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(11, 1, 11, 11, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(12, 1, 12, 12, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(13, 1, 13, 13, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(14, 1, 14, 14, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(15, 1, 15, 15, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(16, 1, 16, 16, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(17, 1, 17, 17, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(18, 1, 18, 18, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(19, 1, 19, 19, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(20, 1, 20, 20, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(21, 1, 21, 21, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(22, 1, 22, 22, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(23, 1, 23, 23, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(24, 1, 24, 24, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(25, 1, 25, 25, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(26, 1, 26, 26, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(27, 1, 27, 27, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(28, 1, 28, 28, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(29, 1, 29, 29, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(30, 1, 30, 30, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(31, 1, 31, 31, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(32, 1, 32, 32, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(33, 1, 33, 33, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(34, 1, 34, 34, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(35, 1, 35, 35, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(36, 1, 36, 36, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(37, 1, 37, 37, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(38, 1, 38, 38, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(39, 1, 39, 39, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(40, 1, 40, 40, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(41, 1, 41, 41, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(42, 1, 42, 42, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(43, 1, 43, 43, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(44, 1, 44, 44, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(45, 1, 45, 45, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(46, 1, 46, 46, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(47, 1, 47, 47, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(48, 1, 48, 48, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(49, 1, 49, 49, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(50, 1, 50, 50, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(51, 1, 51, 51, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(52, 1, 52, 52, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(53, 1, 53, 53, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(54, 1, 54, 54, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(55, 1, 55, 55, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(56, 1, 56, 56, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(57, 1, 57, 57, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(58, 1, 58, 58, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(59, 1, 59, 59, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(60, 1, 60, 60, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(61, 1, 61, 61, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(62, 1, 62, 62, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(63, 1, 63, 63, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(64, 1, 64, 64, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(65, 1, 65, 65, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(66, 1, 66, 66, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(67, 1, 67, 67, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(68, 1, 68, 68, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(69, 1, 69, 69, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(70, 1, 70, 70, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(71, 1, 71, 71, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(72, 1, 72, 72, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(73, 1, 73, 73, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(74, 1, 74, 74, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(75, 1, 75, 75, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(76, 1, 76, 76, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(77, 1, 77, 77, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(78, 1, 78, 78, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(79, 1, 79, 79, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(80, 1, 80, 80, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(81, 1, 81, 81, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(82, 1, 82, 82, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(83, 1, 83, 83, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(84, 1, 84, 84, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(85, 1, 85, 85, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(86, 1, 86, 86, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(87, 1, 87, 87, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(88, 1, 88, 88, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(89, 1, 89, 89, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(90, 1, 90, 90, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(91, 1, 91, 91, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(92, 1, 92, 92, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(93, 1, 93, 93, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(94, 1, 94, 94, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(95, 1, 95, 95, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(96, 1, 96, 96, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(97, 1, 97, 97, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(98, 1, 98, 98, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(99, 1, 99, 99, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(100, 1, 100, 100, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(101, 1, 101, 101, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(102, 1, 102, 102, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(103, 1, 103, 103, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(104, 1, 104, 104, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(105, 1, 105, 105, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(106, 1, 106, 106, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(107, 1, 107, 107, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(108, 1, 108, 108, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(109, 1, 109, 109, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(110, 1, 110, 110, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(111, 1, 111, 111, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(112, 1, 112, 112, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(113, 1, 113, 113, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(114, 1, 114, 114, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(115, 1, 115, 115, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(116, 2, 1, 116, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(117, 2, 3, 117, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(118, 2, 4, 118, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(119, 2, 5, 119, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(120, 2, 9, 120, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(121, 2, 13, 121, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(122, 2, 14, 122, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(123, 2, 15, 123, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(124, 2, 16, 124, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(125, 2, 17, 125, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(126, 2, 21, 126, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(127, 2, 22, 127, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(128, 2, 23, 128, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(129, 2, 24, 129, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(130, 2, 25, 130, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(131, 2, 26, 131, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(132, 2, 27, 132, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(133, 2, 28, 133, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(134, 2, 29, 134, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(135, 2, 30, 135, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(136, 2, 31, 136, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(137, 2, 32, 137, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(138, 2, 33, 138, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(139, 2, 34, 139, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(140, 2, 35, 140, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(141, 2, 36, 141, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(142, 2, 37, 142, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(143, 2, 38, 143, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(144, 2, 39, 144, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(145, 2, 40, 145, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(146, 2, 41, 146, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(147, 2, 42, 147, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(148, 2, 43, 148, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(149, 2, 44, 149, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(150, 2, 45, 150, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(151, 2, 46, 151, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(152, 2, 47, 152, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(153, 2, 48, 153, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(154, 2, 49, 154, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(155, 2, 50, 155, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(156, 2, 51, 156, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(157, 2, 52, 157, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(158, 2, 53, 158, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(159, 2, 54, 159, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(160, 2, 55, 160, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(161, 2, 56, 161, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(162, 2, 57, 162, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(163, 2, 58, 163, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(164, 2, 59, 164, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(165, 2, 60, 165, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(166, 2, 61, 166, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(167, 2, 62, 167, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(168, 2, 63, 168, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(169, 2, 64, 169, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(170, 2, 65, 170, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(171, 2, 66, 171, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(172, 2, 67, 172, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(173, 2, 68, 173, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(174, 2, 69, 174, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(175, 2, 70, 175, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(176, 2, 71, 176, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(177, 2, 72, 177, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(178, 2, 73, 178, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(179, 2, 74, 179, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(180, 2, 75, 180, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(181, 2, 76, 181, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(182, 2, 77, 182, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(183, 2, 78, 183, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(184, 2, 79, 184, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(185, 2, 80, 185, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(186, 2, 81, 186, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(187, 2, 82, 187, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(188, 2, 83, 188, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(189, 2, 84, 189, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(190, 2, 85, 190, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(191, 2, 86, 191, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(192, 2, 87, 192, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(193, 2, 88, 193, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(194, 2, 89, 194, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(195, 2, 90, 195, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(196, 2, 91, 196, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(197, 2, 92, 197, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(198, 2, 93, 198, 1, '2026-12-09 14:07:46', '2026-12-09 14:07:46'),
(199, 2, 94, 199, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(200, 2, 95, 200, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(201, 2, 96, 201, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(202, 2, 97, 202, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(203, 2, 98, 203, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(204, 2, 99, 204, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(205, 2, 100, 205, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(206, 2, 101, 206, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(207, 2, 102, 207, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(208, 2, 103, 208, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(209, 2, 104, 209, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(210, 2, 105, 210, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(211, 2, 106, 211, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(212, 2, 107, 212, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(213, 2, 108, 213, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(214, 2, 109, 214, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(215, 2, 110, 215, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(216, 2, 111, 216, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(217, 2, 112, 217, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(218, 2, 113, 218, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(219, 2, 114, 219, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(220, 2, 115, 220, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(221, 3, 21, 221, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(222, 3, 22, 222, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(223, 3, 23, 223, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(224, 3, 24, 224, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(225, 3, 25, 225, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(226, 3, 26, 226, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(227, 3, 27, 227, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(228, 3, 28, 228, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(229, 3, 29, 229, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(230, 3, 30, 230, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(231, 3, 31, 231, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(232, 3, 32, 232, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(233, 3, 33, 233, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(234, 3, 34, 234, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(235, 3, 35, 235, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(236, 3, 36, 236, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(237, 3, 37, 237, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(238, 3, 38, 238, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(239, 3, 39, 239, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(240, 3, 40, 240, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(241, 3, 41, 241, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(242, 3, 42, 242, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(243, 3, 43, 243, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(244, 3, 44, 244, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(245, 3, 45, 245, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(246, 3, 46, 246, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(247, 3, 47, 247, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(248, 3, 48, 248, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(249, 3, 49, 249, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(250, 3, 50, 250, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(251, 3, 51, 251, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(252, 3, 52, 252, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(253, 3, 53, 253, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(254, 3, 54, 254, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(255, 3, 55, 255, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(256, 3, 56, 256, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(257, 3, 57, 257, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(258, 3, 58, 258, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(259, 3, 59, 259, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(260, 3, 60, 260, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(261, 3, 61, 261, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(262, 3, 62, 262, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(263, 3, 63, 263, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(264, 3, 64, 264, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(265, 3, 65, 265, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(266, 3, 66, 266, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(267, 3, 67, 267, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(268, 3, 68, 268, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(269, 3, 69, 269, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(270, 3, 70, 270, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(271, 3, 71, 271, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(272, 3, 72, 272, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(273, 3, 73, 273, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(274, 3, 74, 274, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(275, 3, 75, 275, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(276, 3, 76, 276, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(277, 3, 77, 277, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(278, 3, 78, 278, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(279, 3, 79, 279, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(280, 3, 80, 280, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(281, 3, 81, 281, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(282, 3, 82, 282, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(283, 3, 83, 283, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(284, 3, 84, 284, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(285, 3, 85, 285, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(286, 3, 86, 286, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(287, 3, 87, 287, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(288, 3, 88, 288, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(289, 3, 89, 289, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(290, 3, 90, 290, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(291, 3, 91, 291, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(292, 3, 92, 292, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(293, 3, 113, 293, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(294, 2, 6, 294, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(295, 2, 7, 295, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(296, 2, 8, 296, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(297, 2, 10, 297, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(298, 2, 11, 298, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(299, 2, 12, 299, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(300, 2, 18, 300, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(301, 2, 19, 301, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(302, 2, 20, 302, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47');

-- --------------------------------------------------------

--
-- Table structure for table `sectors`
--

CREATE TABLE `sectors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sectors`
--

INSERT INTO `sectors` (`id`, `title`, `icon`, `description`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Corporate & Operations', 'bi-buildings', 'Business processes, operational workflows and management visibility.', 1, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(2, 'Retail & Commerce', 'bi-bag-check', 'Customer journeys, digital catalogues and connected service experiences.', 2, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(3, 'Education & Training', 'bi-mortarboard', 'Learning interfaces, information delivery and enrolment workflows.', 3, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(4, 'Professional Services', 'bi-briefcase', 'Client-facing portals, business data and workflow coordination.', 4, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(5, 'Growing Enterprises', 'bi-graph-up-arrow', 'Modular software that grows with team structures and business goals.', 5, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(6, 'Field & Service Teams', 'bi-phone', 'Mobile access, reporting and on-the-go task management.', 6, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(7, 'Digital Product Teams', 'bi-code-square', '', 7, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(8, 'Customer Service Operations', 'bi-chat-left-dots', '', 8, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `short` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `kicker` varchar(255) DEFAULT NULL,
  `intro` text DEFAULT NULL,
  `focus` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`focus`)),
  `usecases` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`usecases`)),
  `process` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`process`)),
  `is_featured` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `slug`, `short`, `icon`, `image`, `banner`, `kicker`, `intro`, `focus`, `usecases`, `process`, `is_featured`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Mobile App Development', 'mobile-app-development', 'Apps people can use, built around how they work.', 'bi-phone', 'mobile-apps.jpg', 'tse-mobile-apps.jpg', 'MOBILE EXPERIENCES', 'TSE develops mobile applications that bring customer and team workflows into a fast, convenient digital experience. Planning begins with real users, common tasks and a clear product goal.', '[[\"Product Discovery\",\"Map user journeys, essential screens and business requirements before development begins.\",\"bi-signpost-split\"],[\"User-Centered Interfaces\",\"Build understandable mobile interfaces that prioritize frequent tasks and accessible navigation.\",\"bi-phone\"],[\"Connected Workflows\",\"Link the application to relevant data, business systems, APIs and service processes.\",\"bi-diagram-3\"],[\"Quality & Launch Readiness\",\"Review practical scenarios, performance, usability and production-launch needs.\",\"bi-patch-check\"]]', '[\"Customer self-service applications\",\"Field team and task management\",\"Mobile forms and status updates\",\"Business app interfaces\"]', '[\"Define the mobile use case\",\"Map screens and data flows\",\"Build and integrate\",\"Validate across devices\",\"Launch and improve\"]', 0, 1, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(2, 'Custom Software Development', 'custom-software-development', 'Business systems designed to fit your workflows.', 'bi-code-square', 'custom-software.jpg', 'tse-custom-software.jpg', 'ENGINEERED FOR BUSINESS', 'TSE designs and develops custom software for teams that need more structure than spreadsheets, scattered tools or manual processes can provide. The emphasis is on maintainable architecture and practical everyday use.', '[[\"Workflow Analysis\",\"Understand the people, business rules, data relationships and activities the system must support.\",\"bi-kanban\"],[\"Modular Engineering\",\"Build application modules that organize business information, user roles and operational tasks.\",\"bi-boxes\"],[\"Reporting & Visibility\",\"Shape dashboards, search, records and reports around the decisions teams need to make.\",\"bi-graph-up-arrow\"],[\"Integration & Reliability\",\"Plan databases, interfaces, access controls, testing and maintenance for sustainable use.\",\"bi-shield-check\"]]', '[\"Business information management\",\"Custom operations tools\",\"Internal team platforms\",\"Reporting and approval systems\"]', '[\"Understand business processes\",\"Design system architecture\",\"Develop modular functionality\",\"Test real workflows\",\"Support rollout\"]', 0, 2, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(3, 'Business Process Automation', 'business-automation', 'Reduce manual work. Bring clarity to operations.', 'bi-gear-wide-connected', 'business-automation.jpg', 'tse-business-automation.jpg', 'WORK SMARTER', 'TSE helps organizations improve repeated manual work through structured digital workflows, task coordination, approvals and accessible operational information.', '[[\"Process Mapping\",\"Identify repeated work, delays and handoff points worth improving through automation.\",\"bi-diagram-2\"],[\"Digital Workflows\",\"Convert tasks, forms and approvals into clear, trackable digital processes.\",\"bi-list-check\"],[\"System Connections\",\"Connect workflow steps to relevant users, records and business platforms.\",\"bi-hdd-network\"],[\"Monitoring & Improvement\",\"Give teams better visibility into progress, exceptions and opportunities to improve.\",\"bi-bar-chart-line\"]]', '[\"Request and approval flows\",\"Operations task tracking\",\"Digital forms and notifications\",\"Workflow status dashboards\"]', '[\"Select a high-value process\",\"Define steps and exceptions\",\"Configure automation\",\"Test and refine\",\"Monitor and improve\"]', 0, 3, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48'),
(4, 'Web Platforms & Digital Experiences', 'web-platform-development', 'Digital platforms that make services easier to access.', 'bi-window-stack', 'web-platforms.jpg', 'tse-web-platforms.jpg', 'WEB & DIGITAL', 'TSE builds selected web platforms and professional digital experiences that help organizations present their services, communicate clearly and enable useful interactions with customers and teams.', '[[\"Digital Experience Strategy\",\"Shape the structure, content and user journeys around the goals of the platform.\",\"bi-compass\"],[\"Responsive Web Engineering\",\"Create websites and portals that perform well across device types and screen sizes.\",\"bi-window\"],[\"Content & Service Flows\",\"Design structured information, service pages, forms and appropriate operational interfaces.\",\"bi-layout-text-window-reverse\"],[\"Performance & Improvement\",\"Review loading speed, accessibility, maintainability and opportunities to refine the experience.\",\"bi-speedometer2\"]]', '[\"Corporate and service websites\",\"Customer-facing web portals\",\"Selected e-commerce experiences\",\"Internal web applications\"]', '[\"Clarify goals and audience\",\"Plan information architecture\",\"Design interfaces\",\"Develop and validate\",\"Launch and support\"]', 0, 4, 1, '2026-12-09 14:07:48', '2026-12-09 14:07:48');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `socials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`socials`)),
  `is_featured` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `role_id` bigint(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `picture` varchar(255) DEFAULT NULL,
  `must_change_password` tinyint(1) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `mobile`, `role_id`, `password`, `address`, `picture`, `must_change_password`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Superadmin', 'superadmin', 'superadmin@example.test', '01700000001', 1, '$2y$12$pqSTTfsOQbnAhheEE.OPAusFi2zHbOw84HVkMo58F3qijSTx6VlZm', '', '', 0, 1, 1, '2026-12-09 14:07:47', '2026-12-10 07:23:57'),
(2, 'Admin', 'admin', 'admin@example.test', '01700000002', 2, '$2y$12$iyidxdWgnZYrlSncIOCnYOrFMXVgGBhlsmLnLRdhO6tvTBqMQAaDu', '', '', 1, 2, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47'),
(3, 'Employee', 'employee', 'employee@example.test', '01700000003', 3, '$2y$12$eRKvsWBexUym8QOyIxLXVeObMUKgxpCvOUE0IIP3jYewfk0oxSfOK', '', '', 1, 3, 1, '2026-12-09 14:07:47', '2026-12-09 14:07:47');

-- --------------------------------------------------------

--
-- Table structure for table `website_menus`
--

CREATE TABLE `website_menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `link_type` varchar(255) DEFAULT NULL,
  `link_page` varchar(255) DEFAULT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `link_file` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_menus`
--

INSERT INTO `website_menus` (`id`, `title`, `parent_id`, `link_type`, `link_page`, `link_url`, `link_file`, `icon`, `description`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Home', NULL, 'page', 'home', '', '', '', '', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(2, 'About', NULL, 'page', 'about', '', '', '', '', 2, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(3, 'Services', NULL, 'mega', 'services', '', '', '', '', 3, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(4, 'Projects', NULL, 'page', 'projects', '', '', '', '', 4, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(5, 'Clients', NULL, 'page', 'clients', '', '', '', '', 5, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(6, 'Contact', NULL, 'page', 'contact', '', '', '', '', 6, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(7, 'Mobile App Development', 3, 'page', 'services/mobile-app-development', '', '', 'bi-phone', 'Apps people can use, built around how they work.', 7, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(8, 'Custom Software Development', 3, 'page', 'services/custom-software-development', '', '', 'bi-code-square', 'Business systems designed to fit your workflows.', 8, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(9, 'Business Process Automation', 3, 'page', 'services/business-automation', '', '', 'bi-gear-wide-connected', 'Reduce manual work. Bring clarity to operations.', 9, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49'),
(10, 'Web Platforms & Digital Experiences', 3, 'page', 'services/web-platform-development', '', '', 'bi-window-stack', 'Digital platforms that make services easier to access.', 10, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

-- --------------------------------------------------------

--
-- Table structure for table `website_settings`
--

CREATE TABLE `website_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slogan` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `favicon` varchar(255) DEFAULT NULL,
  `phones` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`phones`)),
  `emails` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`emails`)),
  `socials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`socials`)),
  `address` text DEFAULT NULL,
  `map_location` text DEFAULT NULL,
  `site_url` varchar(255) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `notification_email` varchar(255) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_settings`
--

INSERT INTO `website_settings` (`id`, `title`, `slogan`, `logo`, `favicon`, `phones`, `emails`, `socials`, `address`, `map_location`, `site_url`, `seo_description`, `notification_email`, `order_no`, `status`, `created_at`, `updated_at`) VALUES
(1, 'The Software Engineers Ltd.', 'Engineering what’s next.', 'brand/tse-original-logo.png', 'brand/favicon.png', '[\"+880 1974 885570\"]', '[\"infos@tsebd.com\"]', '[[\"bi-facebook\",\"Facebook\",\"https://www.facebook.com/search/top?q=The%20Software%20Engineers%20Ltd\"],[\"bi-linkedin\",\"LinkedIn\",\"https://www.linkedin.com/search/results/companies/?keywords=The%20Software%20Engineers%20Ltd\"],[\"bi-youtube\",\"YouTube\",\"https://www.youtube.com/results?search_query=The+Software+Engineers+Ltd\"],[\"bi-instagram\",\"Instagram\",\"https://www.instagram.com/\"]]', 'House 6, Road 2, Block D, Banasree, Rampura, Dhaka 1218, Bangladesh', 'House 6, Road 2, Block D, Banasree, Rampura, Dhaka 1218, Bangladesh', 'https://tsebd.com/', 'Custom software, ERP, HRM and payroll, attendance management, mobile applications and digital solutions in Bangladesh.', 'infos@tsebd.com', 1, 1, '2026-12-09 14:07:49', '2026-12-09 14:07:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `chat_categories`
--
ALTER TABLE `chat_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `chat_conversations`
--
ALTER TABLE `chat_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `chat_questions`
--
ALTER TABLE `chat_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `document_folders`
--
ALTER TABLE `document_folders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `hero_sliders`
--
ALTER TABLE `hero_sliders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `layout_settings`
--
ALTER TABLE `layout_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `module_key` (`module_key`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `page_sections`
--
ALTER TABLE `page_sections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `page_views`
--
ALTER TABLE `page_views`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `path_day_unique` (`path`,`day`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `project_features`
--
ALTER TABLE `project_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `project_images`
--
ALTER TABLE `project_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permission_unique` (`role_id`,`permission_id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `sectors`
--
ALTER TABLE `sectors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `mobile` (`mobile`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `website_menus`
--
ALTER TABLE `website_menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `website_settings`
--
ALTER TABLE `website_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_no` (`order_no`),
  ADD KEY `status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_categories`
--
ALTER TABLE `chat_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `chat_conversations`
--
ALTER TABLE `chat_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `chat_questions`
--
ALTER TABLE `chat_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_folders`
--
ALTER TABLE `document_folders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hero_sliders`
--
ALTER TABLE `hero_sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `layout_settings`
--
ALTER TABLE `layout_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `page_sections`
--
ALTER TABLE `page_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `page_views`
--
ALTER TABLE `page_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `project_features`
--
ALTER TABLE `project_features`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `project_images`
--
ALTER TABLE `project_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=303;

--
-- AUTO_INCREMENT for table `sectors`
--
ALTER TABLE `sectors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `website_menus`
--
ALTER TABLE `website_menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `website_settings`
--
ALTER TABLE `website_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

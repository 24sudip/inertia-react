-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 25, 2026 at 01:10 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inertia_react`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_09_060720_create_posts_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `body`, `created_at`, `updated_at`) VALUES
(1, 'Corporis enim vitae omnis veniam ut commodi. Et nesciunt voluptates error. Sunt sint vitae assumenda alias.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(2, 'Quae aut in vel molestias. Ut id consequatur impedit. Dolor tempore voluptatem porro dolores atque ea. Optio dolore est quasi laudantium quo debitis.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(3, 'Et quia saepe minima ratione. Dolore sint nam dignissimos sapiente doloribus ut at omnis. Sed ipsa magni quibusdam illo molestiae est et. Rerum aut excepturi aspernatur eaque accusantium nobis quis.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(4, 'Voluptatem explicabo similique sed delectus vel dicta iusto. Dolorum blanditiis maiores voluptatem quia fugiat nihil veniam. Et accusamus asperiores corrupti modi non nobis.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(5, 'Animi ipsum enim aut sint nam dicta non. Minus deleniti necessitatibus illum rerum beatae. Ut voluptatem repellendus non vitae quisquam. Maxime et non non fugit nesciunt odio quidem.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(6, 'Deserunt quidem dolore ut. Omnis error maxime fugiat harum dolorem voluptas fugit. Corporis aut ratione est minima dignissimos occaecati. Nisi et nobis possimus et id.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(7, 'Voluptatibus earum molestiae modi consectetur perferendis sapiente ullam. Molestias est rerum debitis eveniet debitis molestiae odit. Qui minus dolores soluta sequi velit reprehenderit.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(8, 'Rerum dolor natus aut consequatur quod. Et ut fugiat eum qui et. Voluptatem sapiente sed rerum. Unde nihil eos sit veniam incidunt.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(9, 'Est perferendis qui saepe. Repellendus nihil et odio quidem veritatis pariatur recusandae. Et voluptatem porro est id et eos est ipsam.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(10, 'Aliquid hic nihil qui vel quae eaque est impedit. Voluptas sed eveniet qui porro perferendis. Perferendis et molestiae voluptatem asperiores.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(11, 'Sapiente officiis consequatur ipsam dolore. Veniam optio aut rerum. Neque qui possimus qui sit et. Rerum facilis magnam dignissimos quaerat ducimus. Voluptatem magnam ut inventore natus voluptatem.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(12, 'Voluptates fugit perspiciatis labore occaecati repellendus possimus magnam. Reiciendis eos eos natus nemo expedita excepturi et corporis. Est et nulla qui veniam id.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(13, 'Totam rem aut qui sit. Delectus quas labore possimus iusto. Voluptatem a quia quasi.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(14, 'Maiores corporis maiores debitis totam. Eum sed praesentium in et aliquam consectetur eveniet. Et distinctio quia dolor ratione aperiam ut. Ex tenetur est autem quia.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(15, 'Vitae dolore est molestias eius nihil praesentium. Repudiandae corrupti ut aut sint. Provident voluptatem voluptatibus alias nihil commodi quo.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(16, 'Reiciendis quis doloremque maxime aliquam. Vel atque explicabo qui necessitatibus qui temporibus alias.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(17, 'Blanditiis corrupti magni ratione quis architecto odit. Dolore aliquam maiores illo ex occaecati sequi nisi. Quae dolores nemo sint consequuntur porro veniam atque.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(18, 'Reiciendis autem cupiditate vero rerum ipsum et labore. Aliquid eius doloribus velit dolores adipisci est in deleniti. Neque et aspernatur ipsum alias.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(19, 'Qui dolores officia consequatur ipsam accusamus. Vitae suscipit eum neque qui quod soluta. Magni ipsum velit vel provident.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(20, 'Id provident amet voluptates commodi. Vero voluptas labore ea cum harum eum tenetur autem. Et dolore esse autem et ipsa est.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(21, 'Rerum incidunt optio inventore. Dolor libero ducimus qui incidunt deleniti nobis quam. Eos quae quasi dolor in numquam aspernatur distinctio facere. Dolore voluptatibus nihil voluptatem enim et.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(22, 'Corrupti quidem repellendus et. Tempore eum veniam consectetur saepe neque. Et totam dolor hic quod est omnis.', '2026-02-27 05:02:24', '2026-02-27 05:02:24'),
(24, 'Odit quia minus sed qui voluptatem provident. Omnis facilis qui vel dicta cumque. Molestiae vero sunt consequatur deserunt. Fuga omnis placeat doloribus.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(25, 'Itaque sit molestiae iusto sed et fugit reiciendis illo. Molestiae iure impedit in aut recusandae quam. Eaque officia voluptate laboriosam minus dolorem.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(26, 'Minus labore corporis porro dolor ut molestias odio. Repellat unde eveniet voluptates perferendis laborum optio explicabo. Aut animi dolorem architecto sed suscipit rerum commodi.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(27, 'Adipisci et quia pariatur aut. Qui deleniti dolor repellat voluptatem adipisci magnam adipisci.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(28, 'Et nulla voluptatem culpa voluptas sapiente tempora. Minus ducimus dolorum porro. Sed unde nisi inventore omnis totam sed. Laborum est amet totam cum vel.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(29, 'Iste tempore odio tempore est error sint ratione. Voluptatem officiis ut est qui recusandae. Nihil vero repellendus ut itaque perspiciatis minus consequatur et.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(30, 'Dolorem a aut fugit qui. Et qui voluptate velit natus consequatur esse. Maxime eligendi soluta rem mollitia cumque deleniti.', '2026-02-27 05:02:25', '2026-02-27 05:02:25'),
(35, 'hi', '2026-04-25 03:02:28', '2026-04-25 03:56:24');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('EzV0EiSLVdSG1eI3d95yUDNGKV7eaK5fw2iam0ZV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia3pmZjRodndqdkdXeXlKZFI4YWpwOEFMVkpHYThVVnNXSDE5NkVHMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1777110991);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

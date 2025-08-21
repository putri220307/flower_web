-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Agu 2025 pada 18.17
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `flower_shop`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity_type` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '2025-05-14 04:33:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_logs`
--

CREATE TABLE `admin_logs` (
  `id` int(11) NOT NULL,
  `admin_name` varchar(255) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `login_time` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`) VALUES
(1, 'Wisuda', 'wisuda'),
(2, 'Ulang Tahun', 'ulang-tahun'),
(3, 'Pernikahan', 'pernikahan'),
(4, 'Duka Cita', 'duka-cita'),
(5, 'Hari Ibu', 'hari-ibu'),
(6, 'Hari Valentine', 'hari-valentine'),
(7, 'Lainnya', 'lainnya');

-- --------------------------------------------------------

--
-- Struktur dari tabel `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `comment` text NOT NULL,
  `rating` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `username` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `comments`
--

INSERT INTO `comments` (`id`, `product_id`, `user_id`, `parent_id`, `comment`, `rating`, `created_at`, `updated_at`, `username`) VALUES
(52, 20, 49, NULL, 'wahh bagus sekali buketnya yaa', NULL, '2025-07-28 11:12:26', '2025-07-28 11:12:26', ''),
(53, 20, 49, 52, 'iyaa bagus banget', NULL, '2025-07-28 11:12:55', '2025-07-28 11:12:55', ''),
(54, 20, 50, NULL, 'haiii', NULL, '2025-07-31 12:46:37', '2025-07-31 12:46:37', ''),
(55, 20, 50, 52, 'iyaa bagus bangett', NULL, '2025-07-31 12:48:01', '2025-07-31 12:48:01', ''),
(56, 20, 50, 53, 'iyaa', NULL, '2025-07-31 12:48:10', '2025-07-31 12:48:10', ''),
(83, 20, 10, 56, 'iyaaa weh', NULL, '2025-08-21 04:39:37', '2025-08-21 04:39:37', ''),
(84, 20, 10, 56, 'iyaaa weh', NULL, '2025-08-21 04:41:48', '2025-08-21 04:41:48', ''),
(87, 20, 10, 54, 'a', NULL, '2025-08-21 04:59:13', '2025-08-21 04:59:13', ''),
(88, 20, 10, 54, 'a', NULL, '2025-08-21 05:00:13', '2025-08-21 05:00:13', ''),
(89, 20, 10, 52, 'a', NULL, '2025-08-21 05:00:18', '2025-08-21 05:00:18', ''),
(90, 20, 10, 52, 'iyaa', NULL, '2025-08-21 07:33:59', '2025-08-21 07:33:59', ''),
(91, 20, 10, 52, 'iyaa', NULL, '2025-08-21 07:34:26', '2025-08-21 07:34:26', ''),
(92, 20, 10, 52, 'iyaa', NULL, '2025-08-21 07:36:26', '2025-08-21 07:36:26', ''),
(96, 20, 10, NULL, 'a', NULL, '2025-08-21 07:38:54', '2025-08-21 07:38:54', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `comment_likes`
--

CREATE TABLE `comment_likes` (
  `id` int(11) NOT NULL,
  `comment_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `liked_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `comment_likes`
--

INSERT INTO `comment_likes` (`id`, `comment_id`, `user_id`, `created_at`, `liked_at`) VALUES
(6, 52, 49, '2025-07-28 11:13:42', '2025-08-06 00:58:28'),
(7, 53, 49, '2025-07-28 11:13:43', '2025-08-06 00:58:28'),
(8, 54, 50, '2025-07-31 12:48:31', '2025-08-06 00:58:28'),
(9, 55, 50, '2025-07-31 12:48:34', '2025-08-06 00:58:28'),
(10, 56, 50, '2025-07-31 12:48:36', '2025-08-06 00:58:28'),
(13, 52, 55, '2025-08-05 12:51:15', '2025-08-06 00:58:28'),
(14, 54, 55, '2025-08-05 12:51:18', '2025-08-06 00:58:28'),
(51, 55, 10, '2025-08-21 15:17:21', '2025-08-21 15:17:21'),
(53, 52, 10, '2025-08-21 16:17:36', '2025-08-21 16:17:36'),
(54, 87, 10, '2025-08-21 16:17:37', '2025-08-21 16:17:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `flowers`
--

CREATE TABLE `flowers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `likes`
--

CREATE TABLE `likes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `likes`
--

INSERT INTO `likes` (`id`, `user_id`, `product_id`, `created_at`) VALUES
(3, 48, 1, '2025-07-17 12:14:12'),
(4, 48, 2, '2025-07-17 12:14:13'),
(5, 48, 16, '2025-07-17 12:14:14'),
(6, 47, 16, '2025-07-18 01:43:01'),
(7, 10, 16, '2025-07-18 03:00:12'),
(9, 49, 20, '2025-07-28 11:13:51'),
(10, 50, 20, '2025-07-31 12:35:40'),
(28, 10, 20, '2025-08-21 15:17:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `meanings`
--

CREATE TABLE `meanings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `meanings`
--

INSERT INTO `meanings` (`id`, `name`, `description`, `slug`) VALUES
(1, 'Cinta', 'Melambangkan cinta, gairah, dan romansa yang mendalam. Sering dikaitkan dengan mawar merah.', 'cinta'),
(2, 'Kekaguman', 'Menunjukkan kekaguman, rasa hormat, dan apresiasi. Contohnya, bunga lily.', 'kekaguman'),
(3, 'Persahabatan', 'Simbol persahabatan, kegembiraan, dan kebahagiaan. Sering dilambangkan dengan bunga kuning.', 'persahabatan'),
(4, 'Kemurnian', 'Melambangkan kemurnian, kesucian, dan keanggunan. Contohnya, bunga lili putih atau baby\'s breath.', 'kemurnian'),
(5, 'Semangat', 'Mewakili energi, antusiasme, dan dorongan positif. Sering dikaitkan dengan bunga-bunga berwarna cerah.', 'semangat');

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(50) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `meaning_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `image_path` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `meaning` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `name`, `color`, `category_id`, `meaning_id`, `price`, `description`, `image`, `created_at`, `updated_at`, `image_path`, `category`, `meaning`) VALUES
(17, 'Buket Azure Dream', 'blue', NULL, NULL, 0.00, '- Buket \"Azure Dream\" adalah representasi sempurna dari keindahan yang menenangkan dan kelembutan yang memikat. Dengan dominasi nuansa biru dan putih, buket ini menghadirkan perpaduan mawar biru pastel yang langka, bunga kapas putih yang lembut, serta dedaunan hijau kebiruan yang memberikan tekstur dan kedalaman. Kombinasi ini menciptakan kesan damai, elegan, dan sedikit misterius, sangat cocok untuk mengungkapkan perasaan tulus dan mendalam. Dibungkus rapi dengan kertas pembungkus berwarna biru senada dan dihiasi pita ganda putih-biru, buket ini memancarkan kemewahan yang sederhana. \"Azure Dream\" ideal untuk berbagai kesempatan, mulai dari hadiah untuk seseorang yang istimewa, perayaan momen penting yang memerlukan sentuhan keanggunan, hingga sebagai lambang ketenangan dan harapan.????✨', '', '2025-05-22 02:01:38', '2025-07-28 02:18:17', '/uploads/admin/flowers/6886dde93fe2f.jpg', NULL, NULL),
(18, 'Buket Pure White Serenity', 'white', NULL, NULL, 0.00, '- Buket Pure White Serenity memancarkan kesan kesucian, ketulusan, dan keanggunan yang abadi. Perpaduan bunga lily putih dengan baby’s breath yang lembut memberikan nuansa damai dan penuh makna. Balutan kertas putih elegan serta sentuhan pita sederhana menambah pesona klasik yang cocok untuk berbagai kesempatan istimewa. Buket ini menjadi pilihan sempurna untuk pernikahan, wisuda, perayaan keberhasilan, ataupun sebagai ungkapan doa tulus dan kasih sayang. Dengan keindahannya yang menenangkan, buket ini mampu menghadirkan keteduhan di hati siapa pun yang menerimanya.????', '', '2025-05-22 02:02:15', '2025-07-28 02:01:13', '/uploads/admin/flowers/6886d9e94e5ee.jpg', NULL, NULL),
(19, 'Buket Sunshine Bloom', 'yellow', NULL, NULL, 0.00, '- Buket Sunshine Bloom memancarkan keceriaan dan semangat baru melalui pesona bunga matahari yang cerah, dipadukan dengan baby’s breath putih yang lembut. Perpaduan ini menciptakan kesan hangat, penuh harapan, dan kebahagiaan. Balutan kertas cokelat sederhana dengan pita putih elegan menambah sentuhan alami sekaligus menawan. Cocok untuk hadiah ulang tahun, wisuda, perayaan pencapaian, atau sekadar memberikan energi positif kepada orang yang kamu sayangi. Dengan keindahannya, buket ini menjadi simbol persahabatan tulus dan cinta yang penuh cahaya.????✨', '', '2025-05-22 02:02:45', '2025-07-28 02:12:18', '/uploads/admin/flowers/6886dc82a8fb8.jpg', NULL, NULL),
(20, 'Buket Pastel Harmony', 'purple', NULL, NULL, 0.00, '- Buket Pastel Harmony menghadirkan keindahan yang lembut dan menenangkan melalui kombinasi bunga berwarna ungu muda, pink, putih, dan sentuhan hijau segar. Warna-warna pastel yang harmonis ini melambangkan ketulusan, kelembutan, dan kasih sayang yang tulus. Balutan kertas lilac elegan dengan pita ungu muda memperkuat kesan manis dan romantis, menjadikan buket ini pilihan sempurna untuk perayaan ulang tahun, wisuda, pernikahan, atau sekadar menyampaikan perhatian hangat kepada orang terkasih. Dengan tampilannya yang anggun, buket ini mampu menghadirkan kebahagiaan dan keteduhan hati bagi siapa pun yang menerimanya.????????', '', '2025-05-22 02:03:13', '2025-07-28 02:08:28', '/uploads/admin/flowers/6886db9c749f0.jpg', NULL, NULL),
(21, 'Buket Black Majesty', 'black', NULL, NULL, 0.00, '- Buket Black Majesty hadir dengan pesona yang tegas, elegan, dan penuh misteri. ', '', '2025-05-22 02:03:51', '2025-08-21 15:31:27', '/uploads/admin/flowers/6886d8b6f215c.jpg', 'Duka Cita', 'Semangat'),
(27, 'zau', 'pink', NULL, NULL, 0.00, 'adadad', '', '2025-08-18 05:20:12', '2025-08-18 05:20:12', 'assets/images/products/68a2b80c610ac.png', 'Duka Cita', 'Cinta');

-- --------------------------------------------------------

--
-- Struktur dari tabel `requests`
--

CREATE TABLE `requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `request_type` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `requests`
--

INSERT INTO `requests` (`id`, `user_id`, `name`, `email`, `request_type`, `description`, `created_at`) VALUES
(1, 10, 'iputt', 'zubaidahputrimaulahasan@gmail.com', 'Bunga Baru', 'sasa', '2025-08-18 07:04:01'),
(2, NULL, 'Melati', 'zubaidahputrimaulahasan@gmail.com', 'Bunga Baru', 'jnbj', '2025-08-18 07:24:47'),
(3, NULL, 'Terompet', 'zubaidahputrimaulahasan@gmail.com', 'Lainnya', 'hfiegkwhle', '2025-08-20 01:03:57'),
(4, NULL, 'Terompet', 'zubaidahputrimaulahasan@gmail.com', 'Lainnya', 'hfiegkwhle', '2025-08-20 01:06:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `saved_products`
--

CREATE TABLE `saved_products` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `saved_products`
--

INSERT INTO `saved_products` (`id`, `user_id`, `product_id`, `created_at`) VALUES
(2, 48, 16, '2025-07-17 12:24:37'),
(4, 10, 16, '2025-07-18 03:00:15'),
(5, 49, 20, '2025-07-28 11:13:52'),
(6, 50, 20, '2025-07-31 12:35:42'),
(14, 10, 20, '2025-08-21 15:17:53'),
(15, 10, 21, '2025-08-21 15:17:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sliders`
--

CREATE TABLE `sliders` (
  `id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `sliders`
--

INSERT INTO `sliders` (`id`, `image_path`, `created_at`, `updated_at`) VALUES
(4, 'assets/images/sliders/slider_1747872257_61c644e3.jpeg', '2025-05-22 00:04:17', '2025-05-22 00:04:17'),
(5, 'assets/images/sliders/slider_1747877292_97f42972.jpg', '2025-05-22 01:28:12', '2025-05-22 01:28:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tutorials`
--

CREATE TABLE `tutorials` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `steps` text NOT NULL,
  `image_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `role` enum('user','admin') DEFAULT 'user',
  `is_verified` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `profile_picture`, `created_at`, `updated_at`, `role`, `is_verified`) VALUES
(10, 'iputt', 'iputt1', 'user', '68a2c02c41f70_IMG_20240803_074939.jpg', '2025-05-10 11:15:52', '2025-08-18 05:54:52', 'user', 1),
(12, 'admin', 'admin123', NULL, NULL, '2025-05-14 05:21:29', '2025-05-17 03:55:13', 'admin', 1),
(49, 'ivel', 'ivel1', NULL, NULL, '2025-06-12 04:38:02', '2025-08-18 07:21:29', 'user', 1),
(50, 'putri', '123', NULL, NULL, '2025-07-31 12:30:32', '2025-07-31 12:30:48', 'user', 1),
(51, 'nurdiana', 'nur1', NULL, NULL, '2025-08-02 10:14:38', '2025-08-21 15:43:54', 'user', 1),
(52, 'okta', '123', NULL, NULL, '2025-08-03 04:13:59', '2025-08-21 15:43:53', 'user', 1),
(53, 'nur', '123', NULL, NULL, '2025-08-05 03:59:42', '2025-08-21 15:43:51', 'user', 1),
(55, 'marsyaa', '123', NULL, NULL, '2025-08-05 12:50:25', '2025-08-05 13:12:56', 'user', 1),
(56, 'alin', 'alin1', NULL, NULL, '2025-08-21 15:44:25', '2025-08-21 15:44:25', 'user', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_creations`
--

CREATE TABLE `user_creations` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `status` enum('pending','approved') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `fk_parent_comment` (`parent_id`);

--
-- Indeks untuk tabel `comment_likes`
--
ALTER TABLE `comment_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `comment_id` (`comment_id`,`user_id`),
  ADD KEY `fk_comment_like_user` (`user_id`);

--
-- Indeks untuk tabel `flowers`
--
ALTER TABLE `flowers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_user_product_like` (`user_id`,`product_id`),
  ADD KEY `fk_product_like` (`product_id`);

--
-- Indeks untuk tabel `meanings`
--
ALTER TABLE `meanings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `requests`
--
ALTER TABLE `requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `saved_products`
--
ALTER TABLE `saved_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_user_product_save` (`user_id`,`product_id`),
  ADD KEY `fk_product_save` (`product_id`);

--
-- Indeks untuk tabel `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tutorials`
--
ALTER TABLE `tutorials`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `user_creations`
--
ALTER TABLE `user_creations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `admin_logs`
--
ALTER TABLE `admin_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT untuk tabel `comment_likes`
--
ALTER TABLE `comment_likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT untuk tabel `flowers`
--
ALTER TABLE `flowers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT untuk tabel `meanings`
--
ALTER TABLE `meanings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `requests`
--
ALTER TABLE `requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `saved_products`
--
ALTER TABLE `saved_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tutorials`
--
ALTER TABLE `tutorials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT untuk tabel `user_creations`
--
ALTER TABLE `user_creations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `activity_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_parent_comment` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `comment_likes`
--
ALTER TABLE `comment_likes`
  ADD CONSTRAINT `fk_comment_like_comment` FOREIGN KEY (`comment_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_comment_like_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `requests`
--
ALTER TABLE `requests`
  ADD CONSTRAINT `requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `user_creations`
--
ALTER TABLE `user_creations`
  ADD CONSTRAINT `user_creations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

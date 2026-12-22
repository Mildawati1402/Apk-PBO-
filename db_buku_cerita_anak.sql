-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 21, 2026 at 03:08 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_buku_cerita_anak`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int NOT NULL,
  `isbn` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `illustrator` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publisher` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `publication_year` year DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `age_group` enum('0-3 Tahun','4-6 Tahun','7-9 Tahun','10-12 Tahun','Semua Umur') COLLATE utf8mb4_unicode_ci DEFAULT '4-6 Tahun',
  `language` enum('Indonesia','Inggris','Bilingual','Lainnya') COLLATE utf8mb4_unicode_ci DEFAULT 'Indonesia',
  `status` enum('Belum Dibacakan','Sedang Dibaca','Sudah Dibaca','Favorit Anak') COLLATE utf8mb4_unicode_ci DEFAULT 'Belum Dibacakan',
  `rating` tinyint UNSIGNED DEFAULT '0' COMMENT 'Skala 0-5',
  `moral_value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pesan moral cerita',
  `synopsis` text COLLATE utf8mb4_unicode_ci,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `content` longtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `isbn`, `title`, `author`, `illustrator`, `publisher`, `publication_year`, `category_id`, `age_group`, `language`, `status`, `rating`, `moral_value`, `synopsis`, `cover_image`, `created_at`, `updated_at`, `content`) VALUES
(1, NULL, 'Timun Mas', 'Cerita Rakyat', 'Rina Kartika', NULL, NULL, 1, '7-9 Tahun', 'Indonesia', 'Belum Dibacakan', 4, 'Keberanian dan akal cerdik membantu kita menghadapi kesulitan.', NULL, NULL, '2026-12-17 14:15:11', '2026-12-20 17:47:39', 'Halaman 1: Seorang janda tua bernama Mbok Srini mendapat biji mentimun ajaib dari raksasa. Dari dalamnya lahir gadis kecil bernama Timun Mas.\n---HALAMAN---\nHalaman 2: Saat Timun Mas beranjak dewasa, raksasa datang menagih janji. Sebelum melarikan diri, Mbok Srini menemui pertapa dan diberi empat kantong ajaib.\n---HALAMAN---\nHalaman 3: Di tengah pelarian, Timun Mas menaburkan biji mentimun, jarum, garam, dan terasi yang berubah menjadi rintangan sehingga raksasa tertahan.\n---HALAMAN---\nHalaman 4: Raksasa akhirnya tenggelam di lautan lumpur. Timun Mas pun pulang dan hidup damai bersama ibunya.'),
(2, NULL, 'Malin Kundang', 'Cerita Rakyat Sumatera Barat', 'Andi Wijaya', NULL, NULL, 2, '7-9 Tahun', 'Indonesia', 'Belum Dibacakan', 5, 'Hormati dan sayangi orang tua yang telah membesarkan kita, jangan pernah melupakan jasa mereka.', NULL, NULL, '2026-12-17 14:17:50', '2026-12-20 17:47:40', 'Halaman 1: Di sebuah desa nelayan di pantai Sumatra Barat, Malin Kundang hidup bersama ibunya yang bekerja keras seorang diri.\n---HALAMAN---\nHalaman 2: Suatu hari, Malin merantau menumpang kapal dagang. Bertahun-tahun kemudian, ia pulang sebagai saudagar kaya dengan kapal besar dan istri yang cantik.\n---HALAMAN---\nHalaman 3: Ibunya datang menyambut dengan penuh haru, namun Malin malu mengakui wanita tua berpakaian lusuh itu sebagai ibunya dan mengusirnya.\n---HALAMAN---\nHalaman 4: Hati sang ibu hancur dan berdoa. Badai datang menerjang, lalu kapal dan tubuh Malin perlahan berubah menjadi batu di tepi pantai.'),
(3, NULL, 'Si Kancil dan Buaya', 'Cerita Rakyat', 'Budi Santoso', NULL, NULL, 1, '4-6 Tahun', 'Indonesia', 'Favorit Anak', 5, 'Kecerdikan dapat membantu mengatasi masalah, gunakanlah selalu untuk kebaikan.', NULL, NULL, '2026-12-17 14:23:05', '2026-12-20 17:47:40', 'Halaman 1: Si Kancil ingin menyeberangi sungai deras untuk memakan buah-buahan segar di seberang, tetapi banyak buaya mengintai.\n---HALAMAN---\nHalaman 2: Kancil mendapat ide dan memanggil Raja Buaya. Ia mengaku membawa undangan pesta dari raja hutan untuk menghitung jumlah buaya.\n---HALAMAN---\nHalaman 3: Para buaya berbaris rapi membentuk jembatan dari tepi ke tepi. Kancil melompati punggung mereka sambil berhitung dengan lincah.\n---HALAMAN---\nHalaman 4: Begitu sampai di seberang, Kancil berterima kasih dan berpamitan. Sejak itu ia selalu memakai akalnya dengan hati-hati.'),
(4, NULL, 'Kelinci dan Kura-Kura', 'Aesop', 'Rina Kartika', NULL, NULL, 2, '4-6 Tahun', 'Indonesia', 'Favorit Anak', 5, 'Jangan pernah sombong; ketekunan dan usaha yang konsisten akan mengalahkan keangkuhan.', NULL, NULL, '2026-12-17 14:23:05', '2026-12-20 17:47:40', 'Halaman 1: Kelinci yang sombong menantang Kura-Kura berlomba lari melintasi hutan. Semua hewan berkumpul menonton.\n---HALAMAN---\nHalaman 2: Begitu lomba dimulai, Kelinci melesat jauh ke depan. Merasa pasti menang, ia memutuskan tidur siang di bawah pohon.\n---HALAMAN---\nHalaman 3: Kura-Kura tidak berhenti sedetik pun. Langkahnya memang pelan, tetapi konsisten melewati bayangan pohon tempat Kelinci tertidur.\n---HALAMAN---\nHalaman 4: Kelinci terbangun saat garis finis sudah dekat, namun Kura-Kura tiba lebih dulu dan memenangkan perlombaan.'),
(5, NULL, 'Bawang Merah dan Bawang Putih', 'Cerita Rakyat', 'Siti Aminah', NULL, NULL, 1, '7-9 Tahun', 'Indonesia', 'Sudah Dibaca', 4, 'Kebaikan hati, kesabaran, dan kejujuran akan selalu mendapatkan balasan yang indah.', NULL, NULL, '2026-12-17 14:23:05', '2026-12-20 17:47:40', 'Halaman 1: Bawang Putih tinggal bersama ibu tiri dan saudaranya, Bawang Merah. Ia selalu mengerjakan semua tugas rumah dengan sabar.\n---HALAMAN---\nHalaman 2: Suatu hari, selendang kesayangan ibu tiri hanyut di sungai. Bawang Putih menyusuri sungai hingga bertemu nenek tua yang meminta ia membantu pekerjaan rumah.\n---HALAMAN---\nHalaman 3: Karena jujur dan rajin, Bawang Putih diberi hadiah labu. Saat dibelah di rumah, isinya ternyata emas dan permata.\n---HALAMAN---\nHalaman 4: Bawang Merah dan ibunya meniru cara itu tapi bersikap serakah. Labu yang mereka bawa pulang justru berisi hewan berbisa.'),
(6, NULL, 'Semut dan Belalang', 'Aesop', 'Andi Wijaya', NULL, NULL, 2, '4-6 Tahun', 'Indonesia', 'Sudah Dibaca', 5, 'Rajinlah bekerja dan menabung untuk masa depan, jangan hanya bermain.', NULL, NULL, '2026-12-17 14:23:05', '2026-12-20 17:47:40', 'Halaman 1: Di sebuah taman penuh bunga, semut bernama Pipi sibuk mengangkut butiran gandum ke sarangnya. Sementara itu, belalang bernama Lala asyik bernyanyi dan melompat-lompat.\n---HALAMAN---\nHalaman 2: Lala mengejek Pipi yang tidak mau ikut bermain. Pipi hanya tersenyum dan menjawab bahwa ia menyiapkan makanan sebelum musim dingin datang.\n---HALAMAN---\nHalaman 3: Musim dingin tiba, hujan deras turun, dan makanan menjadi langka. Lala kelaparan serta kedinginan di luar sarang.\n---HALAMAN---\nHalaman 4: Pipi tetap berbagi sedikit makanan. Sejak hari itu, Lala belajar rajin bekerja dan menabung untuk masa depan.'),
(7, NULL, 'Petualangan Bintang Kecil', 'Dina Larasati', 'Sari Dewi', NULL, NULL, 3, '0-3 Tahun', 'Indonesia', 'Sedang Dibaca', 4, 'Setiap hal kecil memiliki peran dan cahayanya masing-masing.', NULL, NULL, '2026-12-17 14:23:05', '2026-12-20 17:47:40', 'Halaman 1: Di langit malam, ada bintang kecil yang merasa cahayanya paling redup dibanding bintang lain.\n---HALAMAN---\nHalaman 2: Ia turun mencari tahu cara agar bisa bersinar lebih terang, lalu bertemu kunang-kunang di tepi hutan.\n---HALAMAN---\nHalaman 3: Kunang-kunang menjelaskan bahwa setiap cahaya punya peran, termasuk menuntun anak kecil yang takut gelap.\n---HALAMAN---\nHalaman 4: Bintang kecil kembali ke langit dengan bangga karena ia tahu dirinya tetap berharga.'),
(8, NULL, 'Kucing Kecil Berani', 'Rina', 'Sari', NULL, NULL, 2, '4-6 Tahun', 'Indonesia', 'Belum Dibacakan', 5, 'Berani mencoba hal baik dan tidak takut meminta bantuan teman.', NULL, NULL, '2026-12-21 02:49:46', '2026-12-21 02:49:46', 'Di tepi taman yang rindang, hiduplah seekor kucing kecil bernama Momo. Momo sangat ingin bermain di ayunan seberang, tetapi ia merasa takut menyeberangi jembatan kayu yang berderit.\r\n---HALAMAN---\r\nTiba-tiba datang Tupai dan Burung Pipit yang menyemangatinya. \"Kita jalan pelan-pelan bersama, ya, Mo,\" kata Tupai sambil menggandeng ekornya.\r\n---HALAMAN---\r\nDengan langkah mantap, Momo akhirnya sampai di seberang. Ia tersenyum lebar karena belajar bahwa keberanian tumbuh saat kita saling mendukung.');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Fabel (Cerita Hewan)', 'Cerita dengan tokoh hewan yang berperilaku seperti manusia', '2026-12-17 13:24:32'),
(2, 'Dongeng Nusantara & Dunia', 'Cerita rakyat, legenda, dan dongeng klasik', '2026-12-17 13:24:32'),
(3, 'Picture Book (Buku Bergambar)', 'Buku dengan dominasi ilustrasi untuk anak usia dini', '2026-12-17 13:24:32'),
(4, 'Sains & Pengetahuan Anak', 'Buku pengenalan alam, luar angkasa, tubuh manusia, dll.', '2026-12-17 13:24:32'),
(5, 'Komik Edukasi', 'Cerita bergambar berpanel yang ringan dan mendidik', '2026-12-17 13:24:32'),
(6, 'Cerita Islami / Budi Pekerti', 'Kisah teladan, akhlak, dan nilai moral sehari-hari', '2026-12-17 13:24:32');

-- --------------------------------------------------------

--
-- Table structure for table `loans`
--

CREATE TABLE `loans` (
  `id` int NOT NULL,
  `book_id` int NOT NULL,
  `borrower_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `borrow_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `isbn` (`isbn`),
  ADD KEY `fk_book_category` (`category_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_loan_book` (`book_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `loans`
--
ALTER TABLE `loans`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `fk_book_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `fk_loan_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

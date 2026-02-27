-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 27, 2026 at 03:32 AM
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
-- Database: `perpustakaan_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `nama_lengkap`, `email`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$Do0UZl.PvEi8ehB5DpKJgOCrVQfzJbULRPOyRMpmY7315F83psz7a', 'Administrator', 'admin@perpustakaan-smk.sch.id', '2026-02-25 19:21:51', '2026-02-25 19:21:51');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_buku` varchar(20) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `pengarang` varchar(255) NOT NULL,
  `penerbit` varchar(255) NOT NULL,
  `tahun_terbit` int(11) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `kategori_id` bigint(20) UNSIGNED DEFAULT NULL,
  `jumlah_buku` int(11) NOT NULL DEFAULT 1,
  `jumlah_tersedia` int(11) NOT NULL DEFAULT 1,
  `rak` varchar(20) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `cover_buku` varchar(255) DEFAULT NULL,
  `status` enum('tersedia','dipinjam','rusak','hilang') NOT NULL DEFAULT 'tersedia',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `kode_buku`, `judul`, `pengarang`, `penerbit`, `tahun_terbit`, `isbn`, `kategori_id`, `jumlah_buku`, `jumlah_tersedia`, `rak`, `deskripsi`, `cover_buku`, `status`, `created_at`, `updated_at`) VALUES
(1, 'BK001', 'Pemrograman Web dengan Laravel', 'Tim Pengembang Laravel', 'Penerbit Informatika', 2023, '978-602-1234-567-8', 1, 5, 5, 'A1', 'Buku panduan lengkap pemrograman web menggunakan framework Laravel', '1772093005_OIP.jpg', 'tersedia', '2026-02-25 19:21:51', '2026-02-26 18:58:26'),
(2, 'BK002', 'Database MySQL untuk Pemula', 'Ahli Database', 'Penerbit Teknik', 2023, '978-602-1234-567-9', 1, 3, 3, 'A2', 'Panduan lengkap database MySQL untuk pemula', '1772156985_210535.png', 'tersedia', '2026-02-25 19:21:51', '2026-02-26 18:49:45'),
(5, 'BK005', 'Kamus Bahasa Inggris Indonesia', 'John Doe', 'Gramedia', 2021, '978-602-03-3456-7', 2, 8, 8, 'A1', 'Kamus lengkap bahasa Inggris-Indonesia', '1772157042_images.jpg', 'tersedia', '2026-02-25 20:44:15', '2026-02-26 18:50:42'),
(6, 'BK006', 'Sejarah Indonesia Masa Kemerdekaan', 'Prof. Dr. Ahmad Wijaya', 'Pustaka Media', 2023, '978-623-02-7890-1', 1, 6, 5, 'A1', 'Sejarah perjuangan kemerdekaan Indonesia', '1772157157_images (1).jpg', 'tersedia', '2026-02-25 20:44:15', '2026-02-26 18:52:37'),
(7, 'BK007', 'Fisika Dasar untuk Pemula', 'Ir. Hendro Wicaksono', 'Andi Offset', 2022, '978-602-04-2345-6', 4, 7, 5, 'A1', 'Konsep dasar fisika untuk SMA', '1772157208_download.jpg', 'tersedia', '2026-02-25 20:44:15', '2026-02-26 18:53:28'),
(8, 'BK008', 'Novel Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2020, '978-602-29-1234-0', 1, 12, 12, 'A1', 'Novel inspiratif tentang perjuangan anak Belitung', '1772157248_images (2).jpg', 'tersedia', '2026-02-25 20:44:15', '2026-02-26 18:54:08'),
(14, 'BK0014', 'Pengantar Sejarah Dunia Dasar', 'Ir. Citra Dewi, M.T.', 'UI Press', 2020, '978-772664825', 7, 2, 2, 'K3', 'Buku ini membahas tentang sejarah dunia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sejarah dunia dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', '1772157281_images (3).jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 18:54:41'),
(18, 'BK0018', 'Mastering Kewirausahaan dari Dasar', 'Ir. Citra Dewi, M.T.', 'UI Press', 2021, '978-711279784', 7, 4, 4, 'R4', 'Buku ini membahas tentang kewirausahaan secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari kewirausahaan dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', '1772157412_createthumb.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 18:56:52'),
(20, 'BK0020', 'Teori dan Praktik Ekonomi', 'Prof. Indah Permata, Ph.D.', 'UI Press', 2020, '978-919642647', 8, 2, 2, 'T5', 'Buku ini membahas tentang ekonomi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari ekonomi dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_20_1772157796.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:16'),
(21, 'BK0021', 'Geologi Advanced Guide', 'Ir. Citra Dewi, M.T.', 'Penerbit Informatika', 2024, '978-886369598', 5, 5, 5, 'P10', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_21_1772157797.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:17'),
(22, 'BK0022', 'Ensiklopedia Olahraga Modern', 'Ir. Citra Dewi, M.T.', 'Andi Offset', 2016, '978-774314977', 12, 1, 1, 'J6', 'Buku ini membahas tentang olahraga secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari olahraga dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_22_1772157798.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:18'),
(23, 'BK0023', 'Pengantar Biologi Molekuler Dasar', 'Ir. Citra Dewi, M.T.', 'Penerbit Informatika', 2019, '978-742317219', 9, 5, 5, 'X2', 'Buku ini membahas tentang biologi molekuler secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari biologi molekuler dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_23_1772157800.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:20'),
(24, 'BK0024', 'Jaringan Komputer Konsep dan Aplikasi', 'Ir. Gunawan Abadi, M.Eng.', 'UI Press', 2018, '978-857260705', 11, 1, 1, 'F4', 'Buku ini membahas tentang jaringan komputer secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari jaringan komputer dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_24_1772157801.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:21'),
(25, 'BK0025', 'Teori dan Praktik Bahasa Indonesia', 'Dr. Hani Rahman, M.Kom.', 'Gramedia Pustaka Utama', 2018, '978-885647184', 1, 1, 1, 'J3', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_25_1772157802.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:22'),
(26, 'BK0026', 'Panduan Belajar Algoritma Tingkat Menengah', 'Prof. Indah Permata, Ph.D.', 'UI Press', 2015, '978-738388241', 8, 5, 5, 'L3', 'Buku ini membahas tentang algoritma secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari algoritma dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_26_1772157803.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:23'),
(27, 'BK0027', 'Bahasa Indonesia untuk Pemula', 'Dr. Eko Prasetyo, M.Si.', 'Penerbit Informatika', 2023, '978-824575867', 12, 4, 4, 'M7', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_27_1772157804.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:24'),
(28, 'BK0028', 'Pengantar Geologi Dasar', 'Dr. Ahmad Wijaya, M.Kom.', 'Pustaka Media', 2022, '978-747234316', 10, 2, 2, 'U3', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_28_1772157806.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:26'),
(29, 'BK0029', 'Teori dan Praktik Agama Katolik', 'Dr. Ahmad Wijaya, M.Kom.', 'Penerbit Informatika', 2015, '978-665453285', 1, 1, 1, 'V8', 'Buku ini membahas tentang agama katolik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama katolik dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_29_1772157807.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:27'),
(30, 'BK0030', 'Geometri dalam Kehidupan Sehari-hari', 'Prof. Indah Permata, Ph.D.', 'Erlangga', 2023, '978-897514512', 4, 1, 1, 'S7', 'Buku ini membahas tentang geometri secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geometri dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_30_1772157808.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:28'),
(31, 'BK0031', 'Teori dan Praktik Akuntansi', 'Prof. Fitri Handayani, Ph.D.', 'Erlangga', 2017, '978-983059668', 7, 4, 4, 'H6', 'Buku ini membahas tentang akuntansi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari akuntansi dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_31_1772157810.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:30'),
(32, 'BK0032', 'Teori dan Praktik Agama Katolik', 'Ir. Joko Susilo, M.T.', 'UI Press', 2021, '978-975388540', 13, 1, 1, 'T3', 'Buku ini membahas tentang agama katolik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama katolik dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_32_1772157811.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:31'),
(33, 'BK0033', 'Pemrograman Web dalam Kehidupan Sehari-hari', 'Prof. Budi Santoso, Ph.D.', 'Andi Offset', 2022, '978-730424378', 8, 5, 5, 'N5', 'Buku ini membahas tentang pemrograman web secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari pemrograman web dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_33_1772157812.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:32'),
(34, 'BK0034', 'Mastering Statistika dari Dasar', 'Dr. Eko Prasetyo, M.Si.', 'Penerbit UGM', 2019, '978-730165094', 9, 2, 2, 'R7', 'Buku ini membahas tentang statistika secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari statistika dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_34_1772157813.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:33'),
(35, 'BK0035', 'Ensiklopedia Geologi Modern', 'Dr. Kusuma Wardani, M.Si.', 'Andi Offset', 2015, '978-744614468', 9, 3, 3, 'V2', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_35_1772157814.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:34'),
(36, 'BK0036', 'Panduan Belajar Biologi Molekuler Tingkat Mahir', 'Ir. Joko Susilo, M.T.', 'Andi Offset', 2020, '978-685195968', 7, 2, 2, 'Y5', 'Buku ini membahas tentang biologi molekuler secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari biologi molekuler dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_36_1772157815.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:35'),
(37, 'BK0037', 'Pemasaran dalam Kehidupan Sehari-hari', 'Ir. Citra Dewi, M.T.', 'PT. Remaja Rosdakarya', 2022, '978-675404753', 6, 4, 4, 'M1', 'Buku ini membahas tentang pemasaran secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari pemasaran dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_37_1772157816.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:36'),
(38, 'BK0038', 'Kamus Gizi Lengkap', 'Prof. Indah Permata, Ph.D.', 'Penerbit Informatika', 2016, '978-900585722', 9, 5, 5, 'D10', 'Buku ini membahas tentang gizi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari gizi dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_38_1772157817.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:37'),
(39, 'BK0039', 'Kimia Organik Konsep dan Aplikasi', 'Dr. Ahmad Wijaya, M.Kom.', 'Elex Media Komputindo', 2024, '978-669911559', 1, 2, 2, 'A9', 'Buku ini membahas tentang kimia organik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari kimia organik dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_39_1772157818.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:38'),
(40, 'BK0040', 'Bahasa Indonesia Advanced Guide', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit UGM', 2020, '978-645045306', 7, 2, 2, 'S3', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_40_1772157819.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:39'),
(41, 'BK0041', 'Panduan Belajar Biologi Molekuler Tingkat Mahir', 'Dr. Ahmad Wijaya, M.Kom.', 'Gramedia Pustaka Utama', 2019, '978-705466252', 1, 2, 2, 'M5', 'Buku ini membahas tentang biologi molekuler secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari biologi molekuler dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_41_1772157820.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:40'),
(42, 'BK0042', 'Pemasaran untuk Pemula', 'Ir. Gunawan Abadi, M.Eng.', 'Erlangga', 2017, '978-720985463', 13, 1, 1, 'Y6', 'Buku ini membahas tentang pemasaran secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari pemasaran dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_42_1772157821.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:41'),
(43, 'BK0043', 'Teori dan Praktik Bahasa Indonesia', 'Prof. Fitri Handayani, Ph.D.', 'Pustaka Media', 2020, '978-610126375', 11, 2, 2, 'H9', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_43_1772157822.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:42'),
(44, 'BK0044', 'Panduan Belajar Pendidikan Tingkat Pakar', 'Dr. Kusuma Wardani, M.Si.', 'Erlangga', 2018, '978-949510152', 1, 4, 4, 'Q1', 'Buku ini membahas tentang pendidikan secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari pendidikan dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_44_1772157823.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:43'),
(45, 'BK0045', 'Matematika Diskrit Konsep dan Aplikasi', 'Dr. Ahmad Wijaya, M.Kom.', 'UI Press', 2019, '978-679817916', 8, 5, 5, 'E8', 'Buku ini membahas tentang matematika diskrit secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari matematika diskrit dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_45_1772157824.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:44'),
(46, 'BK0046', 'Bahasa Inggris dalam Kehidupan Sehari-hari', 'Prof. Budi Santoso, Ph.D.', 'UI Press', 2023, '978-828711313', 1, 5, 5, 'X4', 'Buku ini membahas tentang bahasa inggris secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa inggris dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_46_1772157825.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:45'),
(47, 'BK0047', 'Kamus Musik Klasik Lengkap', 'Prof. Fitri Handayani, Ph.D.', 'Penerbit ITB', 2024, '978-658632242', 3, 5, 5, 'K3', 'Buku ini membahas tentang musik klasik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari musik klasik dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_47_1772157826.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:46'),
(48, 'BK0048', 'Ensiklopedia Geometri Modern', 'Ir. Gunawan Abadi, M.Eng.', 'Penerbit Informatika', 2015, '978-694328753', 7, 5, 5, 'L10', 'Buku ini membahas tentang geometri secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geometri dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_48_1772157828.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:48'),
(49, 'BK0049', 'Mastering Geologi dari Dasar', 'Ir. Citra Dewi, M.T.', 'Erlangga', 2023, '978-857769837', 13, 1, 1, 'O5', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_49_1772157829.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:49'),
(50, 'BK0050', 'Teori dan Praktik Bahasa Arab', 'Prof. Indah Permata, Ph.D.', 'UI Press', 2020, '978-663014534', 2, 3, 3, 'C5', 'Buku ini membahas tentang bahasa arab secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa arab dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_50_1772157830.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:50'),
(51, 'BK0051', 'Agama Hindu untuk Pemula', 'Prof. Budi Santoso, Ph.D.', 'Pustaka Media', 2023, '978-979553539', 10, 4, 4, 'A4', 'Buku ini membahas tentang agama hindu secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama hindu dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_51_1772157831.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:52'),
(52, 'BK0052', 'Agama Buddha Advanced Guide', 'Dr. Ahmad Wijaya, M.Kom.', 'Erlangga', 2024, '978-968652970', 10, 2, 2, 'I5', 'Buku ini membahas tentang agama buddha secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama buddha dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_52_1772157833.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:53'),
(53, 'BK0053', 'Mastering Bahasa Jepang dari Dasar', 'Ir. Joko Susilo, M.T.', 'UI Press', 2019, '978-657740188', 10, 1, 1, 'N8', 'Buku ini membahas tentang bahasa jepang secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa jepang dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_53_1772157834.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:54'),
(54, 'BK0054', 'Teori dan Praktik Agama Buddha', 'Ir. Gunawan Abadi, M.Eng.', 'Penerbit UGM', 2018, '978-773169668', 2, 1, 1, 'C1', 'Buku ini membahas tentang agama buddha secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama buddha dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_54_1772157835.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:55'),
(55, 'BK0055', 'Mastering Ekonomi dari Dasar', 'Dr. Eko Prasetyo, M.Si.', 'Andi Offset', 2019, '978-856348749', 9, 4, 4, 'V7', 'Buku ini membahas tentang ekonomi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari ekonomi dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_55_1772157836.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:56'),
(56, 'BK0056', 'Gizi dalam Kehidupan Sehari-hari', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit ITB', 2016, '978-854096188', 2, 1, 1, 'W5', 'Buku ini membahas tentang gizi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari gizi dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_56_1772157837.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:57'),
(57, 'BK0057', 'Pendidikan Advanced Guide', 'Ir. Citra Dewi, M.T.', 'Penerbit UGM', 2022, '978-879964267', 10, 1, 1, 'L5', 'Buku ini membahas tentang pendidikan secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari pendidikan dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_57_1772157838.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:03:58'),
(58, 'BK0058', 'Matematika Diskrit Advanced Guide', 'Dr. Kusuma Wardani, M.Si.', 'UI Press', 2015, '978-838261597', 8, 3, 3, 'M3', 'Buku ini membahas tentang matematika diskrit secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari matematika diskrit dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_58_1772157840.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:00'),
(59, 'BK0059', 'Ensiklopedia Sastra Modern', 'Ir. Joko Susilo, M.T.', 'Penerbit UGM', 2019, '978-733538945', 9, 5, 5, 'U2', 'Buku ini membahas tentang sastra secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sastra dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_59_1772157842.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:02'),
(60, 'BK0060', 'Kalkulus untuk Pemula', 'Prof. Fitri Handayani, Ph.D.', 'Elex Media Komputindo', 2020, '978-970466377', 10, 4, 4, 'J4', 'Buku ini membahas tentang kalkulus secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari kalkulus dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_60_1772157844.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:04'),
(61, 'BK0061', 'Panduan Belajar Agama Katolik Tingkat Menengah', 'Prof. Indah Permata, Ph.D.', 'UI Press', 2015, '978-740003645', 7, 2, 2, 'T6', 'Buku ini membahas tentang agama katolik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama katolik dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_61_1772157845.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:05'),
(62, 'BK0062', 'Panduan Belajar Agama Buddha Tingkat Menengah', 'Ir. Citra Dewi, M.T.', 'PT. Remaja Rosdakarya', 2016, '978-643947554', 5, 3, 3, 'S10', 'Buku ini membahas tentang agama buddha secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama buddha dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_62_1772157847.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:07'),
(63, 'BK0063', 'Agama Katolik dalam Kehidupan Sehari-hari', 'Prof. Budi Santoso, Ph.D.', 'PT. Remaja Rosdakarya', 2016, '978-803697200', 8, 3, 3, 'F2', 'Buku ini membahas tentang agama katolik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama katolik dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_63_1772157848.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:08'),
(64, 'BK0064', 'Kamus Seni Rupa Lengkap', 'Prof. Indah Permata, Ph.D.', 'Gramedia Pustaka Utama', 2017, '978-631065983', 5, 5, 5, 'Y8', 'Buku ini membahas tentang seni rupa secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari seni rupa dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_64_1772157849.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:09'),
(65, 'BK0065', 'Pengantar Geologi Dasar', 'Ir. Gunawan Abadi, M.Eng.', 'PT. Remaja Rosdakarya', 2016, '978-811484993', 3, 5, 5, 'R1', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_65_1772157851.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:11'),
(66, 'BK0066', 'Panduan Belajar Agama Kristen Tingkat Dasar', 'Prof. Budi Santoso, Ph.D.', 'Andi Offset', 2016, '978-746831926', 13, 2, 2, 'E7', 'Buku ini membahas tentang agama kristen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama kristen dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_66_1772157852.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:12'),
(67, 'BK0067', 'Jaringan Komputer untuk Pemula', 'Dr. Eko Prasetyo, M.Si.', 'PT. Remaja Rosdakarya', 2024, '978-896919615', 11, 4, 4, 'K7', 'Buku ini membahas tentang jaringan komputer secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari jaringan komputer dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_67_1772157853.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:13'),
(68, 'BK0068', 'Mastering Sejarah Indonesia dari Dasar', 'Dr. Eko Prasetyo, M.Si.', 'Penerbit Informatika', 2015, '978-869598429', 1, 4, 4, 'U5', 'Buku ini membahas tentang sejarah indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sejarah indonesia dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_68_1772157854.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:14'),
(69, 'BK0069', 'Ensiklopedia Geologi Modern', 'Dr. Kusuma Wardani, M.Si.', 'Elex Media Komputindo', 2018, '978-668744657', 5, 4, 4, 'P5', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_69_1772157855.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:15'),
(70, 'BK0070', 'Mastering Statistika dari Dasar', 'Dr. Ahmad Wijaya, M.Kom.', 'Andi Offset', 2023, '978-758620265', 8, 3, 3, 'O7', 'Buku ini membahas tentang statistika secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari statistika dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_70_1772157858.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:18'),
(71, 'BK0071', 'Budaya Jawa Konsep dan Aplikasi', 'Prof. Budi Santoso, Ph.D.', 'Penerbit ITB', 2024, '978-627909048', 4, 5, 5, 'M10', 'Buku ini membahas tentang budaya jawa secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari budaya jawa dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_71_1772157859.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:19'),
(72, 'BK0072', 'Ensiklopedia Akuntansi Modern', 'Dr. Kusuma Wardani, M.Si.', 'UI Press', 2016, '978-692152074', 3, 2, 2, 'C2', 'Buku ini membahas tentang akuntansi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari akuntansi dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_72_1772157860.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:20'),
(73, 'BK0073', 'Agama Kristen dalam Kehidupan Sehari-hari', 'Dr. Hani Rahman, M.Kom.', 'Andi Offset', 2017, '978-685049067', 9, 4, 4, 'R4', 'Buku ini membahas tentang agama kristen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama kristen dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_73_1772157861.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:21'),
(74, 'BK0074', 'Manajemen untuk Pemula', 'Dr. Hani Rahman, M.Kom.', 'Erlangga', 2016, '978-679721999', 7, 4, 4, 'V6', 'Buku ini membahas tentang manajemen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari manajemen dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_74_1772157862.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:22'),
(75, 'BK0075', 'Pengantar Ekonomi Dasar', 'Prof. Indah Permata, Ph.D.', 'Penerbit UGM', 2017, '978-750758898', 8, 4, 4, 'X10', 'Buku ini membahas tentang ekonomi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari ekonomi dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_75_1772157864.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:24'),
(76, 'BK0076', 'Bahasa Indonesia untuk Pemula', 'Ir. Citra Dewi, M.T.', 'UI Press', 2016, '978-948619437', 7, 2, 2, 'Z6', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_76_1772157865.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:25'),
(77, 'BK0077', 'Panduan Belajar Manajemen Tingkat Pakar', 'Prof. Fitri Handayani, Ph.D.', 'Elex Media Komputindo', 2020, '978-730360987', 3, 5, 5, 'T8', 'Buku ini membahas tentang manajemen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari manajemen dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_77_1772157867.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:27'),
(78, 'BK0078', 'Ensiklopedia Agama Islam Modern', 'Ir. Joko Susilo, M.T.', 'Gramedia Pustaka Utama', 2019, '978-686607432', 13, 3, 3, 'L6', 'Buku ini membahas tentang agama islam secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama islam dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_78_1772157869.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:29'),
(79, 'BK0079', 'Teori dan Praktik Kalkulus', 'Dr. Ahmad Wijaya, M.Kom.', 'Penerbit Informatika', 2017, '978-919481564', 8, 2, 2, 'M1', 'Buku ini membahas tentang kalkulus secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari kalkulus dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_79_1772157871.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:31'),
(80, 'BK0080', 'Teori dan Praktik Struktur Data', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit Informatika', 2023, '978-942944045', 1, 3, 3, 'R5', 'Buku ini membahas tentang struktur data secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari struktur data dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_80_1772157872.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:32'),
(81, 'BK0081', 'Bahasa Indonesia dalam Kehidupan Sehari-hari', 'Prof. Fitri Handayani, Ph.D.', 'Penerbit UGM', 2017, '978-700349878', 2, 3, 3, 'W10', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_81_1772157873.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:33'),
(82, 'BK0082', 'Panduan Belajar Gizi Tingkat Dasar', 'Ir. Gunawan Abadi, M.Eng.', 'Gramedia Pustaka Utama', 2015, '978-921954839', 9, 1, 1, 'M1', 'Buku ini membahas tentang gizi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari gizi dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_82_1772157874.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:34'),
(83, 'BK0083', 'Ensiklopedia Sejarah Indonesia Modern', 'Dr. Kusuma Wardani, M.Si.', 'Gramedia Pustaka Utama', 2018, '978-862323050', 5, 2, 2, 'J5', 'Buku ini membahas tentang sejarah indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sejarah indonesia dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_83_1772157875.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:35'),
(84, 'BK0084', 'Kamus Fisika Dasar Lengkap', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit UGM', 2019, '978-699828233', 1, 1, 1, 'R8', 'Buku ini membahas tentang fisika dasar secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari fisika dasar dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_84_1772157877.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:37'),
(85, 'BK0085', 'Kamus Astronomi Lengkap', 'Ir. Gunawan Abadi, M.Eng.', 'Penerbit ITB', 2021, '978-848384903', 12, 4, 4, 'T6', 'Buku ini membahas tentang astronomi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari astronomi dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_85_1772157879.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:39'),
(86, 'BK0086', 'Panduan Belajar Struktur Data Tingkat Dasar', 'Prof. Fitri Handayani, Ph.D.', 'Elex Media Komputindo', 2020, '978-823331097', 3, 2, 2, 'V9', 'Buku ini membahas tentang struktur data secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari struktur data dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_86_1772157880.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:40'),
(87, 'BK0087', 'Bahasa Jepang dalam Kehidupan Sehari-hari', 'Dr. Hani Rahman, M.Kom.', 'UI Press', 2015, '978-976843453', 4, 5, 5, 'V4', 'Buku ini membahas tentang bahasa jepang secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa jepang dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_87_1772157882.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:42'),
(88, 'BK0088', 'Kamus Kewirausahaan Lengkap', 'Dr. Ahmad Wijaya, M.Kom.', 'Erlangga', 2024, '978-929787567', 12, 3, 3, 'J8', 'Buku ini membahas tentang kewirausahaan secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari kewirausahaan dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_88_1772157885.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:45'),
(89, 'BK0089', 'Ensiklopedia Agama Buddha Modern', 'Ir. Citra Dewi, M.T.', 'PT. Remaja Rosdakarya', 2022, '978-921978359', 9, 2, 2, 'N2', 'Buku ini membahas tentang agama buddha secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama buddha dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_89_1772157888.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:48'),
(90, 'BK0090', 'Kamus Agama Islam Lengkap', 'Prof. Fitri Handayani, Ph.D.', 'Penerbit Informatika', 2021, '978-795167990', 11, 2, 2, 'C1', 'Buku ini membahas tentang agama islam secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama islam dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_90_1772157889.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:49'),
(91, 'BK0091', 'Panduan Belajar Sastra Tingkat Pakar', 'Dr. Eko Prasetyo, M.Si.', 'Pustaka Media', 2015, '978-844574688', 4, 3, 3, 'E8', 'Buku ini membahas tentang sastra secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sastra dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_91_1772157890.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:50'),
(92, 'BK0092', 'Ensiklopedia Bahasa Indonesia Modern', 'Prof. Fitri Handayani, Ph.D.', 'PT. Remaja Rosdakarya', 2018, '978-636777693', 7, 2, 2, 'O9', 'Buku ini membahas tentang bahasa indonesia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa indonesia dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_92_1772157892.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:52'),
(93, 'BK0093', 'Panduan Belajar Agama Islam Tingkat Lanjutan', 'Prof. Budi Santoso, Ph.D.', 'Penerbit Informatika', 2016, '978-810146029', 11, 3, 3, 'H3', 'Buku ini membahas tentang agama islam secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari agama islam dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_93_1772157893.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:53'),
(94, 'BK0094', 'Kamus Gizi Lengkap', 'Prof. Indah Permata, Ph.D.', 'Pustaka Media', 2023, '978-943362599', 7, 5, 5, 'O8', 'Buku ini membahas tentang gizi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari gizi dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_94_1772157895.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:55'),
(95, 'BK0095', 'Bahasa Arab Konsep dan Aplikasi', 'Dr. Eko Prasetyo, M.Si.', 'Pustaka Media', 2017, '978-879714869', 11, 5, 5, 'P7', 'Buku ini membahas tentang bahasa arab secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa arab dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_95_1772157895.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:55'),
(96, 'BK0096', 'Mastering Biologi Molekuler dari Dasar', 'Dr. Kusuma Wardani, M.Si.', 'Elex Media Komputindo', 2017, '978-769087168', 4, 1, 1, 'Q3', 'Buku ini membahas tentang biologi molekuler secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari biologi molekuler dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_96_1772157897.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:57'),
(97, 'BK0097', 'Teori dan Praktik Statistika', 'Ir. Joko Susilo, M.T.', 'Penerbit Informatika', 2021, '978-754706604', 8, 5, 5, 'R4', 'Buku ini membahas tentang statistika secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari statistika dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_97_1772157898.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:04:58'),
(98, 'BK0098', 'Sastra Advanced Guide', 'Ir. Joko Susilo, M.T.', 'Penerbit ITB', 2021, '978-633158264', 9, 2, 2, 'Q5', 'Buku ini membahas tentang sastra secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sastra dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_98_1772157900.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:05:00'),
(99, 'BK0099', 'Teori dan Praktik Musik Klasik', 'Prof. Indah Permata, Ph.D.', 'Erlangga', 2022, '978-919242215', 6, 3, 3, 'R9', 'Buku ini membahas tentang musik klasik secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari musik klasik dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_99_1772157902.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:05:02'),
(100, 'BK0100', 'Struktur Data untuk Pemula', 'Dr. Hani Rahman, M.Kom.', 'Erlangga', 2023, '978-643537485', 9, 5, 5, 'F8', 'Buku ini membahas tentang struktur data secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari struktur data dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_100_1772157904.jpg', 'tersedia', '2026-02-26 18:47:02', '2026-02-26 19:05:04'),
(101, 'BK0101', 'Panduan Belajar Algoritma Tingkat Menengah', 'Ir. Joko Susilo, M.T.', 'Penerbit ITB', 2017, '978-935782269', 4, 1, 1, 'L7', 'Buku ini membahas tentang algoritma secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari algoritma dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_101_1772157905.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:05'),
(102, 'BK0102', 'Mastering Geologi dari Dasar', 'Prof. Fitri Handayani, Ph.D.', 'PT. Remaja Rosdakarya', 2024, '978-972826462', 5, 2, 2, 'D4', 'Buku ini membahas tentang geologi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari geologi dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_102_1772157906.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:06'),
(103, 'BK0103', 'Panduan Belajar Bahasa Jepang Tingkat Mahir', 'Ir. Joko Susilo, M.T.', 'Andi Offset', 2022, '978-799678982', 3, 4, 4, 'H7', 'Buku ini membahas tentang bahasa jepang secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari bahasa jepang dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_103_1772157907.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:07'),
(104, 'BK0104', 'Pengantar Ekonomi Dasar', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit Informatika', 2016, '978-617932648', 1, 2, 2, 'D2', 'Buku ini membahas tentang ekonomi secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari ekonomi dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_104_1772157908.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:08'),
(105, 'BK0105', 'Sastra Konsep dan Aplikasi', 'Prof. Budi Santoso, Ph.D.', 'Andi Offset', 2023, '978-683707744', 11, 3, 3, 'P5', 'Buku ini membahas tentang sastra secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sastra dari tingkat lanjutan. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_105_1772157910.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:10'),
(106, 'BK0106', 'Manajemen Advanced Guide', 'Prof. Fitri Handayani, Ph.D.', 'Elex Media Komputindo', 2019, '978-671095198', 7, 1, 1, 'Z10', 'Buku ini membahas tentang manajemen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari manajemen dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_106_1772157911.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:11'),
(107, 'BK0107', 'Jaringan Komputer Konsep dan Aplikasi', 'Prof. Budi Santoso, Ph.D.', 'Pustaka Media', 2017, '978-839739372', 8, 5, 5, 'T3', 'Buku ini membahas tentang jaringan komputer secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari jaringan komputer dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_107_1772157912.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:12'),
(108, 'BK0108', 'Sastra Konsep dan Aplikasi', 'Prof. Fitri Handayani, Ph.D.', 'Andi Offset', 2023, '978-919084453', 1, 4, 4, 'Q4', 'Buku ini membahas tentang sastra secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sastra dari tingkat menengah. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_108_1772157914.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:14'),
(109, 'BK0109', 'Mastering Algoritma dari Dasar', 'Dr. Hani Rahman, M.Kom.', 'PT. Remaja Rosdakarya', 2015, '978-729760093', 11, 4, 4, 'O4', 'Buku ini membahas tentang algoritma secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari algoritma dari tingkat dasar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_109_1772157914.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:14'),
(111, 'BK0111', 'Kamus Sejarah Dunia Lengkap', 'Dr. Kusuma Wardani, M.Si.', 'Penerbit UGM', 2023, '978-965913786', 12, 3, 3, 'M6', 'Buku ini membahas tentang sejarah dunia secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari sejarah dunia dari tingkat mahir. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_111_1772157916.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:16'),
(112, 'BK0112', 'Manajemen dalam Kehidupan Sehari-hari', 'Ir. Gunawan Abadi, M.Eng.', 'Penerbit UGM', 2017, '978-829163572', 7, 5, 5, 'M7', 'Buku ini membahas tentang manajemen secara mendalam dan komprehensif. Sangat cocok untuk pembaca yang ingin mempelajari manajemen dari tingkat pakar. Dilengkapi dengan contoh praktis dan studi kasus yang relevan.', 'auto_cover_112_1772157917.jpg', 'tersedia', '2026-02-26 18:47:03', '2026-02-26 19:05:17');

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
-- Table structure for table `kategori_buku`
--

CREATE TABLE `kategori_buku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori_buku`
--

INSERT INTO `kategori_buku` (`id`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Teknologi', 'Buku tentang teknologi dan komputer', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(2, 'Bahasa', 'Buku pelajaran bahasa', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(3, 'Matematika', 'Buku pelajaran matematika', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(4, 'Sains', 'Buku pelajaran sains dan IPA', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(5, 'Sosial', 'Buku pelajaran IPS dan sosial', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(6, 'Seni', 'Buku tentang seni dan budaya', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(7, 'Novel', 'Buku novel dan fiksi', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(8, 'Referensi', 'Buku referensi dan ensiklopedia', '2026-02-25 19:21:51', '2026-02-25 19:21:51'),
(9, 'Sejarah', NULL, NULL, NULL),
(10, 'Olahraga', NULL, NULL, NULL),
(11, 'Literatur', NULL, NULL, NULL),
(12, 'Bisnis', NULL, NULL, NULL),
(13, 'Agama', NULL, NULL, NULL);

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
(4, '2026_02_26_013819_create_admin_table', 1),
(5, '2026_02_26_013823_create_siswa_table', 1),
(6, '2026_02_26_013827_create_kategori_buku_table', 1),
(7, '2026_02_26_013830_create_buku_table', 1),
(8, '2026_02_26_013838_create_peminjaman_table', 1),
(9, '2026_02_27_090000_create_pengaturan_table', 2),
(10, '2026_02_27_091700_remove_denda_column', 3);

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
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_peminjaman` varchar(20) NOT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `buku_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `tanggal_pengembalian` date DEFAULT NULL,
  `status` enum('dipinjam','dikembalikan','terlambat') NOT NULL DEFAULT 'dipinjam',
  `keterangan` text DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `kode_peminjaman`, `siswa_id`, `buku_id`, `tanggal_pinjam`, `tanggal_kembali`, `tanggal_pengembalian`, `status`, `keterangan`, `admin_id`, `created_at`, `updated_at`) VALUES
(114, 'PJ2026020002', 1, 1, '2026-01-21', '2026-01-28', '2026-01-27', 'dikembalikan', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(119, 'PJ2026020007', 1, 5, '2026-02-14', '2026-02-21', NULL, 'dipinjam', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(120, 'PJ2026020008', 1, 7, '2025-12-13', '2025-12-20', NULL, 'dipinjam', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(122, 'PJ2026020010', 1, 5, '2025-12-21', '2025-12-28', '2026-01-06', 'terlambat', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(124, 'PJ2026020012', 1, 2, '2025-12-09', '2025-12-16', '2025-12-10', 'dikembalikan', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(125, 'PJ2026020013', 1, 2, '2026-02-03', '2026-02-10', '2026-02-28', 'terlambat', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(126, 'PJ2026020014', 1, 6, '2025-12-03', '2025-12-10', '2025-12-08', 'dikembalikan', 'Referensi untuk penelitian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(127, 'PJ2026020015', 1, 2, '2026-01-11', '2026-01-18', '2026-02-15', 'terlambat', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(128, 'PJ2026020016', 1, 8, '2026-01-18', '2026-01-25', NULL, 'dipinjam', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(129, 'PJ2026020017', 1, 1, '2025-12-08', '2025-12-15', '2025-12-10', 'dikembalikan', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(131, 'PJ2026020019', 1, 8, '2025-12-10', '2025-12-17', '2025-12-25', 'terlambat', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(134, 'PJ2026020022', 1, 8, '2026-01-04', '2026-01-11', '2026-01-10', 'dikembalikan', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(136, 'PJ2026020024', 1, 6, '2025-12-18', '2025-12-25', '2026-01-19', 'terlambat', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(141, 'PJ2026020029', 1, 2, '2026-01-07', '2026-01-14', '2026-01-14', 'dikembalikan', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(142, 'PJ2026020030', 1, 6, '2025-12-24', '2025-12-31', NULL, 'dipinjam', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(144, 'PJ2026020032', 1, 7, '2026-02-04', '2026-02-11', '2026-02-07', 'dikembalikan', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(145, 'PJ2026020033', 1, 8, '2026-01-15', '2026-01-22', '2026-01-16', 'dikembalikan', 'Referensi untuk penelitian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(146, 'PJ2026020034', 1, 2, '2026-02-09', '2026-02-16', NULL, 'dipinjam', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(147, 'PJ2026020035', 1, 5, '2026-02-15', '2026-02-22', '2026-03-21', 'terlambat', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(149, 'PJ2026020037', 1, 1, '2025-12-27', '2026-01-03', NULL, 'dipinjam', 'Pinjaman untuk tugas sekolah', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(150, 'PJ2026020038', 1, 7, '2026-01-17', '2026-01-24', '2026-02-23', 'terlambat', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(152, 'PJ2026020040', 1, 6, '2026-01-04', '2026-01-11', '2026-01-19', 'terlambat', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(153, 'PJ2026020041', 1, 8, '2026-01-12', '2026-01-19', '2026-02-17', 'terlambat', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(155, 'PJ2026020043', 1, 7, '2025-12-21', '2025-12-28', '2025-12-24', 'dikembalikan', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(157, 'PJ2026020045', 1, 7, '2026-02-15', '2026-02-22', '2026-02-18', 'dikembalikan', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(159, 'PJ2026020047', 1, 1, '2025-11-30', '2025-12-07', '2025-12-02', 'dikembalikan', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(160, 'PJ2026020048', 1, 1, '2025-12-11', '2025-12-18', NULL, 'dipinjam', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(161, 'PJ2026020049', 1, 6, '2026-01-14', '2026-01-21', NULL, 'dipinjam', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(163, 'PJ2026020051', 1, 8, '2025-11-30', '2025-12-07', '2025-12-05', 'dikembalikan', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(164, 'PJ2026020052', 1, 1, '2026-02-22', '2026-03-01', '2026-02-24', 'dikembalikan', 'Referensi untuk penelitian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(165, 'PJ2026020053', 1, 8, '2026-01-21', '2026-01-28', '2026-02-08', 'terlambat', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(167, 'PJ2026020055', 1, 1, '2025-11-29', '2025-12-06', '2026-01-03', 'terlambat', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(169, 'PJ2026020057', 1, 8, '2026-02-05', '2026-02-12', '2026-02-14', 'terlambat', 'Pinjaman untuk tugas sekolah', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(171, 'PJ2026020059', 1, 5, '2025-12-28', '2026-01-04', NULL, 'dipinjam', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(175, 'PJ2026020063', 1, 5, '2026-01-20', '2026-01-27', '2026-02-13', 'terlambat', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(176, 'PJ2026020064', 1, 1, '2026-02-08', '2026-02-15', '2026-02-21', 'terlambat', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(178, 'PJ2026020066', 1, 6, '2025-12-27', '2026-01-03', '2025-12-31', 'dikembalikan', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(180, 'PJ2026020068', 1, 5, '2026-02-02', '2026-02-09', '2026-02-07', 'dikembalikan', 'Buku dipinjam untuk keperluan belajar', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(184, 'PJ2026020072', 1, 2, '2025-12-14', '2025-12-21', '2026-01-08', 'terlambat', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(186, 'PJ2026020074', 1, 2, '2026-01-04', '2026-01-11', NULL, 'dipinjam', 'Referensi untuk penelitian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(187, 'PJ2026020075', 1, 6, '2026-02-09', '2026-02-16', NULL, 'dipinjam', 'Referensi untuk penelitian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(190, 'PJ2026020078', 1, 8, '2026-01-30', '2026-02-06', '2026-02-17', 'terlambat', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(192, 'PJ2026020080', 1, 6, '2026-02-14', '2026-02-21', '2026-02-19', 'dikembalikan', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(194, 'PJ2026020082', 1, 6, '2026-01-04', '2026-01-11', '2026-01-09', 'dikembalikan', 'Pinjaman untuk tugas sekolah', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(196, 'PJ2026020084', 1, 5, '2026-02-06', '2026-02-13', '2026-02-09', 'dikembalikan', 'Pinjaman untuk tugas sekolah', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(198, 'PJ2026020086', 1, 6, '2025-12-09', '2025-12-16', '2025-12-20', 'terlambat', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(200, 'PJ2026020088', 1, 7, '2026-02-01', '2026-02-08', '2026-02-02', 'dikembalikan', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(205, 'PJ2026020093', 1, 7, '2026-02-06', '2026-02-13', '2026-02-08', 'dikembalikan', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(206, 'PJ2026020094', 1, 5, '2025-12-21', '2025-12-28', '2025-12-24', 'dikembalikan', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(208, 'PJ2026020096', 1, 5, '2026-01-23', '2026-01-30', NULL, 'dipinjam', 'Materi pelajaran', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(209, 'PJ2026020097', 1, 7, '2026-02-22', '2026-03-01', '2026-03-01', 'dikembalikan', 'Persiapan ujian', 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11'),
(210, 'PJ2026020098', 1, 6, '2025-12-15', '2025-12-22', '2025-12-27', 'terlambat', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(211, 'PJ2026020099', 1, 1, '2025-12-28', '2026-01-04', '2026-01-31', 'terlambat', 'Bacaan tambahan', 1, '2026-02-26 00:37:11', '2026-02-26 00:47:32'),
(212, 'PJ2026020100', 1, 7, '2026-02-21', '2026-02-28', NULL, 'dipinjam', NULL, 1, '2026-02-26 00:37:11', '2026-02-26 00:37:11');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_sekolah` varchar(255) NOT NULL DEFAULT 'SMK Negeri 1 Jakarta',
  `alamat` text NOT NULL DEFAULT 'Jl. Pendidikan No. 123, Jakarta',
  `telepon` varchar(255) NOT NULL DEFAULT '021-1234567',
  `email` varchar(255) NOT NULL DEFAULT 'info@smkn1jakarta.sch.id',
  `maksimal_peminjaman` int(11) NOT NULL DEFAULT 3,
  `lama_peminjaman` int(11) NOT NULL DEFAULT 7,
  `denda_per_hari` int(11) NOT NULL DEFAULT 1000,
  `denda_maksimal` int(11) NOT NULL DEFAULT 10000,
  `notifikasi_email` tinyint(1) NOT NULL DEFAULT 1,
  `backup_otomatis` tinyint(1) NOT NULL DEFAULT 1,
  `maintenance_mode` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengaturan`
--

INSERT INTO `pengaturan` (`id`, `nama_sekolah`, `alamat`, `telepon`, `email`, `maksimal_peminjaman`, `lama_peminjaman`, `denda_per_hari`, `denda_maksimal`, `notifikasi_email`, `backup_otomatis`, `maintenance_mode`, `created_at`, `updated_at`) VALUES
(1, 'SMK Negeri 1 Jakarta', 'Jl. Pendidikan No. 123, Jakarta', '021-1234567', 'info@smkn1jakarta.sch.id', 3, 2, 10001, 10000, 1, 1, 0, '2026-02-26 19:14:42', '2026-02-26 19:17:32');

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
('2J2MeXJaPwqP0NihqaMjpyMpSG4T2hGdIM0yg7no', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiaWFNYnUyZXVhaXU5MFJjTG1JUEZGUTh6UExhVFh2S0NqMnNvMXBzNSI7czo3OiJ1c2VyX2lkIjtpOjE7czo4OiJ1c2VybmFtZSI7czo1OiJhZG1pbiI7czoxMjoibmFtYV9sZW5na2FwIjtzOjEzOiJBZG1pbmlzdHJhdG9yIjtzOjk6InVzZXJfcm9sZSI7czo1OiJhZG1pbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwNy9hZG1pbi9sYXBvcmFuIjtzOjU6InJvdXRlIjtzOjEzOiJhZG1pbi5sYXBvcmFuIjt9czoxMDoicGVuZ2F0dXJhbiI7YToxMTp7czoxMjoibmFtYV9zZWtvbGFoIjtzOjIwOiJTTUsgTmVnZXJpIDEgSmFrYXJ0YSI7czo2OiJhbGFtYXQiO3M6MzE6IkpsLiBQZW5kaWRpa2FuIE5vLiAxMjMsIEpha2FydGEiO3M6NzoidGVsZXBvbiI7czoxMToiMDIxLTEyMzQ1NjciO3M6NToiZW1haWwiO3M6MjQ6ImluZm9Ac21rbjFqYWthcnRhLnNjaC5pZCI7czoxOToibWFrc2ltYWxfcGVtaW5qYW1hbiI7czoxOiIzIjtzOjE1OiJsYW1hX3BlbWluamFtYW4iO3M6MjoiNzEiO3M6MTQ6ImRlbmRhX3Blcl9oYXJpIjtzOjQ6IjEwMDAiO3M6MTQ6ImRlbmRhX21ha3NpbWFsIjtzOjU6IjEwMDAwIjtzOjE2OiJub3RpZmlrYXNpX2VtYWlsIjtiOjE7czoxNToiYmFja3VwX290b21hdGlzIjtiOjE7czoxNjoibWFpbnRlbmFuY2VfbW9kZSI7YjowO319', 1772159480);

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nis` varchar(20) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(255) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `jurusan` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_telepon` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id`, `nis`, `username`, `password`, `nama_lengkap`, `kelas`, `jurusan`, `email`, `no_telepon`, `alamat`, `status`, `created_at`, `updated_at`) VALUES
(1, '2024001', 'siswa1', '$2y$10$j5SyRVOCCr8CS8xq1RaPeu7VAfhVX439y0t4ThAhRpw.lBOTtUHca', 'Ahmad Rizki', 'XII RPL 1', 'Rekayasa Perangkat Lunak', 'ahmad.rizki@smk.sch.id', '08123456789', 'Jl. Pendidikan No. 1232', 'aktif', '2026-02-25 19:21:51', '2026-02-25 19:40:32');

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
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_username_unique` (`username`),
  ADD UNIQUE KEY `admin_email_unique` (`email`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `buku_kode_buku_unique` (`kode_buku`),
  ADD UNIQUE KEY `buku_isbn_unique` (`isbn`),
  ADD KEY `buku_kategori_id_foreign` (`kategori_id`);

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
-- Indexes for table `kategori_buku`
--
ALTER TABLE `kategori_buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kategori_buku_nama_kategori_unique` (`nama_kategori`);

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
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `peminjaman_kode_peminjaman_unique` (`kode_peminjaman`),
  ADD KEY `peminjaman_siswa_id_foreign` (`siswa_id`),
  ADD KEY `peminjaman_buku_id_foreign` (`buku_id`),
  ADD KEY `peminjaman_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `siswa_nis_unique` (`nis`),
  ADD UNIQUE KEY `siswa_username_unique` (`username`),
  ADD UNIQUE KEY `siswa_email_unique` (`email`);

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
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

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
-- AUTO_INCREMENT for table `kategori_buku`
--
ALTER TABLE `kategori_buku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=213;

--
-- AUTO_INCREMENT for table `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori_buku` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `peminjaman_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `buku` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjaman_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswa` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

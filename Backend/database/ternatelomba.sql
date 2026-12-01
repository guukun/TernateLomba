-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 01, 2026 at 10:13 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ternatelomba`
--

-- --------------------------------------------------------

--
-- Table structure for table `favorit_lomba`
--

CREATE TABLE `favorit_lomba` (
  `id_favorit` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED NOT NULL,
  `id_lomba` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favorit_lomba`
--

INSERT INTO `favorit_lomba` (`id_favorit`, `id_user`, `id_lomba`, `created_at`, `updated_at`) VALUES
(20, 23, 52, '2026-11-22 20:08:41', NULL),
(21, 23, 51, '2026-11-22 20:08:42', NULL),
(22, 26, 54, '2026-11-25 00:19:08', NULL),
(23, 26, 53, '2026-11-25 00:19:20', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `field_formulir`
--

CREATE TABLE `field_formulir` (
  `id_field` int(10) UNSIGNED NOT NULL,
  `id_pengajuan` int(10) UNSIGNED NOT NULL,
  `nama_field` varchar(100) NOT NULL,
  `placeholder` varchar(255) DEFAULT NULL,
  `tipe_field` enum('Text','Textarea','Number','Dropdown','Date','File','Email','Phone') NOT NULL DEFAULT 'Text',
  `opsi_field` longtext DEFAULT NULL,
  `wajib` tinyint(1) NOT NULL DEFAULT 1,
  `urutan` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `field_formulir`
--

INSERT INTO `field_formulir` (`id_field`, `id_pengajuan`, `nama_field`, `placeholder`, `tipe_field`, `opsi_field`, `wajib`, `urutan`, `created_at`, `updated_at`, `is_default`) VALUES
(67, 55, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-22 20:00:52', '2026-11-22 20:00:52', 1),
(68, 55, 'NPM', 'Masukan npm', 'Number', NULL, 0, 2, '2026-11-22 20:00:52', '2026-11-22 20:00:52', 0),
(69, 55, 'Bukti pembayaran', 'masukan pembayaran', 'File', NULL, 1, 3, '2026-11-22 20:00:52', '2026-11-22 20:00:52', 0),
(70, 56, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-22 20:05:45', '2026-11-22 20:05:45', 1),
(71, 57, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-24 23:50:43', '2026-11-24 23:50:43', 1),
(72, 57, 'Bukti Pembayaran', 'Masukan bukti pembayaran', 'File', NULL, 1, 2, '2026-11-24 23:50:43', '2026-11-24 23:50:43', 0),
(73, 57, 'Request BIB', NULL, 'Number', NULL, 0, 3, '2026-11-24 23:50:43', '2026-11-24 23:50:43', 0),
(74, 58, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-24 23:55:19', '2026-11-24 23:55:19', 1),
(75, 59, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-25 00:28:33', '2026-11-25 00:28:33', 1),
(76, 59, 'Bukti Pembayaran', 'Masukan bukti pembayaran', 'File', NULL, 1, 2, '2026-11-25 00:28:33', '2026-11-25 00:28:33', 0),
(77, 60, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-25 00:44:04', '2026-11-25 00:44:04', 1),
(78, 61, 'Nama', 'Masukkan nama lengkap', 'Text', NULL, 1, 1, '2026-11-30 23:02:41', '2026-11-30 23:02:41', 1);

-- --------------------------------------------------------

--
-- Table structure for table `informasi_lomba`
--

CREATE TABLE `informasi_lomba` (
  `id_informasi` int(10) UNSIGNED NOT NULL,
  `id_pengajuan` int(10) UNSIGNED NOT NULL,
  `kelompok_informasi` varchar(100) NOT NULL DEFAULT 'Informasi Tambahan',
  `label_informasi` varchar(150) NOT NULL,
  `nilai_informasi` text NOT NULL,
  `urutan` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `informasi_lomba`
--

INSERT INTO `informasi_lomba` (`id_informasi`, `id_pengajuan`, `kelompok_informasi`, `label_informasi`, `nilai_informasi`, `urutan`, `created_at`, `updated_at`) VALUES
(9, 55, 'Informasi Tambahan', 'Jenjang', 'Sma dan sederajat', 1, '2026-11-22 20:00:52', '2026-11-22 20:00:52'),
(10, 57, 'Informasi Tambahan', 'Jarak', '5 Kilo', 1, '2026-11-24 23:50:43', '2026-11-24 23:50:43');

-- --------------------------------------------------------

--
-- Table structure for table `jawaban_pendaftaran`
--

CREATE TABLE `jawaban_pendaftaran` (
  `id_jawaban` int(10) UNSIGNED NOT NULL,
  `id_pendaftaran` int(10) UNSIGNED NOT NULL,
  `id_field` int(10) UNSIGNED NOT NULL,
  `jawaban` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jawaban_pendaftaran`
--

INSERT INTO `jawaban_pendaftaran` (`id_jawaban`, `id_pendaftaran`, `id_field`, `jawaban`, `created_at`, `updated_at`) VALUES
(28, 27, 70, 'woi', '2026-11-22 20:06:42', '2026-11-22 20:06:42'),
(29, 28, 74, 'Uget', '2026-11-25 00:02:04', '2026-11-25 00:02:04'),
(30, 29, 71, 'Mamat', '2026-11-25 00:19:51', '2026-11-25 00:19:51'),
(31, 29, 72, 'pendaftaran/29/9w0rlXnRfY9rxRqcMncDAItHJKC8ke0MuLJ3yCTX.png', '2026-11-25 00:19:51', '2026-11-25 00:19:51'),
(32, 29, 73, '21', '2026-11-25 00:19:51', '2026-11-25 00:19:51'),
(33, 30, 71, 'woi', '2026-11-25 00:34:13', '2026-11-25 00:34:13'),
(34, 30, 72, 'pendaftaran/30/9sfQ9Tu0LEB3kvKJ810z9NabRNqxROMDr2muvgRj.png', '2026-11-25 00:34:13', '2026-11-25 00:34:13'),
(35, 30, 73, '12', '2026-11-25 00:34:13', '2026-11-25 00:34:13'),
(36, 31, 78, 'c', '2026-11-30 23:04:28', '2026-11-30 23:04:28');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_lomba`
--

CREATE TABLE `kategori_lomba` (
  `id_kategori` int(10) UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi_kategori` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori_lomba`
--

INSERT INTO `kategori_lomba` (`id_kategori`, `nama_kategori`, `deskripsi_kategori`) VALUES
(1, 'Akademik', 'Lomba karya tulis, olimpiade, dan debat'),
(2, 'Olahraga', 'Lomba cabang olahraga'),
(3, 'Seni', 'Lomba musik, tari, lukis, dan fotografi'),
(4, 'Teknologi', 'Lomba coding, desain, dan inovasi');

-- --------------------------------------------------------

--
-- Table structure for table `lomba`
--

CREATE TABLE `lomba` (
  `id_lomba` int(10) UNSIGNED NOT NULL,
  `id_pengajuan` int(10) UNSIGNED NOT NULL,
  `status_lomba` enum('Draft','Aktif','Selesai') NOT NULL DEFAULT 'Draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lomba`
--

INSERT INTO `lomba` (`id_lomba`, `id_pengajuan`, `status_lomba`, `created_at`, `updated_at`) VALUES
(51, 55, 'Selesai', '2026-11-22 20:03:05', '2026-11-30 18:34:13'),
(52, 56, 'Selesai', '2026-11-22 20:06:06', '2026-11-24 23:37:49'),
(53, 58, 'Selesai', '2026-11-24 23:55:26', '2026-11-30 18:34:13'),
(54, 57, 'Selesai', '2026-11-24 23:55:41', '2026-11-30 18:34:13'),
(55, 59, 'Selesai', '2026-11-25 00:42:06', '2026-11-30 18:34:13'),
(56, 60, 'Selesai', '2026-11-25 00:49:10', '2026-11-30 18:34:13'),
(57, 61, 'Aktif', '2026-11-30 23:03:05', '2026-11-30 23:03:05');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pesan` text NOT NULL,
  `tipe` varchar(30) NOT NULL DEFAULT 'info',
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `dibaca_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifikasi`
--

INSERT INTO `notifikasi` (`id_notifikasi`, `id_user`, `judul`, `pesan`, `tipe`, `data`, `dibaca_at`, `created_at`, `updated_at`) VALUES
(129, 23, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"Codeti\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":55}', NULL, '2026-11-22 20:00:52', '2026-11-22 20:00:52'),
(130, 2, 'Pengajuan Lomba Baru', 'Pengguna maple mengajukan lomba \"Codeti\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":55,\"id_pengaju\":23,\"nama_pengaju\":\"maple\",\"nama_lomba\":\"Codeti\"}', NULL, '2026-11-22 20:00:52', '2026-11-22 20:00:52'),
(131, 23, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"Codeti\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":55}', NULL, '2026-11-22 20:03:05', '2026-11-22 20:03:05'),
(132, 23, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"c\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":56}', NULL, '2026-11-22 20:05:45', '2026-11-22 20:05:45'),
(133, 2, 'Pengajuan Lomba Baru', 'Pengguna map mengajukan lomba \"c\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":56,\"id_pengaju\":23,\"nama_pengaju\":\"map\",\"nama_lomba\":\"c\"}', NULL, '2026-11-22 20:05:45', '2026-11-22 20:05:45'),
(134, 23, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"c\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":56}', NULL, '2026-11-22 20:06:06', '2026-11-22 20:06:06'),
(135, 23, 'Peserta Baru Mendaftar', 'Ada peserta baru yang mendaftar pada lomba \"c\".', 'pendaftaran', '{\"id_pendaftaran\":27,\"id_lomba\":52}', NULL, '2026-11-22 20:06:42', '2026-11-22 20:06:42'),
(136, 2, 'Pendaftaran Lomba Diterima', 'Pendaftaran Anda pada lomba \"c\" telah diterima. Catatan penyelenggara: kfdjsajfsajfsj', 'diterima', '{\"id_pendaftaran\":27,\"id_lomba\":52,\"keputusan\":\"Diterima\",\"catatan_penyelenggara\":\"kfdjsajfsajfsj\"}', NULL, '2026-11-22 20:07:30', '2026-11-22 20:07:30'),
(137, 23, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"HMTI FUN RUN 5K\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":57}', NULL, '2026-11-24 23:50:43', '2026-11-24 23:50:43'),
(138, 2, 'Pengajuan Lomba Baru', 'Pengguna map mengajukan lomba \"HMTI FUN RUN 5K\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":57,\"id_pengaju\":23,\"nama_pengaju\":\"map\",\"nama_lomba\":\"HMTI FUN RUN 5K\"}', NULL, '2026-11-24 23:50:43', '2026-11-24 23:50:43'),
(139, 2, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"GEMASTIK\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":58}', NULL, '2026-11-24 23:55:19', '2026-11-24 23:55:19'),
(140, 2, 'Pengajuan Lomba Baru', 'Pengguna admin mengajukan lomba \"GEMASTIK\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":58,\"id_pengaju\":2,\"nama_pengaju\":\"admin\",\"nama_lomba\":\"GEMASTIK\"}', NULL, '2026-11-24 23:55:19', '2026-11-24 23:55:19'),
(141, 2, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"GEMASTIK\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":58}', NULL, '2026-11-24 23:55:26', '2026-11-24 23:55:26'),
(142, 23, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"HMTI FUN RUN 5K\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":57}', NULL, '2026-11-24 23:55:41', '2026-11-24 23:55:41'),
(143, 2, 'Peserta Baru Mendaftar', 'Ada peserta baru yang mendaftar pada lomba \"GEMASTIK\".', 'pendaftaran', '{\"id_pendaftaran\":28,\"id_lomba\":53}', NULL, '2026-11-25 00:02:04', '2026-11-25 00:02:04'),
(144, 23, 'Pendaftaran Lomba Diterima', 'Pendaftaran Anda pada lomba \"GEMASTIK\" telah diterima.', 'diterima', '{\"id_pendaftaran\":28,\"id_lomba\":53,\"keputusan\":\"Diterima\",\"catatan_penyelenggara\":null}', NULL, '2026-11-25 00:03:28', '2026-11-25 00:03:28'),
(145, 23, 'Peserta Baru Mendaftar', 'Ada peserta baru yang mendaftar pada lomba \"HMTI FUN RUN 5K\".', 'pendaftaran', '{\"id_pendaftaran\":29,\"id_lomba\":54}', NULL, '2026-11-25 00:19:51', '2026-11-25 00:19:51'),
(146, 26, 'Pendaftaran Lomba Diterima', 'Pendaftaran Anda pada lomba \"HMTI FUN RUN 5K\" telah diterima.', 'diterima', '{\"id_pendaftaran\":29,\"id_lomba\":54,\"keputusan\":\"Diterima\",\"catatan_penyelenggara\":null}', NULL, '2026-11-25 00:20:51', '2026-11-25 00:20:51'),
(147, 26, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"Design Poster\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":59}', NULL, '2026-11-25 00:28:33', '2026-11-25 00:28:33'),
(148, 2, 'Pengajuan Lomba Baru', 'Pengguna luffy mengajukan lomba \"Design Poster\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":59,\"id_pengaju\":26,\"nama_pengaju\":\"luffy\",\"nama_lomba\":\"Design Poster\"}', NULL, '2026-11-25 00:28:33', '2026-11-25 00:28:33'),
(149, 23, 'Peserta Baru Mendaftar', 'Ada peserta baru yang mendaftar pada lomba \"HMTI FUN RUN 5K\".', 'pendaftaran', '{\"id_pendaftaran\":30,\"id_lomba\":54}', NULL, '2026-11-25 00:34:13', '2026-11-25 00:34:13'),
(150, 2, 'Pendaftaran Lomba Ditolak', 'Pendaftaran Anda pada lomba \"HMTI FUN RUN 5K\" ditolak.', 'ditolak', '{\"id_pendaftaran\":30,\"id_lomba\":54,\"keputusan\":\"Ditolak\",\"catatan_penyelenggara\":null}', NULL, '2026-11-25 00:35:59', '2026-11-25 00:35:59'),
(151, 26, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"Design Poster\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":59}', NULL, '2026-11-25 00:42:06', '2026-11-25 00:42:06'),
(152, 2, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"Marathon\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":60}', NULL, '2026-11-25 00:44:04', '2026-11-25 00:44:04'),
(153, 2, 'Pengajuan Lomba Baru', 'Pengguna admin mengajukan lomba \"Marathon\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":60,\"id_pengaju\":2,\"nama_pengaju\":\"admin\",\"nama_lomba\":\"Marathon\"}', NULL, '2026-11-25 00:44:04', '2026-11-25 00:44:04'),
(154, 2, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"Marathon\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":60}', NULL, '2026-11-25 00:49:10', '2026-11-25 00:49:10'),
(155, 23, 'Pengajuan Lomba Berhasil Dikirim', 'Pengajuan lomba \"hai\" berhasil dikirim dan menunggu verifikasi.', 'pengajuan', '{\"id_pengajuan\":61}', NULL, '2026-11-30 23:02:41', '2026-11-30 23:02:41'),
(156, 2, 'Pengajuan Lomba Baru', 'Pengguna map mengajukan lomba \"hai\". Menunggu verifikasi administrator.', 'pengajuan', '{\"id_pengajuan\":61,\"id_pengaju\":23,\"nama_pengaju\":\"map\",\"nama_lomba\":\"hai\"}', NULL, '2026-11-30 23:02:41', '2026-11-30 23:02:41'),
(157, 23, 'Pengajuan Lomba Disetujui', 'Pengajuan lomba \"hai\" telah disetujui dan diterbitkan.', 'disetujui', '{\"id_pengajuan\":61}', NULL, '2026-11-30 23:03:05', '2026-11-30 23:03:05'),
(158, 23, 'Peserta Baru Mendaftar', 'Ada peserta baru yang mendaftar pada lomba \"hai\".', 'pendaftaran', '{\"id_pendaftaran\":31,\"id_lomba\":57}', NULL, '2026-11-30 23:04:28', '2026-11-30 23:04:28'),
(159, 27, 'Pendaftaran Lomba Diterima', 'Pendaftaran Anda pada lomba \"hai\" telah diterima.', 'diterima', '{\"id_pendaftaran\":31,\"id_lomba\":57,\"keputusan\":\"Diterima\",\"catatan_penyelenggara\":null}', NULL, '2026-11-30 23:05:38', '2026-11-30 23:05:38');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id_pendaftaran` int(10) UNSIGNED NOT NULL,
  `id_lomba` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED NOT NULL,
  `tanggal_pendaftaran` datetime NOT NULL DEFAULT current_timestamp(),
  `status_pendaftaran` enum('Draft','Menunggu','Diterima','Ditolak') NOT NULL DEFAULT 'Draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id_pendaftaran`, `id_lomba`, `id_user`, `tanggal_pendaftaran`, `status_pendaftaran`, `created_at`, `updated_at`) VALUES
(27, 52, 2, '2026-11-23 05:06:42', 'Diterima', '2026-11-22 20:06:42', '2026-11-22 20:07:30'),
(28, 53, 23, '2026-11-25 09:02:04', 'Diterima', '2026-11-25 00:02:04', '2026-11-25 00:03:28'),
(29, 54, 26, '2026-11-25 09:19:51', 'Diterima', '2026-11-25 00:19:51', '2026-11-25 00:20:51'),
(30, 54, 2, '2026-11-25 09:34:13', 'Ditolak', '2026-11-25 00:34:13', '2026-11-25 00:35:59'),
(31, 57, 27, '2026-12-01 08:04:28', 'Diterima', '2026-11-30 23:04:28', '2026-11-30 23:05:38');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_lomba`
--

CREATE TABLE `pengajuan_lomba` (
  `id_pengajuan` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED NOT NULL,
  `id_kategori` int(10) UNSIGNED NOT NULL,
  `nama_lomba` varchar(200) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `persyaratan` text DEFAULT NULL,
  `tanggal_mulai_pendaftaran` date DEFAULT NULL,
  `tanggal_pelaksanaan` date DEFAULT NULL,
  `tanggal_selesai_pelaksanaan` date DEFAULT NULL,
  `batas_pendaftaran` date DEFAULT NULL,
  `lokasi_pendaftaran` varchar(255) DEFAULT NULL,
  `metode_pelaksanaan` enum('Online','Offline') DEFAULT NULL,
  `detail_pelaksanaan` varchar(500) DEFAULT NULL,
  `biaya` decimal(12,2) NOT NULL DEFAULT 0.00,
  `hadiah` text DEFAULT NULL,
  `kuota_peserta` int(10) UNSIGNED DEFAULT NULL,
  `kontak_penyelenggara` varchar(100) DEFAULT NULL,
  `poster_lomba` varchar(255) DEFAULT NULL,
  `status_pengajuan` enum('Menunggu','Disetujui','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `catatan_admin` text DEFAULT NULL,
  `tanggal_pengajuan` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengajuan_lomba`
--

INSERT INTO `pengajuan_lomba` (`id_pengajuan`, `id_user`, `id_kategori`, `nama_lomba`, `deskripsi`, `persyaratan`, `tanggal_mulai_pendaftaran`, `tanggal_pelaksanaan`, `tanggal_selesai_pelaksanaan`, `batas_pendaftaran`, `lokasi_pendaftaran`, `metode_pelaksanaan`, `detail_pelaksanaan`, `biaya`, `hadiah`, `kuota_peserta`, `kontak_penyelenggara`, `poster_lomba`, `status_pengajuan`, `catatan_admin`, `tanggal_pengajuan`) VALUES
(55, 23, 4, 'Codeti', 'lomba bagian timur', NULL, '2026-11-25', '2026-11-26', '2026-11-27', '2026-11-25', 'Salero', 'Offline', 'Salero', 170000.00, NULL, 1, NULL, 'poster-lomba/5tzjkqhcpvvbRkuK3Ckt3gMX8Oabm6LAxkWGAHCw.jpg', 'Disetujui', NULL, '2026-11-23 05:00:52'),
(56, 23, 1, 'c', 'c', NULL, '2026-11-23', '2026-11-23', '2026-11-23', '2026-11-23', 'cxzcxc', 'Online', 'cxzcxc', 0.00, NULL, 1, NULL, 'poster-lomba/ToVZjptTCIYDzakFDx9VZOgwsFkwVYvKgcwVPJYd.jpg', 'Disetujui', NULL, '2026-11-23 05:05:45'),
(57, 23, 2, 'HMTI FUN RUN 5K', 'Lomba lari untuk semua kalangan.', NULL, '2026-11-25', '2026-11-25', '2026-11-25', '2026-11-25', 'Salero', 'Offline', 'Salero', 0.00, NULL, 20, NULL, 'poster-lomba/25eF4VJ0UqmgQBAirPsHrrPiyNCljelu0WxuefZD.jpg', 'Disetujui', NULL, '2026-11-25 08:50:43'),
(58, 2, 4, 'GEMASTIK', 'Lomba bergengsi yang menyangkut terkait teknologi.', NULL, '2026-11-25', '2026-11-25', '2026-11-25', '2026-11-25', 'WEB', 'Online', 'WEB', 200000.00, NULL, 30, NULL, 'poster-lomba/XuzRzd4WXpoHp6lC0Cnn90rPAb1a0ONxRgRv1n7V.jpg', 'Disetujui', NULL, '2026-11-25 08:55:19'),
(59, 26, 3, 'Design Poster', 'Lomba design poster dengan tema hari guru.', NULL, '2026-11-25', '2026-11-28', '2026-11-30', '2026-11-27', 'Kampus 3 Unkhair', 'Offline', 'Kampus 3 Unkhair', 50000.00, NULL, 20, NULL, 'poster-lomba/kOCVXOKmJHurDpd0xB7el6sVrXqjVvdo0CS0crvg.jpg', 'Disetujui', NULL, '2026-11-25 09:28:33'),
(60, 2, 2, 'Marathon', 'Lomba marathon untuk semua kalangan', NULL, '2026-11-25', '2026-11-27', '2026-11-30', '2026-11-26', 'Benteng Oranye', 'Offline', 'Benteng Oranye', 0.00, NULL, 23, NULL, 'poster-lomba/rCuEIecnpmBvQwXVpdlFgakpB4vzJlBR0BB689Wi.jpg', 'Disetujui', NULL, '2026-11-25 09:44:04'),
(61, 23, 1, 'hai', 'hai', NULL, '2026-12-01', '2026-12-01', '2026-12-01', '2026-12-01', 'aula kampus', 'Offline', 'aula kampus', 200000.00, NULL, 200, NULL, 'poster-lomba/rIHpO9XHQe6taIbu75RTOtisvAE6MkSTCt2t0znF.jpg', 'Disetujui', NULL, '2026-12-01 08:02:41');

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_user` int(10) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('User','Penyelenggara','Administrator') NOT NULL DEFAULT 'User',
  `foto_profil` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `api_token_hash` char(64) DEFAULT NULL,
  `api_token_expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_user`, `username`, `password`, `role`, `foto_profil`, `created_at`, `updated_at`, `api_token_hash`, `api_token_expires_at`) VALUES
(2, 'admin', '$2y$12$x3SSukiS6eHV6vOvtGWN5OswLduBZ15y9j2I2OSez.Bda9yhYikb6', 'Administrator', 'profile-photos/4JuDd67wRiyLfZDm0XkBUs84i4PrTs1SfEQLuAmQ.jpg', '2026-10-14 04:33:39', '2026-12-01 00:12:29', 'bdaf93089d1f5802eebe0284b9e7144db4902954d0de74ecfd5dc0e1f9220b45', '2026-12-31 09:12:29'),
(23, 'map', '$2y$12$e0fiZzGolGwoESzPWA.bvOwrU7tL.Qi.8fCIsDhyzoos2c3xFgj96', 'Penyelenggara', 'profile-photos/5PCykYcW8EwXWD1mm7rbW6pgJqiQZ9LoPsC8X6Rv.jpg', '2026-11-20 07:10:11', '2026-11-30 23:06:04', NULL, NULL),
(26, 'luffy', '$2y$12$W5VvH26o63wtorUBgFnlMemWQNuGsSWD.r0beVqBeTZHUrMZKCFVe', 'User', NULL, '2026-11-25 00:13:03', '2026-11-30 18:34:13', NULL, NULL),
(27, 'merr', '$2y$12$61htyRTqDJF14/djEGCuCeHp9Q4.PQhqpR.ywlqYhCsSq3kUNFoA.', 'User', NULL, '2026-11-30 22:05:55', '2026-11-30 23:06:28', '0382367edc0c553cc815927e8ac2796e5477d02f037b26324b8ab9459e5c2825', '2026-12-31 08:06:28');

-- --------------------------------------------------------

--
-- Table structure for table `pesan_chat`
--

CREATE TABLE `pesan_chat` (
  `id_pesan` bigint(20) UNSIGNED NOT NULL,
  `id_lomba` int(10) UNSIGNED NOT NULL,
  `id_user` int(10) UNSIGNED NOT NULL,
  `isi_pesan` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesan_chat`
--

INSERT INTO `pesan_chat` (`id_pesan`, `id_lomba`, `id_user`, `isi_pesan`, `created_at`) VALUES
(17, 51, 23, 'jfskajfksafjsa', '2026-11-23 05:05:06'),
(18, 51, 23, 'halooo', '2026-11-23 05:05:09'),
(19, 52, 2, 'haloooo kakakdjfkjasfk', '2026-11-23 05:08:11'),
(20, 52, 23, 'fjsakfjsajkfjas', '2026-11-23 05:08:29'),
(21, 52, 23, 'halo dikss', '2026-11-23 05:08:33'),
(22, 52, 23, 'wiu anjing', '2026-11-23 07:05:24'),
(23, 52, 2, 'tf', '2026-11-23 12:20:17'),
(24, 52, 2, 'diam kamu', '2026-11-23 12:20:25'),
(25, 52, 2, 'kamu yang diam!!!!', '2026-11-23 12:20:39'),
(26, 53, 23, 'halo kakak', '2026-11-25 09:05:05'),
(27, 53, 2, 'halo kak', '2026-11-25 09:06:39'),
(28, 53, 2, 'selamat datang', '2026-11-25 09:06:45'),
(29, 54, 23, 'Halo semuanya', '2026-11-25 09:21:02'),
(30, 54, 26, 'Halo juga kak', '2026-11-25 09:29:13'),
(31, 57, 23, 'haloo kakkakaka', '2026-12-01 08:06:00'),
(32, 57, 27, 'halo dik', '2026-12-01 08:06:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `favorit_lomba`
--
ALTER TABLE `favorit_lomba`
  ADD PRIMARY KEY (`id_favorit`),
  ADD UNIQUE KEY `uq_favorit_user_lomba` (`id_user`,`id_lomba`),
  ADD KEY `fk_favorit_lomba` (`id_lomba`);

--
-- Indexes for table `field_formulir`
--
ALTER TABLE `field_formulir`
  ADD PRIMARY KEY (`id_field`),
  ADD KEY `idx_field_lomba` (`id_pengajuan`);

--
-- Indexes for table `informasi_lomba`
--
ALTER TABLE `informasi_lomba`
  ADD PRIMARY KEY (`id_informasi`),
  ADD KEY `idx_info_pengajuan_kelompok_urutan` (`id_pengajuan`,`kelompok_informasi`,`urutan`);

--
-- Indexes for table `jawaban_pendaftaran`
--
ALTER TABLE `jawaban_pendaftaran`
  ADD PRIMARY KEY (`id_jawaban`),
  ADD UNIQUE KEY `uq_jawaban_pendaftaran_field` (`id_pendaftaran`,`id_field`),
  ADD KEY `idx_jawaban_id_field` (`id_field`);

--
-- Indexes for table `kategori_lomba`
--
ALTER TABLE `kategori_lomba`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `uq_kategori_nama` (`nama_kategori`);

--
-- Indexes for table `lomba`
--
ALTER TABLE `lomba`
  ADD PRIMARY KEY (`id_lomba`),
  ADD UNIQUE KEY `uq_lomba_pengajuan` (`id_pengajuan`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `notifikasi_user_dibaca_index` (`id_user`,`dibaca_at`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id_pendaftaran`),
  ADD UNIQUE KEY `uq_pendaftaran_lomba_user` (`id_lomba`,`id_user`),
  ADD KEY `idx_pendaftaran_user` (`id_user`);

--
-- Indexes for table `pengajuan_lomba`
--
ALTER TABLE `pengajuan_lomba`
  ADD PRIMARY KEY (`id_pengajuan`),
  ADD KEY `idx_pengajuan_user` (`id_user`),
  ADD KEY `idx_pengajuan_kategori` (`id_kategori`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `uq_users_nama_pengguna` (`username`),
  ADD UNIQUE KEY `users_api_token_hash_unique` (`api_token_hash`);

--
-- Indexes for table `pesan_chat`
--
ALTER TABLE `pesan_chat`
  ADD PRIMARY KEY (`id_pesan`),
  ADD KEY `idx_chat_lomba_urut` (`id_lomba`,`id_pesan`),
  ADD KEY `idx_chat_pengirim` (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `favorit_lomba`
--
ALTER TABLE `favorit_lomba`
  MODIFY `id_favorit` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `field_formulir`
--
ALTER TABLE `field_formulir`
  MODIFY `id_field` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `informasi_lomba`
--
ALTER TABLE `informasi_lomba`
  MODIFY `id_informasi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jawaban_pendaftaran`
--
ALTER TABLE `jawaban_pendaftaran`
  MODIFY `id_jawaban` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `kategori_lomba`
--
ALTER TABLE `kategori_lomba`
  MODIFY `id_kategori` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `lomba`
--
ALTER TABLE `lomba`
  MODIFY `id_lomba` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `id_pendaftaran` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `pengajuan_lomba`
--
ALTER TABLE `pengajuan_lomba`
  MODIFY `id_pengajuan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_user` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `pesan_chat`
--
ALTER TABLE `pesan_chat`
  MODIFY `id_pesan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorit_lomba`
--
ALTER TABLE `favorit_lomba`
  ADD CONSTRAINT `fk_favorit_lomba` FOREIGN KEY (`id_lomba`) REFERENCES `lomba` (`id_lomba`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_favorit_user` FOREIGN KEY (`id_user`) REFERENCES `pengguna` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `field_formulir`
--
ALTER TABLE `field_formulir`
  ADD CONSTRAINT `fk_form_field_pengajuan` FOREIGN KEY (`id_pengajuan`) REFERENCES `pengajuan_lomba` (`id_pengajuan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `informasi_lomba`
--
ALTER TABLE `informasi_lomba`
  ADD CONSTRAINT `fk_informasi_lomba_pengajuan` FOREIGN KEY (`id_pengajuan`) REFERENCES `pengajuan_lomba` (`id_pengajuan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `jawaban_pendaftaran`
--
ALTER TABLE `jawaban_pendaftaran`
  ADD CONSTRAINT `fk_jawaban_form_field` FOREIGN KEY (`id_field`) REFERENCES `field_formulir` (`id_field`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_jawaban_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lomba`
--
ALTER TABLE `lomba`
  ADD CONSTRAINT `fk_lomba_pengajuan` FOREIGN KEY (`id_pengajuan`) REFERENCES `pengajuan_lomba` (`id_pengajuan`) ON UPDATE CASCADE;

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `pengguna` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `fk_pendaftaran_lomba` FOREIGN KEY (`id_lomba`) REFERENCES `lomba` (`id_lomba`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pendaftaran_user` FOREIGN KEY (`id_user`) REFERENCES `pengguna` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengajuan_lomba`
--
ALTER TABLE `pengajuan_lomba`
  ADD CONSTRAINT `fk_pengajuan_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_lomba` (`id_kategori`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pengajuan_user` FOREIGN KEY (`id_user`) REFERENCES `pengguna` (`id_user`) ON UPDATE CASCADE;

--
-- Constraints for table `pesan_chat`
--
ALTER TABLE `pesan_chat`
  ADD CONSTRAINT `fk_chat_lomba` FOREIGN KEY (`id_lomba`) REFERENCES `lomba` (`id_lomba`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_chat_pengirim` FOREIGN KEY (`id_user`) REFERENCES `pengguna` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

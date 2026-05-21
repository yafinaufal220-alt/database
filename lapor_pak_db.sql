-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Bulan Mei 2026 pada 05.50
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
-- Database: `lapor_pak_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'jombang123');

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan`
--

CREATE TABLE `laporan` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'Menunggu Verifikasi',
  `tanggal` datetime DEFAULT current_timestamp(),
  `user_id` int(11) DEFAULT NULL,
  `latitude` varchar(50) DEFAULT NULL,
  `longitude` varchar(50) DEFAULT NULL,
  `foto_bukti_admin` varchar(255) DEFAULT NULL,
  `pesan_admin` text DEFAULT NULL,
  `tgl_diterima` datetime DEFAULT NULL,
  `tgl_diproses` datetime DEFAULT NULL,
  `tgl_selesai` datetime DEFAULT NULL,
  `tgl_ditolak` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `laporan`
--

INSERT INTO `laporan` (`id`, `judul`, `deskripsi`, `foto`, `status`, `tanggal`, `user_id`, `latitude`, `longitude`, `foto_bukti_admin`, `pesan_admin`, `tgl_diterima`, `tgl_diproses`, `tgl_selesai`, `tgl_ditolak`) VALUES
(1, 'wer', 'etw', 'Cuplikan_layar_2025-12-23_082856.png', 'Diterima', '2025-12-30 13:56:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'testing', 'rfsdfsdfg', 'Cuplikan_layar_2025-12-24_093503.png', 'Diterima', '2025-12-30 13:56:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'testing', 'wewft', 'Screenshot_20.png', 'Diterima', '2025-12-30 13:57:13', NULL, NULL, NULL, 'bukti_WhatsApp_Image_2026-01-11_at_13.27.35.jpeg', 'sadfasdf', NULL, NULL, NULL, NULL),
(4, 'tes 1', 'qwerty', 'WhatsApp_Image_2026-01-11_at_13.27.35.jpeg', 'Diterima', '2026-01-13 14:21:38', NULL, '-7.555653709705562', '112.25006103515625', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'aswdafe', 'fasdsdfggrrgh', 'gambar_3.jpeg', 'Diproses', '2026-01-13 14:45:14', NULL, '-7.560418469898926', '112.24748611450197', 'bukti_Cuplikan_layar_2025-12-24_093503.png', 'sadffsedf', NULL, '2026-01-22 14:03:31', NULL, NULL),
(6, 'testing', 'gfdhggh', 'WhatsApp_Image_2026-01-10_at_14.07.04.jpeg', 'Diproses', '2026-01-19 13:27:24', 8, '-7.5461', '112.2331', 'bukti_Cuplikan_layar_2025-12-29_082632.png', 'sfgsgser', NULL, NULL, NULL, NULL),
(7, 'sdfgfg', 'dfghdfhfhd', 'Screenshot_35.png', 'Selesai', '2026-01-22 14:09:01', 8, '-7.5461', '112.2331', 'bukti_Cuplikan_layar_2025-12-24_082303.png', 'zasdsefsdvbg', NULL, NULL, NULL, NULL),
(8, 'testing', 'fsdfhdfghfg', 'Cuplikan_layar_2025-12-23_082856.png', 'Ditolak', '2026-01-22 13:46:30', 8, '-7.5461', '112.2331', 'bukti_Cuplikan_layar_2025-12-24_082303.png', 'retyer', NULL, NULL, NULL, NULL),
(9, 'testing 4', 'sdfsdfgfghd', 'Screenshot_62.png', 'Selesai', '2026-01-22 13:43:20', 8, '-7.5461', '112.2331', 'bukti_Cuplikan_layar_2025-12-24_082303.png', 'dsfgsdfgg', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`) VALUES
(8, 'yafi\'', '123456', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 10 Apr 2025 pada 07.23
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `muzzloginpage`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `armuzzlogin`
--

CREATE TABLE `armuzzlogin` (
  `id` int(11) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(750) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `armuzzlogin`
--

INSERT INTO `armuzzlogin` (`id`, `username`, `password`) VALUES
(1, 'armuzzdev', '$2y$10$wZ0eXYYPW4cQx.vEZ5x.vucu0owgBXLngaZAfyaFbhNKQ8JVk400.'),
(2, 'marsahid', '$2y$10$qu/kJW4Wzx1EyhSZjQPnA.Ckc4BlFKrHRaBrfCVkHFl11u/QXYwue');

-- --------------------------------------------------------

--
-- Struktur dari tabel `armuzzprofile`
--

CREATE TABLE `armuzzprofile` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nickname` varchar(200) DEFAULT NULL,
  `origin` varchar(400) DEFAULT NULL,
  `social_platform` varchar(300) DEFAULT NULL,
  `social_username` varchar(600) DEFAULT NULL,
  `additional_info` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `armuzzprofile`
--

INSERT INTO `armuzzprofile` (`id`, `user_id`, `nickname`, `origin`, `social_platform`, `social_username`, `additional_info`) VALUES
(1, 1, 'Armuzz', 'Jateng', 'Tiktok', 'armuzz_brother', 'tidak ada'),
(2, 1, 'Armuzz2', 'JatengJuga', 'Instagram', 'arya musthofa roja sambek asli', 'orangnya sangat baik, follow aja sosmednya'),
(3, 2, 'Arya 2', 'Mungkung', 'Instagram', 'math lovers', 'jago matematika');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `armuzzlogin`
--
ALTER TABLE `armuzzlogin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `armuzzprofile`
--
ALTER TABLE `armuzzprofile`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `armuzzlogin`
--
ALTER TABLE `armuzzlogin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `armuzzprofile`
--
ALTER TABLE `armuzzprofile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `armuzzprofile`
--
ALTER TABLE `armuzzprofile`
  ADD CONSTRAINT `armuzzprofile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `armuzzlogin` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

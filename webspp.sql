-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Jun 2023 pada 14.20
-- Versi server: 10.4.25-MariaDB
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webspp`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `nama_admin` varchar(50) NOT NULL,
  `user_admin` varchar(50) NOT NULL,
  `pass_admin` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id_admin`, `nama_admin`, `user_admin`, `pass_admin`) VALUES
(5, 'Administrator', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `angkatan`
--

CREATE TABLE `angkatan` (
  `id_angkatan` int(11) NOT NULL,
  `nama_angkatan` varchar(50) NOT NULL,
  `biaya` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `angkatan`
--

INSERT INTO `angkatan` (`id_angkatan`, `nama_angkatan`, `biaya`) VALUES
(4, '2020/2021', '100000'),
(5, '2021/2022', '100000'),
(6, '2022/2023', '150000'),
(8, '2023/2024', '150000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jurusan`
--

CREATE TABLE `jurusan` (
  `id_jurusan` int(11) NOT NULL,
  `nama_jurusan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `jurusan`
--

INSERT INTO `jurusan` (`id_jurusan`, `nama_jurusan`) VALUES
(1, 'MIPA'),
(2, 'IPS');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `nama_kelas` varchar(50) NOT NULL,
  `kelas` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`, `kelas`) VALUES
(1, 'X MIPA 1', 10),
(5, 'X MIPA 2', 10),
(6, 'X MM 1', 10),
(7, 'X MM 2', 10),
(8, 'XI MIPA 1 ', 11),
(9, 'XI MIPA 2', 11),
(10, 'XI MM 1', 11),
(11, 'XI MM 2', 11),
(12, 'XII AKL 1', 12),
(13, 'XII AKL 2', 12),
(14, 'XII MIPA 1', 12),
(15, 'XII MM 2', 12);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `idspp` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `jatuhtempo` varchar(50) NOT NULL,
  `bulan` varchar(50) NOT NULL,
  `nobayar` varchar(50) NOT NULL,
  `tglbayar` varchar(50) NOT NULL,
  `jumlah` varchar(50) NOT NULL,
  `ket` varchar(50) DEFAULT NULL,
  `id_admin` int(11) NOT NULL,
  `tahun` int(4) NOT NULL,
  `kelas` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`idspp`, `id_siswa`, `jatuhtempo`, `bulan`, `nobayar`, `tglbayar`, `jumlah`, `ket`, `id_admin`, `tahun`, `kelas`) VALUES
(1, 1, '2020', 'Juli 2020', '010820221136443644', '2022-08-01', '250000', 'LUNAS', 0, 2020, 10),
(2, 1, '2020', 'Agustus 2020', '010820221143474347', '2022-08-01', '250000', 'LUNAS', 0, 2020, 10),
(3, 1, '2020', 'September 2020', '010820221148564856', '2022-08-01', '250000', 'LUNAS', 0, 2020, 10),
(4, 1, '2020', 'Oktober 2020', '010820221148584858', '2022-08-01', '250000', 'LUNAS', 0, 2020, 10),
(5, 1, '2020', 'November 2020', '010820221157335733', '2022-08-01', '250000', 'LUNAS', 5, 2020, 10),
(6, 1, '2020', 'Desember 2020', '', '', '250000', 'BELUM DIBAYAR', 0, 2020, 10),
(7, 1, '2021', 'Januari 2021', '010820221158075807', '2022-08-01', '250000', 'LUNAS', 5, 2020, 10),
(8, 1, '2021', 'Februari 2021', '', '', '250000', 'BELUM DIBAYAR', 0, 2020, 10),
(9, 1, '2021', 'Maret 2021', '', '', '250000', 'BELUM DIBAYAR', 0, 2020, 10),
(10, 1, '2021', 'April 2021', '010820221156145614', '2022-08-01', '250000', 'LUNAS', 5, 2020, 10),
(11, 1, '2021', 'Mei 2021', '', '', '250000', 'BELUM DIBAYAR', 0, 2020, 10),
(12, 1, '2021', 'Juni 2021', '', '', '250000', 'BELUM DIBAYAR', 0, 2020, 10),
(49, 4, '2022', 'Juli 2022', '020620230438203820', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(50, 4, '2022', 'Agustus 2022', '020620230438223822', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(51, 4, '2022', 'September 2022', '020620230438243824', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(52, 4, '2022', 'Oktober 2022', '020620230438273827', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(53, 4, '2022', 'November 2022', '020620230438293829', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(54, 4, '2022', 'Desember 2022', '020620230438313831', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(55, 4, '2023', 'Januari 2023', '020620230438333833', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(56, 4, '2023', 'Februari 2023', '020620230438353835', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(57, 4, '2023', 'Maret 2023', '020620230438373837', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(58, 4, '2023', 'April 2023', '020620230438393839', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(59, 4, '2023', 'Mei 2023', '020620230438423842', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(60, 4, '2023', 'Juni 2023', '020620230438443844', '2023-06-02', '300000', 'LUNAS', 5, 2022, 10),
(61, 5, '2021', 'Juli 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(62, 5, '2021', 'Agustus 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(63, 5, '2021', 'September 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(64, 5, '2021', 'Oktober 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(65, 5, '2021', 'November 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(66, 5, '2021', 'Desember 2021', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(67, 5, '2022', 'Januari 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(68, 5, '2022', 'Februari 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(69, 5, '2022', 'Maret 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(70, 5, '2022', 'April 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(71, 5, '2022', 'Mei 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(72, 5, '2022', 'Juni 2022', '', '', '275000', 'BELUM DIBAYAR', 0, 2021, 11),
(97, 8, '2022', 'Juli 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(98, 8, '2022', 'Agustus 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(99, 8, '2022', 'September 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(100, 8, '2022', 'Oktober 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(101, 8, '2022', 'November 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(102, 8, '2022', 'Desember 2022', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(103, 8, '2023', 'Januari 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(104, 8, '2023', 'Februari 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(105, 8, '2023', 'Maret 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(106, 8, '2023', 'April 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(107, 8, '2023', 'Mei 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(108, 8, '2023', 'Juni 2023', '', '', '300000', 'BELUM DIBAYAR', 0, 2022, 10),
(109, 8, '2025', 'Juli 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(110, 8, '2025', 'Agustus 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(111, 8, '2025', 'September 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(112, 8, '2025', 'Oktober 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(113, 8, '2025', 'November 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(114, 8, '2025', 'Desember 2024', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(115, 8, '2025', 'Januari 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(116, 8, '2025', 'Februari 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(117, 8, '2025', 'Maret 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(118, 8, '2025', 'April 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(119, 8, '2025', 'Mei 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(120, 8, '2025', 'Juni 2025', '', '', '300000', 'BELUM DIBAYAR', 5, 2024, 10),
(121, 9, '2022', 'Juli 2021', '020620230441074107', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(122, 9, '2022', 'Agustus 2021', '020620230441084108', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(123, 9, '2022', 'September 2021', '020620230441104110', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(124, 9, '2022', 'Oktober 2021', '020620230441124112', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(125, 9, '2022', 'November 2021', '020620230441144114', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(126, 9, '2022', 'Desember 2021', '020620230441174117', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(127, 9, '2022', 'Januari 2022', '020620230441194119', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(128, 9, '2022', 'Februari 2022', '020620230441214121', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(129, 9, '2022', 'Maret 2022', '020620230441244124', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(130, 9, '2022', 'April 2022', '020620230441274127', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(131, 9, '2022', 'Mei 2022', '020620230441294129', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(132, 9, '2022', 'Juni 2022', '020620230441324132', '2023-06-02', '275000', 'LUNAS', 5, 2021, 10),
(133, 9, '2024', 'Juli 2023', '020620230442024202', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(134, 9, '2024', 'Agustus 2023', '020620230442054205', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(135, 9, '2024', 'September 2023', '020620230442074207', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(136, 9, '2024', 'Oktober 2023', '020620230442114211', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(137, 9, '2024', 'November 2023', '020620230442144214', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(138, 9, '2024', 'Desember 2023', '020620230442174217', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(139, 9, '2024', 'Januari 2024', '020620230442214221', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(140, 9, '2024', 'Februari 2024', '020620230442234223', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(141, 9, '2024', 'Maret 2024', '020620230442274227', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(142, 9, '2024', 'April 2024', '020620230442304230', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(143, 9, '2024', 'Mei 2024', '020620230442334233', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(144, 9, '2024', 'Juni 2024', '020620230442364236', '2023-06-02', '300000', 'LUNAS', 5, 2023, 11),
(145, 10, '2022', 'Juli 2021', '020620230456155615', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(146, 10, '2022', 'Agustus 2021', '020620230456175617', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(147, 10, '2022', 'September 2021', '020620230456195619', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(148, 10, '2022', 'Oktober 2021', '020620230456225622', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(149, 10, '2022', 'November 2021', '020620230456245624', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(150, 10, '2022', 'Desember 2021', '020620230456265626', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(151, 10, '2022', 'Januari 2022', '020620230456295629', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(152, 10, '2022', 'Februari 2022', '020620230456315631', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(153, 10, '2022', 'Maret 2022', '020620230456345634', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(154, 10, '2022', 'April 2022', '020620230456365636', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(155, 10, '2022', 'Mei 2022', '020620230456385638', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(156, 10, '2022', 'Juni 2022', '020620230456425642', '2023-06-02', '100000', 'LUNAS', 5, 2021, 10),
(157, 10, '2024', 'Juli 2023', '020620230547334733', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(158, 10, '2024', 'Agustus 2023', '020620230547364736', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(159, 10, '2024', 'September 2023', '020620230547404740', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(160, 10, '2024', 'Oktober 2023', '020620230547434743', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(161, 10, '2024', 'November 2023', '020620230547474747', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(162, 10, '2024', 'Desember 2023', '020620230547494749', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(163, 10, '2024', 'Januari 2024', '020620230547524752', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(164, 10, '2024', 'Februari 2024', '020620230547554755', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(165, 10, '2024', 'Maret 2024', '020620230547594759', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(166, 10, '2024', 'April 2024', '020620230548024802', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(167, 10, '2024', 'Mei 2024', '020620230548054805', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(168, 10, '2024', 'Juni 2024', '020620230548084808', '2023-06-02', '150000', 'LUNAS', 5, 2023, 11),
(169, 10, '2025', 'Juli 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(170, 10, '2025', 'Agustus 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(171, 10, '2025', 'September 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(172, 10, '2025', 'Oktober 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(173, 10, '2025', 'November 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(174, 10, '2025', 'Desember 2024', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(175, 10, '2025', 'Januari 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(176, 10, '2025', 'Februari 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(177, 10, '2025', 'Maret 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(178, 10, '2025', 'April 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(179, 10, '2025', 'Mei 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12),
(180, 10, '2025', 'Juni 2025', '', '', '150000', 'BELUM DIBAYAR', 5, 2024, 12);

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL,
  `nisn` varchar(50) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_angkatan` varchar(50) NOT NULL,
  `id_jurusan` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `alamat` text NOT NULL,
  `pass_siswa` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `nisn`, `nama`, `id_angkatan`, `id_jurusan`, `id_kelas`, `alamat`, `pass_siswa`) VALUES
(1, '20220801113335', 'W', '2020/2021', 1, 5, 'Asdasd', ''),
(4, '20230526124323', 'Moh. Yusuf Ibrahim', '2023/2024', 1, 8, 'Lamongan\r\n', 'brahim'),
(5, '20230526124844', 'Jennatul Macwe', '2021/2022', 1, 9, 'Sampang', 'jenna'),
(8, '20230801113390', 'Whinta Virginia Putri', '2022/2023', 1, 5, 'Malang', 'whintavp'),
(9, '0021916278', 'Moh. Yusuf Ibrahim', '2022/2023', 1, 8, 'Lamongan', 'yusuf'),
(10, '0021916299', 'Jennatul Macwe', '2023/2024', 1, 14, 'Telang', 'jenna');

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswatemp`
--

CREATE TABLE `siswatemp` (
  `nisn` varchar(25) NOT NULL,
  `kls10` varchar(10) NOT NULL,
  `kls11` varchar(10) NOT NULL,
  `kls12` varchar(10) NOT NULL,
  `tahun` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `siswatemp`
--

INSERT INTO `siswatemp` (`nisn`, `kls10`, `kls11`, `kls12`, `tahun`) VALUES
('0021916278', 'X MIPA 1', 'XI MIPA 1 ', '', '2021/2022'),
('0021916299', 'X MIPA 2', 'XI MIPA 2', 'XII MIPA 1', '2021/2022'),
('20220801113335', 'X MIPA 2', '', '', '2020/2021'),
('20220801113348', 'X MIPA 2', '', '', '2022/2023'),
('20220801113359', '', 'XI MM 2', 'XII MM 1', '2020/2021'),
('20220801115635', '', '', 'XII MM 1', '2021/2022'),
('20230526124323', 'X MIPA 1', 'XI MIPA 1 ', '', '2022/2023'),
('20230526124844', 'X MIPA 2', 'XI MIPA 2', '', '2022/2023'),
('20230529093825', 'X MIPA 1', '', '', '2021/2022'),
('20230801113390', 'X MIPA 2', '', '', '2022/2023');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indeks untuk tabel `angkatan`
--
ALTER TABLE `angkatan`
  ADD PRIMARY KEY (`id_angkatan`);

--
-- Indeks untuk tabel `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id_jurusan`);

--
-- Indeks untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`idspp`);

--
-- Indeks untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`);

--
-- Indeks untuk tabel `siswatemp`
--
ALTER TABLE `siswatemp`
  ADD PRIMARY KEY (`nisn`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `angkatan`
--
ALTER TABLE `angkatan`
  MODIFY `id_angkatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id_jurusan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `idspp` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=181;

--
-- AUTO_INCREMENT untuk tabel `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

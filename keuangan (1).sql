-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 07, 2025 at 12:51 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `keuangan`
--

-- --------------------------------------------------------

--
-- Table structure for table `m_akun`
--

CREATE TABLE `m_akun` (
  `akun_id` int(11) NOT NULL,
  `nama_akun` varchar(100) NOT NULL,
  `tipe` enum('Pendapatan','Pengeluaran') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `m_akun`
--

INSERT INTO `m_akun` (`akun_id`, `nama_akun`, `tipe`, `created_at`, `updated_at`) VALUES
(525111, 'Kas', 'Pendapatan', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525112, 'Belanja Barang BLU', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525113, 'Belanja Jasa BLU', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525114, 'Belanja Pemeliharaan', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525115, 'Belanja Perjalanan', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525119, 'Belanja Penyediaan Barang dan Jasa BLU Lainnya', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27'),
(525121, 'Belanja Barang Persediaan Barang Konsumsi BLU', 'Pengeluaran', '2024-11-09 15:20:27', '2024-11-09 15:20:27');

-- --------------------------------------------------------

--
-- Table structure for table `m_output`
--

CREATE TABLE `m_output` (
  `kode` varchar(5) NOT NULL,
  `program` int(1) DEFAULT NULL,
  `keterangan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `m_output`
--

INSERT INTO `m_output` (`kode`, `program`, `keterangan`) VALUES
('EBA', 1, 'Layanan Dukungan Manajemen Internal'),
('EBD', 1, 'Layanan Manajemen Kinerja Internal'),
('FAI', 2, 'Peningkatan Manajemen Lembaga Pemerintahan'),
('RBJ', 2, 'Prasarana Bidang Pendidikan Tinggi'),
('SAG', 2, 'Pendidikan Vokasi Bidang Industri');

-- --------------------------------------------------------

--
-- Table structure for table `m_pajak`
--

CREATE TABLE `m_pajak` (
  `pajak_id` int(11) NOT NULL,
  `nama_pajak` varchar(100) NOT NULL,
  `persentase` decimal(5,3) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `m_pajak`
--

INSERT INTO `m_pajak` (`pajak_id`, `nama_pajak`, `persentase`, `created_at`, `updated_at`) VALUES
(1, 'Non Pajak', 0.000, '2024-11-09 15:28:56', '2024-11-21 01:26:46'),
(2, 'Ppn', 0.120, '2024-11-21 01:51:28', '2025-01-20 08:46:31'),
(3, 'Pph 21', 0.050, '2024-11-02 14:03:22', '2024-11-21 01:51:04'),
(4, 'Pph 21', 0.150, '2024-11-21 01:50:07', '2024-11-21 01:50:59'),
(5, 'Pph 22', 0.015, '2024-11-11 13:07:54', '2024-11-21 01:50:54'),
(6, 'Pph 23', 0.020, '2024-11-21 01:52:21', '2024-11-21 01:52:21');

-- --------------------------------------------------------

--
-- Table structure for table `m_program`
--

CREATE TABLE `m_program` (
  `id` int(11) NOT NULL,
  `program` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `m_program`
--

INSERT INTO `m_program` (`id`, `program`) VALUES
(1, 'WA'),
(2, 'DL');

-- --------------------------------------------------------

--
-- Table structure for table `trx_pengeluaran`
--

CREATE TABLE `trx_pengeluaran` (
  `pengeluaran_id` int(11) NOT NULL,
  `akun_id` int(11) NOT NULL,
  `pajak_id` int(11) NOT NULL,
  `program` int(1) DEFAULT NULL,
  `output` varchar(5) NOT NULL,
  `jumlah` decimal(15,2) DEFAULT NULL,
  `jenis` enum('Cash','Rekening') DEFAULT NULL,
  `nama_perusahaan` varchar(100) DEFAULT NULL,
  `npwp` varchar(20) DEFAULT NULL,
  `no_rek` bigint(20) DEFAULT NULL,
  `nama_bank` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `uraian` text DEFAULT NULL,
  `tanggal` date NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `keterangan` enum('Belum BAST','Sudah BAST') DEFAULT NULL,
  `total` decimal(15,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trx_pengeluaran`
--

INSERT INTO `trx_pengeluaran` (`pengeluaran_id`, `akun_id`, `pajak_id`, `program`, `output`, `jumlah`, `jenis`, `nama_perusahaan`, `npwp`, `no_rek`, `nama_bank`, `alamat`, `uraian`, `tanggal`, `deskripsi`, `keterangan`, `total`, `created_at`, `updated_at`) VALUES
(74, 525112, 1, 1, 'EBA', 10000000.00, 'Cash', '', '', 0, '', '', '', '2025-01-21', 'Sewa Kendaraan Untuk Wisuda', 'Belum BAST', 10000000.00, '2025-01-21 08:24:16', '2025-01-21 08:24:16');

-- --------------------------------------------------------

--
-- Table structure for table `t_pendapatan`
--

CREATE TABLE `t_pendapatan` (
  `pendapatan_id` int(11) NOT NULL,
  `jumlah` decimal(15,2) DEFAULT NULL,
  `jumlah2` decimal(15,2) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `sumber` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_pendapatan`
--

INSERT INTO `t_pendapatan` (`pendapatan_id`, `jumlah`, `jumlah2`, `tanggal`, `sumber`, `created_at`, `updated_at`) VALUES
(38, 1000000000.00, 1000000000.00, '2025-01-18', 'BPP', '2025-01-18 13:32:39', '2025-01-18 13:32:39');

-- --------------------------------------------------------

--
-- Table structure for table `t_pengguna`
--

CREATE TABLE `t_pengguna` (
  `NIP` bigint(18) NOT NULL,
  `sandi` varchar(40) NOT NULL,
  `nama` varchar(40) NOT NULL,
  `email` varchar(30) NOT NULL,
  `level` int(1) NOT NULL COMMENT '1: admin, 2: bendahara pengeluaran, 3: bendahara penerimaan'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `t_pengguna`
--

INSERT INTO `t_pengguna` (`NIP`, `sandi`, `nama`, `email`, `level`) VALUES
(111111, 'd033e22ae348aeb5660fc2140aec35850c4da997', 'Febry', 'febrypjs@gmail.com', 1),
(10101010, 'd625fc319a744dd916251e56a472cfef5a98f0b2', 'admin', 'admin@gmail.com', 1),
(12345678, '12345678', 'admin', 'admin@gmail.com', 1),
(19970324, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Fatah Dwi Pranaridho', 'fatah@gmail.com', 3),
(87654321, '87654321', 'admin', 'admin@gmail.com', 1),
(1029384756, 'e730db1c607bfe3a5bfbfff1325ce26dfc7ce315', 'admin', 'siio2@gmail.com', 1),
(5647382910, '1833852f924c391bf756bebf0a355bc55ef9a483', 'bendaharapengeluaran', 'siio2@gmail.com', 2),
(6789054321, '1e4ae86c2335227c7c79d6ac7a05e7179c997218', 'bendaharapenerimaan', 'siio2@gmail.com', 3),
(19970311202202, 'e2c80c2062bbb24aa828f9d5f874fb8122d5145e', 'Hafiyyan Arif Prakoso', 'hafiyyanap@gmail.com', 2),
(198911192022022002, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Raissa Arham Delyuzar', 'raissaad@gmail.com', 2),
(199105022022021003, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Ikhsan Ma\'mur Khanifan', 'ikhsanmk@gmail.com', 2),
(199405232022021002, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Indra Rizki Pratama', 'indrarp@gmail.com', 2),
(199506102022021001, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Whisnu Dwi Prasetiyo', 'whisnudp@gmail.com', 2),
(199512062022022001, '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'Astriyani Sandya Paramita', 'astriyanisp@gmail.com', 2);

-- --------------------------------------------------------

--
-- Table structure for table `t_rek_pengeluaran`
--

CREATE TABLE `t_rek_pengeluaran` (
  `id` int(11) NOT NULL,
  `jumlah` decimal(15,2) DEFAULT NULL,
  `jumlah2` decimal(15,2) DEFAULT NULL,
  `jenis` enum('Cash','Rekening') DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `t_rek_pengeluaran`
--

INSERT INTO `t_rek_pengeluaran` (`id`, `jumlah`, `jumlah2`, `jenis`, `tanggal`, `deskripsi`, `related_id`) VALUES
(115, 100000000.00, 100000000.00, 'Rekening', '2024-12-31', 'Penarikan Dana', NULL),
(117, 50000000.00, 50000000.00, 'Rekening', '2025-01-21', 'Penarikan Dana', NULL),
(118, 50000000.00, 50000000.00, 'Cash', '2025-01-21', 'Penarikan Dana', 117),
(119, 5000000.00, 5000000.00, 'Rekening', '2025-01-21', 'Penarikan Dana', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `m_akun`
--
ALTER TABLE `m_akun`
  ADD PRIMARY KEY (`akun_id`);

--
-- Indexes for table `m_output`
--
ALTER TABLE `m_output`
  ADD PRIMARY KEY (`kode`),
  ADD KEY `program` (`program`);

--
-- Indexes for table `m_pajak`
--
ALTER TABLE `m_pajak`
  ADD PRIMARY KEY (`pajak_id`);

--
-- Indexes for table `m_program`
--
ALTER TABLE `m_program`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trx_pengeluaran`
--
ALTER TABLE `trx_pengeluaran`
  ADD PRIMARY KEY (`pengeluaran_id`),
  ADD KEY `akun_id` (`akun_id`),
  ADD KEY `pajak_id` (`pajak_id`),
  ADD KEY `output` (`output`),
  ADD KEY `program` (`program`);

--
-- Indexes for table `t_pendapatan`
--
ALTER TABLE `t_pendapatan`
  ADD PRIMARY KEY (`pendapatan_id`);

--
-- Indexes for table `t_pengguna`
--
ALTER TABLE `t_pengguna`
  ADD PRIMARY KEY (`NIP`);

--
-- Indexes for table `t_rek_pengeluaran`
--
ALTER TABLE `t_rek_pengeluaran`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `m_akun`
--
ALTER TABLE `m_akun`
  MODIFY `akun_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=525122;

--
-- AUTO_INCREMENT for table `m_pajak`
--
ALTER TABLE `m_pajak`
  MODIFY `pajak_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `m_program`
--
ALTER TABLE `m_program`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `trx_pengeluaran`
--
ALTER TABLE `trx_pengeluaran`
  MODIFY `pengeluaran_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `t_pendapatan`
--
ALTER TABLE `t_pendapatan`
  MODIFY `pendapatan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `t_rek_pengeluaran`
--
ALTER TABLE `t_rek_pengeluaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `m_output`
--
ALTER TABLE `m_output`
  ADD CONSTRAINT `m_output_ibfk_1` FOREIGN KEY (`program`) REFERENCES `m_program` (`id`);

--
-- Constraints for table `trx_pengeluaran`
--
ALTER TABLE `trx_pengeluaran`
  ADD CONSTRAINT `trx_pengeluaran_ibfk_1` FOREIGN KEY (`akun_id`) REFERENCES `m_akun` (`akun_id`),
  ADD CONSTRAINT `trx_pengeluaran_ibfk_2` FOREIGN KEY (`pajak_id`) REFERENCES `m_pajak` (`pajak_id`),
  ADD CONSTRAINT `trx_pengeluaran_ibfk_3` FOREIGN KEY (`output`) REFERENCES `m_output` (`kode`),
  ADD CONSTRAINT `trx_pengeluaran_ibfk_4` FOREIGN KEY (`program`) REFERENCES `m_program` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

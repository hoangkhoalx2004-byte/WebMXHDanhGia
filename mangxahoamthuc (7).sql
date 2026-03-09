-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 28, 2025 at 03:22 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mangxahoamthuc`
--

-- --------------------------------------------------------

--
-- Table structure for table `anh_bai_viet`
--

DROP TABLE IF EXISTS `anh_bai_viet`;
CREATE TABLE IF NOT EXISTS `anh_bai_viet` (
  `ma_anh` int NOT NULL AUTO_INCREMENT,
  `ma_bai_viet` int DEFAULT NULL,
  `duong_dan_anh` text,
  PRIMARY KEY (`ma_anh`),
  KEY `ma_bai_viet` (`ma_bai_viet`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `anh_bai_viet`
--

INSERT INTO `anh_bai_viet` (`ma_anh`, `ma_bai_viet`, `duong_dan_anh`) VALUES
(1, 4, 'uploads/anh_bai_viet/1765643583_693d953f67a27.jpg'),
(2, 5, 'uploads/anh_bai_viet/1765809591_69401db79bbf6.jpg'),
(4, 6, 'uploads/anh_bai_viet/1765809701_69401e25a813b.jpg'),
(5, 7, 'uploads/anh_bai_viet/1765810576_69402190d1327.jpg'),
(6, 8, 'uploads/anh_bai_viet/1765812325_694028650a872.jpg'),
(7, 9, 'uploads/anh_bai_viet/1765816824_694039f8c9920.jpg'),
(9, 10, 'uploads/anh_bai_viet/1765908254_69419f1e3f9d6.jpg'),
(16, 13, 'uploads/anh_bai_viet/1766157082_69456b1ab6b94.png'),
(17, 14, 'uploads/anh_bai_viet/1766162010_69457e5a89638.jpg'),
(18, 15, 'uploads/anh_bai_viet/1766172490_6945a74aae162.png'),
(19, 16, 'uploads/anh_bai_viet/1766174151_6945adc757027.jpg'),
(20, 17, 'uploads/anh_bai_viet/1766255287_6946eab7334c4.jpg'),
(21, 18, 'uploads/anh_bai_viet/1766258092_6946f5ac20e71.png'),
(22, 15, 'uploads/anh_bai_viet/1766258641_6946f7d15fd92.png'),
(23, 19, 'uploads/anh_bai_viet/1766502856_694ab1c8317ae.jpg'),
(24, 20, 'uploads/anh_bai_viet/1766505397_694abbb5e491e.jpg'),
(25, 21, 'uploads/anh_bai_viet/1766934183_695146a7c84b1.jpg'),
(26, 22, 'uploads/anh_bai_viet/1766934286_6951470ea167a.jpg'),
(27, 23, 'uploads/anh_bai_viet/1766934726_695148c62483e.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `anh_danh_gia`
--

DROP TABLE IF EXISTS `anh_danh_gia`;
CREATE TABLE IF NOT EXISTS `anh_danh_gia` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_danh_gia` int DEFAULT NULL,
  `duong_dan_anh` varchar(255) NOT NULL,
  `thoi_gian_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_anhdanhgia_danhgia` (`ma_danh_gia`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `anh_danh_gia`
--

INSERT INTO `anh_danh_gia` (`id`, `ma_danh_gia`, `duong_dan_anh`, `thoi_gian_tao`) VALUES
(1, 27, '1766075665_69442d1136bf3.png', '2025-12-18 09:34:25'),
(2, 28, '1766075677_69442d1d33305.png', '2025-12-18 09:34:37'),
(3, 29, '1766075716_69442d44afae8.jpg', '2025-12-18 09:35:16'),
(4, 30, '1766075879_69442de766feb.jpg', '2025-12-18 09:37:59'),
(5, 31, '1766076041_69442e89dd05d.jpg', '2025-12-18 09:40:41'),
(6, 32, '1766076397_69442feddded0.jpg', '2025-12-18 09:46:37'),
(7, 33, '1766077215_6944331f51f08.jpg', '2025-12-18 10:00:15'),
(8, 34, '1766077412_694433e4ce384.jpg', '2025-12-18 10:03:32'),
(9, 35, '1766077608_694434a81218f.png', '2025-12-18 10:06:48'),
(10, 36, '1766078599_694438878a4ff.jpg', '2025-12-18 10:23:19'),
(11, 54, 'uploads/anh_danh_gia/1766165856_69458d6011740.jpg', '2025-12-19 10:37:36'),
(12, 55, 'uploads/anh_danh_gia/1766220031_694660ff8926f.jpg', '2025-12-20 01:40:31'),
(13, 56, 'uploads/anh_danh_gia/1766220161_69466181ef3a3.jpg', '2025-12-20 01:42:41'),
(14, 56, 'uploads/anh_danh_gia/1766220171_6946618bebcbb.jpg', '2025-12-20 01:42:51'),
(15, 58, 'uploads/anh_danh_gia/1766255501_6946eb8d75c0b.jpg', '2025-12-20 11:31:41'),
(17, 61, 'uploads/anh_danh_gia/1766301045_69479d75effbf.png', '2025-12-21 07:10:45'),
(18, 63, 'uploads/anh_danh_gia/1766301082_69479d9aed3e3.jpg', '2025-12-21 07:11:22'),
(19, 64, 'uploads/anh_danh_gia/1766325305_6947fc392bbac.png', '2025-12-21 13:55:05'),
(20, 65, 'uploads/anh_danh_gia/1766325491_6947fcf328920.png', '2025-12-21 13:58:11'),
(21, 66, 'uploads/anh_danh_gia/1766325734_6947fde6d248d.jpg', '2025-12-21 14:02:14'),
(22, 67, 'uploads/anh_danh_gia/1766325806_6947fe2e67de4.png', '2025-12-21 14:03:26'),
(23, 68, 'uploads/anh_danh_gia/1766325990_6947fee6b0c2f.jpg', '2025-12-21 14:06:30'),
(24, 73, 'uploads/anh_danh_gia/1766327674_6948057a69791.png', '2025-12-21 14:34:34'),
(25, 86, 'uploads/anh_danh_gia/1766330700_6948114cdd1d3.jpg', '2025-12-21 15:25:00');

-- --------------------------------------------------------

--
-- Table structure for table `bai_viet`
--

DROP TABLE IF EXISTS `bai_viet`;
CREATE TABLE IF NOT EXISTS `bai_viet` (
  `ma_bai_viet` int NOT NULL AUTO_INCREMENT,
  `ma_nha_hang` int DEFAULT NULL,
  `ma_nguoi_dang` int DEFAULT NULL,
  `noi_dung` text,
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_bai_viet`),
  KEY `ma_nguoi_dang` (`ma_nguoi_dang`),
  KEY `idx_bai_viet_nha_hang` (`ma_nha_hang`),
  KEY `idx_bai_viet_thoi_gian` (`thoi_gian_tao`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bai_viet`
--

INSERT INTO `bai_viet` (`ma_bai_viet`, `ma_nha_hang`, `ma_nguoi_dang`, `noi_dung`, `thoi_gian_tao`) VALUES
(1, 1, 1, 'Nhà hàng A khai trương với nhiều món ngon hấp dẫn!', '2025-12-13 23:16:34'),
(2, 2, 2, 'Nhà hàng B phục vụ món gia đình tuyệt vời.', '2025-12-13 23:16:34'),
(3, 3, 5, 'Nhà hàng Thanh vừa ra mắt menu mới cực kỳ sang trọng!', '2025-12-13 23:16:34'),
(4, 4, 20, 'cà phê có quán nhậu độc là', '2025-12-13 16:33:03'),
(5, NULL, 23, 'haha kiểm tra cơm tấm\r\nsửa test xóa ảnh thêm ảnh mới', '2025-12-15 14:39:51'),
(6, NULL, 23, 'nay có món mới nha quí vị aaaaaaaaaaaaaaaaaaaaaaaaaaaaa', '2025-12-15 14:40:25'),
(7, 7, 24, 'bbbbbbbbbbbbbbbbbbbbb', '2025-12-15 14:56:16'),
(8, 6, 23, 'aaaaaaaaaaaaaaaaaaa', '2025-12-15 15:25:25'),
(9, 4, 20, 'âcxa', '2025-12-15 16:40:24'),
(10, NULL, 20, 'ádas', '2025-12-16 17:52:44'),
(13, 13, 27, 'abcdefghijk', '2025-12-19 15:11:22'),
(14, 5, 23, 'aaaaaaaaa', '2025-12-19 16:33:30'),
(15, 13, 27, '12312312312', '2025-12-19 19:28:10'),
(16, 13, 27, 'v', '2025-12-19 19:55:51'),
(17, 13, 27, 'sd', '2025-12-20 18:28:07'),
(18, 16, 27, '22', '2025-12-20 19:14:52'),
(19, 5, 23, 'abc', '2025-12-23 15:07:00'),
(20, 16, 27, 'hihihaha', '2025-12-23 15:56:37'),
(21, 18, 32, 'hnay có món mới nha quí vị', '2025-12-28 15:03:03'),
(22, 19, 33, 'Hôm nay nhà em thêm về các loại bánh tráng mới về các loại bánh tráng mới', '2025-12-28 15:04:46'),
(23, 21, 26, 'ăn thả ga đêm này nha', '2025-12-28 15:12:06');

-- --------------------------------------------------------

--
-- Table structure for table `bai_viet_da_luu`
--

DROP TABLE IF EXISTS `bai_viet_da_luu`;
CREATE TABLE IF NOT EXISTS `bai_viet_da_luu` (
  `ma_luu` int NOT NULL AUTO_INCREMENT,
  `ma_bai_viet` int DEFAULT NULL,
  `ma_nguoi_dung` int DEFAULT NULL,
  `thoi_gian_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_luu`),
  UNIQUE KEY `unique_user_bai_viet` (`ma_nguoi_dung`,`ma_bai_viet`),
  KEY `ma_bai_viet` (`ma_bai_viet`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bai_viet_da_luu`
--

INSERT INTO `bai_viet_da_luu` (`ma_luu`, `ma_bai_viet`, `ma_nguoi_dung`, `thoi_gian_tao`) VALUES
(4, 8, 22, '2025-12-15 09:23:42'),
(7, 7, 20, '2025-12-16 11:01:20'),
(8, 8, 20, '2025-12-16 11:01:36'),
(9, 6, 20, '2025-12-16 11:01:42'),
(10, 10, 23, '2025-12-17 23:44:44'),
(12, 10, 27, '2025-12-19 08:45:36'),
(13, 9, 27, '2025-12-19 08:48:22'),
(15, 15, 22, '2025-12-20 11:18:42'),
(16, 4, 21, '2025-12-21 00:49:29'),
(17, 18, 21, '2025-12-21 00:49:34');

-- --------------------------------------------------------

--
-- Table structure for table `danh_gia`
--

DROP TABLE IF EXISTS `danh_gia`;
CREATE TABLE IF NOT EXISTS `danh_gia` (
  `ma_danh_gia` int NOT NULL AUTO_INCREMENT,
  `ma_bai_viet` int DEFAULT NULL,
  `ma_nguoi_dung` int DEFAULT NULL,
  `ma_nha_hang` int DEFAULT NULL,
  `diem_danh_gia` int DEFAULT NULL,
  `binh_luan` text,
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_danh_gia`),
  KEY `idx_danh_gia_nha_hang` (`ma_nha_hang`),
  KEY `idx_danh_gia_thoi_gian` (`thoi_gian_tao`),
  KEY `idx_danh_gia_nguoi_dung` (`ma_nguoi_dung`),
  KEY `ma_bai_viet` (`ma_bai_viet`)
) ;

--
-- Dumping data for table `danh_gia`
--

INSERT INTO `danh_gia` (`ma_danh_gia`, `ma_bai_viet`, `ma_nguoi_dung`, `ma_nha_hang`, `diem_danh_gia`, `binh_luan`, `thoi_gian_tao`) VALUES
(1, NULL, 19, 1, 1, 'hihi', '2025-12-13 16:27:48'),
(2, NULL, 20, 3, 4, 'hihi', '2025-12-13 16:30:35'),
(3, NULL, 21, 4, 3, 'hahaa cà phêmà có ưu đãi nhậu', '2025-12-13 16:34:20'),
(4, NULL, 19, 1, 5, 'aaaaaaa', '2025-12-15 14:34:38'),
(5, NULL, 20, 1, 2, 'haha chưa đc', '2025-12-15 14:35:01'),
(6, NULL, 23, 1, 4, 'cmt thử', '2025-12-15 14:36:07'),
(7, NULL, 23, NULL, 4, 'oke sửa đc nha', '2025-12-15 14:42:10'),
(8, NULL, 24, 4, 1, 'nhậu ở cf đc hả', '2025-12-15 14:44:04'),
(9, NULL, 23, 6, 4, 'haha', '2025-12-15 15:38:08'),
(10, NULL, 20, 4, 1, 'hihihihih', '2025-12-15 16:53:54'),
(11, NULL, 20, 4, 2, 'a', '2025-12-15 16:57:26'),
(12, NULL, 20, 4, 2, 'a', '2025-12-15 16:59:03'),
(13, 4, 20, 4, 2, 'ads', '2025-12-15 17:03:06'),
(14, 4, 20, 4, 5, 'aaaaaaaaaa hahaa đc rồi', '2025-12-15 17:03:21'),
(15, 8, 20, 6, 2, 'cho 2 điểm', '2025-12-15 17:04:39'),
(16, 8, 20, 6, 5, 'oke rồi', '2025-12-15 17:05:27'),
(17, 9, 20, 4, 5, 'a', '2025-12-15 17:11:53'),
(18, 9, 24, 4, 1, '123', '2025-12-16 12:39:56'),
(19, 9, 19, 4, 3, 'aaaaaaaaaaaaa', '2025-12-16 14:03:02'),
(20, 7, 25, 7, 4, 'ádas', '2025-12-16 15:41:44'),
(21, 10, 23, NULL, 1, 'abce', '2025-12-18 05:44:38'),
(22, 10, 23, NULL, 1, 'a', '2025-12-18 15:26:36'),
(23, 10, 26, NULL, 4, 'a', '2025-12-18 15:57:44'),
(24, 10, 26, NULL, 4, 'a', '2025-12-18 16:10:07'),
(25, 9, 20, 4, 1, 'ád', '2025-12-18 16:31:54'),
(26, 9, 20, 4, 1, 'ád', '2025-12-18 16:33:53'),
(27, 9, 20, 4, 1, 'ád', '2025-12-18 16:34:25'),
(28, 9, 20, 4, 1, '132456', '2025-12-18 16:34:37'),
(29, 9, 20, 4, 1, '13456879', '2025-12-18 16:35:16'),
(30, 9, 20, 4, 2, '221asd', '2025-12-18 16:37:59'),
(31, 4, 20, 4, 5, 'avc', '2025-12-18 16:40:41'),
(32, 4, 20, 4, 2, 'azxc', '2025-12-18 16:46:37'),
(33, 4, 20, 4, 1, 'a', '2025-12-18 17:00:15'),
(34, 4, 20, 4, 5, 'mnbvc', '2025-12-18 17:03:32'),
(35, 4, 20, 4, 4, 'a', '2025-12-18 17:06:48'),
(36, 8, 20, 6, 4, 'ád', '2025-12-18 17:23:19'),
(37, 9, 20, 4, 5, '1234579', '2025-12-18 17:42:05'),
(38, 9, 20, 4, 3, 'a', '2025-12-18 17:47:46'),
(40, 13, 27, 13, 1, '1', '2025-12-19 15:49:53'),
(41, 14, 23, 5, 2, 'aaa', '2025-12-19 16:33:40'),
(42, 13, 23, 13, 5, 'aaaaaaaaa', '2025-12-19 16:35:32'),
(43, 13, 23, 13, 5, 'aaaaaaaaa', '2025-12-19 16:35:33'),
(44, 9, 27, 4, 2, 'aaa', '2025-12-19 16:40:48'),
(45, 14, 20, 5, 4, '123', '2025-12-19 16:42:37'),
(46, 7, 23, 7, 1, 'a', '2025-12-19 17:23:32'),
(47, 7, 23, 7, 1, 'ádas', '2025-12-19 17:23:43'),
(48, 7, 23, 7, 2, 'á2', '2025-12-19 17:26:57'),
(49, 7, 23, 7, 5, '2', '2025-12-19 17:28:41'),
(50, 14, 23, 5, 4, 'a', '2025-12-19 17:29:47'),
(51, 14, 23, 5, 3, 'ádasdsaass', '2025-12-19 17:32:41'),
(52, 14, 23, 5, 5, '5', '2025-12-19 17:32:52'),
(53, 14, 23, 5, 1, '5', '2025-12-19 17:35:36'),
(54, 14, 23, 5, 2, 'ádasdsadsa', '2025-12-19 17:37:36'),
(55, 16, 27, 13, 2, 'ádasdas', '2025-12-20 08:40:31'),
(56, 15, 27, 13, 2, 'ácas', '2025-12-20 08:42:41'),
(57, 15, 19, 13, 3, 'aascsaac', '2025-12-20 08:50:27'),
(58, 17, 27, 13, 3, 'ádas', '2025-12-20 18:31:41'),
(59, 18, 23, 16, 3, 'ádas', '2025-12-21 06:25:18'),
(60, 17, 23, 13, 1, '111', '2025-12-21 06:56:15'),
(61, 17, 23, NULL, 1, '111aaaa', '2025-12-21 07:00:57'),
(63, 18, 22, NULL, 4, 'aaaa', '2025-12-21 07:11:22'),
(64, 18, 19, NULL, 4, 'avbcde', '2025-12-21 13:55:05'),
(65, 18, 19, NULL, 2, 'ádas', '2025-12-21 13:58:11'),
(66, 18, 20, NULL, 3, 'ấdasd', '2025-12-21 14:02:14'),
(67, 17, 22, NULL, 1, '2', '2025-12-21 14:03:26'),
(68, 18, 26, NULL, 2, '123', '2025-12-21 14:06:20'),
(69, 14, 27, NULL, 4, 'qádasd', '2025-12-21 14:10:52'),
(70, 18, 22, NULL, 2, 'a', '2025-12-21 14:19:37'),
(71, 18, 23, NULL, 3, 'ádasd', '2025-12-21 14:25:30'),
(72, 8, 27, NULL, 1, 'aaaaaaaaao oke chưa', '2025-12-21 14:31:28'),
(73, 17, 22, NULL, 3, 'abc', '2025-12-21 14:34:34'),
(74, 17, 22, NULL, 4, 'abcd', '2025-12-21 14:36:21'),
(75, 18, 22, NULL, 3, 'ádasaaa', '2025-12-21 14:42:19'),
(76, 18, 25, NULL, 2, 'mnbb', '2025-12-21 14:45:49'),
(77, 18, 25, NULL, 2, 'mnbb', '2025-12-21 14:46:24'),
(78, 18, 25, NULL, 4, 'ádadsadsadsada', '2025-12-21 14:52:22'),
(79, 17, 25, NULL, 2, 'ádasdsa', '2025-12-21 14:58:05'),
(80, 17, 25, NULL, 5, 'ádasdsadasdsadsadasd', '2025-12-21 14:59:31'),
(81, 17, 25, NULL, 2, 'bbbbbbbbbbbbbbbbb', '2025-12-21 15:05:24'),
(82, 17, 25, NULL, 5, 'ccccccc', '2025-12-21 22:08:30'),
(83, 17, 25, NULL, 5, 'ccccccc', '2025-12-21 22:13:05'),
(84, 17, 25, NULL, 5, 'ccccccc', '2025-12-21 22:13:09'),
(85, 17, 25, NULL, 5, 'ccccccc', '2025-12-21 22:24:39'),
(86, 16, 25, NULL, 2, 'ádasdasdas', '2025-12-21 22:25:00'),
(87, 16, 25, NULL, 2, 'aa', '2025-12-21 22:30:39'),
(88, 15, 25, NULL, 3, '1112122', '2025-12-21 22:32:46'),
(89, 15, 25, 13, 2, 'ádsadassadas', '2025-12-21 15:39:37'),
(90, 15, 25, 13, 2, 'ádsadassadas', '2025-12-21 15:40:43'),
(91, 18, 23, 16, 3, 'ádaaaaa', '2025-12-23 15:25:13'),
(92, 20, 21, 16, 2, 'ádasda', '2025-12-26 15:34:39'),
(93, 22, 34, 19, 4, 'bánh tráng ngon đã mua mười bịch sẽ mua lần tiếp theoo', '2025-12-28 15:06:47'),
(94, 21, 34, 18, 4, 'món ăn lạ miệng nhưng ngon', '2025-12-28 15:07:19'),
(95, 22, 21, 19, 4, 'bánh ngon nhưng để nắng hơi cứngg', '2025-12-28 15:07:44'),
(96, 21, 22, 18, 3, 'nhân viên phục vụ tệ', '2025-12-28 15:08:11'),
(97, 23, 34, 21, 4, 'Giá hơi cao so với mặt bằng chung nhưng chất lượng ổn.', '2025-12-28 15:12:25');

-- --------------------------------------------------------

--
-- Table structure for table `khu_vuc`
--

DROP TABLE IF EXISTS `khu_vuc`;
CREATE TABLE IF NOT EXISTS `khu_vuc` (
  `ma_khu_vuc` int NOT NULL AUTO_INCREMENT,
  `ten_khu_vuc` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ma_khu_vuc`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `khu_vuc`
--

INSERT INTO `khu_vuc` (`ma_khu_vuc`, `ten_khu_vuc`) VALUES
(1, 'Quận 1'),
(2, 'Quận 3'),
(3, 'Quận 4'),
(4, 'Quận 5'),
(5, 'Quận 6'),
(6, 'Quận 7'),
(7, 'Quận 8'),
(8, 'Quận 10'),
(9, 'Quận 11'),
(10, 'Quận 12'),
(11, 'Quận Bình Thạnh'),
(12, 'Quận Tân Bình'),
(13, 'Quận Tân Phú'),
(14, 'Quận Phú Nhuận'),
(15, 'Quận Gò Vấp'),
(16, 'Quận Bình Tân');

-- --------------------------------------------------------

--
-- Table structure for table `luot_thich`
--

DROP TABLE IF EXISTS `luot_thich`;
CREATE TABLE IF NOT EXISTS `luot_thich` (
  `luot_thich_id` int NOT NULL AUTO_INCREMENT,
  `bai_viet_id` int NOT NULL,
  `nguoi_dung_id` int NOT NULL,
  `ngay_thich` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`luot_thich_id`),
  UNIQUE KEY `unique_like` (`bai_viet_id`,`nguoi_dung_id`),
  KEY `nguoi_dung_id` (`nguoi_dung_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `luot_thich`
--

INSERT INTO `luot_thich` (`luot_thich_id`, `bai_viet_id`, `nguoi_dung_id`, `ngay_thich`) VALUES
(1, 3, 19, '2025-12-13 16:28:11'),
(2, 2, 20, '2025-12-13 16:30:16'),
(3, 3, 20, '2025-12-13 16:30:26'),
(5, 4, 21, '2025-12-13 16:33:59'),
(6, 1, 19, '2025-12-15 14:34:31'),
(7, 1, 20, '2025-12-15 14:34:52'),
(8, 1, 23, '2025-12-15 14:35:56'),
(9, 6, 23, '2025-12-15 14:41:57'),
(10, 8, 22, '2025-12-15 15:51:31'),
(13, 8, 20, '2025-12-15 17:10:40'),
(14, 9, 20, '2025-12-15 17:10:48'),
(17, 4, 20, '2025-12-16 12:36:47'),
(18, 9, 24, '2025-12-16 12:39:38'),
(21, 14, 20, '2025-12-19 16:42:30'),
(22, 13, 23, '2025-12-19 17:06:11'),
(23, 14, 27, '2025-12-19 17:08:50'),
(24, 16, 27, '2025-12-20 08:40:24'),
(25, 17, 27, '2025-12-20 18:31:34'),
(26, 15, 19, '2025-12-21 07:49:56'),
(27, 18, 27, '2025-12-21 13:55:55'),
(28, 18, 19, '2025-12-21 13:56:05'),
(29, 8, 27, '2025-12-21 14:42:59'),
(30, 19, 23, '2025-12-23 15:20:01'),
(31, 18, 23, '2025-12-23 15:21:31'),
(32, 20, 21, '2025-12-26 15:34:35'),
(33, 22, 34, '2025-12-28 15:05:08'),
(34, 21, 34, '2025-12-28 15:07:04'),
(35, 22, 21, '2025-12-28 15:07:30'),
(36, 21, 22, '2025-12-28 15:07:59'),
(37, 23, 34, '2025-12-28 15:12:18');

-- --------------------------------------------------------

--
-- Table structure for table `nguoi_dung`
--

DROP TABLE IF EXISTS `nguoi_dung`;
CREATE TABLE IF NOT EXISTS `nguoi_dung` (
  `ma_nguoi_dung` int NOT NULL AUTO_INCREMENT,
  `ho_ten` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `mat_khau` varchar(255) DEFAULT NULL,
  `vai_tro` enum('nguoi_dung','chu_quan','quan_tri_vien') DEFAULT 'nguoi_dung',
  `anh_dai_dien` text,
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  `ngay_sinh` datetime DEFAULT CURRENT_TIMESTAMP,
  `mo_ta` text,
  `gioi_thieu` text,
  PRIMARY KEY (`ma_nguoi_dung`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_nguoi_dung_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nguoi_dung`
--

INSERT INTO `nguoi_dung` (`ma_nguoi_dung`, `ho_ten`, `email`, `mat_khau`, `vai_tro`, `anh_dai_dien`, `thoi_gian_tao`, `ngay_sinh`, `mo_ta`, `gioi_thieu`) VALUES
(1, 'Nguyễn Văn A', 'a@gmail.com', '$2y$10$Kk4tPzQWyd5A7IVvwxmD/uXkZcXgXwPZ4D8D0Q3vGhzYvQ8Xjp8y6', 'chu_quan', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(2, 'Trần Văn B', 'b@gmail.com', '$2y$10$kU6iZy6fjh4K4uYhZPJlE.1A6OajH5sGbdv9C6kv0K8lGd2dO.RCu', 'chu_quan', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(3, 'Trần Minh C', 'c@gmail.com', '$2y$10$9aXKHr2v3j3t6P5q6cJ6wO3P1bY3jL2uM5t9eD6p8vR2LzFjQxVQ6', 'nguoi_dung', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(4, 'Lê Thị D', 'd@gmail.com', '$2y$10$uV7hF3lXy5K6hJ4tP8sL0eO3bX7kF2mQ1nR9jC5wZ8pT0vB3yYxG', 'nguoi_dung', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(5, 'Lư Chí Thanh', 'thanh@gmail.com', '$2y$10$B9vJr3LxK2pF8mZ5dQ4sE3tH9oV1wC6uX0lN5yM2zP3qT7aW1rQO', 'chu_quan', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(6, 'Trần Thị Nguyễn F', 'f@gmail.com', '$2y$10$D7pR6sLxK5nQ1vM8tW3uH2yP0aJ6fB9xC2eZ1qV7kN5lM3dF8oT6y', 'nguoi_dung', NULL, '2025-12-13 23:16:20', '2025-12-13 23:16:20', NULL, NULL),
(19, 'lanh chí thư', '1@gmail.com', '$2y$12$p32gnKpfy2sqnA6RMUY/k.faBi7pTATtZ3985kFFsnYQnUvt4s892', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766220590_6946632e81b31.jpg', '2025-12-13 23:27:26', '2004-08-27 00:00:00', 'hihihaha', NULL),
(20, 'lí minh nhí', '2@gmail.com', '$2y$12$MP2mqbcbE7JvGr.kXkieu.DosQ5GUcrvI.m/RAwv4khXHUkHswgPu', 'chu_quan', 'uploads/anh_nguoi_dung/1765643538_693d9512afb61.png', '2025-12-13 23:29:37', '2004-08-27 00:00:00', NULL, 'chủ nhà hàng quán cà phê bà 5'),
(21, 'test1', 'test1@gmail.com', '$2y$12$qMsTv9Xx.Y4AZeb1NFGZ.OnCFQcZvrx19sU5dk6NYNrpYe8G..8sW', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766155478_694564d63c00b.jpg', '2025-12-13 23:33:43', '2004-02-07 00:00:00', 'ấdfghjkl', NULL),
(22, 'test2', 'test2@gmail.com', '$2y$12$KpsgVSIBC2T3xK0z5pN3ge5udOP2XmH/8SiC2FFbvtDQNk6aWEAmC', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766301067_69479d8b1ddb3.png', '2025-12-15 20:47:53', '2005-05-28 00:00:00', 'áddfgghhjll', NULL),
(23, 'testC', 'testC@gmail.com', '$2y$12$DoWfTI9Cf4uKMmpJsxyX4uPJ0xs5Bf2mOsMOVB0AD2.pDv7BGe6U2', 'chu_quan', 'uploads/anh_nguoi_dung/1766334932_694821d412b21.jpg', '2025-12-15 21:35:33', '2004-08-27 00:00:00', 'aaaaaaaaaaa', 'html'),
(24, 'testD', 'testD@gmail.com', '$2y$12$NuBnVayPei3gTNEAWWWhjeAkqK8cGc0FPZ3IkrzDUAPFmLLwxo6lK', 'chu_quan', NULL, '2025-12-15 21:43:00', '2004-06-15 00:00:00', NULL, NULL),
(25, 'pha', 'pha@gmail.com', '$2y$12$/iPQvW5Vt6a0hbm7KF.sx.1z4toILBdzbXeIQTlsGpzng2PdWakai', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766041740_6943a88c8ad62.jpg', '2025-12-16 22:34:33', '2003-12-02 00:00:00', NULL, NULL),
(26, 'Lư Chí Thanh', 'testF@gmail.com', '$2y$12$9DHVTvApDh1rwYdaKcD0wudqKxeXZhUKg2pzWcFqwntTP9gzFrsvK', 'chu_quan', 'uploads/anh_nguoi_dung/1766071708_69441d9cde383.jpg', '2025-12-18 22:27:47', '2000-07-18 00:00:00', 'aaaacabc', NULL),
(27, 'testFG', 'testfg@gmail.com', '$2y$12$TWYrHk.CDaYYkaGcSEpAKOWSr8Ez5mPOha3viT4iu0v7H.YTR7Xem', 'chu_quan', 'uploads/anh_nguoi_dung/1766155607_694565577f55d.jpg', '2025-12-19 21:34:02', '2002-03-12 00:00:00', 'ádgfhm', NULL),
(28, 'trần văn a', 'trana@gmail.com', '$2y$12$MWR0t05Avj9mVTbGtSASR.zL9zY7/ZH/YDn3FqoPv.RGVG/Fc6V6a', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766259801_6946fc59f2f4d.jpg', '2025-12-21 02:42:18', '2002-09-27 00:00:00', 'abcdefggh', NULL),
(31, 'Admin', 'admin@foodsocial.vn', '$2y$10$e0MYzXyjpJS7Pd0RVvHwHeFQdFJxC3qzKx4J0C8K4Y5E9OZ1QG8yC', 'quan_tri_vien', NULL, '2025-12-24 10:39:52', '2025-12-24 10:39:52', NULL, NULL),
(32, 'Nguyễn Văn A', 'testA@gmail.com', '$2y$12$UE.LxcqamURw0rqtTo4EXu26Tb/yhztP52cShm3SyLA3GI8fPtLqi', 'chu_quan', 'uploads/anh_nguoi_dung/1766933857_69514561b72f6.png', '2025-12-28 21:57:03', '2003-08-27 00:00:00', 'abcde', NULL),
(33, 'Trần Văn B', 'testB@gmail.com', '$2y$12$EremZW0iTA14aNTATRCp4.NFk70MXVIFqlt/EhorAqmMO//BYpS9K', 'chu_quan', 'uploads/anh_nguoi_dung/1766933975_695145d76a6e1.jpg', '2025-12-28 21:59:17', '2005-08-27 00:00:00', NULL, NULL),
(34, 'Lê Thị E', 'testE@gmail.com', '$2y$12$VEiL/P1LbI8xkH9ZgMOU7uIEcBGX9xpURqCLhd.zY49GgGS/SzRVC', 'nguoi_dung', 'uploads/anh_nguoi_dung/1766934104_6951465893532.jpg', '2025-12-28 22:01:13', '2000-09-27 00:00:00', 'đánh giá các món ăn sơ theo sở thích', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `nha_hang`
--

DROP TABLE IF EXISTS `nha_hang`;
CREATE TABLE IF NOT EXISTS `nha_hang` (
  `ma_nha_hang` int NOT NULL AUTO_INCREMENT,
  `ma_chu_so_huu` int DEFAULT NULL,
  `ten_nha_hang` varchar(150) DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  `ma_khu_vuc` int DEFAULT NULL,
  `so_dien_thoai` varchar(20) DEFAULT NULL,
  `anh_dai_dien` text,
  `gio_mo_cua` text,
  `ma_phan_loai` int DEFAULT NULL,
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  `mo_ta` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`ma_nha_hang`),
  KEY `idx_nha_hang_ten` (`ten_nha_hang`),
  KEY `idx_nha_hang_khu_vuc` (`ma_khu_vuc`),
  KEY `idx_nha_hang_chu_so_huu` (`ma_chu_so_huu`),
  KEY `fk_nhahang_phanloai` (`ma_phan_loai`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nha_hang`
--

INSERT INTO `nha_hang` (`ma_nha_hang`, `ma_chu_so_huu`, `ten_nha_hang`, `dia_chi`, `ma_khu_vuc`, `so_dien_thoai`, `anh_dai_dien`, `gio_mo_cua`, `ma_phan_loai`, `thoi_gian_tao`, `mo_ta`) VALUES
(1, 1, 'Nhà Hàng A', '123 Đường A, Quận 1', 1, '0123456789', 'uploads/nha_hang/a.jpg', '08:00 - 22:00', 1, '2025-12-13 23:16:28', 'Nhà hàng chuyên các món ăn nhanh'),
(2, 2, 'Nhà Hàng B', '456 Đường B, Quận 3', 2, '0987654321', 'uploads/nha_hang/b.jpg', '09:00 - 23:00', 2, '2025-12-13 23:16:28', 'Nhà hàng gia đình ấm cúng'),
(3, 5, 'Nhà Hàng Thanh', '789 Đường C, Quận 7', 6, '0912345678', 'uploads/nha_hang/thanh.jpg', '10:00 - 22:00', 3, '2025-12-13 23:16:28', 'Nhà hàng sang trọng, phục vụ chuyên nghiệp'),
(4, 20, 'cà phê bà năm', '278 tạ quang bửu', NULL, NULL, 'uploads/anh_nha_hang/1765906119_694196c793487.jpg', NULL, 4, '2025-12-13 23:31:43', NULL),
(5, 23, 'Cơm tấm ngô quyền', '55 cao lỗ', 11, '0357410746', 'uploads/anh_nha_hang/1766035865_6943919994f4a.jpg', '24h', 2, '2025-12-15 21:37:31', 'ádsadasas'),
(6, 23, 'Quán nhậu Chợ mới', '123 sân bay', 13, '0357410746', 'uploads/anh_nha_hang/1766035427_69438fe3c5ab3.jpg', '24h', 6, '2025-12-15 21:38:53', 'quán nhậu vừa mỏ aaaaaaaaaaaaaaaaaaaaaabbbbbbb ádasdkh t cm tb áccccccccccccc ádddddddddddddda aaaaaaaaa'),
(7, 24, 'Cà phê chill', '275 tạ quang bửu', NULL, '0357410746', 'uploads/anh_nha_hang/1766554039_694b79b7527e5.jpg', '10-22h', 4, '2025-12-15 21:55:35', NULL),
(13, 27, 'nhà hàng testter', '27 cách mạng tháng8', 9, '909312312213', 'uploads/anh_nha_hang/1766157056_69456b0038190.jpg', '244h', 2, '2025-12-19 22:10:56', NULL),
(16, 27, 'Cơm tấm ngô quyền23', 'Phường Sơn Qui, Tỉnh Đồng Tháp, Việt Nam', 2, '09876543221', 'uploads/anh_nha_hang/1766257295_6946f28f9ae1f.jpg', '244h', 2, '2025-12-21 02:01:35', NULL),
(18, 32, 'Quán ăn A', '45 Cách mạng tháng 8', 2, '0357410846', 'uploads/anh_nha_hang/1766933919_6951459fa17eb.png', '8h-22h8', 1, '2025-12-28 21:58:39', NULL),
(19, 33, 'Ăn vặt bò béo', '256 tạ quang bửu', 7, '0987654321', 'uploads/anh_nha_hang/1766934037_69514615864ed.jpg', '8', 1, '2025-12-28 22:00:37', NULL),
(20, 32, 'Phở Gia Truyền', '123 Nguyễn Huệ, Quận 1', 1, '0123456779', 'uploads/anh_nha_hang/1766934555_6951481b18415.jpg', '06:00 - 22:00', 2, '2025-12-28 22:09:15', NULL),
(21, 26, 'Quán Nhậu Bình Dân', '202 Cao Lỗ, Quận 8', 7, 'Quán nhậu / Vỉa hè', 'uploads/anh_nha_hang/1766934686_6951489e81a09.jpg', '16:00 - 23:30', 6, '2025-12-28 22:11:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `phan_loai_nha_hang`
--

DROP TABLE IF EXISTS `phan_loai_nha_hang`;
CREATE TABLE IF NOT EXISTS `phan_loai_nha_hang` (
  `ma_phan_loai` int NOT NULL AUTO_INCREMENT,
  `ten_phan_loai` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `mo_ta` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `thoi_gian_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_phan_loai`),
  UNIQUE KEY `uq_ten_phan_loai` (`ten_phan_loai`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `phan_loai_nha_hang`
--

INSERT INTO `phan_loai_nha_hang` (`ma_phan_loai`, `ten_phan_loai`, `mo_ta`, `thoi_gian_tao`) VALUES
(1, 'Ăn nhanh', 'Nhà hàng đồ ăn nhanh', '2025-12-13 16:16:14'),
(2, 'Gia đình', 'Nhà hàng cho gia đình', '2025-12-13 16:16:14'),
(3, 'Sang trọng', 'Nhà hàng cao cấp, sang trọng', '2025-12-13 16:16:14'),
(4, 'Quán cà phê', 'Quán cà phê, trà sữa', '2025-12-13 16:16:14'),
(6, 'Quán nhậu', NULL, '2025-12-15 15:08:16');

-- --------------------------------------------------------

--
-- Table structure for table `phong_chat`
--

DROP TABLE IF EXISTS `phong_chat`;
CREATE TABLE IF NOT EXISTS `phong_chat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `loai_phong` enum('user_user','user_nhahang','nhahang_nhahang') NOT NULL,
  `ma_nguoi_dung_1` int NOT NULL,
  `ma_nguoi_dung_2` int NOT NULL,
  `ma_nha_hang` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_phongchat_nhahang` (`ma_nha_hang`),
  KEY `fk_pc_user1_unique` (`ma_nguoi_dung_1`),
  KEY `fk_pc_user2_unique` (`ma_nguoi_dung_2`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `phong_chat`
--

INSERT INTO `phong_chat` (`id`, `loai_phong`, `ma_nguoi_dung_1`, `ma_nguoi_dung_2`, `ma_nha_hang`, `created_at`, `updated_at`) VALUES
(1, 'user_nhahang', 19, 20, 4, '2025-12-16 07:43:57', '2025-12-16 07:43:57'),
(2, 'user_nhahang', 23, 20, 4, '2025-12-16 07:45:52', '2025-12-16 07:45:52'),
(3, 'user_nhahang', 22, 20, 4, '2025-12-16 07:50:59', '2025-12-16 07:50:59'),
(4, 'user_nhahang', 27, 27, NULL, '2025-12-19 07:47:39', '2025-12-26 15:10:18'),
(5, 'user_nhahang', 27, 23, 5, '2025-12-19 10:03:18', '2025-12-19 10:03:18'),
(6, 'user_nhahang', 23, 27, 13, '2025-12-20 01:34:19', '2025-12-20 01:34:19'),
(7, 'user_nhahang', 22, 23, 6, '2025-12-21 00:38:48', '2025-12-21 00:38:48'),
(8, 'user_nhahang', 19, 27, 16, '2025-12-21 00:50:04', '2025-12-21 00:50:04'),
(9, 'user_nhahang', 27, 23, 6, '2025-12-21 00:52:41', '2025-12-21 00:52:41'),
(10, 'user_nhahang', 27, 20, 4, '2025-12-21 06:46:13', '2025-12-21 06:46:13'),
(11, 'user_nhahang', 22, 23, 5, '2025-12-23 08:43:34', '2025-12-23 08:43:34'),
(12, 'user_nhahang', 22, 27, 16, '2025-12-23 09:13:17', '2025-12-23 09:13:17'),
(13, 'user_nhahang', 21, 27, 16, '2025-12-26 08:12:03', '2025-12-26 08:12:03');

-- --------------------------------------------------------

--
-- Table structure for table `theo_doi`
--

DROP TABLE IF EXISTS `theo_doi`;
CREATE TABLE IF NOT EXISTS `theo_doi` (
  `ma_theo_doi` int NOT NULL AUTO_INCREMENT,
  `ma_nguoi_dung` int DEFAULT NULL,
  `ma_nguoi_duoc_theo_doi` int DEFAULT NULL,
  `ma_nha_hang` int DEFAULT NULL,
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_theo_doi`),
  UNIQUE KEY `unique_follow` (`ma_nguoi_dung`,`ma_nguoi_duoc_theo_doi`),
  KEY `idx_theo_doi_nguoi_dung` (`ma_nguoi_dung`),
  KEY `idx_theo_doi_nguoi_duoc_theo_doi` (`ma_nguoi_duoc_theo_doi`),
  KEY `fk_theodoi_nhahang_final` (`ma_nha_hang`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `theo_doi`
--

INSERT INTO `theo_doi` (`ma_theo_doi`, `ma_nguoi_dung`, `ma_nguoi_duoc_theo_doi`, `ma_nha_hang`, `thoi_gian_tao`) VALUES
(1, 19, NULL, 3, '2025-12-13 16:27:59'),
(2, 20, NULL, 4, '2025-12-13 16:32:34'),
(3, 21, NULL, 3, '2025-12-13 16:54:42'),
(5, 21, NULL, 2, '2025-12-13 16:54:58'),
(8, 24, NULL, 7, '2025-12-16 12:48:43'),
(9, 23, NULL, 6, '2025-12-18 06:47:01'),
(10, 22, NULL, 16, '2025-12-21 07:23:10'),
(11, 21, NULL, 16, '2025-12-21 07:46:12'),
(12, 21, NULL, 4, '2025-12-21 07:47:44'),
(16, 27, NULL, 6, '2025-12-21 08:03:59'),
(17, 27, NULL, 5, '2025-12-21 08:20:27'),
(19, 19, NULL, 16, '2025-12-21 08:57:43'),
(20, 27, NULL, 4, '2025-12-21 09:27:37'),
(21, 19, 25, NULL, '2025-12-21 09:38:27'),
(22, 25, NULL, 16, '2025-12-21 09:38:51'),
(24, 19, NULL, 4, '2025-12-21 13:38:25'),
(25, 27, 19, NULL, '2025-12-21 13:42:24'),
(26, 20, 19, NULL, '2025-12-21 13:52:19'),
(27, 23, 19, NULL, '2025-12-21 15:55:55'),
(30, 22, NULL, 5, '2025-12-23 15:43:32'),
(31, 23, NULL, 16, '2025-12-24 05:20:55'),
(32, 23, NULL, 4, '2025-12-24 05:31:32');

-- --------------------------------------------------------

--
-- Table structure for table `thong_bao`
--

DROP TABLE IF EXISTS `thong_bao`;
CREATE TABLE IF NOT EXISTS `thong_bao` (
  `ma_thong_bao` int NOT NULL AUTO_INCREMENT,
  `ma_nguoi_nhan` int DEFAULT NULL,
  `ma_nguoi_gui` int DEFAULT NULL,
  `loai_thong_bao` enum('thich','tin_nhan','danh_gia','theo_doi') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ma_doi_tuong` int DEFAULT NULL,
  `noi_dung` text,
  `da_doc` tinyint DEFAULT '0',
  `thoi_gian_tao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_thong_bao`),
  KEY `ma_nguoi_gui` (`ma_nguoi_gui`),
  KEY `idx_thong_bao_nguoi_nhan` (`ma_nguoi_nhan`),
  KEY `idx_thong_bao_da_doc` (`da_doc`)
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `thong_bao`
--

INSERT INTO `thong_bao` (`ma_thong_bao`, `ma_nguoi_nhan`, `ma_nguoi_gui`, `loai_thong_bao`, `ma_doi_tuong`, `noi_dung`, `da_doc`, `thoi_gian_tao`) VALUES
(1, 20, 24, 'thich', 9, 'đã thích bài viết của bạn', 1, '2025-12-16 12:35:07'),
(2, 20, 24, 'thich', 9, 'đã thích bài viết của bạn', 1, '2025-12-16 12:35:11'),
(3, 20, 20, 'thich', 4, 'lí minh nhí đã thích bài viết của bạn', 1, '2025-12-16 12:36:40'),
(4, 20, 20, 'thich', 4, 'lí minh nhí đã thích bài viết của bạn', 1, '2025-12-16 12:36:47'),
(5, 20, 24, 'thich', 9, 'testD đã thích bài viết của bạn', 1, '2025-12-16 12:39:38'),
(6, 20, 24, 'danh_gia', 9, 'đã đánh giá bài viết của bạn', 1, '2025-12-16 12:39:56'),
(7, 24, 24, 'theo_doi', 7, 'testD đã theo dõi nhà hàng của bạn', 1, '2025-12-16 12:48:43'),
(8, 20, 20, 'tin_nhan', 4, 'đã gửi tin nhắn cho nhà hàng của bạn', 1, '2025-12-16 12:53:18'),
(9, 20, 20, 'tin_nhan', 4, 'đã gửi tin nhắn cho nhà hàng của bạn', 1, '2025-12-16 12:54:07'),
(10, 24, 20, 'tin_nhan', 7, 'lí minh nhí đã gửi tin nhắn cho nhà hàng của bạn', 1, '2025-12-16 13:13:01'),
(11, 24, 20, 'tin_nhan', 7, 'lí minh nhí đã gửi tin nhắn cho nhà hàng của bạn', 0, '2025-12-16 13:16:13'),
(12, 20, 19, 'danh_gia', 9, 'lanh chí thưđã đánh giá bài viết của bạn', 1, '2025-12-16 14:03:02'),
(13, 24, 25, 'danh_gia', 7, 'phađã đánh giá bài viết của bạn', 0, '2025-12-16 15:41:44'),
(14, 20, 23, 'danh_gia', 10, 'testCđã đánh giá bài viết của bạn', 1, '2025-12-18 05:44:38'),
(15, 23, 23, 'theo_doi', 6, 'testC đã theo dõi nhà hàng của bạn', 1, '2025-12-18 06:47:01'),
(16, 20, 23, 'danh_gia', 10, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-18 15:26:36'),
(17, 20, 26, 'danh_gia', 10, 'Lư Chí Thanh đã đánh giá bài viết của bạn', 1, '2025-12-18 15:57:44'),
(18, 20, 26, 'danh_gia', 10, 'Lư Chí Thanh đã đánh giá bài viết của bạn', 1, '2025-12-18 16:10:07'),
(19, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:34:25'),
(20, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:34:37'),
(21, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:35:16'),
(22, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:37:59'),
(23, 20, 20, 'danh_gia', 4, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:40:41'),
(24, 20, 20, 'danh_gia', 4, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 16:46:37'),
(25, 20, 20, 'danh_gia', 4, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:00:15'),
(26, 20, 20, 'danh_gia', 4, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:03:32'),
(27, 20, 20, 'danh_gia', 4, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:06:48'),
(28, 23, 20, 'danh_gia', 8, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:23:19'),
(29, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:42:06'),
(30, 20, 20, 'danh_gia', 9, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-18 17:47:46'),
(31, 27, 21, 'danh_gia', 11, 'test1 đã đánh giá bài viết của bạn', 1, '2025-12-19 14:44:22'),
(32, 27, 21, 'thich', 11, 'test1 đã thích bài viết của bạn', 1, '2025-12-19 14:45:02'),
(33, 27, 27, 'danh_gia', 13, 'testFG đã đánh giá bài viết của bạn', 1, '2025-12-19 15:49:53'),
(34, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 16:33:40'),
(35, 27, 23, 'thich', 13, 'testC đã thích bài viết của bạn', 1, '2025-12-19 16:35:20'),
(36, 27, 23, 'danh_gia', 13, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 16:35:32'),
(37, 27, 23, 'danh_gia', 13, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 16:35:33'),
(38, 20, 27, 'danh_gia', 9, 'testFG đã đánh giá bài viết của bạn', 1, '2025-12-19 16:40:48'),
(39, 23, 20, 'thich', 14, 'lí minh nhí đã thích bài viết của bạn', 1, '2025-12-19 16:42:30'),
(40, 23, 20, 'danh_gia', 14, 'lí minh nhí đã đánh giá bài viết của bạn', 1, '2025-12-19 16:42:37'),
(41, 27, 23, 'thich', 13, 'testC đã thích bài viết của bạn', 1, '2025-12-19 17:06:11'),
(42, 23, 27, 'thich', 14, 'testFG đã thích bài viết của bạn', 1, '2025-12-19 17:08:50'),
(43, 24, 23, 'danh_gia', 7, 'testC đã đánh giá bài viết của bạn', 0, '2025-12-19 17:23:32'),
(44, 24, 23, 'danh_gia', 7, 'testC đã đánh giá bài viết của bạn', 0, '2025-12-19 17:23:43'),
(45, 24, 23, 'danh_gia', 7, 'testC đã đánh giá bài viết của bạn', 0, '2025-12-19 17:26:57'),
(46, 24, 23, 'danh_gia', 7, 'testC đã đánh giá bài viết của bạn', 0, '2025-12-19 17:28:41'),
(47, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 17:29:47'),
(48, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 17:32:41'),
(49, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 17:32:52'),
(50, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 17:35:36'),
(51, 23, 23, 'danh_gia', 14, 'testC đã đánh giá bài viết của bạn', 1, '2025-12-19 17:37:36'),
(52, 27, 27, 'danh_gia', 16, 'testFG đã đánh giá bài viết của bạn', 1, '2025-12-20 08:40:31'),
(53, 27, 27, 'danh_gia', 15, 'testFG đã đánh giá bài viết của bạn', 1, '2025-12-20 08:42:41'),
(54, 27, 19, 'danh_gia', 15, 'lanh chí thư đã đánh giá bài viết của bạn', 1, '2025-12-20 08:50:27'),
(55, 27, 27, 'danh_gia', 17, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-20 18:31:41'),
(56, 27, 23, 'danh_gia', 18, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-21 06:25:18'),
(57, 27, 23, 'danh_gia', 17, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-21 06:56:15'),
(58, 27, 22, 'theo_doi', 16, 'test2 đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:23:10'),
(59, 27, 21, 'theo_doi', 16, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:46:12'),
(60, 20, 21, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:47:44'),
(61, 27, 19, 'thich', 15, 'lanh chí thư đã thích bài viết của bạn', 1, '2025-12-21 07:49:56'),
(62, 20, 27, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:50:58'),
(63, 20, 27, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:52:09'),
(64, 23, 27, 'theo_doi', 6, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 07:52:39'),
(65, 23, 27, 'theo_doi', 6, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 08:03:59'),
(66, 23, 27, 'theo_doi', 5, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 08:20:27'),
(67, 27, 23, 'theo_doi', 16, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 08:23:40'),
(68, 27, 19, 'theo_doi', 16, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 08:57:43'),
(69, 20, 27, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 09:27:37'),
(70, 25, 19, 'theo_doi', 19, ' đã theo dõi bạn', 1, '2025-12-21 09:38:27'),
(71, 27, 25, 'theo_doi', 16, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 09:38:51'),
(72, 20, 19, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 13:38:06'),
(73, 20, 19, 'theo_doi', 4, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-21 13:38:25'),
(74, 19, 27, 'theo_doi', 27, ' đã theo dõi bạn', 1, '2025-12-21 13:42:24'),
(75, 19, 20, 'theo_doi', 20, 'lí minh nhí đã theo dõi bạn', 1, '2025-12-21 13:52:19'),
(76, 27, 19, 'thich', 18, 'lanh chí thư đã thích bài viết của bạn', 1, '2025-12-21 13:56:05'),
(77, NULL, 19, 'danh_gia', 18, 'lanh chí thư đã đánh giá bài viết của bạn', 0, '2025-12-21 13:58:11'),
(78, NULL, 20, 'danh_gia', 18, 'lí minh nhí đã đánh giá bài viết của bạn', 0, '2025-12-21 14:02:14'),
(79, NULL, 22, 'danh_gia', 17, 'test2 đã đánh giá bài viết của bạn', 0, '2025-12-21 14:03:26'),
(80, NULL, 26, 'danh_gia', 18, 'Lư Chí Thanh đã đánh giá bài viết của bạn', 0, '2025-12-21 14:06:20'),
(81, NULL, 27, 'danh_gia', 14, 'testFG đã đánh giá bài viết của bạn', 0, '2025-12-21 14:10:52'),
(82, NULL, 22, 'danh_gia', 18, 'test2 đã đánh giá bài viết của bạn', 0, '2025-12-21 14:19:37'),
(83, NULL, 23, 'danh_gia', 18, 'testC đã đánh giá bài viết của bạn', 0, '2025-12-21 14:25:30'),
(84, NULL, 27, 'danh_gia', 8, 'testFG đã đánh giá bài viết của bạn', 0, '2025-12-21 14:31:28'),
(85, NULL, 22, 'danh_gia', 17, 'test2 đã đánh giá bài viết của bạn', 0, '2025-12-21 14:34:34'),
(86, NULL, 22, 'danh_gia', 17, 'test2 đã đánh giá bài viết của bạn', 0, '2025-12-21 14:36:21'),
(87, NULL, 22, 'danh_gia', 75, 'test2 đã đánh giá bài viết của bạn', 0, '2025-12-21 14:42:19'),
(88, 23, 27, 'thich', 8, 'testFG đã thích bài viết của bạn', 1, '2025-12-21 14:42:59'),
(89, NULL, 25, 'danh_gia', 18, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 14:46:24'),
(90, NULL, 25, 'danh_gia', 18, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 14:52:22'),
(91, NULL, 25, 'danh_gia', 17, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 14:58:05'),
(92, NULL, 25, 'danh_gia', 17, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 14:59:31'),
(93, NULL, 25, 'danh_gia', 17, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 15:05:24'),
(94, NULL, 25, 'danh_gia', 17, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 15:24:39'),
(95, NULL, 25, 'danh_gia', 16, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 15:25:00'),
(96, NULL, 25, 'danh_gia', 16, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 15:30:39'),
(97, NULL, 25, 'danh_gia', 15, 'pha đã đánh giá bài viết của bạn', 0, '2025-12-21 15:32:46'),
(98, 27, 25, 'danh_gia', 15, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-21 15:40:43'),
(99, 19, 23, 'theo_doi', 23, 'testC đã theo dõi bạn', 0, '2025-12-21 15:55:55'),
(100, 27, 23, 'thich', 18, 'testC đã thích bài viết của bạn', 1, '2025-12-23 15:21:31'),
(101, 27, 23, 'danh_gia', 18, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-23 15:25:13'),
(102, 23, 22, 'theo_doi', 5, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-23 15:38:22'),
(103, 22, 23, 'theo_doi', 23, 'testC đã theo dõi bạn', 1, '2025-12-23 15:40:02'),
(104, 23, 22, 'theo_doi', 5, ' đã theo dõi nhà hàng của bạn', 1, '2025-12-23 15:43:32'),
(105, 27, 23, 'theo_doi', 16, 'testC đã theo dõi nhà hàng của bạn', 1, '2025-12-24 05:20:55'),
(106, 20, 23, 'theo_doi', 4, 'testC đã theo dõi nhà hàng của bạn', 0, '2025-12-24 05:31:32'),
(107, 27, 21, 'thich', 20, 'test1 đã thích bài viết của bạn', 0, '2025-12-26 15:34:35'),
(108, 27, 21, 'danh_gia', 20, 'Có người đã đánh giá bài viết của bạn', 0, '2025-12-26 15:34:39'),
(109, 33, 34, 'thich', 22, 'Lê Thị E đã thích bài viết của bạn', 0, '2025-12-28 15:05:08'),
(110, 33, 34, 'danh_gia', 22, 'Có người đã đánh giá bài viết của bạn', 0, '2025-12-28 15:06:47'),
(111, 32, 34, 'thich', 21, 'Lê Thị E đã thích bài viết của bạn', 1, '2025-12-28 15:07:04'),
(112, 32, 34, 'danh_gia', 21, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-28 15:07:19'),
(113, 33, 21, 'thich', 22, 'test1 đã thích bài viết của bạn', 0, '2025-12-28 15:07:30'),
(114, 33, 21, 'danh_gia', 22, 'Có người đã đánh giá bài viết của bạn', 0, '2025-12-28 15:07:44'),
(115, 32, 22, 'thich', 21, 'test2 đã thích bài viết của bạn', 1, '2025-12-28 15:07:59'),
(116, 32, 22, 'danh_gia', 21, 'Có người đã đánh giá bài viết của bạn', 1, '2025-12-28 15:08:11'),
(117, 26, 34, 'thich', 23, 'Lê Thị E đã thích bài viết của bạn', 0, '2025-12-28 15:12:18'),
(118, 26, 34, 'danh_gia', 23, 'Có người đã đánh giá bài viết của bạn', 0, '2025-12-28 15:12:25');

-- --------------------------------------------------------

--
-- Table structure for table `tin_nhan`
--

DROP TABLE IF EXISTS `tin_nhan`;
CREATE TABLE IF NOT EXISTS `tin_nhan` (
  `ma_tin_nhan` int NOT NULL AUTO_INCREMENT,
  `ma_phong_chat` int NOT NULL,
  `ma_nguoi_gui` int NOT NULL,
  `noi_dung` text NOT NULL,
  `da_doc` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_tin_nhan`),
  KEY `fk_tn_phong_chat` (`ma_phong_chat`),
  KEY `fk_tn_nguoi_gui` (`ma_nguoi_gui`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tin_nhan`
--

INSERT INTO `tin_nhan` (`ma_tin_nhan`, `ma_phong_chat`, `ma_nguoi_gui`, `noi_dung`, `da_doc`, `created_at`, `updated_at`) VALUES
(1, 1, 19, 'abcde', 1, '2025-12-16 07:44:01', '2025-12-21 06:47:37'),
(2, 1, 20, 'hihi', 1, '2025-12-16 07:45:22', '2025-12-21 06:46:50'),
(3, 2, 23, 'abcde', 1, '2025-12-16 07:45:55', '2025-12-19 09:58:16'),
(4, 2, 20, 'cde', 1, '2025-12-16 07:46:23', '2025-12-21 09:35:45'),
(5, 2, 23, 'hihi', 1, '2025-12-16 07:46:48', '2025-12-19 09:58:16'),
(6, 3, 22, 'aaaassddd', 1, '2025-12-16 07:51:07', '2025-12-21 06:47:40'),
(7, 3, 22, 'abcde', 1, '2025-12-16 08:22:49', '2025-12-21 06:47:40'),
(8, 3, 22, 'aaa', 1, '2025-12-16 08:22:56', '2025-12-21 06:47:40'),
(9, 3, 20, 'aaaaaaaaaaaaaaaaacccccccccccc', 1, '2025-12-16 08:23:15', '2025-12-23 08:48:42'),
(10, 1, 20, 'hihi bạn cần gì', 1, '2025-12-16 08:28:14', '2025-12-21 06:46:50'),
(11, 3, 20, 'abcde', 1, '2025-12-16 08:28:51', '2025-12-23 08:48:42'),
(12, 2, 20, 'hihi hahaa', 1, '2025-12-16 08:33:33', '2025-12-21 09:35:45'),
(13, 2, 23, 'haha đc rồi nè', 1, '2025-12-16 08:34:01', '2025-12-19 09:58:16'),
(14, 1, 20, 'ddc chwa nef', 1, '2025-12-17 22:20:24', '2025-12-21 06:46:50'),
(15, 1, 19, 'ddc roif nef', 1, '2025-12-17 22:21:04', '2025-12-21 06:47:37'),
(16, 3, 22, 'abcde', 1, '2025-12-17 22:21:58', '2025-12-21 06:47:40'),
(17, 2, 23, 'hihi haha', 1, '2025-12-19 07:33:23', '2025-12-19 09:58:16'),
(18, 4, 27, 'hihi hahaha', 0, '2025-12-19 09:57:48', '2025-12-19 09:57:48'),
(19, 1, 20, 'dấdasdas', 1, '2025-12-19 09:58:41', '2025-12-21 06:46:50'),
(20, 5, 27, 'hihi chào caaauj', 1, '2025-12-19 10:03:23', '2025-12-19 10:05:55'),
(21, 5, 27, 'hihi chào caaauj', 1, '2025-12-19 10:03:23', '2025-12-19 10:05:55'),
(22, 5, 23, 'aaa thấy rồi nè hay ghê\'', 1, '2025-12-19 10:04:59', '2025-12-21 00:50:30'),
(23, 5, 27, 'hahaa tự nhắn tin với chính mì luôn kìa', 1, '2025-12-19 10:05:28', '2025-12-19 10:05:55'),
(24, 5, 23, 'yayy đc rồi copilot qá hay', 1, '2025-12-19 10:05:55', '2025-12-21 00:50:30'),
(25, 6, 23, 'hihi', 1, '2025-12-20 01:34:23', '2025-12-21 00:50:27'),
(26, 4, 27, 'người dùng nào dị', 0, '2025-12-20 01:35:40', '2025-12-20 01:35:40'),
(27, 6, 27, 'aaaaaaaaaa thấy testC rồi', 1, '2025-12-20 01:35:56', '2025-12-26 07:54:25'),
(28, 6, 23, 'ác', 1, '2025-12-20 08:24:00', '2025-12-21 00:50:27'),
(29, 6, 27, 'ác', 1, '2025-12-20 08:24:23', '2025-12-26 07:54:25'),
(30, 6, 23, 'âcsdes', 1, '2025-12-20 08:57:27', '2025-12-21 00:50:27'),
(31, 4, 27, 'aaaaaaaaa', 0, '2025-12-20 13:02:47', '2025-12-20 13:02:47'),
(32, 6, 27, 'ấccss', 1, '2025-12-20 13:02:58', '2025-12-26 07:54:25'),
(33, 6, 23, 'ádasdsa', 1, '2025-12-20 13:03:09', '2025-12-21 00:50:27'),
(34, 3, 22, 'hihii', 1, '2025-12-21 00:25:27', '2025-12-21 06:47:40'),
(35, 7, 22, 'hihi', 1, '2025-12-21 00:41:11', '2025-12-21 00:41:36'),
(36, 7, 23, 'hihii chào cậy', 0, '2025-12-21 00:41:36', '2025-12-21 00:41:36'),
(37, 8, 19, 'aaaaaaaaaaaaaaaaaaaa', 1, '2025-12-21 00:50:07', '2025-12-21 00:50:34'),
(38, 8, 27, 'ádasdas', 1, '2025-12-21 00:50:21', '2025-12-21 06:46:36'),
(39, 9, 27, 'hihihaha', 0, '2025-12-21 00:52:44', '2025-12-21 00:52:44'),
(40, 10, 27, 'hihi', 0, '2025-12-21 06:46:17', '2025-12-21 06:46:17'),
(41, 1, 19, 'uậ', 1, '2025-12-21 06:46:49', '2025-12-21 06:47:37'),
(42, 13, 21, 'abcd', 0, '2025-12-26 08:12:08', '2025-12-26 08:12:08');

-- --------------------------------------------------------

--
-- Table structure for table `tin_nhan_anh`
--

DROP TABLE IF EXISTS `tin_nhan_anh`;
CREATE TABLE IF NOT EXISTS `tin_nhan_anh` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tin_nhan_id` int DEFAULT NULL,
  `duong_dan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tin_nhan_id` (`tin_nhan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anh_bai_viet`
--
ALTER TABLE `anh_bai_viet`
  ADD CONSTRAINT `anh_bai_viet_ibfk_1` FOREIGN KEY (`ma_bai_viet`) REFERENCES `bai_viet` (`ma_bai_viet`) ON DELETE CASCADE;

--
-- Constraints for table `anh_danh_gia`
--
ALTER TABLE `anh_danh_gia`
  ADD CONSTRAINT `fk_anhdanhgia_danhgia` FOREIGN KEY (`ma_danh_gia`) REFERENCES `danh_gia` (`ma_danh_gia`);

--
-- Constraints for table `bai_viet`
--
ALTER TABLE `bai_viet`
  ADD CONSTRAINT `bai_viet_ibfk_1` FOREIGN KEY (`ma_nha_hang`) REFERENCES `nha_hang` (`ma_nha_hang`) ON DELETE CASCADE,
  ADD CONSTRAINT `bai_viet_ibfk_2` FOREIGN KEY (`ma_nguoi_dang`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `bai_viet_da_luu`
--
ALTER TABLE `bai_viet_da_luu`
  ADD CONSTRAINT `bai_viet_da_luu_ibfk_1` FOREIGN KEY (`ma_bai_viet`) REFERENCES `bai_viet` (`ma_bai_viet`) ON DELETE CASCADE,
  ADD CONSTRAINT `bai_viet_da_luu_ibfk_2` FOREIGN KEY (`ma_nguoi_dung`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `danh_gia`
--
ALTER TABLE `danh_gia`
  ADD CONSTRAINT `danh_gia_ibfk_1` FOREIGN KEY (`ma_nguoi_dung`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `danh_gia_ibfk_2` FOREIGN KEY (`ma_nha_hang`) REFERENCES `nha_hang` (`ma_nha_hang`) ON DELETE CASCADE;

--
-- Constraints for table `luot_thich`
--
ALTER TABLE `luot_thich`
  ADD CONSTRAINT `luot_thich_ibfk_1` FOREIGN KEY (`bai_viet_id`) REFERENCES `bai_viet` (`ma_bai_viet`) ON DELETE CASCADE,
  ADD CONSTRAINT `luot_thich_ibfk_2` FOREIGN KEY (`nguoi_dung_id`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `nha_hang`
--
ALTER TABLE `nha_hang`
  ADD CONSTRAINT `fk_nhahang_khuvuc` FOREIGN KEY (`ma_khu_vuc`) REFERENCES `khu_vuc` (`ma_khu_vuc`),
  ADD CONSTRAINT `fk_nhahang_phanloai` FOREIGN KEY (`ma_phan_loai`) REFERENCES `phan_loai_nha_hang` (`ma_phan_loai`),
  ADD CONSTRAINT `nha_hang_ibfk_1` FOREIGN KEY (`ma_chu_so_huu`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `nha_hang_ibfk_2` FOREIGN KEY (`ma_khu_vuc`) REFERENCES `khu_vuc` (`ma_khu_vuc`) ON DELETE SET NULL;

--
-- Constraints for table `phong_chat`
--
ALTER TABLE `phong_chat`
  ADD CONSTRAINT `fk_pc_user1_unique` FOREIGN KEY (`ma_nguoi_dung_1`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pc_user2_unique` FOREIGN KEY (`ma_nguoi_dung_2`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_phongchat_nhahang` FOREIGN KEY (`ma_nha_hang`) REFERENCES `nha_hang` (`ma_nha_hang`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_phongchat_user1` FOREIGN KEY (`ma_nguoi_dung_1`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_phongchat_user2` FOREIGN KEY (`ma_nguoi_dung_2`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `theo_doi`
--
ALTER TABLE `theo_doi`
  ADD CONSTRAINT `fk_theodoi_nhahang_final` FOREIGN KEY (`ma_nha_hang`) REFERENCES `nha_hang` (`ma_nha_hang`) ON DELETE CASCADE,
  ADD CONSTRAINT `theo_doi_ibfk_1` FOREIGN KEY (`ma_nguoi_dung`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `theo_doi_ibfk_2` FOREIGN KEY (`ma_nguoi_duoc_theo_doi`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `thong_bao`
--
ALTER TABLE `thong_bao`
  ADD CONSTRAINT `thong_bao_ibfk_1` FOREIGN KEY (`ma_nguoi_nhan`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `thong_bao_ibfk_2` FOREIGN KEY (`ma_nguoi_gui`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE;

--
-- Constraints for table `tin_nhan`
--
ALTER TABLE `tin_nhan`
  ADD CONSTRAINT `fk_tn_nguoi_gui` FOREIGN KEY (`ma_nguoi_gui`) REFERENCES `nguoi_dung` (`ma_nguoi_dung`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tn_phong_chat` FOREIGN KEY (`ma_phong_chat`) REFERENCES `phong_chat` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

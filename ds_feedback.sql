-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 19, 2025 at 12:19 AM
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
-- Database: `ds_feedback`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT 'admin',
  `dsid` int(11) DEFAULT NULL,
  `sectionid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `username`, `password`, `role`, `dsid`, `sectionid`) VALUES
(1, 'admin', '$2y$10$dxxJt6g6HJh4Q0GRN5hE0u/70iEDrKJ46XsY4/KPvXsnwJe3mxudO', 'admin', 31, 3);

-- --------------------------------------------------------

--
-- Table structure for table `district`
--

CREATE TABLE `district` (
  `district_id` int(11) NOT NULL,
  `district_name` varchar(255) NOT NULL,
  `province_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `district`
--

INSERT INTO `district` (`district_id`, `district_name`, `province_id`) VALUES
(1, 'Ampara', 5),
(2, 'Anuradhapura', 7),
(3, 'Badulla', 8),
(4, 'Batticaloa', 5),
(5, 'Colombo', 1),
(6, 'Galle', 3),
(7, 'Gampaha', 1),
(8, 'Hambantota', 3),
(9, 'Jaffna', 4),
(10, 'Kalutara', 1),
(11, 'Kandy', 2),
(12, 'Kegalle', 9),
(13, 'Kilinochchi', 4),
(14, 'Kurunegala', 6),
(15, 'Mannar', 4),
(16, 'Matale', 2),
(17, 'Matara', 3),
(18, 'Monaragala', 8),
(19, 'Mullaitivu', 4),
(20, 'Nuwara Eliya', 2),
(21, 'Polonnaruwa', 7),
(22, 'Puttalam', 6),
(23, 'Ratnapura', 9),
(24, 'Trincomalee', 5),
(25, 'Vavuniya', 4);

-- --------------------------------------------------------

--
-- Table structure for table `dsdivision`
--

CREATE TABLE `dsdivision` (
  `dsid` int(11) NOT NULL,
  `dsname` varchar(255) NOT NULL,
  `district_id` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `dsdivision`
--

INSERT INTO `dsdivision` (`dsid`, `dsname`, `district_id`, `email`) VALUES
(1, 'Addalaichenai', 1, NULL),
(2, 'Akkaraipattu', 1, NULL),
(3, 'Alayadiwembu', 1, NULL),
(4, 'Damana', 1, NULL),
(5, 'Dehiattakandiya', 1, NULL),
(6, 'Irakkamam', 1, NULL),
(7, 'Kalmunai', 1, NULL),
(8, 'Lahugala', 1, NULL),
(9, 'Mahaoya', 1, NULL),
(10, 'Navithanveli', 1, NULL),
(11, 'Ninthavur', 1, NULL),
(12, 'Padiyathalawa', 1, NULL),
(13, 'Sainthamaruthu', 1, NULL),
(14, 'Samanthurai', 1, NULL),
(15, 'Thirukkovil', 1, NULL),
(16, 'Uhana', 1, NULL),
(18, 'Galenbindunuwewa', 2, NULL),
(19, 'Galnewa', 2, NULL),
(20, 'Horowpothana', 2, NULL),
(21, 'Ipalogama', 2, NULL),
(22, 'Kahatagasdigiliya', 2, NULL),
(23, 'Kebithigollewa', 2, NULL),
(24, 'Mahavilachchiya', 2, NULL),
(25, 'Mihintale', 2, NULL),
(26, 'Nochchiyagama', 2, NULL),
(27, 'Nuwaragam Palatha Central', 2, NULL),
(28, 'Nuwaragam Palatha East', 2, NULL),
(29, 'Palagala', 2, NULL),
(30, 'Palugaswewa', 2, NULL),
(31, 'Rajanganaya', 2, 'moha.divi.rajanganaya@gmail.com'),
(32, 'Rambewa', 2, NULL),
(33, 'Thalawa', 2, NULL),
(34, 'Thambuttegama', 2, NULL),
(35, 'Kekirawa', 2, NULL),
(36, 'Badulla', 3, NULL),
(37, 'Bandarawela', 3, NULL),
(38, 'Ella', 3, NULL),
(39, 'Haldummulla', 3, NULL),
(40, 'Hali-Ela', 3, NULL),
(41, 'Haputale', 3, NULL),
(42, 'Lunugala', 3, NULL),
(43, 'Mahiyanganaya', 3, NULL),
(44, 'Meegahakivula', 3, NULL),
(45, 'Passara', 3, NULL),
(46, 'Rideemaliyadda', 3, NULL),
(47, 'Soranatota', 3, NULL),
(48, 'Uva Paranagama', 3, NULL),
(49, 'Welimada', 3, NULL),
(50, 'Batticaloa', 4, NULL),
(51, 'Eravur Pattu', 4, NULL),
(52, 'Eravur Town', 4, NULL),
(53, 'Kattankudy', 4, NULL),
(54, 'Koralai Pattu', 4, NULL),
(55, 'Koralai Pattu North', 4, NULL),
(56, 'Koralai Pattu South', 4, NULL),
(57, 'Koralai Pattu West', 4, NULL),
(58, 'Manmunai North', 4, NULL),
(59, 'Manmunai Pattu', 4, NULL),
(60, 'Manmunai South and Eruvil Pattu', 4, NULL),
(61, 'Manmunai South West', 4, NULL),
(62, 'Porativu Pattu', 4, NULL),
(63, 'Akurassa', 6, NULL),
(64, 'Ambalangoda', 6, NULL),
(65, 'Baddegama', 6, NULL),
(66, 'Balapitiya', 6, NULL),
(67, 'Benthota', 6, NULL),
(68, 'Elpitiya', 6, NULL),
(69, 'Galle Four Gravets', 6, NULL),
(70, 'Gonapinuwala', 6, NULL),
(71, 'Habaraduwa', 6, NULL),
(72, 'Hiniduma', 6, NULL),
(73, 'Imaduwa', 6, NULL),
(74, 'Karandeniya', 6, NULL),
(75, 'Nagoda', 6, NULL),
(76, 'Neluwa', 6, NULL),
(77, 'Thawalama', 6, NULL),
(78, 'Welivitiya Divithura', 6, NULL),
(79, 'Yakkalamulla', 6, NULL),
(80, 'Attanagalla', 7, NULL),
(81, 'Biyagama', 7, NULL),
(82, 'Divulapitiya', 7, NULL),
(83, 'Dompe', 7, NULL),
(84, 'Gampaha', 7, NULL),
(85, 'Ja-Ela', 7, NULL),
(86, 'Kelaniya', 7, NULL),
(87, 'Mahara', 7, NULL),
(88, 'Minuwangoda', 7, NULL),
(89, 'Mirigama', 7, NULL),
(90, 'Negombo', 7, NULL),
(91, 'Wattala', 7, NULL),
(92, 'Katana', 7, NULL),
(93, 'Ambalantota', 8, NULL),
(94, 'Angunakolapelessa', 8, NULL),
(95, 'Beliatta', 8, NULL),
(96, 'Hambantota', 8, NULL),
(97, 'Katuwana', 8, NULL),
(98, 'Lunugamvehera', 8, NULL),
(99, 'Okewela', 8, NULL),
(100, 'Sooriyawewa', 8, NULL),
(101, 'Tangalle', 8, NULL),
(102, 'Tissamaharama', 8, NULL),
(103, 'Walasmulla', 8, NULL),
(104, 'Weeraketiya', 8, NULL),
(105, 'Colombo', 5, NULL),
(106, 'Dehiwala', 5, NULL),
(107, 'Homagama', 5, NULL),
(108, 'Kaduwela', 5, NULL),
(109, 'Kesbewa', 5, NULL),
(110, 'Kolonnawa', 5, NULL),
(111, 'Maharagama', 5, NULL),
(112, 'Moratuwa', 5, NULL),
(113, 'Padukka', 5, NULL),
(114, 'Ratmalana', 5, NULL),
(115, 'Seethawaka', 5, NULL),
(116, 'Sri Jayawardenepura Kotte', 5, NULL),
(117, 'Thimbirigasyaya', 5, NULL),
(118, 'Hanwella', 5, NULL),
(119, 'Boralesgamuwa', 5, NULL),
(120, 'Delft', 9, NULL),
(121, 'Island North', 9, NULL),
(122, 'Island South', 9, NULL),
(123, 'Jaffna', 9, NULL),
(124, 'Karainagar', 9, NULL),
(125, 'Nallur', 9, NULL),
(126, 'Sandilipay', 9, NULL),
(127, 'Tellippalai', 9, NULL),
(128, 'Uduvil', 9, NULL),
(129, 'Valikamam East', 9, NULL),
(130, 'Valikamam North', 9, NULL),
(131, 'Valikamam South', 9, NULL),
(132, 'Valikamam West', 9, NULL),
(133, 'Vadamarachchi East', 9, NULL),
(134, 'Vadamarachchi North', 9, NULL),
(135, 'Vadamarachchi South West', 9, NULL),
(136, 'Agalawatta', 10, NULL),
(137, 'Bandaragama', 10, NULL),
(138, 'Beruwala', 10, NULL),
(139, 'Bulathsinhala', 10, NULL),
(140, 'Dodangoda', 10, NULL),
(141, 'Horana', 10, NULL),
(142, 'Ingiriya', 10, NULL),
(143, 'Kalutara', 10, NULL),
(144, 'Madurawala', 10, NULL),
(145, 'Matugama', 10, NULL),
(146, 'Millaniya', 10, NULL),
(147, 'Panadura', 10, NULL),
(148, 'Palindanuwara', 10, NULL),
(149, 'Walallavita', 10, NULL),
(150, 'Akurana', 11, NULL),
(151, 'Delthota', 11, NULL),
(152, 'Doluwa', 11, NULL),
(153, 'Gangawata Korale', 11, NULL),
(154, 'Ganga Ihala Korale', 11, NULL),
(155, 'Harispattuwa', 11, NULL),
(156, 'Hatharaliyadda', 11, NULL),
(157, 'Kundasale', 11, NULL),
(158, 'Medadumbara', 11, NULL),
(159, 'Minipe', 11, NULL),
(160, 'Panvila', 11, NULL),
(161, 'Pasbage Korale', 11, NULL),
(162, 'Pathadumbara', 11, NULL),
(163, 'Pathahewaheta', 11, NULL),
(164, 'Poojapitiya', 11, NULL),
(165, 'Thumpane', 11, NULL),
(166, 'Udadumbara', 11, NULL),
(167, 'Udapalatha', 11, NULL),
(168, 'Udunuwara', 11, NULL),
(169, 'Yatinuwara', 11, NULL),
(170, 'Aranayaka', 12, NULL),
(171, 'Bulathkohupitiya', 12, NULL),
(172, 'Dehiovita', 12, NULL),
(173, 'Deraniyagala', 12, NULL),
(174, 'Galigamuwa', 12, NULL),
(175, 'Kegalle', 12, NULL),
(176, 'Mawanella', 12, NULL),
(177, 'Rambukkana', 12, NULL),
(178, 'Ruwanwella', 12, NULL),
(179, 'Warakapola', 12, NULL),
(180, 'Yatiyanthota', 12, NULL),
(181, 'Kandavalai', 13, NULL),
(182, 'Karachchi', 13, NULL),
(183, 'Pachchilaipalli', 13, NULL),
(184, 'Poonakary', 13, NULL),
(185, 'Alawwa', 14, NULL),
(186, 'Ambanpola', 14, NULL),
(187, 'Bamunakotuwa', 14, NULL),
(188, 'Bingiriya', 14, NULL),
(189, 'Ehetuwewa', 14, NULL),
(190, 'Galgamuwa', 14, NULL),
(191, 'Ganewatta', 14, NULL),
(192, 'Giribawa', 14, NULL),
(193, 'Ibbagamuwa', 14, NULL),
(194, 'Katupotha', 14, NULL),
(195, 'Kobeigane', 14, NULL),
(196, 'Kotavehera', 14, NULL),
(197, 'Kuliyapitiya East', 14, NULL),
(198, 'Kuliyapitiya West', 14, NULL),
(199, 'Kurunegala', 14, NULL),
(200, 'Mahawa', 14, NULL),
(201, 'Mallawapitiya', 14, NULL),
(202, 'Maspotha', 14, NULL),
(203, 'Mawathagama', 14, NULL),
(204, 'Narammala', 14, NULL),
(205, 'Nikaweratiya', 14, NULL),
(206, 'Panduwasnuwara', 14, NULL),
(207, 'Pannala', 14, NULL),
(208, 'Polgahawela', 14, NULL),
(209, 'Polpithigama', 14, NULL),
(210, 'Rasnayakapura', 14, NULL),
(211, 'Rideegama', 14, NULL),
(212, 'Udubaddawa', 14, NULL),
(213, 'Wariyapola', 14, NULL),
(214, 'Weerambugedara', 14, NULL),
(215, 'Madhu', 15, NULL),
(216, 'Mannar', 15, NULL),
(217, 'Manthai West', 15, NULL),
(218, 'Musalai', 15, NULL),
(219, 'Nanaddan', 15, NULL),
(220, 'Ambanganga Korale', 16, NULL),
(221, 'Dambulla', 16, NULL),
(222, 'Galewela', 16, NULL),
(223, 'Laggala-Pallegama', 16, NULL),
(224, 'Matale', 16, NULL),
(225, 'Naula', 16, NULL),
(226, 'Pallepola', 16, NULL),
(227, 'Rattota', 16, NULL),
(228, 'Ukuwela', 16, NULL),
(229, 'Wilgamuwa', 16, NULL),
(230, 'Yatawatta', 16, NULL),
(231, 'Akuressa', 17, NULL),
(232, 'Athuraliya', 17, NULL),
(233, 'Devinuwara', 17, NULL),
(234, 'Dickwella', 17, NULL),
(235, 'Hakmana', 17, NULL),
(236, 'Kamburupitiya', 17, NULL),
(237, 'Kirinda Puhulwella', 17, NULL),
(238, 'Kotapola', 17, NULL),
(239, 'Malimbada', 17, NULL),
(240, 'Matara', 17, NULL),
(241, 'Mulatiyana', 17, NULL),
(242, 'Pasgoda', 17, NULL),
(243, 'Pitabeddara', 17, NULL),
(244, 'Thihagoda', 17, NULL),
(245, 'Weligama', 17, NULL),
(246, 'Welipitiya', 17, NULL),
(247, 'Badalkumbura', 18, NULL),
(248, 'Bibile', 18, NULL),
(249, 'Buttala', 18, NULL),
(250, 'Katharagama', 18, NULL),
(251, 'Madulla', 18, NULL),
(252, 'Medagama', 18, NULL),
(253, 'Moneragala', 18, NULL),
(254, 'Sevanagala', 18, NULL),
(255, 'Siyambalanduwa', 18, NULL),
(256, 'Thanamalvila', 18, NULL),
(257, 'Wellawaya', 18, NULL),
(258, 'Manthai East', 19, NULL),
(259, 'Maritimepattu', 19, NULL),
(260, 'Oddusuddan', 19, NULL),
(261, 'Puthukudiyiruppu', 19, NULL),
(262, 'Thunukkai', 19, NULL),
(263, 'Welioya', 19, NULL),
(264, 'Ambagamuwa', 20, NULL),
(265, 'Hanguranketha', 20, NULL),
(266, 'Kothmale', 20, NULL),
(267, 'Nuwara Eliya', 20, NULL),
(268, 'Walapane', 20, NULL),
(269, 'Norwood', 20, NULL),
(270, 'Kothmale West', 20, NULL),
(271, 'Nildandahinna', 20, NULL),
(272, 'Thalawakale', 20, NULL),
(273, 'Mathurata', 20, NULL),
(274, 'Dimbulagala', 21, NULL),
(275, 'Elahera', 21, NULL),
(276, 'Hingurakgoda', 21, NULL),
(277, 'Lankapura', 21, NULL),
(278, 'Medirigiriya', 21, NULL),
(279, 'Thamankaduwa', 21, NULL),
(280, 'Welikanda', 21, NULL),
(281, 'Anamaduwa', 22, NULL),
(282, 'Arachchikattuwa', 22, NULL),
(283, 'Chilaw', 22, NULL),
(284, 'Dankotuwa', 22, 'divsecdankotuwa@gmail.com'),
(285, 'Kalpitiya', 22, NULL),
(286, 'Karuwalagaswewa', 22, NULL),
(287, 'Madampe', 22, NULL),
(288, 'Mahakumbukkadawala', 22, NULL),
(289, 'Mahawewa', 22, NULL),
(290, 'Mundalama', 22, NULL),
(291, 'Nattandiya', 22, NULL),
(292, 'Nawagattegama', 22, NULL),
(293, 'Pallama', 22, NULL),
(294, 'Puttalam', 22, NULL),
(295, 'Vanathavilluwa', 22, NULL),
(296, 'Wennappuwa', 22, NULL),
(297, 'Ayagama', 23, NULL),
(298, 'Balangoda', 23, NULL),
(299, 'Eheliyagoda', 23, NULL),
(300, 'Elapattha', 23, NULL),
(301, 'Embilipitiya', 23, NULL),
(302, 'Godakawela', 23, NULL),
(303, 'Imbulpe', 23, NULL),
(304, 'Kahawatta', 23, NULL),
(305, 'Kalawana', 23, NULL),
(306, 'Kiriella', 23, NULL),
(307, 'Kolonna', 23, NULL),
(308, 'Kuruvita', 23, NULL),
(309, 'Nivithigala', 23, NULL),
(310, 'Opanayaka', 23, NULL),
(311, 'Pelmadulla', 23, NULL),
(312, 'Ratnapura', 23, NULL),
(313, 'Weligepola', 23, NULL),
(314, 'Gomarankadawala', 24, NULL),
(315, 'Kantalai', 24, NULL),
(316, 'Kinniya', 24, NULL),
(317, 'Kuchchaveli', 24, NULL),
(318, 'Morawewa', 24, NULL),
(319, 'Muttur', 24, NULL),
(320, 'Padaviya', 24, NULL),
(321, 'Seruvila', 24, NULL),
(322, 'Thambalagamuwa', 24, NULL),
(323, 'Trincomalee', 24, NULL),
(324, 'Verugal', 24, NULL),
(325, 'Vavuniya', 25, NULL),
(326, 'Vavuniya North', 25, NULL),
(327, 'Vavuniya South', 25, NULL),
(328, 'Vengalacheddikulam', 25, NULL),
(329, 'Madawachchiya', 2, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `feedbackid` int(11) NOT NULL,
  `provinceid` int(11) NOT NULL,
  `districtid` int(11) NOT NULL,
  `dsid` int(11) NOT NULL,
  `sectionid` int(11) NOT NULL,
  `comment` text NOT NULL,
  `rate` int(2) DEFAULT NULL,
  `feedback_type` varchar(50) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`feedbackid`, `provinceid`, `districtid`, `dsid`, `sectionid`, `comment`, `rate`, `feedback_type`, `name`, `mobile`, `created_at`) VALUES
(1, 7, 2, 31, 3, 'Good', 4, 'Positive', 'Milan', '0717911159', '2025-10-18 17:18:27'),
(2, 7, 21, 276, 15, 'Bad', 1, 'Negative', 'Milan', '0717911159', '2025-10-18 17:19:27'),
(3, 1, 5, 106, 14, 'Improve', 4, 'Suggestion', 'Milan', '0717911159', '2025-10-18 17:20:14'),
(4, 7, 2, 31, 15, 'Good', 8, 'Positive', 'Milan', '0717911159', '2025-10-18 18:18:14'),
(5, 7, 2, 31, 3, 'Bad', 2, 'Negative', 'Milan', '0717911159', '2025-10-18 19:12:51'),
(6, 7, 2, 31, 3, 'Well Done', 10, 'Positive', 'Milan', '0717911159', '2025-10-18 19:24:35'),
(7, 0, 0, 31, 3, 'Nice', 8, 'Positive', 'Milan', '0717911159', '2025-10-18 21:37:27');

-- --------------------------------------------------------

--
-- Table structure for table `ministries`
--

CREATE TABLE `ministries` (
  `ministry_id` int(11) NOT NULL,
  `ministry_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `ministries`
--

INSERT INTO `ministries` (`ministry_id`, `ministry_name`) VALUES
(28, 'Ministry of Defence'),
(29, 'Ministry of Finance, Planning and Economic Development'),
(30, 'Ministry of Energy'),
(31, 'Ministry of Agriculture, Livestock, Land, and Irrigation'),
(32, 'Ministry of of Justice and National Integration'),
(33, 'Ministry of Education, Higher Education and Vocational Education'),
(34, 'Ministry of Women and Child Affairs'),
(35, 'Ministry of Trade, Commerce, Food Security and Co-operative Development'),
(36, 'Ministry of Health and Mass Media'),
(37, 'Ministry Buddhasasana, Religious and Cultural Affairs'),
(38, 'Ministry of Transport, Highways, Ports and Civil Aviation'),
(39, 'Ministry Public Security and Parliamentary Affairs'),
(40, 'Ministr of Foreign Affairs, Foreign Employment and Tourism'),
(41, 'Ministry of Environment'),
(42, 'Ministry of Urban Development, Construction and Housing'),
(43, 'Ministry of Industry and Entrepreneurship Development'),
(44, 'Ministry of Rural Development, Social Security, and Community Empowerment'),
(45, 'Ministry of Science and Technology'),
(46, 'Ministry of Labour'),
(47, 'Ministry of Plantation and Community Infrastructure'),
(48, 'Ministry of Public Administration, Provincial Councils and Local Government'),
(49, 'Ministry of Fisheries, Aquatic and Ocean Resources'),
(50, 'Ministry of Digital Economy'),
(51, 'Ministry of Youth Affairs and Sports'),
(52, 'North Central Provincial Council'),
(53, 'North Western Provincial Council'),
(54, 'Northern Provincial Council'),
(55, 'Southern Provincial Council'),
(56, 'Central Provincial Council'),
(57, 'Western Provincial Council'),
(58, 'Uva Provincial Council'),
(59, 'Eastern Provincial Council'),
(60, 'Sabaragamuwa Provincial Council');

-- --------------------------------------------------------

--
-- Table structure for table `provinces`
--

CREATE TABLE `provinces` (
  `province_id` int(11) NOT NULL,
  `province_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `provinces`
--

INSERT INTO `provinces` (`province_id`, `province_name`) VALUES
(1, 'Western Province'),
(2, 'Central Province'),
(3, 'Southern Province'),
(4, 'Northern Province'),
(5, 'Eastern Province'),
(6, 'North Western Province'),
(7, 'North Central Province'),
(8, 'Uva Province'),
(9, 'Sabaragamuwa Province');

-- --------------------------------------------------------

--
-- Table structure for table `section`
--

CREATE TABLE `section` (
  `section_id` int(11) NOT NULL,
  `section_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `section`
--

INSERT INTO `section` (`section_id`, `section_name`) VALUES
(1, 'සංවර්ධන අංශය'),
(2, 'සමෘධි අංශය'),
(3, 'ග්‍රාම නිලධාරී'),
(4, 'ක්ෂේත්‍ර නිලධාරීන් (අමාත්‍යංශගත)'),
(5, 'පරිපාලන (DS, ADS, AO)'),
(6, 'ගිණුම් අංශය'),
(7, 'විදේශ රැකියා ප්‍රවර්ධන අංශය'),
(8, 'කුඩා ව්‍යාපාර සංවර්ධන අංශය'),
(9, 'රෙජිස්ට්‍රාර් අංශය'),
(10, 'ආපදා සහන අංශය'),
(11, 'බෞද්ධ කටයුතු අංශය'),
(12, 'විදාතා සම්පත් මධ්‍යස්ථානය'),
(13, 'ඉඩම් අංශය'),
(14, 'හැඳුනුම්පත් අංශය'),
(15, 'සමාජ සේවා අංශය'),
(16, 'ආයතන අංශය');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `district`
--
ALTER TABLE `district`
  ADD PRIMARY KEY (`district_id`),
  ADD KEY `fk_province` (`province_id`);

--
-- Indexes for table `dsdivision`
--
ALTER TABLE `dsdivision`
  ADD PRIMARY KEY (`dsid`),
  ADD KEY `district_id` (`district_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`feedbackid`);

--
-- Indexes for table `ministries`
--
ALTER TABLE `ministries`
  ADD PRIMARY KEY (`ministry_id`);

--
-- Indexes for table `provinces`
--
ALTER TABLE `provinces`
  ADD PRIMARY KEY (`province_id`);

--
-- Indexes for table `section`
--
ALTER TABLE `section`
  ADD PRIMARY KEY (`section_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `district`
--
ALTER TABLE `district`
  MODIFY `district_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `dsdivision`
--
ALTER TABLE `dsdivision`
  MODIFY `dsid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=330;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `feedbackid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `ministries`
--
ALTER TABLE `ministries`
  MODIFY `ministry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `section`
--
ALTER TABLE `section`
  MODIFY `section_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

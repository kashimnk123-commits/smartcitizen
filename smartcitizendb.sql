-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 04:45 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartcitizendb`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `name`, `email`, `password`) VALUES
(1, 'Admin Ali', 'ali@smartcitizen.com', 'admin123'),
(2, 'Admin Ayesha', 'ayesha@smartcitizen.com', 'admin456');

-- --------------------------------------------------------

--
-- Table structure for table `aiclassification`
--

CREATE TABLE `aiclassification` (
  `ai_id` int(11) NOT NULL,
  `complaint_id` int(11) DEFAULT NULL,
  `predicted_category` varchar(100) DEFAULT NULL,
  `confidence` decimal(5,2) DEFAULT NULL,
  `duplicate_flag` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aiclassification`
--

INSERT INTO `aiclassification` (`ai_id`, `complaint_id`, `predicted_category`, `confidence`, `duplicate_flag`) VALUES
(1, 1, 'Water Leakage', 95.50, 0),
(2, 2, 'Street Light', 92.00, 0),
(3, 3, 'Garbage', 88.00, 0),
(4, 4, 'Water Leakage', 95.00, 0),
(5, 5, 'Water Leakage', 95.00, 0),
(6, 6, 'Water Leakage', 95.00, 0),
(7, 7, 'Water Leakage', 95.00, 0),
(8, 8, 'Water Leakage', 95.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `area`
--

CREATE TABLE `area` (
  `area_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `parent_area_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `area`
--

INSERT INTO `area` (`area_id`, `name`, `parent_area_id`) VALUES
(1, 'Mankera', NULL),
(2, 'Bhakkar', NULL),
(3, 'Mankera Main Bazar', 1),
(4, 'Bhakkar Road', 2),
(5, 'Mankera Chowk', 1);

-- --------------------------------------------------------

--
-- Table structure for table `attachment`
--

CREATE TABLE `attachment` (
  `attachment_id` int(11) NOT NULL,
  `complaint_id` int(11) DEFAULT NULL,
  `file_path` varchar(200) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attachment`
--

INSERT INTO `attachment` (`attachment_id`, `complaint_id`, `file_path`, `type`) VALUES
(1, 1, 'uploads/pipe_leak.jpg', 'image'),
(2, 2, 'uploads/street_light.jpg', 'image');

-- --------------------------------------------------------

--
-- Table structure for table `citizen`
--

CREATE TABLE `citizen` (
  `citizen_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `cnic` varchar(15) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `citizen`
--

INSERT INTO `citizen` (`citizen_id`, `name`, `cnic`, `phone`, `address`) VALUES
(1, 'Ali Khan', '3520112345678', '03001234567', 'Mankera'),
(2, 'Ayesha', '3520198765432', '03007654321', 'Bhakkar'),
(3, 'ali ', NULL, '03001234567', 'mankera'),
(4, 'ali ', NULL, '03001234567', 'mankera'),
(5, 'ali ', NULL, '03001234567', 'mankera'),
(6, 'ali ', NULL, '03001234567', 'mankera'),
(7, 'ali ', NULL, '03001234567', 'mankera');

-- --------------------------------------------------------

--
-- Table structure for table `complaint`
--

CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL,
  `citizen_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `submitted_on` datetime DEFAULT current_timestamp(),
  `priority` varchar(20) DEFAULT 'Medium',
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaint`
--

INSERT INTO `complaint` (`complaint_id`, `citizen_id`, `category_id`, `description`, `location`, `submitted_on`, `priority`, `status`) VALUES
(1, 1, 1, 'Pani ki pipe leak ho rahi hai, pani zaya ho raha hai', 'Mankera Main Bazar', '2026-12-14 21:19:00', 'High', 'In Progress'),
(2, 2, 2, 'Street light kharab hai, raat ko andhera hota hai', 'Bhakkar Road', '2026-12-14 21:19:00', 'Medium', 'Pending'),
(3, 1, 3, 'Garbage 5 din se nahi uthaya gaya', 'Mankera Chowk', '2026-12-14 21:19:00', 'Low', 'In Progress'),
(4, 3, 1, 'pani ki pipe leak ho rahi hy', 'mankera', '2026-12-14 21:48:50', 'High', 'Pending'),
(5, 4, 1, 'pani k pipe leak hy', 'mankera', '2026-12-14 22:05:04', 'High', 'Pending'),
(6, 5, 1, 'pani k pipe leak hy', 'mankera', '2026-12-14 22:11:29', 'High', 'Pending'),
(7, 6, 1, 'pani k pipe leak hy', 'mankera', '2026-12-14 22:15:51', 'High', 'Pending'),
(8, 7, 1, 'pani leakege\r\n', 'mankera', '2026-12-14 22:42:40', 'High', 'Pending');

--
-- Triggers `complaint`
--
DELIMITER $$
CREATE TRIGGER `trg_status_history` AFTER UPDATE ON `complaint` FOR EACH ROW BEGIN
  IF OLD.status != NEW.status THEN
    INSERT INTO StatusHistory(complaint_id, old_status, new_status, changed_by)
    VALUES (NEW.complaint_id, OLD.status, NEW.status, 'System');
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `complaintassignment`
--

CREATE TABLE `complaintassignment` (
  `assignment_id` int(11) NOT NULL,
  `complaint_id` int(11) DEFAULT NULL,
  `officer_id` int(11) DEFAULT NULL,
  `assigned_on` datetime DEFAULT current_timestamp(),
  `due_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaintassignment`
--

INSERT INTO `complaintassignment` (`assignment_id`, `complaint_id`, `officer_id`, `assigned_on`, `due_on`) VALUES
(1, 1, 1, '2026-12-14 21:59:53', '2026-12-16 21:59:53'),
(2, 2, 2, '2026-12-14 21:59:53', '2026-12-15 21:59:53');

-- --------------------------------------------------------

--
-- Table structure for table `complaintcategory`
--

CREATE TABLE `complaintcategory` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `sla_hours` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaintcategory`
--

INSERT INTO `complaintcategory` (`category_id`, `name`, `department_id`, `sla_hours`) VALUES
(1, 'Water Leakage', 1, 48),
(2, 'Street Light', 2, 24),
(3, 'Garbage', 3, 72),
(4, 'Road Damage', 3, 120);

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `department_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `head_officer_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`department_id`, `name`, `head_officer_id`) VALUES
(1, 'WASA', NULL),
(2, 'WAPDA', NULL),
(3, 'Municipal', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `feedback_id` int(11) NOT NULL,
  `complaint_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `given_on` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`feedback_id`, `complaint_id`, `rating`, `comment`, `given_on`) VALUES
(1, 1, 5, 'Bohat acha kaam, pipe jaldi theek kar di', '2026-12-14 22:01:07'),
(2, 2, 4, 'Light theek ho gayi, shukriya', '2026-12-14 22:01:07'),
(3, 3, 3, 'Garbage uthaya lekin late uthaya', '2026-12-14 22:01:07');

-- --------------------------------------------------------

--
-- Table structure for table `officer`
--

CREATE TABLE `officer` (
  `officer_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `officer`
--

INSERT INTO `officer` (`officer_id`, `name`, `designation`, `department_id`, `area`) VALUES
(1, 'Ahmed', 'Engineer', 1, 'Mankera'),
(2, 'Sara', 'Supervisor', 3, 'Bhakkar');

-- --------------------------------------------------------

--
-- Table structure for table `statushistory`
--

CREATE TABLE `statushistory` (
  `history_id` int(11) NOT NULL,
  `complaint_id` int(11) DEFAULT NULL,
  `old_status` varchar(20) DEFAULT NULL,
  `new_status` varchar(20) DEFAULT NULL,
  `changed_by` varchar(100) DEFAULT NULL,
  `changed_on` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `statushistory`
--

INSERT INTO `statushistory` (`history_id`, `complaint_id`, `old_status`, `new_status`, `changed_by`, `changed_on`) VALUES
(1, 1, 'Pending', 'In Progress', 'System', '2026-12-14 22:02:26');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_overdue`
-- (See below for the actual view)
--
CREATE TABLE `view_overdue` (
`complaint_id` int(11)
,`citizen_id` int(11)
,`category_id` int(11)
,`description` text
,`location` varchar(200)
,`submitted_on` datetime
,`priority` varchar(20)
,`status` varchar(20)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_pending`
-- (See below for the actual view)
--
CREATE TABLE `view_pending` (
`complaint_id` int(11)
,`citizen_id` int(11)
,`category_id` int(11)
,`description` text
,`location` varchar(200)
,`submitted_on` datetime
,`priority` varchar(20)
,`status` varchar(20)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_resolved`
-- (See below for the actual view)
--
CREATE TABLE `view_resolved` (
`complaint_id` int(11)
,`citizen_id` int(11)
,`category_id` int(11)
,`description` text
,`location` varchar(200)
,`submitted_on` datetime
,`priority` varchar(20)
,`status` varchar(20)
);

-- --------------------------------------------------------

--
-- Structure for view `view_overdue`
--
DROP TABLE IF EXISTS `view_overdue`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_overdue`  AS SELECT `c`.`complaint_id` AS `complaint_id`, `c`.`citizen_id` AS `citizen_id`, `c`.`category_id` AS `category_id`, `c`.`description` AS `description`, `c`.`location` AS `location`, `c`.`submitted_on` AS `submitted_on`, `c`.`priority` AS `priority`, `c`.`status` AS `status` FROM (`complaint` `c` join `complaintassignment` `a` on(`c`.`complaint_id` = `a`.`complaint_id`)) WHERE `a`.`due_on` < current_timestamp() AND `c`.`status` <> 'Resolved' ;

-- --------------------------------------------------------

--
-- Structure for view `view_pending`
--
DROP TABLE IF EXISTS `view_pending`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_pending`  AS SELECT `complaint`.`complaint_id` AS `complaint_id`, `complaint`.`citizen_id` AS `citizen_id`, `complaint`.`category_id` AS `category_id`, `complaint`.`description` AS `description`, `complaint`.`location` AS `location`, `complaint`.`submitted_on` AS `submitted_on`, `complaint`.`priority` AS `priority`, `complaint`.`status` AS `status` FROM `complaint` WHERE `complaint`.`status` = 'Pending' ;

-- --------------------------------------------------------

--
-- Structure for view `view_resolved`
--
DROP TABLE IF EXISTS `view_resolved`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_resolved`  AS SELECT `complaint`.`complaint_id` AS `complaint_id`, `complaint`.`citizen_id` AS `citizen_id`, `complaint`.`category_id` AS `category_id`, `complaint`.`description` AS `description`, `complaint`.`location` AS `location`, `complaint`.`submitted_on` AS `submitted_on`, `complaint`.`priority` AS `priority`, `complaint`.`status` AS `status` FROM `complaint` WHERE `complaint`.`status` = 'Resolved' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `aiclassification`
--
ALTER TABLE `aiclassification`
  ADD PRIMARY KEY (`ai_id`),
  ADD KEY `complaint_id` (`complaint_id`);

--
-- Indexes for table `area`
--
ALTER TABLE `area`
  ADD PRIMARY KEY (`area_id`);

--
-- Indexes for table `attachment`
--
ALTER TABLE `attachment`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `complaint_id` (`complaint_id`);

--
-- Indexes for table `citizen`
--
ALTER TABLE `citizen`
  ADD PRIMARY KEY (`citizen_id`);

--
-- Indexes for table `complaint`
--
ALTER TABLE `complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `citizen_id` (`citizen_id`),
  ADD KEY `category_id` (`category_id`);
ALTER TABLE `complaint` ADD FULLTEXT KEY `description` (`description`);

--
-- Indexes for table `complaintassignment`
--
ALTER TABLE `complaintassignment`
  ADD PRIMARY KEY (`assignment_id`),
  ADD KEY `complaint_id` (`complaint_id`),
  ADD KEY `officer_id` (`officer_id`);

--
-- Indexes for table `complaintcategory`
--
ALTER TABLE `complaintcategory`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `complaint_id` (`complaint_id`);

--
-- Indexes for table `officer`
--
ALTER TABLE `officer`
  ADD PRIMARY KEY (`officer_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `statushistory`
--
ALTER TABLE `statushistory`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `complaint_id` (`complaint_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `aiclassification`
--
ALTER TABLE `aiclassification`
  MODIFY `ai_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `area`
--
ALTER TABLE `area`
  MODIFY `area_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `attachment`
--
ALTER TABLE `attachment`
  MODIFY `attachment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `citizen`
--
ALTER TABLE `citizen`
  MODIFY `citizen_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `complaint`
--
ALTER TABLE `complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `complaintassignment`
--
ALTER TABLE `complaintassignment`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `complaintcategory`
--
ALTER TABLE `complaintcategory`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `officer`
--
ALTER TABLE `officer`
  MODIFY `officer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `statushistory`
--
ALTER TABLE `statushistory`
  MODIFY `history_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aiclassification`
--
ALTER TABLE `aiclassification`
  ADD CONSTRAINT `aiclassification_ibfk_1` FOREIGN KEY (`complaint_id`) REFERENCES `complaint` (`complaint_id`);

--
-- Constraints for table `attachment`
--
ALTER TABLE `attachment`
  ADD CONSTRAINT `attachment_ibfk_1` FOREIGN KEY (`complaint_id`) REFERENCES `complaint` (`complaint_id`);

--
-- Constraints for table `complaint`
--
ALTER TABLE `complaint`
  ADD CONSTRAINT `complaint_ibfk_1` FOREIGN KEY (`citizen_id`) REFERENCES `citizen` (`citizen_id`),
  ADD CONSTRAINT `complaint_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `complaintcategory` (`category_id`);

--
-- Constraints for table `complaintassignment`
--
ALTER TABLE `complaintassignment`
  ADD CONSTRAINT `complaintassignment_ibfk_1` FOREIGN KEY (`complaint_id`) REFERENCES `complaint` (`complaint_id`),
  ADD CONSTRAINT `complaintassignment_ibfk_2` FOREIGN KEY (`officer_id`) REFERENCES `officer` (`officer_id`);

--
-- Constraints for table `complaintcategory`
--
ALTER TABLE `complaintcategory`
  ADD CONSTRAINT `complaintcategory_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`);

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`complaint_id`) REFERENCES `complaint` (`complaint_id`);

--
-- Constraints for table `officer`
--
ALTER TABLE `officer`
  ADD CONSTRAINT `officer_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`);

--
-- Constraints for table `statushistory`
--
ALTER TABLE `statushistory`
  ADD CONSTRAINT `statushistory_ibfk_1` FOREIGN KEY (`complaint_id`) REFERENCES `complaint` (`complaint_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 22, 2021 at 11:52 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hms`
--

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `did` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `doctorname` varchar(50) NOT NULL,
  `dept` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`did`, `email`, `doctorname`, `dept`) VALUES
(1, 'rashed@gmail', 'Rashed Hasan', 'Cardiologists'),
(2, 'rifat@gmail.com', 'Shahriar Rifat', 'Dermatologists'),
(3, 'dazana@gmail.com', 'Abu Dazana', 'Anesthesiologists'),
(4, 'eshika@gmail', 'Sanjida Eshika', 'Endocrinologists'),
(5, 'sabbir@gmail.com', 'Sabbir', 'Corona');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `pid` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `slot` varchar(50) NOT NULL,
  `disease` varchar(50) NOT NULL,
  `time` time NOT NULL,
  `date` date NOT NULL,
  `dept` varchar(50) NOT NULL,
  `number` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`pid`, `email`, `name`, `gender`, `slot`, `disease`, `time`, `date`, `dept`, `number`) VALUES
(2, 'srabon@gmail.com', 'Srabon', 'Male', 'evening', 'cold', '21:20:00', '2020-02-02', 'ortho11predict', '01974476459'),
(5, 'shohan@gmail.com', 'Shohan', 'Male', 'morning', 'fevr', '18:06:00', '2020-11-18', 'Cardiologists', '01974476459'),
(7, 'anis@gmail.com', 'Anis', 'Male', 'evening', 'cold', '22:18:00', '2020-11-05', 'Dermatologists', '01974476459'),
(8, 'pranto@gmail.com', 'Pranto', 'Male', 'evening', 'cold', '22:18:00', '2020-11-05', 'Dermatologists', '01974476459'),
(9, 'mokles@gmail.com', 'Fahim', 'Male', 'morning', 'cold', '17:27:00', '2020-11-26', 'Anesthesiologists', '01974476459'),
(10, 'anim@gmail.com', 'Anim', 'Male', 'evening', 'fever', '16:25:00', '2020-12-09', 'Cardiologists', '9874589654'),
(15, 'anikah@gmail.com', 'Anikah', 'Female', 'morning', 'corona', '20:42:00', '2021-01-23', 'Anesthesiologists', '01974476459'),
(16, 'aysha@gmail.com', 'Aysha', 'Female', 'evening', 'fever', '15:46:00', '2021-01-31', 'Endocrinologists', '01974476459'),
(17, 'mim@gmail.com', 'Mim', 'Female', 'evening', 'fever', '15:48:00', '2021-01-23', 'Endocrinologists', '01974476459');

--
-- Triggers `patients`
--
DELIMITER $$
CREATE TRIGGER `PatientDelete` 
BEFORE DELETE ON `patients` 
FOR EACH ROW 
  INSERT INTO trigr 
  VALUES(null,OLD.pid,OLD.email,OLD.name,'PATIENT DELETED',NOW())
$$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER `PatientUpdate` 
AFTER UPDATE ON `patients` 
FOR EACH ROW 
  INSERT INTO trigr 
  VALUES(null,NEW.pid,NEW.email,NEW.name,'PATIENT UPDATED',NOW())
$$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER `patientinsertion` 
AFTER INSERT ON `patients` 
FOR EACH ROW 
  INSERT INTO trigr 
  VALUES(null,NEW.pid,NEW.email,NEW.name,'PATIENT INSERTED',NOW())
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `test`
--

CREATE TABLE `test` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `test`
--

INSERT INTO `test` (`id`, `name`, `email`) VALUES
(1, 'Rashed', 'rhs@gmail.COM'),
(2, 'test', 'test@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `trigr`
--

CREATE TABLE `trigr` (
  `tid` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `action` varchar(50) NOT NULL,
  `timestamp` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `trigr`
--

INSERT INTO `trigr` (`tid`, `pid`, `email`, `name`, `action`, `timestamp`) VALUES
(1, 12, 'rashed@gmail.com', 'Rashed', 'PATIENT INSERTED', '2020-12-02 16:35:10'),
(2, 11, 'rashed@gmail.com', 'Rashed', 'PATIENT INSERTED', '2020-12-02 16:37:34'),
(3, 10, 'rashed@gmail.com', 'Rashed', 'PATIENT UPDATED', '2020-12-02 16:38:27'),
(4, 11, 'rashed@gmail.com', 'Rashed', 'PATIENT UPDATED', '2020-12-02 16:38:33'),
(5, 12, 'rashed@gmail.com', 'Rashed', 'Patient Deleted', '2020-12-02 16:40:40'),
(6, 11, 'rashed@gmail.com', 'Rashed', 'PATIENT DELETED', '2020-12-02 16:41:10'),
(7, 13, 'testing@gmail.com', 'testing', 'PATIENT INSERTED', '2020-12-02 16:50:21'),
(8, 13, 'testing@gmail.com', 'testing', 'PATIENT UPDATED', '2020-12-02 16:50:32'),
(9, 13, 'testing@gmail.com', 'testing', 'PATIENT DELETED', '2020-12-02 16:50:57'),
(10, 14, 'anikah@gmail.com', 'Anikah', 'PATIENT INSERTED', '2021-01-22 15:18:09'),
(11, 14, 'anikah@gmail.com', 'Anikah', 'PATIENT UPDATED', '2021-01-22 15:18:29'),
(12, 14, 'anikah@gmail.com', 'Anikah', 'PATIENT DELETED', '2021-01-22 15:41:48'),
(13, 15, 'khushi@gmail.com', 'Khushi', 'PATIENT INSERTED', '2021-01-22 15:43:02'),
(14, 15, 'khushi@gmail.com', 'Khushi', 'PATIENT UPDATED', '2021-01-22 15:43:11'),
(15, 16, 'khushi@gmail.com', 'Khushi', 'PATIENT INSERTED', '2021-01-22 15:43:37'),
(16, 16, 'khushi@gmail.com', 'Khushi', 'PATIENT UPDATED', '2021-01-22 15:43:49'),
(17, 17, 'anikah@gmail.com', 'Anikah', 'PATIENT INSERTED', '2021-01-22 15:44:41'),
(18, 17, 'anikah@gmail.com', 'Anikah', 'PATIENT UPDATED', '2021-01-22 15:44:52'),
(19, 17, 'anikah@gmail.com', 'Anikah', 'PATIENT UPDATED', '2021-01-22 15:44:59');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `usertype` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `usertype`, `email`, `password`) VALUES
(13, 'Rashed', 'Doctor', 'anees@gmail.com', 'pbkdf2:sha256:150000$xAKZCiJG$4c7a7e704708f86659d730565ff92e8327b01be5c49a6b1ef8afdf1c531fa5c3'),
(14, 'Eshika', 'Patient', 'aneeqah@gmail.com', 'pbkdf2:sha256:150000$Yf51ilDC$028cff81a536ed9d477f9e45efcd9e53a9717d0ab5171d75334c397716d581b8'),
(15, 'Fahim', 'Patient', 'khushi@gmail.com', 'pbkdf2:sha256:150000$BeSHeRKV$a8b27379ce9b2499d4caef21d9d387260b3e4ba9f7311168b6e180a00db91f22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`did`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `test`
--
ALTER TABLE `test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trigr`
--
ALTER TABLE `trigr`
  ADD PRIMARY KEY (`tid`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `did` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `test`
--
ALTER TABLE `test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `trigr`
--
ALTER TABLE `trigr`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

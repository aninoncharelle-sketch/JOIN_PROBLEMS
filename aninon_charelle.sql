-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 02, 2026 at 05:06 PM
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
-- Database: `aninon_charelle`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `APPOINTMENT_ID` int(11) NOT NULL,
  `PATIENT_ID` int(11) DEFAULT NULL,
  `DOCTOR_NAME` varchar(50) DEFAULT NULL,
  `APPOINTMENT_DATE` date DEFAULT NULL,
  `STATUS` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`APPOINTMENT_ID`, `PATIENT_ID`, `DOCTOR_NAME`, `APPOINTMENT_DATE`, `STATUS`) VALUES
(201, 101, 'DR. GARCIA', '2025-03-10', 'COMPLETED'),
(202, 102, 'DR. RAMOS', '2025-03-11', 'SCHEDULED'),
(203, 101, 'DR. CRUZ', '2025-03-15', 'SCHEDULED'),
(204, 103, 'DR. GARCIA', '2025-03-18', 'CANCELLED');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `PATIENT_ID` int(11) NOT NULL,
  `PATIENT_NAME` varchar(50) DEFAULT NULL,
  `CITY` varchar(50) DEFAULT NULL,
  `CONTACT_NUMBER` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`PATIENT_ID`, `PATIENT_NAME`, `CITY`, `CONTACT_NUMBER`) VALUES
(101, 'MARIA SANTOS', 'CEBU', '09123456781'),
(102, 'JUAN DELA CRUZ', 'BOHOL', '09123456782'),
(103, 'ANA REYES', 'CEBU', '09123456783'),
(104, 'MARK LOPEZ', 'DUMAGUETE', '09123456784'),
(105, 'CARLA GOMEZ', 'BOHOL', '09123456785');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`APPOINTMENT_ID`),
  ADD KEY `PATIENT_ID` (`PATIENT_ID`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`PATIENT_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`PATIENT_ID`) REFERENCES `patients` (`PATIENT_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 15, 2021 at 08:03 PM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '0192023a7bbd73250516f069df18b500', '2017-05-13 11:18:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `BookingId` int(11) NOT NULL,
  `PackageId` int(11) DEFAULT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `FromDate` varchar(100) DEFAULT NULL,
  `ToDate` varchar(100) DEFAULT NULL,
  `Comment` mediumtext DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL,
  `CancelledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`BookingId`, `PackageId`, `UserEmail`, `FromDate`, `ToDate`, `Comment`, `RegDate`, `status`, `CancelledBy`, `UpdationDate`) VALUES
(14, 1, 'maliksahib568@gmail.com', '2021-09-02', '2021-09-10', 'Nice Tour', '2021-08-26 11:51:53', 0, NULL, NULL),
(15, 6, 'mbilawal456@gmail.com', '2021-11-15', '2021-11-30', 'We wish to enjoy nice tour.', '2021-08-29 04:45:23', 0, NULL, NULL),
(16, 4, 'mimran9860@gmail.com', '2021-11-15', '2021-11-30', 'We wish to enjoy nice tour.', '2021-08-29 06:14:27', 0, NULL, NULL),
(17, 4, 'maliksahib568@gmail.com', '2021-11-15', '2021-11-30', 'We wish to enjoy nice tour.', '2021-08-31 07:37:28', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbookinghotel`
--

CREATE TABLE `tblbookinghotel` (
  `BookingId` int(11) NOT NULL,
  `HotelId` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `FromDate` varchar(100) NOT NULL,
  `ToDate` varchar(100) NOT NULL,
  `BookingDate` datetime NOT NULL DEFAULT current_timestamp(),
  `RoomType` varchar(200) NOT NULL,
  `NofRoom` int(5) NOT NULL,
  `Comment` mediumtext DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `CanceledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblbookinghotel`
--

INSERT INTO `tblbookinghotel` (`BookingId`, `HotelId`, `UserEmail`, `FromDate`, `ToDate`, `BookingDate`, `RoomType`, `NofRoom`, `Comment`, `Status`, `CanceledBy`, `UpdationDate`) VALUES
(1, 3, 'mbilawal456@gmail.com', '2022-01-01', '2022-01-10', '2021-08-29 19:05:28', 'Double Bed', 1, 'Wish to spent somedays in Murree.', 0, NULL, '2021-08-29 19:08:56'),
(2, 5, 'maliksahib568@gmail.com', '2021-10-15', '2021-10-30', '2021-08-31 12:45:02', 'Double Bed', 1, 'Wish to spent somedays in Islamabad.', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblenquiry`
--

CREATE TABLE `tblenquiry` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `MobileNumber` char(12) DEFAULT NULL,
  `Subject` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `Status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblenquiry`
--

INSERT INTO `tblenquiry` (`id`, `FullName`, `EmailId`, `MobileNumber`, `Subject`, `Description`, `PostingDate`, `Status`) VALUES
(5, 'M Bilawal', 'mbilawal456@gmail.com', '0303-4567890', 'K2', 'I want\'s to Know about K2.', '2021-08-26 12:13:10', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblhotel`
--

CREATE TABLE `tblhotel` (
  `HotelId` int(11) NOT NULL,
  `HotelName` varchar(300) NOT NULL,
  `HotelType` varchar(200) NOT NULL,
  `HotelAddress` varchar(300) NOT NULL,
  `HotelPrice` int(11) NOT NULL,
  `HotelFeatures` varchar(500) NOT NULL,
  `HotelDetails` text NOT NULL,
  `HotelImage` varchar(100) NOT NULL,
  `Creationdate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblhotel`
--

INSERT INTO `tblhotel` (`HotelId`, `HotelName`, `HotelType`, `HotelAddress`, `HotelPrice`, `HotelFeatures`, `HotelDetails`, `HotelImage`, `Creationdate`, `UpdationDate`) VALUES
(2, 'Marroitt', '7 Star', 'Lahore City', 50, 'Features & Facilities of Hotel are here', 'Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. ', 'Marriott.jpg', '2021-08-29 14:12:42', '2021-08-29 15:14:46'),
(3, 'Metropole', '7 Star', 'Murree', 70, 'Features & Facilities of Hotel are here', 'Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. ', 'Hotel-Metropole-Murree-view.jpg', '2021-08-29 15:26:31', NULL),
(4, 'Ramada', '7 Star', 'Lahore City', 60, 'Features & Facilities of Hotel are here', 'Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. Details of Hotel are here. ', 'ramada-lahore-gulberg.jpg', '2021-08-29 15:31:23', NULL),
(5, 'Serena Hotel', '7 Star', 'Islamabad', 80, 'Features & Facilities of Hotel are here', 'Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. Here are hotel\'s details. ', 'islamabad-serena-hotel.jpg', '2021-08-29 15:35:07', NULL),
(6, 'Hotel One', '7 Star', 'Fasilabad', 70, 'Features & Facilities of Hotel are here', 'Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. Here are details of Hotel. ', '1-One.jpg', '2021-08-29 15:39:43', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblissues`
--

CREATE TABLE `tblissues` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `Issue` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `AdminRemark` mediumtext DEFAULT NULL,
  `AdminremarkDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblissues`
--

INSERT INTO `tblissues` (`id`, `UserEmail`, `Issue`, `Description`, `PostingDate`, `AdminRemark`, `AdminremarkDate`) VALUES
(9, 'mbilawal456@gmail.com', 'Other', 'Sir, There were four seats', '2021-08-29 05:53:01', 'Okay! Done.', '2021-08-29 05:55:06'),
(10, NULL, NULL, NULL, '2021-08-29 06:11:52', NULL, NULL),
(11, NULL, NULL, NULL, '2021-08-30 07:25:02', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `type` varchar(255) DEFAULT '',
  `detail` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `type`, `detail`) VALUES
(1, 'terms', '										<p align=\"justify\"><span style=\"font-size: small;\">Terms and conditions are here</span></p>\r\n										'),
(2, 'privacy', '<span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga. Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur a sapiente delectus, ut aut reiciendis voluptatibus maiores alias consequatur aut perferendis doloribus asperiores repellat</span>'),
(3, 'aboutus', '<div style=\"text-align: justify;\"><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px;\">We Serve our customers the best.</span></div>'),
(11, 'contact', '										<div style=\"text-align: justify;\"><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; font-weight: bold;\">Email : <span style=\"text-decoration-line: underline;\">tourandtravels123@gmail.com</span></span></div><div style=\"text-align: justify;\"><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; font-weight: bold;\">Contact No&nbsp; : 0302-3456788</span></div>\r\n										');

-- --------------------------------------------------------

--
-- Table structure for table `tbltourpackages`
--

CREATE TABLE `tbltourpackages` (
  `PackageId` int(11) NOT NULL,
  `PackageName` varchar(200) DEFAULT NULL,
  `PackageType` varchar(150) DEFAULT NULL,
  `PackageLocation` varchar(100) DEFAULT NULL,
  `PackagePrice` int(11) DEFAULT NULL,
  `PackageFetures` varchar(255) DEFAULT NULL,
  `PackageDetails` mediumtext DEFAULT NULL,
  `PackageImage` varchar(100) DEFAULT NULL,
  `Creationdate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbltourpackages`
--

INSERT INTO `tbltourpackages` (`PackageId`, `PackageName`, `PackageType`, `PackageLocation`, `PackagePrice`, `PackageFetures`, `PackageDetails`, `PackageImage`, `Creationdate`, `UpdationDate`) VALUES
(2, 'Derawer Tour', 'General', 'Cholistan', 100, 'Pick & Drop', 'This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details This is package details', 'gettyimages-1064335564-612x612.jpg', '2017-05-13 15:24:26', '2021-08-29 09:54:15'),
(3, 'Hunza Valley', 'Family', 'Muree', 200, 'All Features', 'Sample Text for testing.', 'Beautiful-places-in-Pakistan-Hunza-Valley-undefinedGetty-CanvaPro.jpg', '2017-05-13 16:00:58', '2021-08-26 04:18:04'),
(4, 'Sawat Valley', 'Family and Couple', 'AJK', 170, 'Package Features', 'This is package details This is package details This is package details This is package details This is package details This is package details', 'Beautiful-places-in-Pakistan-Swat-Valley-KhwajaSaeedGetty-CanvaPro.jpg', '2017-05-13 22:39:37', '2021-08-26 04:25:15'),
(5, 'Phandar-Valley', 'General', 'Pakistan', 300, 'Package Features', 'Package details Package details Package details Package details Package details Package details Package details Package details Package details Package details Package details ', 'Beautiful-places-in-Pakistan-Phandar-Valley-WernBkkGetty-CanvaPro.jpg', '2017-05-13 22:42:10', '2021-08-26 04:29:20'),
(6, 'Naltar-Valley-lake', 'Family and Couple', 'Pakistan', 500, 'Package Features', 'This is Package details This is Package details This is Package details This is Package details This is Package details This is Package details This is Package details This is Package details This is Package details ', 'Beautiful-places-in-Pakistan-Naltar-Valley-lake-MolviDSLRGetty-CanvaPro.jpg', '2017-05-14 08:01:08', '2021-08-26 04:32:53'),
(7, 'Naran Kaghan', 'Family', 'Muree', 150, 'Pick & Drop', 'This is package details', 'narankaghan.jpg', '2021-08-26 03:53:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbltravel`
--

CREATE TABLE `tbltravel` (
  `TravelId` int(11) NOT NULL,
  `TravelName` varchar(255) NOT NULL,
  `TravelType` varchar(200) NOT NULL,
  `VehicalNumber` varchar(100) NOT NULL,
  `TravelFromto` varchar(400) NOT NULL,
  `TravelAddress` varchar(500) NOT NULL,
  `TravelPrice` int(11) NOT NULL,
  `TravelFeatures` varchar(400) NOT NULL,
  `TravelDetails` text NOT NULL,
  `TravelImage` varchar(100) NOT NULL,
  `Creationdate` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbltravel`
--

INSERT INTO `tbltravel` (`TravelId`, `TravelName`, `TravelType`, `VehicalNumber`, `TravelFromto`, `TravelAddress`, `TravelPrice`, `TravelFeatures`, `TravelDetails`, `TravelImage`, `Creationdate`, `UpdationDate`) VALUES
(1, 'Honda Civic', 'Car', 'BRL 2345', 'Bahawalpur - Lahore', 'TATMS point, city BWP', 50, 'Features of Honda Civic\'s', 'This is only for family.', 'Honda-Civic-PNG-Photo.png', '2021-08-27 12:54:46', '2021-08-28 09:24:10'),
(2, 'Land Cruiser', 'Car', 'LHR 5678', 'Bahawalpur - Islambad', 'T&TMS point, city BWP', 100, 'Features of Land Cruiser', 'This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser. This is details of Land Cruiser.\r\nThis is details of Land Cruiser.\r\nThis is details of Land Cruiser.\r\nThis is details of Land Cruiser.', 'land-cruiser.png', '2021-08-27 17:22:55', '2021-08-28 09:24:52'),
(3, 'SCANIA', 'Bus', 'SCA 7890', 'Lahore - Islambad', 'T&TMS point, city Lahore', 20, 'Full features & facilities', 'This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. This is details of SCANIA\'s bus. ', '45-seater-bus-hire-jaipur.jpg', '2021-08-28 09:04:02', '2021-08-28 09:25:34'),
(4, 'Royal Way', 'Bus', 'RYL 2030', 'Islamabad - Karachi', 'T&TMS point, city Islamabad', 100, 'Full features & facilities', 'This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. This is Royal Way details. ', '6w3o4gti-900.jpg', '2021-08-28 09:43:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbltravelbooking`
--

CREATE TABLE `tbltravelbooking` (
  `BookingId` int(11) NOT NULL,
  `TravelId` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `BookingDate` datetime NOT NULL DEFAULT current_timestamp(),
  `TravelDateTime` varchar(200) NOT NULL,
  `NumSeat` int(3) DEFAULT NULL,
  `Comment` varchar(400) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `CanceledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbltravelbooking`
--

INSERT INTO `tbltravelbooking` (`BookingId`, `TravelId`, `UserEmail`, `BookingDate`, `TravelDateTime`, `NumSeat`, `Comment`, `Status`, `CanceledBy`, `UpdationDate`) VALUES
(1, 4, 'maliksahib568@gmail.com', '2021-08-28 13:50:02', '2021-08-30T18:30', 2, 'Wish to good travel', 0, NULL, NULL),
(2, 2, 'mbilawal456@gmail.com', '2021-08-29 09:47:42', '2021-09-10T10:00', 4, 'Wish to good travel', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `MobileNumber` char(11) DEFAULT NULL,
  `EmailId` varchar(70) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `MobileNumber`, `EmailId`, `Password`, `RegDate`, `UpdationDate`) VALUES
(1, 'Imtiaz', '03036758568', 'maliksahib568@gmail.com', '07a5cef559fd0d907afc6e963a057536', '2021-08-21 10:38:17', '2021-08-26 11:05:43'),
(12, 'M Bilawal', '03034567890', 'mbilawal456@gmail.com', 'efd398f9c21a334f1c3940de1862d5e8', '2021-08-26 11:37:23', NULL),
(14, 'M Imran', '03234567890', 'mimran9860@gmail.com', '48f9921fa83f03b62f3f52e36356cd8c', '2021-08-29 06:11:52', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexes for table `tblbookinghotel`
--
ALTER TABLE `tblbookinghotel`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexes for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblhotel`
--
ALTER TABLE `tblhotel`
  ADD PRIMARY KEY (`HotelId`);

--
-- Indexes for table `tblissues`
--
ALTER TABLE `tblissues`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  ADD PRIMARY KEY (`PackageId`);

--
-- Indexes for table `tbltravel`
--
ALTER TABLE `tbltravel`
  ADD PRIMARY KEY (`TravelId`);

--
-- Indexes for table `tbltravelbooking`
--
ALTER TABLE `tbltravelbooking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `EmailId` (`EmailId`),
  ADD KEY `EmailId_2` (`EmailId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tblbookinghotel`
--
ALTER TABLE `tblbookinghotel`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblhotel`
--
ALTER TABLE `tblhotel`
  MODIFY `HotelId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tblissues`
--
ALTER TABLE `tblissues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  MODIFY `PackageId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbltravel`
--
ALTER TABLE `tbltravel`
  MODIFY `TravelId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbltravelbooking`
--
ALTER TABLE `tbltravelbooking`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

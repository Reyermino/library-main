-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2025 at 05:00 PM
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
-- Database: `library_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `author` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `total_copies` int(11) NOT NULL DEFAULT 1,
  `available_copies` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `category`, `total_copies`, `available_copies`, `created_at`) VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 5, 4, '2025-11-07 00:34:07'),
(2, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 3, 2, '2025-11-07 00:34:07'),
(3, '1984', 'George Orwell', 'Dystopian', 4, 1, '2025-11-07 00:34:07'),
(4, 'Pride and Prejudice', 'Jane Austen', 'Romance', 2, 0, '2025-11-07 00:34:07'),
(5, 'The Catcher in the Rye', 'J.D. Salinger', 'Fiction', 3, 2, '2025-11-07 00:34:07'),
(6, 'Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 'Fantasy', 6, 3, '2025-11-07 00:34:07'),
(7, 'The Lord of the Rings', 'J.R.R. Tolkien', 'Fantasy', 4, 2, '2025-11-07 00:34:07'),
(8, 'Dune', 'Frank Herbert', 'Science Fiction', 5, 2, '2025-11-07 00:34:07');

-- --------------------------------------------------------

--
-- Table structure for table `borrow_records`
--

CREATE TABLE `borrow_records` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `status` enum('Pending','Approved','Return_Requested','Returned','Rejected','Overdue') DEFAULT 'Pending',
  `borrow_date` datetime DEFAULT current_timestamp(),
  `due_date` datetime DEFAULT NULL,
  `return_date` datetime DEFAULT NULL,
  `return_requested_date` datetime DEFAULT NULL,
  `borrow_purpose` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrow_records`
--

INSERT INTO `borrow_records` (`id`, `user_id`, `book_id`, `status`, `borrow_date`, `due_date`, `return_date`, `return_requested_date`, `borrow_purpose`) VALUES
(1, 7, 3, 'Returned', '2025-12-08 20:31:28', '2025-12-22 20:33:08', '2025-12-08 20:34:18', '2025-12-08 20:33:39', 'please'),
(2, 7, 8, 'Returned', '2025-12-08 20:41:15', '2025-12-22 20:41:40', '2025-12-08 22:17:09', '2025-12-08 22:16:49', 'please'),
(3, 7, 1, 'Returned', '2025-12-08 22:26:42', '2025-12-22 22:27:33', '2025-12-08 23:22:21', '2025-12-08 22:32:55', 'a'),
(4, 7, 5, 'Return_Requested', '2025-12-08 22:34:28', '2025-12-22 23:22:19', NULL, '2025-12-08 23:23:20', 'a'),
(5, 7, 6, 'Returned', '2025-12-08 22:34:47', '2025-12-22 23:10:06', '2025-12-08 23:22:21', '2025-12-08 23:21:49', 'a'),
(6, 7, 3, 'Approved', '2025-12-08 23:34:15', '2025-12-22 23:34:44', NULL, NULL, 'to learn this'),
(7, 7, 7, 'Approved', '2025-12-08 23:38:36', '2025-12-22 23:38:54', NULL, NULL, 'asw'),
(8, 7, 8, 'Approved', '2025-12-08 23:47:12', '2025-12-22 23:47:29', NULL, NULL, 'a'),
(9, 7, 1, 'Approved', '2025-12-08 23:55:54', '2025-12-22 23:56:10', NULL, NULL, 'a'),
(10, 7, 6, 'Approved', '2025-12-08 23:58:13', '2025-12-22 23:58:33', NULL, NULL, 'a');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 'User Leizel Orgasa has requested to return the book \'Cinderella\'', 1, '2025-11-17 08:46:27'),
(2, 1, 'User Aira Lomerio has requested to return the book \'Cinderella\'', 1, '2025-11-17 11:14:38'),
(3, 1, 'User Leizel Orgasa has requested to return the book \'Harry Potter and the Sorcerer\'s Stone\'', 1, '2025-11-17 11:21:45'),
(4, 1, 'User Leizel Orgasa has requested to return the book \'Dune\'', 1, '2025-11-17 11:21:46'),
(5, 1, 'User Leizel Orgasa has requested to return the book \'1984\'', 1, '2025-11-17 11:21:48'),
(6, 1, 'User Leizel Orgasa has requested to return the book \'Pride and Prejudice\'', 1, '2025-11-17 12:02:12'),
(7, 1, 'User Leizel Orgasa has requested to return the book \'Harry Potter and the Sorcerer\'s Stone\'', 1, '2025-11-17 12:03:38'),
(8, 1, 'User Rey Ermino has requested to return the book \'Dune\'', 1, '2025-11-21 11:44:10'),
(9, 1, 'User Rey Ermino has requested to return the book \'Pride and Prejudice\'', 1, '2025-11-26 03:18:55'),
(10, 1, 'User Rey Ermino has requested to return the book \'The Catcher in the Rye\'', 1, '2025-12-04 10:21:26'),
(11, 1, 'User Rey Ermino has requested to return the book \'The Great Gatsby\'', 1, '2025-12-04 12:36:13'),
(12, 1, 'User Karl Nicko Alondra requested to return \'1984\'', 1, '2025-12-08 12:33:39'),
(13, 1, 'Karl Nicko Alondra requested to return \'Dune\'', 1, '2025-12-08 14:16:49'),
(14, 1, 'User Karl Nicko Alondra requested to return \'The Great Gatsby\'', 1, '2025-12-08 14:32:55'),
(15, 7, 'Your borrow request for book #6 has been approved. Due in 14 days.', 1, '2025-12-08 15:10:06'),
(16, 1, 'User Karl Nicko Alondra requested to return \'Harry Potter and the Sorcerer\'s Stone\'', 0, '2025-12-08 15:21:49'),
(17, 7, 'Your borrow request for book #5 has been approved. Due in 14 days.', 0, '2025-12-08 15:22:19'),
(18, 1, 'User Karl Nicko Alondra requested to return \'The Catcher in the Rye\'', 0, '2025-12-08 15:23:20'),
(19, 1, 'User #7 requested to borrow \'1984\'', 0, '2025-12-08 15:34:15'),
(20, 7, 'Your borrow request for book #3 has been approved. Due in 14 days.', 0, '2025-12-08 15:34:44'),
(21, 1, 'User #7 requested to borrow \'The Lord of the Rings\'', 0, '2025-12-08 15:38:36'),
(22, 7, 'Your borrow request for book #7 has been approved. Due in 14 days.', 0, '2025-12-08 15:38:54'),
(23, 1, 'User #7 requested to borrow \'Dune\'', 0, '2025-12-08 15:47:12'),
(24, 7, 'Your borrow request for book #8 has been approved. Due in 14 days.', 0, '2025-12-08 15:47:29'),
(25, 1, 'User #7 requested to borrow \'The Great Gatsby\'', 0, '2025-12-08 15:55:54'),
(26, 7, 'Your borrow request for book #1 has been approved. Due in 14 days.', 0, '2025-12-08 15:56:10'),
(27, 1, 'User #7 requested to borrow \'Harry Potter and the Sorcerer\'s Stone\'', 0, '2025-12-08 15:58:13'),
(28, 7, 'Your borrow request for book #6 has been approved. Due in 14 days.', 0, '2025-12-08 15:58:33');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Admin User', 'admin@library.com', '$2y$10$4aAEtw7oNQKf9NENAEcmWOMxf6fqSgWDsssd7xZiOrXlbV2FZFt5W', 'admin', '2025-11-07 00:34:07'),
(2, 'Leizel Orgasa', 'leizel@gmail.com', '$2y$10$IbhRRepWodAMztWQLPAHwOTl9/EgEDsxm3wBATfhMVtXHVcIE5LqK', 'user', '2025-11-07 03:05:40'),
(3, 'rey', 'rey@example.com', '$2y$10$g46q3612bJ3FqmUfX01yTevmvcnsInO89NjJ1kYSmWUUpwRvpxwQG', 'user', '2025-11-17 08:23:01'),
(4, 'Aira Lomerio', 'airalomerio@gmail.com', '$2y$10$qVrRlU3f9qttvTgYAA8OcepFG8U2zAwkLJFTN3QcmjK6Ar2cybzn2', 'user', '2025-11-17 11:11:55'),
(5, 'Rey Ermino', 'reyermino@gmail.com', '$2y$10$lsekXPilWgvr9aD0gf62W.rlmfHnNwom3jwfouCIyIL/B1bnOAtaa', 'user', '2025-11-21 11:43:20'),
(6, 'Draven', 'draven@gmail.com', '$2y$10$qAK54V/XGiorKXEbry6PAuzyad3AWeFmkQHRgypk.6vUT5hqPmMnK', 'user', '2025-12-05 00:23:51'),
(7, 'Karl Nicko Alondra', 'eroscodex@gmail.com', '$2y$10$iFK/zrCdD9dxjdbKz84bO.JPfkpFEEQHzvP.6GhxAb6s67QDRwFDW', 'user', '2025-12-08 12:13:21');

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `status` enum('approve','reject','pending') DEFAULT 'pending',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `borrow_records`
--
ALTER TABLE `borrow_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `book_id` (`book_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `borrow_records`
--
ALTER TABLE `borrow_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `borrow_records`
--
ALTER TABLE `borrow_records`
  ADD CONSTRAINT `borrow_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `borrow_records_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

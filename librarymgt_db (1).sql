-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 29, 2026 at 05:18 PM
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
-- Database: `librarymgt_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `author`
--

CREATE TABLE `author` (
  `Author_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Author_Fname` varchar(50) NOT NULL,
  `Author_Lname` varchar(50) NOT NULL,
  `Country` varchar(40) NOT NULL,
  `Biography` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `author`
--

INSERT INTO `author` (`Author_ID`, `Author_Fname`, `Author_Lname`, `Country`, `Biography`) VALUES
(1, 'William', 'Shakespeare', 'England', 'English Playwright and poet known for Romeo and Juliet'),
(2, 'Chinua', 'Achebe', 'Nigeria', 'Nigerian novelist known for Things fall Apart.'),
(3, 'George', 'Orwell', 'England', 'English write known for Animal Farm'),
(4, 'Jane', 'Austen', 'England', 'English Novelist known for Pride and Prejudice'),
(5, 'Charles', 'Dickson', 'England', 'English Novelist known for Oliver Twist'),
(6, 'J.R.R', 'Tolkien', 'England', 'Author of the Lord of the Rings'),
(7, 'Wole', 'Soyinka', 'Nigeria', 'Nigeria Playwright poet and Nobel Prize winner'),
(8, 'J.K.', 'Rowling', 'England', 'British author known for the Harry Potter series'),
(9, 'Harper', 'Lee', 'USA', 'American novelist known for to kill a mockingbird'),
(10, 'Thomas', 'Cormen', 'USA', 'American computer scientist and co-author of introduction to Algorithms.'),
(11, 'Brian', 'Kernighan', 'Canada', 'Canadian Computer scientist and co-author of The C Programming Language.'),
(12, 'Dennis', 'Ritchie', 'USA', 'American computer scientist and co-creator of the C programming language.'),
(13, 'Francis', 'Fitzgerald', 'USA', 'American novelist known for the Great Gatsby'),
(14, 'Robert', 'Martin', 'USA', 'American software engineer known for clean code');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `Book_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `ISBN` varchar(30) NOT NULL,
  `Title` varchar(120) NOT NULL,
  `Edition` varchar(30) NOT NULL,
  `Publication_Year` smallint(6) NOT NULL,
  `Subject` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`Book_ID`, `ISBN`, `Title`, `Edition`, `Publication_Year`, `Subject`) VALUES
(1, '9780141439518', 'Pride and Prejudice', '1st', 1813, 'Literature'),
(2, '9780439139601', 'Harry Potter and the Goblet of Fire', '1st', 2000, 'Fantasy'),
(3, '9780061120084', 'To kill a Mockingbird', '1st', 1960, 'Fiction'),
(4, '9780262033848', 'Introduction to Algorithms', '3rd', 2009, 'Computer Science'),
(5, '9780131103627', 'The C Programming Language', '2nd', 1988, 'Programming'),
(6, '9780385474542', 'Things Fall Apart', '1st', 1958, 'African Literature'),
(7, '9780451524935', '1984', 'Reprint', 1949, 'Dystopian Fiction'),
(8, '9780743273565', 'The Great Gatsby', 'Reprint', 1925, 'Classic Literature'),
(9, '97801040449136', 'Othello', '1st', 1603, 'Drama'),
(10, '9780132350884', 'Clean Code', '1st', 2008, 'Software Engineering');

-- --------------------------------------------------------

--
-- Table structure for table `book_author`
--

CREATE TABLE `book_author` (
  `Book_ID` int(11) NOT NULL,
  `Author_ID` int(11) NOT NULL,
  `Author_Role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_author`
--

INSERT INTO `book_author` (`Book_ID`, `Author_ID`, `Author_Role`) VALUES
(1, 4, 'Author'),
(2, 8, 'Original Author'),
(3, 9, 'Author'),
(4, 10, 'Co-author'),
(5, 11, 'Co-author'),
(5, 12, 'Co-author'),
(6, 2, 'Author'),
(7, 3, 'Author'),
(8, 13, 'Author'),
(9, 1, 'Playwright'),
(10, 14, 'Author');

-- --------------------------------------------------------

--
-- Table structure for table `book_copy`
--

CREATE TABLE `book_copy` (
  `Copy_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Book_ID` int(11) NOT NULL,
  `Accession_No` varchar(30) NOT NULL,
  `Date_Acquired` date NOT NULL,
  `Copy_Status` varchar(20) NOT NULL,
  `Shelf_Location` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_copy`
--

INSERT INTO `book_copy` (`Copy_ID`, `Book_ID`, `Accession_No`, `Date_Acquired`, `Copy_Status`, `Shelf_Location`) VALUES
(21, 1, 'ACC-001', '2026-01-15', 'Available', 'A1'),
(22, 1, 'ACC-002', '2026-01-15', 'Borrowed', 'A1'),
(23, 2, 'ACC-003', '2026-01-20', 'Available', 'A2'),
(24, 2, 'ACC-004', '2026-01-20', 'Available', 'A2'),
(25, 3, 'ACC-005', '2026-02-05', 'Available', 'A3'),
(26, 3, 'ACC-006', '2026-02-05', 'Borrowed', 'A3'),
(27, 4, 'ACC-007', '2026-02-15', 'Available', 'B1'),
(28, 4, 'ACC-008', '2026-02-15', 'Available', 'B1'),
(29, 5, 'ACC-009', '2026-03-01', 'Borrowed', 'B2'),
(30, 5, 'ACC-010', '2026-03-01', 'Available', 'B2'),
(31, 6, 'ACC-011', '2026-03-10', 'Available', 'B3'),
(32, 6, 'ACC-012', '2026-03-10', 'Available', 'B3'),
(33, 7, 'ACC-013', '2026-04-01', 'Available', 'C1'),
(34, 7, 'ACC-014', '2026-04-01', 'Borrowed', 'C1'),
(35, 8, 'ACC-015', '2026-04-12', 'Available', 'C2'),
(36, 8, 'ACC-016', '2026-04-12', 'Available', 'C2'),
(37, 9, 'ACC-017', '2026-05-05', 'Available', 'C3'),
(38, 9, 'ACC-018', '2026-05-05', 'Borrowed', 'C3'),
(39, 10, 'ACC-019', '2026-05-15', 'Available', 'D1'),
(40, 10, 'ACC-020', '2026-05-15', 'Available', 'D1');

-- --------------------------------------------------------

--
-- Table structure for table `fine`
--

CREATE TABLE `fine` (
  `Fine_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Loan_ID` int(11) NOT NULL,
  `Fine_Date` date NOT NULL,
  `Fine_Amount` decimal(12,3) NOT NULL,
  `Payment_Status` varchar(30) NOT NULL,
  `Payment_Date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fine`
--

INSERT INTO `fine` (`Fine_ID`, `Loan_ID`, `Fine_Date`, `Fine_Amount`, `Payment_Status`, `Payment_Date`) VALUES
(1, 2, '2026-09-20', 6.000, 'Paid', '2026-09-22'),
(2, 4, '2026-09-25', 6.000, 'Unpaid', NULL),
(3, 5, '2026-09-29', 10.000, 'Paid', '2026-10-01'),
(4, 9, '2026-10-12', 6.000, 'Unpaid', NULL),
(5, 11, '2026-10-26', 14.000, 'Paid', '2026-10-28');

-- --------------------------------------------------------

--
-- Table structure for table `librarian`
--

CREATE TABLE `librarian` (
  `Librarian_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Lib_Fname` varchar(50) NOT NULL,
  `Lib_Lname` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Lib_Phone` varchar(30) NOT NULL,
  `Hire_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `librarian`
--

INSERT INTO `librarian` (`Librarian_ID`, `Lib_Fname`, `Lib_Lname`, `Email`, `Lib_Phone`, `Hire_Date`) VALUES
(1, 'James', 'Anderson', 'james3@officialufv.library.com', '6045550231', '2022-03-15'),
(2, 'Linda', 'Taylor', 'LindaT@officialufv.library.com', '7785421048', '2023-06-10'),
(3, 'Robert', 'Clark', 'Robertcc@officialufv.library.com', '6084932845', '2021-09-20'),
(4, 'Patricia', 'Lewis', 'Lewispa@officialufv.library.com', '6045550204', '2024-01-08'),
(5, 'Samuel', 'Walker', 'samuelwalker@officialufv.library.com', '6052744099', '2025-04-12');

-- --------------------------------------------------------

--
-- Table structure for table `loan`
--

CREATE TABLE `loan` (
  `Loan_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Member_ID` int(11) NOT NULL,
  `Copy_ID` int(11) NOT NULL,
  `Librarian_ID` int(11) NOT NULL,
  `Borrow_Date` date NOT NULL,
  `Due_Date` date NOT NULL,
  `Return_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loan`
--

INSERT INTO `loan` (`Loan_ID`, `Member_ID`, `Copy_ID`, `Librarian_ID`, `Borrow_Date`, `Due_Date`, `Return_Date`) VALUES
(1, 1, 22, 1, '2026-09-01', '2026-09-15', '2026-09-12'),
(2, 4, 24, 2, '2026-09-03', '2026-09-17', '2026-09-20'),
(3, 2, 26, 3, '2026-09-05', '2026-09-19', '2026-09-18'),
(4, 7, 27, 4, '2026-09-08', '2026-09-22', '2026-09-25'),
(5, 3, 34, 5, '2026-09-10', '2026-09-24', '2026-09-29'),
(6, 6, 31, 1, '2026-09-12', '2026-09-26', '2026-09-25'),
(7, 9, 37, 2, '2026-09-15', '2026-09-29', '2026-09-28'),
(8, 1, 23, 3, '2026-09-20', '2026-10-04', '2026-10-02'),
(9, 5, 35, 4, '2026-09-25', '2026-10-09', '2026-10-12'),
(10, 8, 36, 5, '2026-09-28', '2026-10-12', '2026-10-10'),
(11, 10, 40, 1, '2026-10-05', '2026-10-19', '2026-10-26'),
(12, 2, 29, 2, '2026-10-10', '2026-10-24', '2026-10-22'),
(13, 4, 25, 3, '2026-10-15', '2026-10-29', '2026-10-27');

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `Member_ID` int(11) NOT NULL COMMENT 'PRIMARYKEY',
  `Member_Fname` varchar(50) NOT NULL,
  `Member_Lname` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Member_phoneno` varchar(30) NOT NULL,
  `Registration_Date` date NOT NULL,
  `Membership_Status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`Member_ID`, `Member_Fname`, `Member_Lname`, `Email`, `Member_phoneno`, `Registration_Date`, `Membership_Status`) VALUES
(1, 'Chika', 'Udaigwe', 'udaigwepaul@gmail.com', '7789875658', '2026-05-10', 'Active'),
(2, 'Solomon', 'Babatunde', 'Solomon2#@gmail.com', '6045550102', '2026-05-15', 'Active'),
(3, 'Mary', 'Johnson', 'Mary225@gmail.com', '6045671236', '2026-06-01', 'Inactive'),
(4, 'Fred', 'Brown', 'fredbrows@gmail.com', '6874567731', '2026-06-12', 'Active'),
(5, 'Sarah', 'Williams', 'sarahsnow23@gmail.com', '7342587188', '2026-07-05', 'Suspended'),
(6, 'Bright', 'Davis', 'Brightdoe@gmail.com', '6045583561', '2026-07-12', 'Active'),
(7, 'Grace', 'Wilson', 'graccywil@gmail.com', '6045550107', '2026-07-20', 'Active'),
(8, 'Victor', 'Fidekion', 'victorfid@gmail.com', '7789874583', '2026-08-01', 'Inactive'),
(9, 'Esther', 'Moore', 'mesther@gmail.com', '6045630109', '2026-08-10', 'Active'),
(10, 'Peter', 'Connor', 'peterConnor24$@gmail.com', '6045561023', '2026-08-15', 'Active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `author`
--
ALTER TABLE `author`
  ADD PRIMARY KEY (`Author_ID`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`Book_ID`),
  ADD UNIQUE KEY `ISBN` (`ISBN`);

--
-- Indexes for table `book_author`
--
ALTER TABLE `book_author`
  ADD PRIMARY KEY (`Book_ID`,`Author_ID`),
  ADD KEY `fk_book_author_author` (`Author_ID`);

--
-- Indexes for table `book_copy`
--
ALTER TABLE `book_copy`
  ADD PRIMARY KEY (`Copy_ID`),
  ADD UNIQUE KEY `Accession_No` (`Accession_No`),
  ADD KEY `BOOKID` (`Book_ID`);

--
-- Indexes for table `fine`
--
ALTER TABLE `fine`
  ADD PRIMARY KEY (`Fine_ID`),
  ADD UNIQUE KEY `LOANID` (`Loan_ID`);

--
-- Indexes for table `librarian`
--
ALTER TABLE `librarian`
  ADD PRIMARY KEY (`Librarian_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `loan`
--
ALTER TABLE `loan`
  ADD PRIMARY KEY (`Loan_ID`),
  ADD KEY `MEMBERID` (`Member_ID`),
  ADD KEY `COPYID` (`Copy_ID`),
  ADD KEY `LIBRARIANID` (`Librarian_ID`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`Member_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `author`
--
ALTER TABLE `author`
  MODIFY `Author_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `Book_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `book_copy`
--
ALTER TABLE `book_copy`
  MODIFY `Copy_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `fine`
--
ALTER TABLE `fine`
  MODIFY `Fine_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `librarian`
--
ALTER TABLE `librarian`
  MODIFY `Librarian_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `loan`
--
ALTER TABLE `loan`
  MODIFY `Loan_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `Member_ID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PRIMARYKEY', AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `book_author`
--
ALTER TABLE `book_author`
  ADD CONSTRAINT `fk_book_author_author` FOREIGN KEY (`Author_ID`) REFERENCES `author` (`Author_ID`),
  ADD CONSTRAINT `fk_book_author_book` FOREIGN KEY (`Book_ID`) REFERENCES `book` (`Book_ID`);

--
-- Constraints for table `book_copy`
--
ALTER TABLE `book_copy`
  ADD CONSTRAINT `fk_book_copy_book` FOREIGN KEY (`Book_ID`) REFERENCES `book` (`Book_ID`);

--
-- Constraints for table `fine`
--
ALTER TABLE `fine`
  ADD CONSTRAINT `fk_fine_loan` FOREIGN KEY (`Loan_ID`) REFERENCES `loan` (`Loan_ID`);

--
-- Constraints for table `loan`
--
ALTER TABLE `loan`
  ADD CONSTRAINT `fk_copy_copy` FOREIGN KEY (`Copy_ID`) REFERENCES `book_copy` (`Copy_ID`),
  ADD CONSTRAINT `fk_loan_librarian` FOREIGN KEY (`Librarian_ID`) REFERENCES `librarian` (`Librarian_ID`),
  ADD CONSTRAINT `fk_member_member` FOREIGN KEY (`Member_ID`) REFERENCES `member` (`Member_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

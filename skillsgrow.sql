-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 30, 2026 at 12:09 PM
-- Server version: 10.5.29-MariaDB
-- PHP Version: 8.4.20

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skillsgrow`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us`
--

CREATE TABLE `about_us` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_us`
--

INSERT INTO `about_us` (`id`, `title`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Education coaching and Learning type Since 2024', '<p>At <a href=\"https://skillsgrow.co.in/\">SkillsGrow Training Institute</a>, we are committed to empowering individuals with industry-relevant skills that lead to real career growth. Located in the heart of Delhi NCR, SkillsGrow has rapidly become one of the most trusted names in professional training, offering high-quality courses in Digital Marketing.<br>Established with a mission to fill the void between theoretical learning and business requirements, SkillsGrow offers practical, experiential training crafted by experts and taught by experienced professionals. Our objective is to equip students, job seekers, entrepreneurs, and working professionals in converting their potential into performance through quality learning, mentoring, and placement support.&nbsp;</p>', 'abouts/wJLu5XNTXX0yNfpHhLkFfClqIZmVUIHc9B0yGGCi.jpg', 1, '2025-12-03 06:48:50', '2026-01-14 13:33:19'),
(2, 'Why SkillsGrow?', '<p>Industry-Specific Curriculum: Our all courses are designed according to the current trends, tools, and technologies that are required by industry leaders. Certified Mentors: Learn from industry experts with years of experience and certifications from platforms such as Google, Meta, and HubSpot. Live Projects &amp; Case Studies: We think by doing. Gain practical experience through live projects that simulate real job roles.<br>Placement Support: With more than 300+ recruitment partners in India, we ensure 100% placement support such as resume preparation, interview guidance, and direct job referrals. Accessible Learning Options: Opt for classroom, weekend, or online batches that are convenient for your schedule without a compromise on learning quality. Reasonable Fee Structure: Good education should not be expensive. We have competitive fees along with EMI options for easy affordability.</p>', 'abouts/QxYCMObq1uw1hEy2yhLjtRMSmcG0562tVyWEBq13.webp', 1, '2025-12-03 06:53:56', '2026-01-14 13:20:02');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `sub_title`, `description`, `image`, `order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'In-Depth Basic Digital Marketing Course for 3 Months', 'Basic in Digital Marketing', 'Develop digital marketing skills and knowledge through hands-on training, live projects, and case studies. Learn comprehensive information about SEO, paid advertising, social media, analytics, content strategy, and AI-based marketing tools to keep up with the competition and remain career-relevant.', 'banners/vj7ULtLVr7bQzVvs0GdU5yoy6Xn144uEuOanNCnC.webp', 1, 1, '2025-12-03 05:05:12', '2026-02-19 11:36:24'),
(4, 'From Strategy to Scale: Digital Marketing Mastery in 6 Months', 'Master in Digital Marketing', 'Such advanced, end-to-end digital marketing skills are provided through practical, real case-study projects. Acquire 30+ industry tools, sophisticated advertising, analytics, AI-based strategies, and brand-building expertise to manage entire digital campaigns and compete on an international level.', 'banners/G0ZdEJpSc3psKQh0hO7N6tMURWgON07FbyoGgGd2.webp', 2, 1, '2025-12-29 12:36:37', '2025-12-29 12:36:37'),
(5, '6-Month Weekend Digital Marketing Training Program', 'Weekend Digital Marketing Course', 'It is a weekend program created to fit the working professional and student who will have the flexibility, as well as practical projects and actual campaigns. Master the hands-on skills of search engine optimization, paid advertising, social media, analytics, and AI tools, and advance your career without compromising on work on weekdays.', 'banners/ttwI7vZAP0AtB8wO3RmibanVtCt50HUvRg6C3LJg.webp', 3, 1, '2025-12-29 12:37:14', '2026-01-06 11:31:10'),
(6, 'Your 6-Month Journey to Web Design Mastery', 'Web Designing', 'Complete a professional web design in 6 months, working on projects and live case studies. Learn HTML, CSS, JavaScript, responsive design, user interface/user experience, and modern software, such as Figma. Develop a portfolio, become more creative, and prepare to work as a web designer, front-end designer, or UI/UX designer.', 'banners/G45YLKZxt2RzlnRf0lpLttrBdSslLtAHtP9h2Sea.webp', 4, 1, '2025-12-29 12:37:49', '2025-12-29 12:37:49'),
(7, 'From Code to Live Websites — PHP in 6 Months', 'PHP: Web Development', 'When it comes to learning how to build a backend web application, study and work on projects within 6 months. Learn the basics of PHP, MySQL, OOP, MVC, and Laravel. Construct safe, dynamic web applications; cultivate problem-solving and programming; build up a work portfolio; and plan a career as a PHP Developer, Backend Developer, or Web Application Developer.', 'banners/KGouV4jRIzMOfVUH7uyNXBJEPkYNlLFtZIrX11GZ.webp', 5, 1, '2025-12-29 12:38:26', '2025-12-29 12:38:26'),
(8, 'From Code to Career: Java Full Stack – 6 Months', 'Java Full Stack', 'Master full-stack Java development in 6 months through practical projects and applications. Fluency in core Java, OOP, Spring Boot, RESTful API, JDBC, and multithreading. Learn to scale the secure software, develop the skills of problem-solving, build a professional portfolio, and be ready to work as a Java Developer, Backend Developer, or Software Engineer.', 'banners/813KJRrOsNScGVkBuhVPuEKnnMS1wJvjEGHmLzDG.webp', 6, 1, '2025-12-29 12:39:05', '2025-12-29 12:39:05');

-- --------------------------------------------------------

--
-- Table structure for table `batches`
--

CREATE TABLE `batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_name` varchar(255) NOT NULL,
  `course` varchar(255) DEFAULT NULL,
  `batch_month` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `days` varchar(255) DEFAULT NULL,
  `timing` varchar(255) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `batches`
--

INSERT INTO `batches` (`id`, `batch_name`, `course`, `batch_month`, `start_date`, `days`, `timing`, `capacity`, `status`, `created_at`, `updated_at`) VALUES
(22, 'JUNE04052601', 'Digital Marketing', 'June', '2026-06-15', 'Monday To Friday', '08:00AM - 10:00AM', 20, 1, '2026-02-06 17:32:03', '2026-06-15 16:54:42'),
(23, 'MAY04052603', 'Digital Marketing', 'May', '2026-05-04', 'Monday To Friday', '10:00AM - 12:00PM', 20, 1, '2026-02-06 17:34:24', '2026-03-19 12:28:02'),
(24, 'MAY04052605', 'Digital Marketing', 'May', '2026-05-04', 'Monday To Friday', '12:00PM - 02:00PM', 20, 1, '2026-02-06 17:37:14', '2026-03-19 12:29:03'),
(27, 'MAY04052607', 'Digital Marketing', 'May', '2026-05-04', 'Monday To Friday', '02:00PM - 04:00PM', 20, 1, '2026-02-06 17:53:31', '2026-03-19 12:29:16'),
(28, 'MAY04052609', 'Digital Marketing', 'May', '2026-05-04', 'Monday To Friday', '04:00AM - 06:00PM', 20, 1, '2026-02-06 17:54:15', '2026-03-19 12:29:33'),
(29, 'MAY02052611', 'Digital Marketing', 'May', '2026-05-02', 'Saturday To Sunday', '10:00AM - 02:00PM', 20, 1, '2026-02-06 17:55:23', '2026-03-19 12:30:19'),
(30, 'MAY02052613', 'Digital Marketing', 'May', '2026-05-02', 'Saturday To Sunday', '02:00PM - 06:00PM', 20, 1, '2026-02-06 17:56:45', '2026-03-19 12:30:07'),
(31, 'MAY04052602', 'Information Technology', 'May', '2026-05-04', 'Monday To Friday', '08:00AM - 10:00AM', 20, 1, '2026-02-06 17:57:27', '2026-03-19 13:07:39'),
(33, 'MAY04052604', 'Information Technology', 'May', '2026-05-04', 'Monday To Friday', '10:00AM - 12:00PM', 20, 1, '2026-02-10 18:26:28', '2026-03-19 13:08:40'),
(34, 'MAY04052606', 'Information Technology', 'April', '2026-05-04', 'Monday To Friday', '12:00PM - 02:00PM', 20, 1, '2026-02-10 18:27:06', '2026-03-19 13:11:01'),
(35, 'MAY04052608', 'Information Technology', 'May', '2026-05-04', 'Monday To Friday', '02:00PM - 04:00PM', 20, 1, '2026-02-10 18:27:45', '2026-03-19 13:12:06'),
(36, 'MAY04052610', 'Information Technology', 'May', '2026-05-04', 'Monday To Friday', '04:00PM - 06:00PM', 20, 1, '2026-02-11 09:38:49', '2026-03-19 13:13:14'),
(37, 'MAY04052612', 'Information Technology', 'May', '2026-05-02', 'Saturday To Sunday', '10:00AM - 02:00PM', 20, 1, '2026-02-11 09:40:03', '2026-03-19 13:18:19'),
(38, 'MAY04052614', 'Information Technology', 'May', '2026-05-02', 'Saturday To Sunday', '02:00PM - 06:00PM', 20, 1, '2026-02-11 09:48:36', '2026-03-19 13:19:21'),
(66, 'JUNE01062601', 'Digital Marketing', 'June', '2026-06-01', 'Monday To Friday', '08:00AM - 10:00AM', 20, 1, '2026-03-19 13:31:53', '2026-03-19 13:32:47'),
(67, 'JUNE01062603', 'Digital Marketing', 'June', '2026-06-01', 'Monday To Friday', '10:00AM - 12:00PM', 20, 1, '2026-03-19 13:33:31', '2026-03-19 13:33:31'),
(68, 'JUNE01062605', 'Digital Marketing', 'June', '2026-06-01', 'Monday To Friday', '12:00PM - 02:00PM', 20, 1, '2026-03-19 13:34:16', '2026-03-19 13:34:31'),
(69, 'JUNE01062607', 'Digital Marketing', 'June', '2026-06-01', 'Monday To Friday', '02:00PM - 04:00PM', 20, 1, '2026-03-19 13:53:15', '2026-03-19 13:56:09'),
(70, 'JUNE01062609', 'Digital Marketing', 'June', '2026-06-01', 'Monday To Friday', '04:00PM - 06:00PM', 20, 1, '2026-03-19 13:55:13', '2026-03-19 13:55:13'),
(71, 'JUNE06062611', 'Digital Marketing', 'June', '2026-06-06', 'Saturday To Sunday', '10:00AM - 02:00PM', 20, 1, '2026-03-19 13:59:52', '2026-03-19 13:59:52'),
(72, 'JUNE06062613', 'Digital Marketing', 'June', '2026-06-06', 'Saturday To Sunday', '02:00PM - 06:00PM', 20, 1, '2026-03-19 14:14:34', '2026-03-19 14:14:34'),
(73, 'JUNE01062602', 'Information Technology', 'June', '2026-06-01', 'Monday To Friday', '08:00AM - 10:00AM', 20, 1, '2026-03-19 14:19:28', '2026-03-19 14:19:28'),
(74, 'JUNE01062604', 'Information Technology', 'June', '2026-06-01', 'Monday To Friday', '10:00AM - 12:00PM', 20, 1, '2026-03-19 14:20:27', '2026-03-19 14:20:27'),
(75, 'JUNE01062606', 'Information Technology', 'June', '2026-06-01', 'Monday To Friday', '12:00PM - 02:00PM', 20, 1, '2026-03-19 14:21:12', '2026-03-19 14:21:12'),
(76, 'JUNE01062608', 'Information Technology', 'June', '2026-06-01', 'Monday To Friday', '02:00PM - 04:00PM', 20, 1, '2026-03-19 14:22:27', '2026-03-19 14:22:27'),
(77, 'JUNE01062610', 'Information Technology', 'June', '2026-06-01', 'Monday To Friday', '04:00PM - 06:00PM', 20, 1, '2026-03-19 14:23:11', '2026-03-19 14:23:11'),
(78, 'JUNE06062612', 'Information Technology', 'June', '2026-06-06', 'Saturday To Sunday', '10:00AM - 12:00PM', 20, 1, '2026-03-19 14:24:02', '2026-03-19 14:24:02'),
(79, 'JUNE06062614', 'Information Technology', 'June', '2026-06-06', 'Saturday To Sunday', '02:00PM - 06:00PM', 18, 1, '2026-03-19 14:32:04', '2026-03-19 14:32:04');

-- --------------------------------------------------------

--
-- Table structure for table `batch_locations`
--

CREATE TABLE `batch_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `batch_locations`
--

INSERT INTO `batch_locations` (`id`, `name`, `address`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Delhi', 'AltF Mohan Cooperative – Plot No A 26, Block B, 3rd Floor TR-319, New Delhi, Delhi 110044', 1, '2026-02-10 11:39:57', '2026-02-10 11:39:57'),
(3, 'Noida Sector-63', 'GF-3 A-201, Block-A, Sector 63, Noida, UP, Pin- 201301', 1, '2026-02-10 11:40:52', '2026-02-10 11:42:51'),
(4, 'Noida Sector 63', 'GF-3 A-202, Block-A, Sector 63, Noida, UP, Pin- 201301', 1, '2026-02-10 11:42:05', '2026-02-14 18:44:37');

-- --------------------------------------------------------

--
-- Table structure for table `batch_months`
--

CREATE TABLE `batch_months` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `batch_months`
--

INSERT INTO `batch_months` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'January', 1, '2026-02-10 09:17:55', '2026-02-10 09:17:55'),
(2, 'February', 1, '2026-02-10 09:18:56', '2026-02-10 09:18:56'),
(3, 'March', 1, '2026-02-10 09:19:09', '2026-02-10 09:19:09'),
(4, 'April', 1, '2026-02-10 09:19:21', '2026-02-10 09:19:21'),
(5, 'May', 1, '2026-02-10 09:19:56', '2026-02-10 09:19:56'),
(6, 'June', 1, '2026-02-10 09:20:06', '2026-02-10 09:20:06'),
(7, 'July', 1, '2026-02-10 09:20:16', '2026-02-10 09:20:16'),
(8, 'August', 1, '2026-02-10 09:20:26', '2026-02-10 09:20:26'),
(9, 'September', 1, '2026-02-10 09:20:36', '2026-02-10 09:20:36'),
(10, 'October', 1, '2026-02-10 09:20:45', '2026-02-10 09:20:45'),
(11, 'November', 1, '2026-02-10 09:20:57', '2026-02-10 09:20:57'),
(12, 'December', 1, '2026-02-10 09:21:35', '2026-02-10 09:21:35');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `meta_title` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `slug`, `description`, `image`, `status`, `meta_title`, `meta_description`, `created_at`, `updated_at`) VALUES
(1, 'Master in demanding skills with the best digital marketing training institute in Noida', 'master-in-demanding-skills-with-the-best-digital-marketing-training-institute-in-noida', '<p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Noida is the land of opportunities and excellence. The great career prospects attract many students to pursue quality education from top-notch universities in Delhi/NCR. Cutting-edge technology emphasizes talent, as corporate success depends on implementing knowledge and critical thinking. That’s why aspirants need to embrace in-demand skills to survive and grow in today’s competitive world. If you want to showcase your talent and qualifications, choosing the right education center in your field becomes essential.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing is one of the fastest-growing career fields today. Choosing the right digital marketing training institute helps you enhance skills and kickstart your career with confidence. These institutes guide students through structured mentorship programs and hands-on learning. If you are looking for proper guidance to succeed in a job or grow your own business, explore the</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span><span style=\"background-color:transparent;color:#1155cc;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>best digital marketing training institute in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">. In this blog, we will discuss course details, syllabus, and what makes this program stand out.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Why Do You Need Digital Marketing Training?</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">We are living in a digital age where businesses are shifting from traditional marketing to modern online strategies. A strong online presence is crucial to reach customers, increase engagement, and achieve business goals. Whether you are a fresher, job seeker, or working professional, learning digital marketing from the&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>best digital marketing training institute in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> opens doors to exciting career opportunities. This course is suitable for candidates from all educational backgrounds.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing certification adds significant value to your resume. Institutes design flexible learning programs to make students job-ready within a short time. For those with limited availability, the</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span><span style=\"background-color:transparent;color:#1155cc;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>3 Months Digital Marketing Course in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> is a perfect option to gain industry-relevant skills quickly.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Insight Into the Digital Marketing Course Syllabus</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The syllabus plays a vital role in selecting the right digital marketing course. A well-structured curriculum builds confidence and prepares you to crack interviews. The best digital marketing institutes offer updated and industry-focused modules covering all essential concepts.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Core Modules Included:</strong></span></span></h3><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Introduction to Digital Marketing</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Website Development and Optimization</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Search Engine Optimization (SEO)</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Search Engine Marketing (SEM)</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Social Media Marketing (SMM)</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Content Marketing</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Email Marketing</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Affiliate Marketing</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Online Reputation Management (ORM)</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Data Analytics and Reporting</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Advanced Digital Marketing Modules</span></span></li></ol><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">While most institutes offer similar modules, only a few deliver them with practical depth and real-world relevance. The syllabus may vary slightly for 10+2 students and working professionals.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Experienced professionals looking to sharpen their expertise can enroll in the</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/advanced-in-digital-marketing/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span><span style=\"background-color:transparent;color:#1155cc;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>3 Month Advanced Digital Marketing Course in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">. This program adds direct value to professional growth when learned with dedication.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Become a Proactive Learner With the Best Digital Marketing Training Institute in Noida</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Noida hosts several digital marketing institutes, but choosing the right one requires evaluating student success records, training quality, and practical exposure. Selecting the best digital marketing training institute ensures high-quality education, hands-on experience, and long-term career success.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Expert Trainers</strong></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Learn from industry professionals who guide you through real-world challenges and practical problem-solving techniques.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Practical Exposure</strong></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Validate your learning through live projects, internships, and hands-on sessions. The</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/master-in-digital-marketing/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span><span style=\"background-color:transparent;color:#1155cc;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>6 Months Digital Marketing Course in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> offers in-depth practical exposure to bridge the gap between theory and execution.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Job Assistance</strong></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Institutes maintain strong connections with MNCs and startups, helping students secure internships and job opportunities. Each course is designed to support long-term career growth in digital marketing.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Affordable Fees</strong></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The best digital marketing training institute in Noida offers transparent and affordable fee structures, including easy installment options. SkillsGrow also provides discounted fees to make quality education accessible to everyone.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Conclusion</strong></span></span></h2><p><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Investing in a digital marketing course ensures excellent career returns. Proper training from the&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong><u>best digital marketing training institute in Noida</u></strong></span></span></a><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> helps you build a strong foundation and grow confidently in this field. SkillsGrow has supported countless students in shaping successful careers. Take the next step today and build a future-ready, high-paying digital marketing career.</span></span></p>', 'blog/htL3zMgJ9jQmNg1bV03fgr0MnRK3tT7v0LrJoY39.png', 1, 'Noida-based top digital marketing institute for skill growth', 'Grow your career in digital marketing from Noida’s top institute! Master in-demand skills, enhance your career, and gain confidence. Enroll today', '2025-12-08 01:12:32', '2026-03-28 15:24:05'),
(3, 'Why Digital Marketing Is Important', 'why-digital-marketing-is-important', '<p><meta charset=\"utf-8\"></p><p style=\"line-height:1.2;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">In today’s fast-paced digital world, marketing has gone beyond the usual billboards, radio, TV, and newspaper ads. The advent of the virtual world has made digital marketing the center of attention. It carries the power to transform businesses and careers.</span></span></p><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Whether you are a business person looking to explore the nuances of the online world, or a student desiring to build a career path away from the traditional one, digital marketing is a smart choice for you.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>What is Digital Marketing?</strong></span></span></h2><p style=\"line-height:1.2;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Put it in one sentence, digital marketing is all about marketing virtually, in a world that is intangible and vast. Its core lies in creating the right content, for the right audience, at the right time.</span></span></p><p style=\"line-height:1.2;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">So, you must know:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">What to do</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">How to do</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Where to do</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">When to do</span></span></li></ol><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">This is what digital marketing is all about.</span></span></p><h2 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Importance of Digital Marketing</strong></span></span></h2><h3 style=\"line-height:1.2;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>The world is online</strong></span></span></h3><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">According to the latest statistics, over 5 billion people use the internet daily. They search on Google, watch reels on Instagram, view videos on YouTube, scroll social media, and post content. These users can be your potential customers. Digital marketing helps you reach, engage, and convert them.</span></span></p><h3 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>A cost-effective way to build a brand and achieve high ROI</strong></span></span></h3><p style=\"line-height:1.2;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing is feasible for startups, small businesses, large enterprises, and even solopreneurs. Tools like SEO, social media ads, and Google Analytics help you:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Reach your target audience</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Stay within budget</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Track online performance in real time</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:decimal;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Adjust marketing strategies with changing trends</span></span></li></ol><h3 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Widen your reach from local to global</strong></span></span></h3><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing allows businesses to expand beyond geographical boundaries and attract customers worldwide.</span></span></p><h3 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>High-demand career option</strong></span></span></h3><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">With the growing acceptance of digital marketing, this field offers a wide range of job roles and career opportunities. With proper training, you can even start your own venture.</span></span></p><h3 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:13pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>A tool to empower entrepreneurs</strong></span></span></h3><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing empowers entrepreneurs with the knowledge and skills needed to build brand credibility and expand business reach. Today, every business aims to establish a strong online presence.</span></span></p><h2 style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:17pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Conclusion</strong></span></span></h2><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing is a necessary skill in today’s world. It drives business growth, creates exciting opportunities, and empowers students with future-ready skills to build a successful career.</span></span></p><p style=\"line-height:1.2;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Want to learn digital marketing?</strong></span></span></p><p style=\"line-height:1.2;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">We offer diploma, advanced, and master courses in digital marketing. Enroll today and get ready to conquer the digital world!</span></span></p>', 'blogs/Q4pRsXh8u6LsbvuzjoV3U8bmP2HVsqNsehuASV37.jpg', 1, 'Digital Marketing: Key to today’s business growth', 'Digital marketing drives business success in today’s fast-paced world. Learn modern strategies, grow your career, and transform businesses. Enroll today ', '2025-12-09 00:36:55', '2025-12-30 12:16:03');
INSERT INTO `blogs` (`id`, `title`, `slug`, `description`, `image`, `status`, `meta_title`, `meta_description`, `created_at`, `updated_at`) VALUES
(4, 'Skill-Based IT Courses in India Backed by Practical Training and Placement Support', 'skill-based-it-courses-in-india-backed-by-practical-training-and-placement-support', '<p><meta charset=\"utf-8\"></p><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The technology industry is on the rise, and the need arises for the involvement of those who have hands-on knowledge. The well-structured IT courses in India are based on a structure that imparts the skills required in the industry to be technically competent. A professionally trained IT institute ensures that the knowledge gained is not only theoretical but also practical so that the required skills are gained from the courses for the students to be competent in the field.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Skill-based programs are primarily involved in applied learning and enable the students to acquire attributes of technical proficiency, confidence, and professional discipline. The students are taught not only the concepts but also the effective implementation of these concepts in real-world workplace scenarios.</span></span><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Comprehensive IT Training Programs for Real-World Skills</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">We have designed our&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT training programs</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> to deliver the most relevant, career-ready skills by means of live projects, case studies, and expert mentorship. Every course will provide learners with tools, frameworks, and techniques within the current industry standards.</span></span></p><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The following career-oriented courses are offered in the institute:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Web Designing – 6 Months</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">: Study how to create any responsive, user-friendly website with an understanding of HTML5, CSS3, Bootstrap, JavaScript, UI/UX concepts, and such tools as Figma and Adobe XD.</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>PHP Web Development – 6 Months</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">: Master the skills of working with the backend development using PHP, MySQL, CRUD, OOP foundations, and the MVC framework, as well as the basics of Laravel.</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Java Full Stack – 6 Months</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">: Learn Java programming, object-oriented programming, JDBC, Spring/Spring Boot, REST API, and application development on an enterprise level.</span></span></li></ol><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">These courses will best serve the needs of students, graduates, working professionals, and entrepreneurs who seek a skills-based education along with a strong knowledge base in information technology.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Hands-On Learning and Practical Exposure</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">We provide programs that focus on the genuine application of skills via carefully designed projects and live case studies. Our learners experience industry workflows, problem-solving scenarios, and client-oriented requirements directly from the source. Practical training is our way of ensuring that students become not only knowledgeable but also proficient in delivering professional solutions.</span></span></p><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Key features of our&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT training programs</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> include:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Live projects and portfolio development</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Expert mentorship and guidance</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Skill assessments and continuous feedback</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Industry-aligned curriculum</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Think about being creative, problem-solving, and technically accurate</span></span></li></ol><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">This strategy will guarantee that the students graduate as competent professionals prepared to enter the workforce.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Placement Support for Career Advancement</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Additionally, all our courses are offered alongside&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT courses with placement support</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">. This implies that the students receive both technical and professional training. The support system given to them is planned well to get through the various stages of recruitment and go through them easily, therefore making their starting point in the professional world a smooth sail.</span></span></p><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Placement-focused services include:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Resume building and profile optimization</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Mock interviews and interview preparation</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Soft skills and communication enhancement</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Career mentoring and guidance</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Access to industry hiring opportunities</span></span></li></ol><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">As a result, this combined support serves as a link between education and the workforce, giving students the chance to enter job training with confidence.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Career Opportunities and Future Growth</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:5pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Students who have completed&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT courses with placement support</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> thus open themselves to a wide variety of career pathways. Some of the job roles that they can potentially take up are:</span></span></p><ol style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Web Designer, UI/UX Designer, Front-End Developer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">PHP Developer, Backend Developer, Web Application Developer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:lower-alpha;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Java Full Stack Developer, Backend Developer, Software Engineer</span></span></li></ol><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:5pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Our programs\' skills are still useful in a variety of industries, including freelance platforms, IT firms, and startups. When students combine certification with real-world experience, they become the ideal candidates for professional success that lasts.&nbsp;</span></span></p><h2 style=\"line-height:1.38;margin-bottom:5pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Conclusion</strong></span></span></h2><p><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">A professional</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong> IT training institute</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> in India is the place where a career can be kick-started on a skill-based IT course in order to make it not only successful but also future-ready. Through industry-focused&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT training programs</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">, coaching, and real-world, hands-on projects, students get the competitive edge, technical confidence, and skills they need. When a student enrolls in IT courses with placement help, they can quickly transfer to freelancing, startups, and professional IT organizations. Just go ahead to level up your knowledge, create a solid portfolio, and be open to various career options in information technology.</span></span></p>', 'blog/WHHHMEofV59MvsCdjgvlpqei4HirtaAruE2FsVOE.jpg', 1, 'Premier Institute: Expert IT training for skill development', 'Gain practical and theoretical IT skills at a premier, expert-led institute! Build confidence, get job-ready, and boost your career. Enroll now', '2025-12-29 12:45:54', '2025-12-30 12:08:44');
INSERT INTO `blogs` (`id`, `title`, `slug`, `description`, `image`, `status`, `meta_title`, `meta_description`, `created_at`, `updated_at`) VALUES
(5, 'Web Designing: Building Creative Futures in the Digital Era', 'web-designing-building-creative-futures-in-the-digital-era', '<p><meta charset=\"utf-8\"></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">In the rapidly changing digital world of today, websites have evolved from mere online pages to the very face of a brand, a business, or even an individual\'s identity. Hence, a strong online presence is the need of the hour for all kinds of businesses, starting from startups to multinational companies, among which web design is the key player.&nbsp;</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">For the present generation, web design is not merely a skill but a significant professional prospect that merges the aspects of creativity and technology.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>What Is Web Designing?</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Web design is the work of planning, creating, and updating websites. It primarily deals with the appearance of a website and the overall experience of the users. Great web design is all about making a site look appealing, easy to use, and accessible across different devices and user-friendly.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Web designing is all about:</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Planning and designing the layout and the visual aspects of the site Choosing colors, typography, and branding User Interface (UI) and User Experience (UX) design Making a website responsive for mobile, tablet, and desktop users Front, end languages like HTML, CSS, and simple JavaScript A properly designed website creates goodwill, trust, and loyalty and thus, it becomes the most powerful tool that facilitates the achievement of business goals.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Why Is Web Designing Important Today?</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Brands are required to be extremely visually appealing within the first few seconds of a user landing on their websites in the digital era. User experience has become important for the survival of brands. Slow, outdated, or confusing design can result in users leaving in an instant. Therefore, web design is the skill that has gained the most popularity today.</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>&nbsp;</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Businesses must have professionally designed websites that attract and retain customers. Consumers want designs that are fast and mobile-friendly. The success of digital products and services depends on the provision of a good user experience.&nbsp;</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">There is an increase in the number of remote positions and freelancing opportunities. Creative professionals are free to work from anywhere and create global careers.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">In today\'s world, web design is considered a perfect combination of creative freedom, flexibility, and career sustainability by the present generation.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Web design enables the youth to transform their creativity into a career. It is the best choice for students, graduates, and working professionals who want to be in the tech industry but lack deep programming skills.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>The new generation\'s benefits include:</strong></span></span></h2><ul style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">A chance to work in IT companies, startups, or agencies</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The option of freelancing or starting a design business, Continuous learning through ever-evolving design trends</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Being in demand across all sectors, A skill that goes well with digital marketing and branding</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once equipped with the proper training, web design is a skill for the future.</span></span></li></ul><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Learn Web Designing Right with SkillsGrow</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">SkillsGrow Training Institute has been a reliable source of professional education and skill development since its inception in 2024. In Delhi NCR, SkillsGrow was established to close the gap between theoretical knowledge and the demands of the industry. Learning at SkillsGrow is not limited to the scope of the syllabus. The institute imparts practical, industry-relevant training.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Unique Features Of SkillsGrow</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">SkillsGrow empowers a web designer and digital learner to acquire a successful career through:</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Industry Curriculum</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The curriculum depicts the industry, standard tools, technologies, and trends.&nbsp;</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Certified &amp; Experienced Mentors</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Professionals certified by Google, Meta, HubSpot, and other leading platforms are available to guide you.&nbsp;</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Hands-On Learning Approach</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Real-world exposure is achieved through live projects, case studies, and practical assignments.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>6-month Comprehensive Web Designing Course</u></span></span></h3><ul style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Coding basics using HTML5</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">CSS3</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Bootstrap and JavaScript</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">UI/UX concepts</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Design tools</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Hosting</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">SEO friendly design</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Portfolio development</span></span></li></ul><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Portfolio &amp; Career Readiness</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Create a portfolio full of real projects to demonstrate your abilities to the employer.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>100% Placement Support</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Resumes, interview coaching, and job referrals by 300+ recruitment partners.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Flexible Learning Options</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Classroom, weekend, and online batches are available for every time slot.</span></span></p><h3 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#434343;font-family:Arial,sans-serif;font-size:13.999999999999998pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>Affordable Fees with EMI Options</u></span></span></h3><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Top-quality education is accessible without financial pressure.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Build a Creative Career in Web Design</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">SkillsGrows Web Designing course equips learners to take up roles such as:</span></span></p><ul style=\"margin-bottom:0;margin-top:0;padding-inline-start:48px;\"><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Web Designer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">UI/UX Designer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Front-End Developer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">HTML/CSS Developer</span></span></li><li style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;font-style:normal;font-variant:normal;font-weight:400;list-style-type:disc;text-decoration:none;vertical-align:baseline;white-space:pre;\" dir=\"ltr\" aria-level=\"1\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Freelance Web Designer or Consultant</span></span></li></ul><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Students who undergo practical training and get professional guidance become industry-ready and can easily move their careers forward in the highly competitive digital space.</span></span></p><h2 style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Why SkillsGrow?</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:#000000;font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">The institute you choose can be a major factor in determining your future. SkillsGrow is all about one thing: giving students the skills they need to move up in their careers through hands-on learning. With a definite vision, experienced mentors, and a performance-driven approach, SkillsGrow is producing the professionals of the digital world of tomorrow.</span></span></p>', 'blog/zKMsuJdFIFIIBAZHPzafQmX7a7pN1aCUzcfodPsB.jpg', 1, 'Build creative futures with web designing skills', 'Learn web designing and shape your creative future! Gain technical skills, build professional websites, and start a rewarding career. Enroll today', '2025-12-30 06:02:19', '2025-12-30 11:19:35');

-- --------------------------------------------------------

--
-- Table structure for table `brochures`
--

CREATE TABLE `brochures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `brochures`
--

INSERT INTO `brochures` (`id`, `title`, `file`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Download Brochure', 'brochures/NRPEJYX3PP23OUGAuI1759hqfd9bSsw7rJhRnR3y.pdf', 1, '2026-02-26 10:23:11', '2026-03-06 14:49:06');

-- --------------------------------------------------------

--
-- Table structure for table `brochure_downloads`
--

CREATE TABLE `brochure_downloads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `brochure_downloads`
--

INSERT INTO `brochure_downloads` (`id`, `name`, `email`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(6, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '9504665703', 'New Ashok Nagar', '2026-03-06 15:23:03', '2026-03-06 15:23:03'),
(7, 'amir', 'aamir.think4@gmail.com', '8090461918', 'test', '2026-03-06 16:50:12', '2026-03-06 16:50:12'),
(8, 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '9411816682', 'hi', '2026-03-06 18:10:58', '2026-03-06 18:10:58'),
(9, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '9717339995', 'New Ashok Nagar', '2026-03-07 14:59:39', '2026-03-07 14:59:39'),
(10, 'test', 'ravikumar.thinkadvertizing@gmail.com', '0971339995', 'New Ashok Nagar', '2026-03-07 15:36:21', '2026-03-07 15:36:21'),
(11, 'test', 'ravikumar.thinkadvertizing@gmail.com', '0971339995', 'New Ashok Nagar', '2026-03-07 15:36:21', '2026-03-07 15:36:21'),
(12, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '0917339995', 'New Ashok Nagar', '2026-03-07 16:19:56', '2026-03-07 16:19:56'),
(13, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '0917339995', 'New Ashok Nagar', '2026-03-07 16:19:56', '2026-03-07 16:19:56'),
(14, 'BDE 02', 'bde.thinkadvertizing02@gmail.com', '7667064488', 'noida', '2026-03-10 10:19:34', '2026-03-10 10:19:34'),
(15, 'BDE 02', 'bde.thinkadvertizing02@gmail.com', '7667064488', 'noida', '2026-03-10 10:19:34', '2026-03-10 10:19:34'),
(16, 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '9411816682', 'hi', '2026-03-19 15:35:30', '2026-03-19 15:35:30'),
(17, 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '9411816682', 'hi', '2026-03-19 15:35:30', '2026-03-19 15:35:30'),
(18, 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '6789000000', NULL, '2026-03-20 16:29:07', '2026-03-20 16:29:07'),
(19, 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '6789000000', NULL, '2026-03-20 16:29:07', '2026-03-20 16:29:07'),
(20, 'Rizwan', 'rizwanalam.srm@gmail.com', '9717339995', '109, B Block', '2026-06-14 18:16:51', '2026-06-14 18:16:51'),
(21, 'Rizwan', 'rizwanalam.srm@gmail.com', '9717339995', '109, B Block', '2026-06-14 18:16:51', '2026-06-14 18:16:51');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('skills-grow-cache-aamir.think4@gmail.com|122.161.48.65', 'i:2;', 1772786310),
('skills-grow-cache-aamir.think4@gmail.com|122.161.48.65:timer', 'i:1772786310;', 1772786310),
('skills-grow-cache-aamir.think4@gmail.com|27.59.79.186', 'i:1;', 1771061163),
('skills-grow-cache-aamir.think4@gmail.com|27.59.79.186:timer', 'i:1771061163;', 1771061163),
('skills-grow-cache-admin@admin.com|122.161.49.21', 'i:1;', 1771071369),
('skills-grow-cache-admin@admin.com|122.161.49.21:timer', 'i:1771071369;', 1771071369),
('skills-grow-cache-admin@skillsgrow.co.in|122.161.51.80', 'i:2;', 1771388023),
('skills-grow-cache-admin@skillsgrow.co.in|122.161.51.80:timer', 'i:1771388023;', 1771388023),
('skills-grow-cache-amir.think4@gmail.com|27.59.79.186', 'i:1;', 1771061158),
('skills-grow-cache-amir.think4@gmail.com|27.59.79.186:timer', 'i:1771061158;', 1771061158);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `course` varchar(255) DEFAULT NULL,
  `message` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `course`, `message`, `created_at`, `updated_at`) VALUES
(1, 'test', 'aamir.think@gmail.com', '1234567890', NULL, 'test', '2025-12-11 06:48:40', '2025-12-11 06:48:40'),
(2, 'amir', 'aamir.think4@gmail.com', '1234567890', NULL, 'Testing purpose message', '2025-12-11 07:27:58', '2025-12-11 07:27:58'),
(3, '3333333', 'test@gmail.com', '4555555555', NULL, 'test', '2025-12-12 12:03:37', '2025-12-12 12:03:37'),
(4, 'test', 'test@gmail.com', '1234567890', NULL, 'test', '2025-12-12 12:10:48', '2025-12-12 12:10:48'),
(5, 'Ankit kumaar Yadav', 'ankitkumaary@gmail.com', '6200070144', NULL, 'Ankit kumar', '2026-01-02 03:36:08', '2026-01-02 03:36:08'),
(6, 'Vijay Modi', 'vijaymodi940@gmail.com', '6299845937', NULL, 'Hii 🙂👋', '2026-01-04 07:37:43', '2026-01-04 07:37:43'),
(7, 'Amit Kumar', 'sujitsinghamitkumarsingh@gmail.com', '9876123662', NULL, 'Amit nbccn', '2026-01-06 15:52:30', '2026-01-06 15:52:30'),
(8, 'test', 'test@gmail.com', '8978675645', NULL, 'testing', '2026-01-08 11:52:52', '2026-01-08 11:52:52'),
(9, 'Md Shahabuddin', 'ansarimdshahabuddin8@gmail.com', '8292176161', NULL, 'Testing', '2026-01-08 12:41:06', '2026-01-08 12:41:06'),
(10, 'Md Shahabuddin', 'tech.thinkadvertizing@gmail.com', '8292176161', NULL, 'Testing Purpose', '2026-01-09 10:27:42', '2026-01-09 10:27:42'),
(11, 'test', 'testing@gmail.com', '7856349809', NULL, 'testing purpose', '2026-01-09 10:41:05', '2026-01-09 10:41:05'),
(12, 'testing', 'testing@gmail.com', '8909090909', NULL, 'testing', '2026-01-09 11:27:14', '2026-01-09 11:27:14'),
(13, 'testing', 'testing@gmail.com', '8978096556', NULL, 'gdgdgd', '2026-01-09 11:35:50', '2026-01-09 11:35:50'),
(14, 'test', 'testing@gmail.com', '7867676767', NULL, 'hdhdhhd', '2026-01-09 11:37:13', '2026-01-09 11:37:13'),
(15, 'testing', 'testing@gmail.com', '8909786756', NULL, 'hddgfgf', '2026-01-09 11:42:03', '2026-01-09 11:42:03'),
(16, 'Chanda kumar', 'ck789981@gmail.com', '7096184047', NULL, 'राजनीत', '2026-01-12 13:37:30', '2026-01-12 13:37:30'),
(17, 'test', 'test@gmail.com', '1234567890', NULL, 'test', '2026-01-15 12:27:38', '2026-01-15 12:27:38'),
(18, 'dfgbdgd', 'abc@gmail.com', '9678678678', NULL, 'hfhfhf', '2026-02-02 14:38:29', '2026-02-02 14:38:29'),
(19, 'dfgbdgd', 'abc@gmail.com', '9678678678', NULL, 'hfhfhf', '2026-02-02 14:38:30', '2026-02-02 14:38:30'),
(20, 'Daniel Smith', 'daniel@upliftranking.com', '2494494100', NULL, 'Hello,\r\n\r\nSearch has changed.\r\nPeople no longer rely only on Google. Today, they ask ChatGPT, Gemini, Claude, and Perplexity questions like:\r\n•	“Suggest me the best lawyer in your City Name”\r\n•	“Best plumber near me”\r\n•	“top roofing company X city name”\r\nWhen AI tools answer these questions, they don’t guess.\r\nThey pull information from existing content on the web - especially:\r\n•	Listicles\r\n•	Rankings\r\n•	“Best X for Y” articles\r\n•	Top 10 / Top 5 roundups\r\nIf your business isn’t mentioned in these articles, you’re invisible to AI recommendations.\r\nThis isn’t speculation.\r\n\r\nThis is how AI search systems actually work.\r\nWe help businesses appear in AI recommendations by creating high-quality, SEO-optimized listicle articles where your website: Your website is placed at position #1, with competitors listed after you.\r\nThese articles are published on high-authority, high-traffic blogs, so they:\r\n•	Rank well on Google\r\n•	Get picked up by AI tools\r\n•	Deliver long-term visibility\r\n•	Provide a contextual backlink to your website\r\nThis strategy creates lasting impact on both AI search and traditional SEO.\r\nIf you want your business to be recommended instead of overlooked, this is the solution.\r\nGet started today here: https://www.acgdigitalmarketing.com/ai-search-optimization/ to see why our clients keep coming back.\r\n\r\nThanks\r\nDaniel Smith\r\nhttps://theguestpostshop.com/\r\n12494494100		\r\n\r\nReply \"Remove\" to stop emails.', '2026-02-10 16:36:36', '2026-02-10 16:36:36'),
(21, 'senu', 'test@gmail.com', '9411816682', NULL, 'hi', '2026-03-01 12:41:50', '2026-03-01 12:41:50'),
(22, 'Amir Think', 'aamir.think4@gmail.com', '1234567890', 'Digital Marketing', NULL, '2026-03-12 09:16:22', '2026-03-12 09:16:22'),
(23, 'Amir Think', 'aamir.think4@gmail.com', '1234567890', 'Digital Marketing', NULL, '2026-03-12 09:20:13', '2026-03-12 09:20:13');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `course_name` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `title`, `description`, `image`, `course_name`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Basic In Digital Marketing - 3 Months Course', '<h2 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><meta charset=\"utf-8\"><meta charset=\"utf-8\"><meta charset=\"utf-8\"><meta charset=\"utf-8\"></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0, 0%, 30%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span></span></a><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Digital Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing courses selection provided by enter your choice course by Basic Digital Marketing [3 months], Master Digital Marketing [6 months] &amp; Weekend Classes for Digital Marketing [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p><span style=\"color:hsl(0, 0%, 30%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><strong>Take Your Digital Career to the Next Level:&nbsp;</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0, 0%, 30%);\">The digital world is constantly evolving. Learning only the basics of digital marketing is not enough to stay competitive. Our Basic Digital Marketing course is designed to give you deeper insights into modern tools, strategies, and techniques required to succeed in today’s fast-changing digital landscape.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><strong>This course is best suited for:</strong></span></h3><ol><li><span style=\"color:hsl(0, 0%, 30%);\">Graduates who wish to elevate their career in digital marketing</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Digital marketers looking to up skill to an Basic level</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Entrepreneurs who want to build and manage a digital team</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Businesses aiming to stay ahead of online competition</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><strong>Basic Modules of the Course:</strong></span></h3><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0, 0%, 30%);\">Our comprehensive Basic digital marketing course helps you gain in-depth knowledge of industry-leading tools, platforms, and performance-driven strategies.</span></p><h2><span style=\"color:hsl(0, 0%, 30%);\"><strong>Basic in Digital Marketing – 3 Months The course includes:</strong></span></h2><p>&nbsp;</p><p><span style=\"color:hsl(0, 0%, 30%);\"><meta charset=\"utf-8\"></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 1: Digital Marketing Foundation</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 1:</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Introduction to Digital Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Digital Marketing &amp; scope</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Traditional vs Digital Marketing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Career paths &amp; freelancing overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 2: Website &amp; Domain Basics</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Domain, Hosting &amp; SSL</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Website types (Business, Blog, E-commerce)</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● WordPress introduction</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 3: Content &amp; Branding Basics</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Branding fundamentals</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Content types (text, image, video)</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Canva for creatives</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 2: Organic Marketing (SEO + Social)</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 4: Search Engine Optimization (SEO) – Basics</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● How Google works</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Keyword research (basic)</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● On-page SEO</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Off-page SEO introduction</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 5: Social Media Marketing (SMM)</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Facebook, Instagram, LinkedIn overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Profile &amp; page optimization</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Content calendar planning</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Organic growth techniques</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 3: Paid Ads + Practical Exposure</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 6: Google Ads – Basics</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Google Ads overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Search Ads structure</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Keyword match types</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Basic campaign setup</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 7: Meta Ads – Basics</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Facebook &amp; Instagram Ads overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Audience targeting</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Ad creatives &amp; copy basics</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 8: Analytics &amp; Tools</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Google Analytics overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Google Search Console</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Basic reporting</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 9: Practical Projects</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● SEO audit (basic)</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Social media page handling</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Live ad demo (trainer account)</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><strong>Benefits of the course:</strong></span></h3><ol><li><span style=\"color:hsl(0, 0%, 30%);\">Gain Basic, job-ready digital marketing skills</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Stand out from professionals with only basic knowledge</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Build a strong portfolio with live projects</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Learn data-driven strategies for better campaign results</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Participate in workshops and interact with industry experts</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Enhance your credibility and recognition as a digital marketer</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 30%);\"><strong>Scope of the course:</strong></span></h3><ol><li><span style=\"color:hsl(0, 0%, 30%);\">Businesses increasingly rely on digital channels to reach and engage audiences, creating high demand for marketers with Basic skills.</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">With a recognized certificate and hands-on experience, you can handle complex projects and expand your career opportunities.</span></li><li><span style=\"color:hsl(0, 0%, 30%);\">Upgrade your skills and lead innovation in the digital world.</span></li></ol>', 'courses/LpdfNaiEUNccgnDi0XezKJCUQ1g5k4y98Vv3BG4Q.webp', 'Digital Marketing', 1, '2025-12-08 01:47:11', '2026-02-20 11:47:38');
INSERT INTO `courses` (`id`, `title`, `description`, `image`, `course_name`, `status`, `created_at`, `updated_at`) VALUES
(3, 'Master in Digital Marketing - 6 Months Course', '<p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0,0%,30%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span></span></a><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Digital Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing courses selection provided by enter your choice course by Advance Digital Marketing [3 months], Master Digital Marketing [6 months] &amp; Weekend Classes for Digital Marketing [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p><span style=\"color:hsl(0,0%,30%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0,0%,30%);\"><strong>Gain a Global Edge with Mastery Over Digital Marketing:</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0,0%,30%);\">Our powerful Master in Digital Marketing certification course enriches your existing skills of online marketing. You will learn about 30+ tools for conducting successful digital marketing campaigns. In addition, the course will expose you to real-world experiences to prepare you for the competitive digital world and make you future-ready.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0,0%,30%);\"><strong>This course is best suited for:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0,0%,30%);\">Graduates who want to master the skill of digital marketing</span></li><li><span style=\"color:hsl(0,0%,30%);\">Digital marketers who want to upgrade their skills and gain mastery over online marketing tools and techniques</span></li><li><span style=\"color:hsl(0,0%,30%);\">Businesses who want to run sophisticated online marketing campaigns</span></li><li><span style=\"color:hsl(0,0%,30%);\">Professionals who desire job opportunities at the global level</span></li></ol><h3><span style=\"color:hsl(0,0%,30%);\"><strong>Master in Digital Marketing - 6th Months Module of the Course:</strong></span></h3><p><span style=\"color:hsl(0,0%,30%);\">The course prepares you thoroughly in almost every aspect of digital marketing. It is designed to provide a sophisticated level of learning, making you skilled enough to take up high-end projects in brand building.</span></p><p><span style=\"color:hsl(0,0%,30%);\"><meta charset=\"utf-8\"></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"color:hsl(0,0%,30%);\"><meta charset=\"utf-8\"></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 1: Advanced Foundation</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 1:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Digital Marketing Ecosystem</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Marketing funnel &amp; customer journey</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Buyer persona creation</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Marketing psychology</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 2: Website Creation &amp; Optimization</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● WordPress full setup</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Landing page creation</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Website speed &amp; UX basics</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 2: Advanced SEO</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 3:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Search Engine Optimization – Advanced</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Advanced keyword research</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Technical SEO</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● On-page + Schema</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● High-authority backlinks</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Local SEO</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 4: SEO Tools</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Ahrefs / SEMrush overview</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Screaming Frog</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● SEO reporting</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 3: Paid Advertising (Performance Marketing)</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 5:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Google Ads – Advanced</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Search, Display, Video, Shopping Ads</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Conversion tracking</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Remarketing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Budget scaling strategies</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 6: Meta Ads – Advanced</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Funnel-based ads</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Custom &amp; Lookalike audiences</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Lead generation &amp; sales ads</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● A/B testing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 4: Social, Content &amp; Video Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 7:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Advanced Social Media Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Instagram growth strategies</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"color:hsl(0,0%,30%);\"><meta charset=\"utf-8\"></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● LinkedIn personal branding</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Influencer marketing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 8: Content &amp; Copywriting</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Ad copy psychology</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Sales pages &amp; landing page copy</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Email copywriting</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 9: Video &amp; YouTube Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● YouTube SEO</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Shorts &amp; Reels strategy</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Video ads basics</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 5: Automation, Analytics &amp; Growth</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 10:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Email &amp; WhatsApp Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Email campaigns</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Automation tools</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● WhatsApp &amp; CRM integration</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 11: Analytics &amp; Tracking</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Google Analytics 4</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Conversion &amp; event tracking</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● ROI &amp; performance reports</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 12: AI Tools for Digital Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● AI for content, ads &amp; SEO</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Prompt basics</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Productivity automation</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Month 6: Freelancing, Agency &amp; Career Building</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 13:&nbsp;</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Freelancing &amp; Client Acquisition</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Fiverr, Upwork, Freelancer setup</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Proposal writing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Client handling</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 14: Agency Model &amp; Scaling</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Pricing strategies</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Proposal &amp; contract</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Team &amp; outsourcing</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\">&nbsp;</p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Module 15: Live Projects &amp; Internship</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Real client campaigns</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Full digital marketing strategy</span></span></p><p style=\"line-height:1.38;margin-bottom:0pt;margin-top:0pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0,0%,30%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">● Portfolio creation</span></span></p><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0,0%,30%);\">Our all-inclusive Master in Digital Marketing course prepares you thoroughly to compete in the digital world at the global level.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0,0%,30%);\"><strong>Benefits of the Course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0,0%,30%);\">Become capable of handling complete brand projects independently</span></li><li><span style=\"color:hsl(0,0%,30%);\">Access wider and more rewarding career opportunities</span></li><li><span style=\"color:hsl(0,0%,30%);\">Gain a competitive global edge with in-depth industry knowledge</span></li><li><span style=\"color:hsl(0,0%,30%);\">Specialize in PPC, SEO, ORM, CRO, content strategy, analytics, and more</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0,0%,30%);\"><strong>Scope of the Course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:10px;padding-left:20px;\"><li><span style=\"color:hsl(0,0%,30%);\">Opens doors to roles such as Digital Marketing Strategist, Analyst, Manager, and Consultant across industries.</span></li><li><span style=\"color:hsl(0,0%,30%);\">Enables you to work with agencies, brands, startups, or even start your own digital marketing agency.</span></li><li><span style=\"color:hsl(0,0%,30%);\">Industry-aligned, project-based training designed to make you future-ready in a fast-changing digital ecosystem.</span></li></ol>', 'courses/Dchp3yxrL0BHp7kRljgIDymfSvCDbAQWMUxdNB7W.webp', 'Digital Marketing', 1, '2025-12-08 01:48:03', '2026-02-20 11:50:21');
INSERT INTO `courses` (`id`, `title`, `description`, `image`, `course_name`, `status`, `created_at`, `updated_at`) VALUES
(12, 'Web Designing - 6 Months Course', '<h2 style=\"line-height:1.38;margin-bottom:6pt;margin-top:18pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span></span></a><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT Course</strong></span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">IT Courses selection provided by Web Designing [6 months], PHP [6 months] &amp; Java [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0, 0%, 0%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now-it\"><span style=\"background-color:transparent;color:hsl(120, 75%, 60%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:10px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Build a Creative Career in Web Design:</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0, 0%, 0%);\">The digital era demands visually appealing, user-friendly, and responsive websites. Basic design knowledge is no longer enough to stand out in the competitive market. Our 6 Months Web Designing Course is designed to help you master modern web design tools, technologies, and best practices required to build professional websites from scratch.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>This course is best suited for:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Students and graduates who want to start a career in web designing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Creative individuals interested in UI/UX and visual design</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Working professionals looking to switch to a design-focused role</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Entrepreneurs and business owners who want to design and manage their own websites</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Core Modules of the Course:</strong></span></h3><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0, 0%, 0%);\">Our comprehensive Web Designing course equips you with both design aesthetics and technical skills to create responsive, fast, and user-centric websites.</span></p><h4 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>The course includes:</strong></span></h4><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Introduction to web design concepts and fundamentals</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">HTML5 - structure and semantic elements</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">CSS3 - layouts, animations, transitions, and responsiveness</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Bootstrap and modern CSS frameworks</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">JavaScript basics for interactive web pages</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Responsive web design and mobile-first approach</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">UI/UX design principles and usability standards</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Design tools like Figma, Adobe XD, or Photoshop</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Website layout planning and wireframing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Cross-browser compatibility and performance optimization</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Website hosting, domain setup, and deployment</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">SEO-friendly web design practices</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Live projects and portfolio development</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Benefits of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Gain practical, job-ready web designing skills within 6 months</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Build a strong portfolio with real-world projects</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Learn industry-standard tools and modern design techniques</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Improve creativity, problem-solving, and design thinking skills</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Get exposure to real client requirements and workflows</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Enhance your chances of securing high-demand web design roles</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Scope of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:10px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Businesses today require professionally designed websites to build trust and improve user experience. Skilled web designers are in high demand across IT companies, startups, digital agencies, and freelance platforms.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">With a recognized certificate and hands-on experience, you can work as a Web Designer, UI Designer, Front-End Developer, or Freelance Designer. This course prepares you to meet industry expectations with confidence.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Upgrade your creative skills and step into a future-ready career in web design.</span></li></ol>', 'courses/qu96jloQTPmE97ToRYXuC5WvAUjkoogYakqCYESR.webp', 'Information Technology', 1, '2025-12-20 10:17:44', '2026-02-11 11:12:36'),
(13, 'PHP Development - 6 Months Course', '<h2 style=\"line-height:1.38;margin-bottom:6pt;margin-top:18pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span></a><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT Course</strong></span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">IT Courses selection provided by Web Designing [6 months], PHP [6 months] &amp; Java [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0, 0%, 0%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now-it\"><span style=\"background-color:transparent;color:hsl(120, 75%, 60%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:10px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Build a Strong Career in PHP Development:</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0, 0%, 0%);\">Dynamic and data-driven websites power today’s digital ecosystem. Basic programming knowledge alone is not enough to build scalable web applications. Our 6 Months PHP Development Course is designed to help you master server-side development using PHP and related technologies, enabling you to build secure, high-performance web applications from scratch.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>This course is best suited for:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:20px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Students and graduates aiming to start a career in web development</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Aspiring backend developers interested in server-side programming</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Working professionals looking to upskill in PHP development</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Entrepreneurs who want to build and manage dynamic web applications</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Core Modules of the Course:</strong></span></h3><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0, 0%, 0%);\">Our comprehensive PHP Development course equips you with backend programming skills and database knowledge required to develop robust, scalable web applications.</span></p><h4 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>The course includes:</strong></span></h4><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Introduction to web technologies and server-side concepts</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">PHP fundamentals and syntax</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Working with variables, functions, loops, and arrays</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Form handling and data validation</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">PHP with MySQL database integration</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">CRUD operations and database management</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Session management and authentication</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Error handling and debugging techniques</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Object-Oriented Programming (OOP) in PHP</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">MVC architecture concepts</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Introduction to frameworks (Laravel basics)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">API integration and data handling</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Security best practices in PHP applications</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Deployment, hosting, and server configuration basics</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Live projects and real-world application development</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Benefits of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Gain practical, job-ready PHP development skills within 6 months</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Build dynamic and database-driven web applications</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Understand backend logic, workflows, and security standards</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Strengthen problem-solving and programming skills</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Create a professional project portfolio</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Improve employability in IT companies and development agencies</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Scope of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:10px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">PHP continues to power millions of websites worldwide, making PHP developers highly in demand across IT companies, startups, SaaS platforms, and freelance marketplaces.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">With a recognized certificate and hands-on experience, you can work as a PHP Developer, Backend Developer, Web Application Developer, or Freelance PHP Developer.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Upgrade your technical skills and move toward a future-proof career in web development.</span></li></ol>', 'courses/HAZKHXZgwk5tbCCXt9vKfedVJAoYdF2sVXJzJ2NG.webp', 'Information Technology', 1, '2025-12-20 10:18:16', '2026-02-11 11:13:01'),
(14, 'JAVA Full Stack - 6 Months Course', '<h2 style=\"line-height:1.38;margin-bottom:6pt;margin-top:18pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></h2><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span></span></a><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>IT Course</strong></span></span></p><p><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">IT Courses selection provided by Web Designing [6 months], PHP [6 months] &amp; Java [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0, 0%, 0%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by</span></span><span style=\"background-color:transparent;color:hsl(120, 75%, 60%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now-it\"><span style=\"background-color:transparent;color:hsl(120, 75%, 60%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:10px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Build a Strong Career in Java Development:</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0, 0%, 0%);\">Java is one of the most powerful and widely used programming languages in the world, driving enterprise applications, web platforms, and mobile solutions. Basic coding knowledge is not enough to build scalable and secure applications. Our 6 Months Java Development Course is designed to help you master core and advanced Java concepts required to develop robust, high-performance software applications.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>This course is best suited for:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:20px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Students and graduates aiming to start a career in software development</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Aspiring backend developers interested in Java-based applications</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Working professionals looking to upskill in Java development</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Entrepreneurs who want to build scalable and secure applications</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Core Modules of the Course:</strong></span></h3><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0, 0%, 0%);\">Our comprehensive Java Development course equips you with strong programming fundamentals, object-oriented concepts, and real-world development skills required for enterprise-level applications.</span></p><h4 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>The course includes:</strong></span></h4><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Introduction to programming and Java fundamentals</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Core Java syntax, variables, and data types</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Control statements, loops, and arrays</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Object-Oriented Programming (OOP) concepts</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Classes, objects, inheritance, polymorphism, and abstraction</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Exception handling and debugging techniques</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Collections framework and generics</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Multithreading and concurrency basics</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">File handling and input/output streams</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Java Database Connectivity (JDBC)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Introduction to frameworks (Spring / Spring Boot basics)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">RESTful web services and API integration</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Build tools and version control (Maven / Git)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Application deployment and environment setup</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Live projects and real-world Java application development</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Benefits of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Gain practical, job-ready Java development skills within 6 months</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Build scalable and secure Java-based applications</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Understand enterprise-level development workflows</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Strengthen logical thinking and problem-solving skills</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Create a strong portfolio with real-world Java projects</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Improve employability in IT companies and software firms</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Scope of the course:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:10px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Java remains one of the most in-demand programming languages globally, with strong demand across IT companies, enterprises, startups, and product-based organizations.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">With a recognized certificate and hands-on experience, you can work as a Java Developer, Backend Developer, Software Engineer, or Spring Boot Developer.</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Upgrade your technical expertise and step confidently into a future-ready software development career.</span></li></ol>', 'courses/u3uerq0tJtHY0e3U7TgZns8BSuB3fb9SuIRipZ6T.webp', 'Information Technology', 1, '2025-12-20 10:18:34', '2026-02-11 11:13:29');
INSERT INTO `courses` (`id`, `title`, `description`, `image`, `course_name`, `status`, `created_at`, `updated_at`) VALUES
(15, 'Weekend Classes for Digital Marketing - 6 Months Course', '<p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"color:hsl(0, 0%, 0%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:16pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Registration Procedure</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 1: Click on “Enroll Course”</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Visit the official website&nbsp;</span></span><a href=\"https://skillsgrow.co.in/\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>skillsgrow.co.in</strong></span></span></a><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">From the homepage header, click on the&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>“Enroll Course”</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> button.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:12pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 2: Choose Your Course</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After clicking the Enroll Course button, you will be redirected to the course selection page.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Select one of the available options:</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Digital Marketing</strong></span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Digital marketing courses selection provided by enter your choice course by Advance Digital Marketing [3 months], Master Digital Marketing [6 months] &amp; Weekend Classes for Digital Marketing [6 months]</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 3: Complete the Registration Form</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once you select the Digital Marketing course, a registration form will appear.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Carefully fill in all the required details, such as personal information, education information, preferred batches etc.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 4: Pay the Registration Fee</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">After completing the form, proceed to make an online payment of&nbsp;</span><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>₹500</strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"> as the registration fee using the available payment methods.</span></span></p><p style=\"line-height:1.38;margin-bottom:12pt;margin-top:12pt;\" dir=\"ltr\"><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Step 5: Enrollment Confirmation</strong></span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">Once the payment is successful, your enrollment will be completed.</span></span><br><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You will receive a confirmation message or email with details about the course schedule and next steps.</span></span></p><p><span style=\"color:hsl(0, 0%, 0%);\"><meta charset=\"utf-8\"></span><span style=\"background-color:transparent;color:hsl(0, 0%, 0%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"font-style:normal;font-variant:normal;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\"><strong>Note: </strong></span><span style=\"font-style:normal;font-variant:normal;font-weight:400;text-decoration:none;vertical-align:baseline;white-space:pre-wrap;\">You can directly fill the application form by&nbsp;</span></span><a style=\"text-decoration:none;\" href=\"https://skillsgrow.co.in/enroll-now\"><span style=\"background-color:transparent;color:hsl(120, 75%, 60%);font-family:Arial,sans-serif;font-size:11pt;\"><span style=\"-webkit-text-decoration-skip:none;font-style:normal;font-variant:normal;font-weight:400;text-decoration-skip-ink:none;vertical-align:baseline;white-space:pre-wrap;\"><u>clicking here</u></span></span></a></p><p>&nbsp;</p><h2 style=\"margin-bottom:10px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Weekend Digital Marketing Training (6 Months):</strong></span></h2><p style=\"line-height:1.7;margin-bottom:25px;\"><span style=\"color:hsl(0, 0%, 0%);\">Our Weekend Digital Marketing Course is a comprehensive 6-month program designed especially for working professionals, students, and business owners who want to upskill without disturbing their weekday commitments. The course provides hands-on training with 30+ industry-relevant tools, real-time projects, and practical exposure to modern digital marketing strategies.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>This weekend course is ideal for:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Working professionals looking to switch or grow in digital marketing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Students who want to gain practical digital marketing skills alongside studies</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Entrepreneurs and business owners aiming to grow their brand online</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Freelancers and job seekers seeking flexible weekend learning</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Key Modules Covered in the Weekend Program:</strong></span></h3><p style=\"line-height:1.7;margin-bottom:10px;\"><span style=\"color:hsl(0, 0%, 0%);\">This 6-month weekend training is structured to provide deep practical knowledge of digital marketing fundamentals along with advanced strategies. Each module includes live assignments, case studies, and real-world campaign execution.</span></p><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Search Engine Optimization (SEO) - On-page, Off-page &amp; Technical SEO</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Search Engine Marketing (SEM) &amp; Google Ads</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Social Media Marketing (Facebook, Instagram, LinkedIn &amp; YouTube)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Paid Advertising &amp; ROI Optimization</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Content Marketing &amp; Blogging Strategy</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Email Marketing &amp; Mobile Marketing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Lead Generation Techniques &amp; Funnels</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Affiliate &amp; E-commerce Marketing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Website Creation &amp; Landing Page Optimization (No Coding)</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Analytics, Reporting &amp; Data Interpretation</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Conversion Rate Optimization (CRO) &amp; A/B Testing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">AI Tools &amp; Generative AI in Digital Marketing</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Remarketing, Retargeting &amp; Brand Building</span></li></ol><p style=\"line-height:1.7;margin-bottom:20px;\"><span style=\"color:hsl(0, 0%, 0%);\">Our Weekend Digital Marketing Course (6 Months) ensures you gain job-ready skills with flexible learning, practical exposure, and expert mentorship.</span></p><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Benefits of Weekend Digital Marketing Classes:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:30px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Learn at your convenience without affecting your weekday schedule</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Hands-on experience with live projects and industry tools</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Career-oriented curriculum aligned with current market demands</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Opportunities to specialize in SEO, PPC, SMM, Content Marketing &amp; Analytics</span></li></ol><h3 style=\"margin-bottom:5px;\"><span style=\"color:hsl(0, 0%, 0%);\"><strong>Career Scope After Completion:</strong></span></h3><ol style=\"line-height:1.8;margin-bottom:10px;padding-left:20px;\"><li><span style=\"color:hsl(0, 0%, 0%);\">Work as a Digital Marketing Executive, Strategist, Analyst, or Manager</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Join digital marketing agencies or corporate marketing teams</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Start freelancing or launch your own digital marketing agency</span></li><li><span style=\"color:hsl(0, 0%, 0%);\">Build a long-term, high-growth career in the digital industry</span></li></ol>', 'courses/PzFKkf7kpmSWXo7MLYGHrLSS4fKFdOhvU7QhW6iY.webp', 'Digital Marketing', 1, '2025-12-26 07:12:25', '2026-02-11 11:14:01');

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `state_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Alluri Sitharama Raju', NULL, NULL),
(2, 1, 'Anakapalli', NULL, NULL),
(3, 1, 'Anantapur', NULL, NULL),
(4, 1, 'Annamayya', NULL, NULL),
(5, 1, 'Bapatla', NULL, NULL),
(6, 1, 'Chittoor', NULL, NULL),
(7, 1, 'East Godavari', NULL, NULL),
(8, 1, 'Eluru', NULL, NULL),
(9, 1, 'Guntur', NULL, NULL),
(10, 1, 'Kadapa', NULL, NULL),
(11, 1, 'Kakinada', NULL, NULL),
(12, 1, 'Konaseema', NULL, NULL),
(13, 1, 'Krishna', NULL, NULL),
(14, 1, 'Kurnool', NULL, NULL),
(15, 1, 'Nandyal', NULL, NULL),
(16, 1, 'Nellore', NULL, NULL),
(17, 1, 'Palnadu', NULL, NULL),
(18, 1, 'Prakasam', NULL, NULL),
(19, 1, 'Sri Potti Sriramulu Nellore', NULL, NULL),
(20, 1, 'Srikakulam', NULL, NULL),
(21, 1, 'Tirupati', NULL, NULL),
(22, 1, 'Visakhapatnam', NULL, NULL),
(23, 1, 'Vizianagaram', NULL, NULL),
(24, 1, 'West Godavari', NULL, NULL),
(25, 1, 'YSR Kadapa', NULL, NULL),
(26, 1, 'NTR', NULL, NULL),
(27, 2, 'Anjaw', NULL, NULL),
(28, 2, 'Changlang', NULL, NULL),
(29, 2, 'Dibang Valley', NULL, NULL),
(30, 2, 'East Kameng', NULL, NULL),
(31, 2, 'East Siang', NULL, NULL),
(32, 2, 'Itanagar Capital Complex', NULL, NULL),
(33, 2, 'Kamle', NULL, NULL),
(34, 2, 'Kra Daadi', NULL, NULL),
(35, 2, 'Kurung Kumey', NULL, NULL),
(36, 2, 'Lepa Rada', NULL, NULL),
(37, 2, 'Lohit', NULL, NULL),
(38, 2, 'Longding', NULL, NULL),
(39, 2, 'Lower Dibang Valley', NULL, NULL),
(40, 2, 'Lower Siang', NULL, NULL),
(41, 2, 'Lower Subansiri', NULL, NULL),
(42, 2, 'Namsai', NULL, NULL),
(43, 2, 'Pakke-Kessang', NULL, NULL),
(44, 2, 'Papum Pare', NULL, NULL),
(45, 2, 'Shi-Yomi', NULL, NULL),
(46, 2, 'Siang', NULL, NULL),
(47, 2, 'Tawang', NULL, NULL),
(48, 2, 'Tirap', NULL, NULL),
(49, 2, 'Upper Dibang Valley', NULL, NULL),
(50, 2, 'Upper Siang', NULL, NULL),
(51, 2, 'Upper Subansiri', NULL, NULL),
(52, 2, 'West Kameng', NULL, NULL),
(53, 2, 'West Siang', NULL, NULL),
(54, 3, 'Baksa', NULL, NULL),
(55, 3, 'Barpeta', NULL, NULL),
(56, 3, 'Biswanath', NULL, NULL),
(57, 3, 'Bongaigaon', NULL, NULL),
(58, 3, 'Cachar', NULL, NULL),
(59, 3, 'Charaideo', NULL, NULL),
(60, 3, 'Chirang', NULL, NULL),
(61, 3, 'Darrang', NULL, NULL),
(62, 3, 'Dhemaji', NULL, NULL),
(63, 3, 'Dhubri', NULL, NULL),
(64, 3, 'Dibrugarh', NULL, NULL),
(65, 3, 'Dima Hasao', NULL, NULL),
(66, 3, 'Goalpara', NULL, NULL),
(67, 3, 'Golaghat', NULL, NULL),
(68, 3, 'Hailakandi', NULL, NULL),
(69, 3, 'Hojai', NULL, NULL),
(70, 3, 'Jorhat', NULL, NULL),
(71, 3, 'Kamrup', NULL, NULL),
(72, 3, 'Kamrup Metropolitan', NULL, NULL),
(73, 3, 'Karbi Anglong', NULL, NULL),
(74, 3, 'Karimganj', NULL, NULL),
(75, 3, 'Kokrajhar', NULL, NULL),
(76, 3, 'Lakhimpur', NULL, NULL),
(77, 3, 'Majuli', NULL, NULL),
(78, 3, 'Morigaon', NULL, NULL),
(79, 3, 'Nagaon', NULL, NULL),
(80, 3, 'Nalbari', NULL, NULL),
(81, 3, 'Sivasagar', NULL, NULL),
(82, 3, 'Sonitpur', NULL, NULL),
(83, 3, 'South Salmara-Mankachar', NULL, NULL),
(84, 3, 'Tinsukia', NULL, NULL),
(85, 3, 'Udalguri', NULL, NULL),
(86, 3, 'West Karbi Anglong', NULL, NULL),
(87, 3, 'Tamulpur', NULL, NULL),
(88, 3, 'Bajali', NULL, NULL),
(89, 4, 'Araria', NULL, NULL),
(90, 4, 'Arwal', NULL, NULL),
(91, 4, 'Aurangabad', NULL, NULL),
(92, 4, 'Banka', NULL, NULL),
(93, 4, 'Begusarai', NULL, NULL),
(94, 4, 'Bhagalpur', NULL, NULL),
(95, 4, 'Bhojpur', NULL, NULL),
(96, 4, 'Buxar', NULL, NULL),
(97, 4, 'Darbhanga', NULL, NULL),
(98, 4, 'East Champaran', NULL, NULL),
(99, 4, 'Gaya', NULL, NULL),
(100, 4, 'Gopalganj', NULL, NULL),
(101, 4, 'Jamui', NULL, NULL),
(102, 4, 'Jehanabad', NULL, NULL),
(103, 4, 'Kaimur', NULL, NULL),
(104, 4, 'Katihar', NULL, NULL),
(105, 4, 'Khagaria', NULL, NULL),
(106, 4, 'Kishanganj', NULL, NULL),
(107, 4, 'Lakhisarai', NULL, NULL),
(108, 4, 'Madhepura', NULL, NULL),
(109, 4, 'Madhubani', NULL, NULL),
(110, 4, 'Munger', NULL, NULL),
(111, 4, 'Muzaffarpur', NULL, NULL),
(112, 4, 'Nalanda', NULL, NULL),
(113, 4, 'Nawada', NULL, NULL),
(114, 4, 'Patna', NULL, NULL),
(115, 4, 'Purnia', NULL, NULL),
(116, 4, 'Rohtas', NULL, NULL),
(117, 4, 'Saharsa', NULL, NULL),
(118, 4, 'Samastipur', NULL, NULL),
(119, 4, 'Saran', NULL, NULL),
(120, 4, 'Sheikhpura', NULL, NULL),
(121, 4, 'Sheohar', NULL, NULL),
(122, 4, 'Sitamarhi', NULL, NULL),
(123, 4, 'Siwan', NULL, NULL),
(124, 4, 'Supaul', NULL, NULL),
(125, 4, 'Vaishali', NULL, NULL),
(126, 4, 'West Champaran', NULL, NULL),
(127, 5, 'Balod', NULL, NULL),
(128, 5, 'Baloda Bazar', NULL, NULL),
(129, 5, 'Balrampur', NULL, NULL),
(130, 5, 'Bastar', NULL, NULL),
(131, 5, 'Bemetara', NULL, NULL),
(132, 5, 'Bijapur', NULL, NULL),
(133, 5, 'Bilaspur', NULL, NULL),
(134, 5, 'Dantewada', NULL, NULL),
(135, 5, 'Dhamtari', NULL, NULL),
(136, 5, 'Durg', NULL, NULL),
(137, 5, 'Gariaband', NULL, NULL),
(138, 5, 'Gaurela-Pendra-Marwahi', NULL, NULL),
(139, 5, 'Janjgir-Champa', NULL, NULL),
(140, 5, 'Jashpur', NULL, NULL),
(141, 5, 'Kabirdham', NULL, NULL),
(142, 5, 'Kanker', NULL, NULL),
(143, 5, 'Kondagaon', NULL, NULL),
(144, 5, 'Korba', NULL, NULL),
(145, 5, 'Koriya', NULL, NULL),
(146, 5, 'Mahasamund', NULL, NULL),
(147, 5, 'Mungeli', NULL, NULL),
(148, 5, 'Narayanpur', NULL, NULL),
(149, 5, 'Raigarh', NULL, NULL),
(150, 5, 'Raipur', NULL, NULL),
(151, 5, 'Rajnandgaon', NULL, NULL),
(152, 5, 'Sukma', NULL, NULL),
(153, 5, 'Surajpur', NULL, NULL),
(154, 5, 'Surguja', NULL, NULL),
(155, 5, 'Sarangarh-Bilaigarh', NULL, NULL),
(156, 5, 'Manendragarh-Chirmiri-Bharatpur', NULL, NULL),
(157, 5, 'Mohla-Manpur-Ambagarh Chowki', NULL, NULL),
(158, 5, 'Khairagarh-Chhuikhadan-Gandai', NULL, NULL),
(159, 5, 'Shahdol', NULL, NULL),
(160, 6, 'North Goa', NULL, NULL),
(161, 6, 'South Goa', NULL, NULL),
(162, 7, 'Ahmedabad', NULL, NULL),
(163, 7, 'Amreli', NULL, NULL),
(164, 7, 'Anand', NULL, NULL),
(165, 7, 'Aravalli', NULL, NULL),
(166, 7, 'Banaskantha', NULL, NULL),
(167, 7, 'Bharuch', NULL, NULL),
(168, 7, 'Bhavnagar', NULL, NULL),
(169, 7, 'Botad', NULL, NULL),
(170, 7, 'Chhota Udepur', NULL, NULL),
(171, 7, 'Dahod', NULL, NULL),
(172, 7, 'Dang', NULL, NULL),
(173, 7, 'Devbhoomi Dwarka', NULL, NULL),
(174, 7, 'Gandhinagar', NULL, NULL),
(175, 7, 'Gir Somnath', NULL, NULL),
(176, 7, 'Jamnagar', NULL, NULL),
(177, 7, 'Junagadh', NULL, NULL),
(178, 7, 'Kheda', NULL, NULL),
(179, 7, 'Kutch', NULL, NULL),
(180, 7, 'Mahisagar', NULL, NULL),
(181, 7, 'Mehsana', NULL, NULL),
(182, 7, 'Morbi', NULL, NULL),
(183, 7, 'Narmada', NULL, NULL),
(184, 7, 'Navsari', NULL, NULL),
(185, 7, 'Panchmahal', NULL, NULL),
(186, 7, 'Patan', NULL, NULL),
(187, 7, 'Porbandar', NULL, NULL),
(188, 7, 'Rajkot', NULL, NULL),
(189, 7, 'Sabarkantha', NULL, NULL),
(190, 7, 'Surat', NULL, NULL),
(191, 7, 'Surendranagar', NULL, NULL),
(192, 7, 'Tapi', NULL, NULL),
(193, 7, 'Vadodara', NULL, NULL),
(194, 7, 'Valsad', NULL, NULL),
(195, 8, 'Ambala', NULL, NULL),
(196, 8, 'Bhiwani', NULL, NULL),
(197, 8, 'Charkhi Dadri', NULL, NULL),
(198, 8, 'Faridabad', NULL, NULL),
(199, 8, 'Fatehabad', NULL, NULL),
(200, 8, 'Gurugram', NULL, NULL),
(201, 8, 'Hisar', NULL, NULL),
(202, 8, 'Jhajjar', NULL, NULL),
(203, 8, 'Jind', NULL, NULL),
(204, 8, 'Kaithal', NULL, NULL),
(205, 8, 'Karnal', NULL, NULL),
(206, 8, 'Kurukshetra', NULL, NULL),
(207, 8, 'Mahendragarh', NULL, NULL),
(208, 8, 'Nuh', NULL, NULL),
(209, 8, 'Palwal', NULL, NULL),
(210, 8, 'Panchkula', NULL, NULL),
(211, 8, 'Panipat', NULL, NULL),
(212, 8, 'Rewari', NULL, NULL),
(213, 8, 'Rohtak', NULL, NULL),
(214, 8, 'Sirsa', NULL, NULL),
(215, 8, 'Sonipat', NULL, NULL),
(216, 8, 'Yamunanagar', NULL, NULL),
(217, 9, 'Bilaspur', NULL, NULL),
(218, 9, 'Chamba', NULL, NULL),
(219, 9, 'Hamirpur', NULL, NULL),
(220, 9, 'Kangra', NULL, NULL),
(221, 9, 'Kinnaur', NULL, NULL),
(222, 9, 'Kullu', NULL, NULL),
(223, 9, 'Lahaul and Spiti', NULL, NULL),
(224, 9, 'Mandi', NULL, NULL),
(225, 9, 'Shimla', NULL, NULL),
(226, 9, 'Sirmaur', NULL, NULL),
(227, 9, 'Solan', NULL, NULL),
(228, 9, 'Una', NULL, NULL),
(229, 10, 'Bokaro', NULL, NULL),
(230, 10, 'Chatra', NULL, NULL),
(231, 10, 'Deoghar', NULL, NULL),
(232, 10, 'Dhanbad', NULL, NULL),
(233, 10, 'Dumka', NULL, NULL),
(234, 10, 'East Singhbhum', NULL, NULL),
(235, 10, 'Garhwa', NULL, NULL),
(236, 10, 'Giridih', NULL, NULL),
(237, 10, 'Godda', NULL, NULL),
(238, 10, 'Gumla', NULL, NULL),
(239, 10, 'Hazaribagh', NULL, NULL),
(240, 10, 'Jamtara', NULL, NULL),
(241, 10, 'Khunti', NULL, NULL),
(242, 10, 'Koderma', NULL, NULL),
(243, 10, 'Latehar', NULL, NULL),
(244, 10, 'Lohardaga', NULL, NULL),
(245, 10, 'Pakur', NULL, NULL),
(246, 10, 'Palamu', NULL, NULL),
(247, 10, 'Ramgarh', NULL, NULL),
(248, 10, 'Ranchi', NULL, NULL),
(249, 10, 'Sahebganj', NULL, NULL),
(250, 10, 'Seraikela Kharsawan', NULL, NULL),
(251, 10, 'Simdega', NULL, NULL),
(252, 10, 'West Singhbhum', NULL, NULL),
(253, 11, 'Bagalkot', NULL, NULL),
(254, 11, 'Bangalore Rural', NULL, NULL),
(255, 11, 'Bangalore Urban', NULL, NULL),
(256, 11, 'Belagavi', NULL, NULL),
(257, 11, 'Ballari', NULL, NULL),
(258, 11, 'Bidar', NULL, NULL),
(259, 11, 'Chamarajanagar', NULL, NULL),
(260, 11, 'Chikballapur', NULL, NULL),
(261, 11, 'Chikkamagaluru', NULL, NULL),
(262, 11, 'Chitradurga', NULL, NULL),
(263, 11, 'Dakshina Kannada', NULL, NULL),
(264, 11, 'Davanagere', NULL, NULL),
(265, 11, 'Dharwad', NULL, NULL),
(266, 11, 'Gadag', NULL, NULL),
(267, 11, 'Hassan', NULL, NULL),
(268, 11, 'Haveri', NULL, NULL),
(269, 11, 'Kalaburagi', NULL, NULL),
(270, 11, 'Kodagu', NULL, NULL),
(271, 11, 'Kolar', NULL, NULL),
(272, 11, 'Koppal', NULL, NULL),
(273, 11, 'Mandya', NULL, NULL),
(274, 11, 'Mysuru', NULL, NULL),
(275, 11, 'Raichur', NULL, NULL),
(276, 11, 'Ramanagara', NULL, NULL),
(277, 11, 'Shivamogga', NULL, NULL),
(278, 11, 'Tumakuru', NULL, NULL),
(279, 11, 'Udupi', NULL, NULL),
(280, 11, 'Uttara Kannada', NULL, NULL),
(281, 11, 'Vijayapura', NULL, NULL),
(282, 11, 'Yadgir', NULL, NULL),
(283, 11, 'Vijayanagara', NULL, NULL),
(284, 12, 'Alappuzha', NULL, NULL),
(285, 12, 'Ernakulam', NULL, NULL),
(286, 12, 'Idukki', NULL, NULL),
(287, 12, 'Kannur', NULL, NULL),
(288, 12, 'Kasaragod', NULL, NULL),
(289, 12, 'Kollam', NULL, NULL),
(290, 12, 'Kottayam', NULL, NULL),
(291, 12, 'Kozhikode', NULL, NULL),
(292, 12, 'Malappuram', NULL, NULL),
(293, 12, 'Palakkad', NULL, NULL),
(294, 12, 'Pathanamthitta', NULL, NULL),
(295, 12, 'Thiruvananthapuram', NULL, NULL),
(296, 12, 'Thrissur', NULL, NULL),
(297, 12, 'Wayanad', NULL, NULL),
(298, 13, 'Agar Malwa', NULL, NULL),
(299, 13, 'Alirajpur', NULL, NULL),
(300, 13, 'Anuppur', NULL, NULL),
(301, 13, 'Ashoknagar', NULL, NULL),
(302, 13, 'Balaghat', NULL, NULL),
(303, 13, 'Barwani', NULL, NULL),
(304, 13, 'Betul', NULL, NULL),
(305, 13, 'Bhind', NULL, NULL),
(306, 13, 'Bhopal', NULL, NULL),
(307, 13, 'Burhanpur', NULL, NULL),
(308, 13, 'Chhatarpur', NULL, NULL),
(309, 13, 'Chhindwara', NULL, NULL),
(310, 13, 'Damoh', NULL, NULL),
(311, 13, 'Datia', NULL, NULL),
(312, 13, 'Dewas', NULL, NULL),
(313, 13, 'Dhar', NULL, NULL),
(314, 13, 'Dindori', NULL, NULL),
(315, 13, 'Guna', NULL, NULL),
(316, 13, 'Gwalior', NULL, NULL),
(317, 13, 'Harda', NULL, NULL),
(318, 13, 'Hoshangabad', NULL, NULL),
(319, 13, 'Indore', NULL, NULL),
(320, 13, 'Jabalpur', NULL, NULL),
(321, 13, 'Jhabua', NULL, NULL),
(322, 13, 'Katni', NULL, NULL),
(323, 13, 'Khandwa', NULL, NULL),
(324, 13, 'Khargone', NULL, NULL),
(325, 13, 'Mandla', NULL, NULL),
(326, 13, 'Mandsaur', NULL, NULL),
(327, 13, 'Morena', NULL, NULL),
(328, 13, 'Narsinghpur', NULL, NULL),
(329, 13, 'Neemuch', NULL, NULL),
(330, 13, 'Niwari', NULL, NULL),
(331, 13, 'Panna', NULL, NULL),
(332, 13, 'Raisen', NULL, NULL),
(333, 13, 'Rajgarh', NULL, NULL),
(334, 13, 'Ratlam', NULL, NULL),
(335, 13, 'Rewa', NULL, NULL),
(336, 13, 'Sagar', NULL, NULL),
(337, 13, 'Satna', NULL, NULL),
(338, 13, 'Sehore', NULL, NULL),
(339, 13, 'Seoni', NULL, NULL),
(340, 13, 'Shahdol', NULL, NULL),
(341, 13, 'Shajapur', NULL, NULL),
(342, 13, 'Sheopur', NULL, NULL),
(343, 13, 'Shivpuri', NULL, NULL),
(344, 13, 'Sidhi', NULL, NULL),
(345, 13, 'Singrauli', NULL, NULL),
(346, 13, 'Tikamgarh', NULL, NULL),
(347, 13, 'Ujjain', NULL, NULL),
(348, 13, 'Umaria', NULL, NULL),
(349, 13, 'Vidisha', NULL, NULL),
(350, 14, 'Ahmednagar', NULL, NULL),
(351, 14, 'Akola', NULL, NULL),
(352, 14, 'Amravati', NULL, NULL),
(353, 14, 'Aurangabad', NULL, NULL),
(354, 14, 'Beed', NULL, NULL),
(355, 14, 'Bhandara', NULL, NULL),
(356, 14, 'Buldhana', NULL, NULL),
(357, 14, 'Chandrapur', NULL, NULL),
(358, 14, 'Dhule', NULL, NULL),
(359, 14, 'Gadchiroli', NULL, NULL),
(360, 14, 'Gondia', NULL, NULL),
(361, 14, 'Hingoli', NULL, NULL),
(362, 14, 'Jalgaon', NULL, NULL),
(363, 14, 'Jalna', NULL, NULL),
(364, 14, 'Kolhapur', NULL, NULL),
(365, 14, 'Latur', NULL, NULL),
(366, 14, 'Mumbai City', NULL, NULL),
(367, 14, 'Mumbai Suburban', NULL, NULL),
(368, 14, 'Nagpur', NULL, NULL),
(369, 14, 'Nanded', NULL, NULL),
(370, 14, 'Nandurbar', NULL, NULL),
(371, 14, 'Nashik', NULL, NULL),
(372, 14, 'Osmanabad', NULL, NULL),
(373, 14, 'Palghar', NULL, NULL),
(374, 14, 'Parbhani', NULL, NULL),
(375, 14, 'Pune', NULL, NULL),
(376, 14, 'Raigad', NULL, NULL),
(377, 14, 'Ratnagiri', NULL, NULL),
(378, 14, 'Sangli', NULL, NULL),
(379, 14, 'Satara', NULL, NULL),
(380, 14, 'Sindhudurg', NULL, NULL),
(381, 14, 'Solapur', NULL, NULL),
(382, 14, 'Thane', NULL, NULL),
(383, 14, 'Wardha', NULL, NULL),
(384, 14, 'Washim', NULL, NULL),
(385, 14, 'Yavatmal', NULL, NULL),
(386, 15, 'Bishnupur', NULL, NULL),
(387, 15, 'Chandel', NULL, NULL),
(388, 15, 'Churachandpur', NULL, NULL),
(389, 15, 'Imphal East', NULL, NULL),
(390, 15, 'Imphal West', NULL, NULL),
(391, 15, 'Jiribam', NULL, NULL),
(392, 15, 'Kakching', NULL, NULL),
(393, 15, 'Kamjong', NULL, NULL),
(394, 15, 'Kangpokpi', NULL, NULL),
(395, 15, 'Noney', NULL, NULL),
(396, 15, 'Pherzawl', NULL, NULL),
(397, 15, 'Senapati', NULL, NULL),
(398, 15, 'Tamenglong', NULL, NULL),
(399, 15, 'Tengnoupal', NULL, NULL),
(400, 15, 'Thoubal', NULL, NULL),
(401, 15, 'Ukhrul', NULL, NULL),
(402, 16, 'East Garo Hills', NULL, NULL),
(403, 16, 'East Jaintia Hills', NULL, NULL),
(404, 16, 'East Khasi Hills', NULL, NULL),
(405, 16, 'North Garo Hills', NULL, NULL),
(406, 16, 'Ri-Bhoi', NULL, NULL),
(407, 16, 'South Garo Hills', NULL, NULL),
(408, 16, 'South West Garo Hills', NULL, NULL),
(409, 16, 'South West Khasi Hills', NULL, NULL),
(410, 16, 'West Garo Hills', NULL, NULL),
(411, 16, 'West Jaintia Hills', NULL, NULL),
(412, 16, 'West Khasi Hills', NULL, NULL),
(413, 16, 'Eastern West Khasi Hills', NULL, NULL),
(414, 17, 'Aizawl', NULL, NULL),
(415, 17, 'Champhai', NULL, NULL),
(416, 17, 'Hnahthial', NULL, NULL),
(417, 17, 'Khawzawl', NULL, NULL),
(418, 17, 'Kolasib', NULL, NULL),
(419, 17, 'Lawngtlai', NULL, NULL),
(420, 17, 'Lunglei', NULL, NULL),
(421, 17, 'Mamit', NULL, NULL),
(422, 17, 'Saitual', NULL, NULL),
(423, 17, 'Serchhip', NULL, NULL),
(424, 17, 'Siaha', NULL, NULL),
(425, 18, 'Chümoukedima', NULL, NULL),
(426, 18, 'Dimapur', NULL, NULL),
(427, 18, 'Kiphire', NULL, NULL),
(428, 18, 'Kohima', NULL, NULL),
(429, 18, 'Longleng', NULL, NULL),
(430, 18, 'Mokokchung', NULL, NULL),
(431, 18, 'Mon', NULL, NULL),
(432, 18, 'Niuland', NULL, NULL),
(433, 18, 'Noklak', NULL, NULL),
(434, 18, 'Peren', NULL, NULL),
(435, 18, 'Phek', NULL, NULL),
(436, 18, 'Shamator', NULL, NULL),
(437, 18, 'Tseminyü', NULL, NULL),
(438, 18, 'Tuensang', NULL, NULL),
(439, 18, 'Wokha', NULL, NULL),
(440, 18, 'Zunheboto', NULL, NULL),
(441, 19, 'Angul', NULL, NULL),
(442, 19, 'Balangir', NULL, NULL),
(443, 19, 'Balasore', NULL, NULL),
(444, 19, 'Bargarh', NULL, NULL),
(445, 19, 'Bhadrak', NULL, NULL),
(446, 19, 'Boudh', NULL, NULL),
(447, 19, 'Cuttack', NULL, NULL),
(448, 19, 'Deogarh', NULL, NULL),
(449, 19, 'Dhenkanal', NULL, NULL),
(450, 19, 'Gajapati', NULL, NULL),
(451, 19, 'Ganjam', NULL, NULL),
(452, 19, 'Jagatsinghpur', NULL, NULL),
(453, 19, 'Jajpur', NULL, NULL),
(454, 19, 'Jharsuguda', NULL, NULL),
(455, 19, 'Kalahandi', NULL, NULL),
(456, 19, 'Kandhamal', NULL, NULL),
(457, 19, 'Kendrapara', NULL, NULL),
(458, 19, 'Kendujhar', NULL, NULL),
(459, 19, 'Khordha', NULL, NULL),
(460, 19, 'Koraput', NULL, NULL),
(461, 19, 'Malkangiri', NULL, NULL),
(462, 19, 'Mayurbhanj', NULL, NULL),
(463, 19, 'Nabarangpur', NULL, NULL),
(464, 19, 'Nayagarh', NULL, NULL),
(465, 19, 'Nuapada', NULL, NULL),
(466, 19, 'Puri', NULL, NULL),
(467, 19, 'Rayagada', NULL, NULL),
(468, 19, 'Sambalpur', NULL, NULL),
(469, 19, 'Subarnapur', NULL, NULL),
(470, 19, 'Sundargarh', NULL, NULL),
(471, 20, 'Amritsar', NULL, NULL),
(472, 20, 'Barnala', NULL, NULL),
(473, 20, 'Bathinda', NULL, NULL),
(474, 20, 'Faridkot', NULL, NULL),
(475, 20, 'Fatehgarh Sahib', NULL, NULL),
(476, 20, 'Fazilka', NULL, NULL),
(477, 20, 'Firozpur', NULL, NULL),
(478, 20, 'Gurdaspur', NULL, NULL),
(479, 20, 'Hoshiarpur', NULL, NULL),
(480, 20, 'Jalandhar', NULL, NULL),
(481, 20, 'Kapurthala', NULL, NULL),
(482, 20, 'Ludhiana', NULL, NULL),
(483, 20, 'Malerkotla', NULL, NULL),
(484, 20, 'Mansa', NULL, NULL),
(485, 20, 'Moga', NULL, NULL),
(486, 20, 'Muktsar', NULL, NULL),
(487, 20, 'Pathankot', NULL, NULL),
(488, 20, 'Patiala', NULL, NULL),
(489, 20, 'Rupnagar', NULL, NULL),
(490, 20, 'Sangrur', NULL, NULL),
(491, 20, 'SAS Nagar', NULL, NULL),
(492, 20, 'Shaheed Bhagat Singh Nagar', NULL, NULL),
(493, 20, 'Tarn Taran', NULL, NULL),
(494, 21, 'Ajmer', NULL, NULL),
(495, 21, 'Alwar', NULL, NULL),
(496, 21, 'Banswara', NULL, NULL),
(497, 21, 'Baran', NULL, NULL),
(498, 21, 'Barmer', NULL, NULL),
(499, 21, 'Bharatpur', NULL, NULL),
(500, 21, 'Bhilwara', NULL, NULL),
(501, 21, 'Bikaner', NULL, NULL),
(502, 21, 'Bundi', NULL, NULL),
(503, 21, 'Chittorgarh', NULL, NULL),
(504, 21, 'Churu', NULL, NULL),
(505, 21, 'Dausa', NULL, NULL),
(506, 21, 'Dholpur', NULL, NULL),
(507, 21, 'Dungarpur', NULL, NULL),
(508, 21, 'Hanumangarh', NULL, NULL),
(509, 21, 'Jaipur', NULL, NULL),
(510, 21, 'Jaisalmer', NULL, NULL),
(511, 21, 'Jalore', NULL, NULL),
(512, 21, 'Jhalawar', NULL, NULL),
(513, 21, 'Jhunjhunu', NULL, NULL),
(514, 21, 'Jodhpur', NULL, NULL),
(515, 21, 'Karauli', NULL, NULL),
(516, 21, 'Kota', NULL, NULL),
(517, 21, 'Nagaur', NULL, NULL),
(518, 21, 'Pali', NULL, NULL),
(519, 21, 'Pratapgarh', NULL, NULL),
(520, 21, 'Rajsamand', NULL, NULL),
(521, 21, 'Sawai Madhopur', NULL, NULL),
(522, 21, 'Sikar', NULL, NULL),
(523, 21, 'Sirohi', NULL, NULL),
(524, 21, 'Sri Ganganagar', NULL, NULL),
(525, 21, 'Tonk', NULL, NULL),
(526, 21, 'Udaipur', NULL, NULL),
(527, 21, 'Ajmer', NULL, NULL),
(528, 21, 'Alwar', NULL, NULL),
(529, 21, 'Banswara', NULL, NULL),
(530, 21, 'Baran', NULL, NULL),
(531, 21, 'Barmer', NULL, NULL),
(532, 21, 'Bharatpur', NULL, NULL),
(533, 21, 'Bhilwara', NULL, NULL),
(534, 21, 'Bikaner', NULL, NULL),
(535, 21, 'Bundi', NULL, NULL),
(536, 21, 'Chittorgarh', NULL, NULL),
(537, 21, 'Churu', NULL, NULL),
(538, 21, 'Dausa', NULL, NULL),
(539, 21, 'Dholpur', NULL, NULL),
(540, 21, 'Dungarpur', NULL, NULL),
(541, 21, 'Hanumangarh', NULL, NULL),
(542, 21, 'Jaipur', NULL, NULL),
(543, 21, 'Jaisalmer', NULL, NULL),
(544, 21, 'Jalore', NULL, NULL),
(545, 21, 'Jhalawar', NULL, NULL),
(546, 21, 'Jhunjhunu', NULL, NULL),
(547, 21, 'Jodhpur', NULL, NULL),
(548, 21, 'Karauli', NULL, NULL),
(549, 21, 'Kota', NULL, NULL),
(550, 21, 'Nagaur', NULL, NULL),
(551, 21, 'Pali', NULL, NULL),
(552, 21, 'Pratapgarh', NULL, NULL),
(553, 21, 'Rajsamand', NULL, NULL),
(554, 21, 'Sawai Madhopur', NULL, NULL),
(555, 21, 'Sikar', NULL, NULL),
(556, 21, 'Sirohi', NULL, NULL),
(557, 21, 'Sri Ganganagar', NULL, NULL),
(558, 21, 'Tonk', NULL, NULL),
(559, 21, 'Udaipur', NULL, NULL),
(560, 22, 'Gangtok', NULL, NULL),
(561, 22, 'Mangan', NULL, NULL),
(562, 22, 'Namchi', NULL, NULL),
(563, 22, 'Gyalshing', NULL, NULL),
(564, 22, 'Pakyong', NULL, NULL),
(565, 22, 'Soreng', NULL, NULL),
(566, 23, 'Ariyalur', NULL, NULL),
(567, 23, 'Chengalpattu', NULL, NULL),
(568, 23, 'Chennai', NULL, NULL),
(569, 23, 'Coimbatore', NULL, NULL),
(570, 23, 'Cuddalore', NULL, NULL),
(571, 23, 'Dharmapuri', NULL, NULL),
(572, 23, 'Dindigul', NULL, NULL),
(573, 23, 'Erode', NULL, NULL),
(574, 23, 'Kallakurichi', NULL, NULL),
(575, 23, 'Kanchipuram', NULL, NULL),
(576, 23, 'Kanyakumari', NULL, NULL),
(577, 23, 'Karur', NULL, NULL),
(578, 23, 'Krishnagiri', NULL, NULL),
(579, 23, 'Madurai', NULL, NULL),
(580, 23, 'Mayiladuthurai', NULL, NULL),
(581, 23, 'Nagapattinam', NULL, NULL),
(582, 23, 'Namakkal', NULL, NULL),
(583, 23, 'Nilgiris', NULL, NULL),
(584, 23, 'Perambalur', NULL, NULL),
(585, 23, 'Pudukkottai', NULL, NULL),
(586, 23, 'Ramanathapuram', NULL, NULL),
(587, 23, 'Ranipet', NULL, NULL),
(588, 23, 'Salem', NULL, NULL),
(589, 23, 'Sivaganga', NULL, NULL),
(590, 23, 'Tenkasi', NULL, NULL),
(591, 23, 'Thanjavur', NULL, NULL),
(592, 23, 'Theni', NULL, NULL),
(593, 23, 'Thoothukudi', NULL, NULL),
(594, 23, 'Tiruchirappalli', NULL, NULL),
(595, 23, 'Tirunelveli', NULL, NULL),
(596, 23, 'Tirupathur', NULL, NULL),
(597, 23, 'Tiruppur', NULL, NULL),
(598, 23, 'Tiruvallur', NULL, NULL),
(599, 23, 'Tiruvannamalai', NULL, NULL),
(600, 23, 'Tiruvarur', NULL, NULL),
(601, 23, 'Vellore', NULL, NULL),
(602, 23, 'Viluppuram', NULL, NULL),
(603, 23, 'Virudhunagar', NULL, NULL),
(604, 24, 'Adilabad', NULL, NULL),
(605, 24, 'Bhadradri Kothagudem', NULL, NULL),
(606, 24, 'Hanamkonda', NULL, NULL),
(607, 24, 'Hyderabad', NULL, NULL),
(608, 24, 'Jagtial', NULL, NULL),
(609, 24, 'Jangaon', NULL, NULL),
(610, 24, 'Jayashankar Bhupalpally', NULL, NULL),
(611, 24, 'Jogulamba Gadwal', NULL, NULL),
(612, 24, 'Kamareddy', NULL, NULL),
(613, 24, 'Karimnagar', NULL, NULL),
(614, 24, 'Khammam', NULL, NULL),
(615, 24, 'Komaram Bheem Asifabad', NULL, NULL),
(616, 24, 'Mahabubabad', NULL, NULL),
(617, 24, 'Mahabubnagar', NULL, NULL),
(618, 24, 'Mancherial', NULL, NULL),
(619, 24, 'Medak', NULL, NULL),
(620, 24, 'Medchal–Malkajgiri', NULL, NULL),
(621, 24, 'Mulugu', NULL, NULL),
(622, 24, 'Nagarkurnool', NULL, NULL),
(623, 24, 'Nalgonda', NULL, NULL),
(624, 24, 'Narayanpet', NULL, NULL),
(625, 24, 'Nirmal', NULL, NULL),
(626, 24, 'Nizamabad', NULL, NULL),
(627, 24, 'Peddapalli', NULL, NULL),
(628, 24, 'Rajanna Sircilla', NULL, NULL),
(629, 24, 'Rangareddy', NULL, NULL),
(630, 24, 'Sangareddy', NULL, NULL),
(631, 24, 'Siddipet', NULL, NULL),
(632, 24, 'Suryapet', NULL, NULL),
(633, 24, 'Vikarabad', NULL, NULL),
(634, 24, 'Wanaparthy', NULL, NULL),
(635, 24, 'Warangal', NULL, NULL),
(636, 24, 'Yadadri Bhuvanagiri', NULL, NULL),
(637, 25, 'Dhalai', NULL, NULL),
(638, 25, 'Gomati', NULL, NULL),
(639, 25, 'Khowai', NULL, NULL),
(640, 25, 'North Tripura', NULL, NULL),
(641, 25, 'Sepahijala', NULL, NULL),
(642, 25, 'South Tripura', NULL, NULL),
(643, 25, 'Unakoti', NULL, NULL),
(644, 25, 'West Tripura', NULL, NULL),
(645, 26, 'Agra', NULL, NULL),
(646, 26, 'Aligarh', NULL, NULL),
(647, 26, 'Ambedkar Nagar', NULL, NULL),
(648, 26, 'Amethi', NULL, NULL),
(649, 26, 'Amroha', NULL, NULL),
(650, 26, 'Auraiya', NULL, NULL),
(651, 26, 'Ayodhya', NULL, NULL),
(652, 26, 'Azamgarh', NULL, NULL),
(653, 26, 'Baghpat', NULL, NULL),
(654, 26, 'Bahraich', NULL, NULL),
(655, 26, 'Ballia', NULL, NULL),
(656, 26, 'Balrampur', NULL, NULL),
(657, 26, 'Banda', NULL, NULL),
(658, 26, 'Barabanki', NULL, NULL),
(659, 26, 'Bareilly', NULL, NULL),
(660, 26, 'Basti', NULL, NULL),
(661, 26, 'Bhadohi', NULL, NULL),
(662, 26, 'Bijnor', NULL, NULL),
(663, 26, 'Budaun', NULL, NULL),
(664, 26, 'Bulandshahr', NULL, NULL),
(665, 26, 'Chandauli', NULL, NULL),
(666, 26, 'Chitrakoot', NULL, NULL),
(667, 26, 'Deoria', NULL, NULL),
(668, 26, 'Etah', NULL, NULL),
(669, 26, 'Etawah', NULL, NULL),
(670, 26, 'Farrukhabad', NULL, NULL),
(671, 26, 'Fatehpur', NULL, NULL),
(672, 26, 'Firozabad', NULL, NULL),
(673, 26, 'Gautam Buddha Nagar', NULL, NULL),
(674, 26, 'Ghaziabad', NULL, NULL),
(675, 26, 'Ghazipur', NULL, NULL),
(676, 26, 'Gonda', NULL, NULL),
(677, 26, 'Gorakhpur', NULL, NULL),
(678, 26, 'Hamirpur', NULL, NULL),
(679, 26, 'Hapur', NULL, NULL),
(680, 26, 'Hardoi', NULL, NULL),
(681, 26, 'Hathras', NULL, NULL),
(682, 26, 'Jalaun', NULL, NULL),
(683, 26, 'Jaunpur', NULL, NULL),
(684, 26, 'Jhansi', NULL, NULL),
(685, 26, 'Kannauj', NULL, NULL),
(686, 26, 'Kanpur Dehat', NULL, NULL),
(687, 26, 'Kanpur Nagar', NULL, NULL),
(688, 26, 'Kasganj', NULL, NULL),
(689, 26, 'Kaushambi', NULL, NULL),
(690, 26, 'Kheri', NULL, NULL),
(691, 26, 'Kushinagar', NULL, NULL),
(692, 26, 'Lalitpur', NULL, NULL),
(693, 26, 'Lucknow', NULL, NULL),
(694, 26, 'Maharajganj', NULL, NULL),
(695, 26, 'Mahoba', NULL, NULL),
(696, 26, 'Mainpuri', NULL, NULL),
(697, 26, 'Mathura', NULL, NULL),
(698, 26, 'Noida', NULL, NULL),
(699, 26, 'Meerut', NULL, NULL),
(700, 26, 'Mirzapur', NULL, NULL),
(701, 26, 'Moradabad', NULL, NULL),
(702, 26, 'Muzaffarnagar', NULL, NULL),
(703, 26, 'Pilibhit', NULL, NULL),
(704, 26, 'Pratapgarh', NULL, NULL),
(705, 26, 'Prayagraj', NULL, NULL),
(706, 26, 'Rae Bareli', NULL, NULL),
(707, 26, 'Rampur', NULL, NULL),
(708, 26, 'Saharanpur', NULL, NULL),
(709, 26, 'Sambhal', NULL, NULL),
(710, 26, 'Sant Kabir Nagar', NULL, NULL),
(711, 26, 'Shahjahanpur', NULL, NULL),
(712, 26, 'Shamli', NULL, NULL),
(713, 26, 'Shravasti', NULL, NULL),
(714, 26, 'Siddharthnagar', NULL, NULL),
(715, 26, 'Sitapur', NULL, NULL),
(716, 26, 'Sonbhadra', NULL, NULL),
(717, 26, 'Sultanpur', NULL, NULL),
(718, 26, 'Unnao', NULL, NULL),
(719, 26, 'Varanasi', NULL, NULL),
(720, 27, 'Almora', NULL, NULL),
(721, 27, 'Bageshwar', NULL, NULL),
(722, 27, 'Chamoli', NULL, NULL),
(723, 27, 'Champawat', NULL, NULL),
(724, 27, 'Dehradun', NULL, NULL),
(725, 27, 'Haridwar', NULL, NULL),
(726, 27, 'Nainital', NULL, NULL),
(727, 27, 'Pauri Garhwal', NULL, NULL),
(728, 27, 'Pithoragarh', NULL, NULL),
(729, 27, 'Rudraprayag', NULL, NULL),
(730, 27, 'Tehri Garhwal', NULL, NULL),
(731, 27, 'Udham Singh Nagar', NULL, NULL),
(732, 27, 'Uttarkashi', NULL, NULL),
(733, 28, 'Alipurduar', NULL, NULL),
(734, 28, 'Bankura', NULL, NULL),
(735, 28, 'Birbhum', NULL, NULL),
(736, 28, 'Cooch Behar', NULL, NULL),
(737, 28, 'Dakshin Dinajpur', NULL, NULL),
(738, 28, 'Darjeeling', NULL, NULL),
(739, 28, 'Hooghly', NULL, NULL),
(740, 28, 'Howrah', NULL, NULL),
(741, 28, 'Jalpaiguri', NULL, NULL),
(742, 28, 'Jhargram', NULL, NULL),
(743, 28, 'Kalimpong', NULL, NULL),
(744, 28, 'Kolkata', NULL, NULL),
(745, 28, 'Malda', NULL, NULL),
(746, 28, 'Murshidabad', NULL, NULL),
(747, 28, 'Nadia', NULL, NULL),
(748, 28, 'North 24 Parganas', NULL, NULL),
(749, 28, 'Paschim Bardhaman', NULL, NULL),
(750, 28, 'Paschim Medinipur', NULL, NULL),
(751, 28, 'Purba Bardhaman', NULL, NULL),
(752, 28, 'Purba Medinipur', NULL, NULL),
(753, 28, 'Purulia', NULL, NULL),
(754, 28, 'South 24 Parganas', NULL, NULL),
(755, 28, 'Uttar Dinajpur', NULL, NULL),
(756, 29, 'Nicobar', NULL, NULL),
(757, 29, 'North and Middle Andaman', NULL, NULL),
(758, 29, 'South Andaman', NULL, NULL),
(759, 30, 'Chandigarh', NULL, NULL),
(760, 31, 'Dadra and Nagar Haveli', NULL, NULL),
(761, 31, 'Daman', NULL, NULL),
(762, 31, 'Diu', NULL, NULL),
(763, 32, 'Central Delhi', NULL, NULL),
(764, 32, 'East Delhi', NULL, NULL),
(765, 32, 'New Delhi', NULL, NULL),
(766, 32, 'North Delhi', NULL, NULL),
(767, 32, 'North East Delhi', NULL, NULL),
(768, 32, 'North West Delhi', NULL, NULL),
(769, 32, 'Shahdara', NULL, NULL),
(770, 32, 'South Delhi', NULL, NULL),
(771, 32, 'South East Delhi', NULL, NULL),
(772, 32, 'South West Delhi', NULL, NULL),
(773, 32, 'West Delhi', NULL, NULL),
(774, 33, 'Anantnag', NULL, NULL),
(775, 33, 'Bandipora', NULL, NULL),
(776, 33, 'Baramulla', NULL, NULL),
(777, 33, 'Budgam', NULL, NULL),
(778, 33, 'Doda', NULL, NULL),
(779, 33, 'Ganderbal', NULL, NULL),
(780, 33, 'Jammu', NULL, NULL),
(781, 33, 'Kathua', NULL, NULL),
(782, 33, 'Kishtwar', NULL, NULL),
(783, 33, 'Kulgam', NULL, NULL),
(784, 33, 'Kupwara', NULL, NULL),
(785, 33, 'Poonch', NULL, NULL),
(786, 33, 'Pulwama', NULL, NULL),
(787, 33, 'Rajouri', NULL, NULL),
(788, 33, 'Ramban', NULL, NULL),
(789, 33, 'Reasi', NULL, NULL),
(790, 33, 'Samba', NULL, NULL),
(791, 33, 'Shopian', NULL, NULL),
(792, 33, 'Srinagar', NULL, NULL),
(793, 33, 'Udhampur', NULL, NULL),
(794, 34, 'Kargil', NULL, NULL),
(795, 34, 'Leh', NULL, NULL),
(796, 35, 'Lakshadweep', NULL, NULL),
(797, 36, 'Puducherry', NULL, NULL),
(798, 36, 'Karaikal', NULL, NULL),
(799, 36, 'Mahe', NULL, NULL),
(800, 36, 'Yanam', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `course` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`id`, `name`, `email`, `phone`, `course`, `message`, `created_at`, `updated_at`) VALUES
(25, 'Umashankara', 'umashankara.pillappa@gmail.com', '9880165545', 'Digital Marketing', 'Hi I want to learn AI tools', '2026-03-11 22:01:25', '2026-03-11 22:01:25'),
(26, 'Test', 'ravikumar.thinkadvertizing@gmail.com', '9717339995', 'Digital Marketing', 'Test hello', '2026-03-16 09:46:13', '2026-03-16 09:46:13'),
(27, 'Test', 'tech.thinkadvertizing@gmail.com', '8292176161', 'Digital Marketing', 'Testing Purpose', '2026-03-28 11:40:41', '2026-03-28 11:40:41'),
(28, 'test', 'test123k@gmail.com', '3333333333', 'Digital Marketing', 'huguhi', '2026-03-28 12:02:05', '2026-03-28 12:02:05'),
(29, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '9717339995', 'Digital Marketing', 'Hello', '2026-03-28 13:07:35', '2026-03-28 13:07:35'),
(30, 'Test', 'test123k@gmail.com', '3333333333', 'Digital Marketing', 'udtrdu', '2026-03-28 13:40:18', '2026-03-28 13:40:18'),
(31, 'testing', 'tech.thinkadvertizing@gmail.com', '8292176161', 'Information Technology (IT)', 'Test', '2026-03-28 14:03:36', '2026-03-28 14:03:36'),
(32, 'teret', 'tgregafg@gmail.com', '9292929292', 'Digital Marketing', 'fdg', '2026-03-28 14:04:43', '2026-03-28 14:04:43'),
(33, 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '9717339955', 'Digital Marketing', 'hello', '2026-03-28 14:16:44', '2026-03-28 14:16:44'),
(34, 'Test', 'test123k@gmail.com', '5545555555', 'Digital Marketing', '55555555555555', '2026-03-28 14:21:10', '2026-03-28 14:21:10'),
(35, 'test', 'test123@gmail.com', '6555434565', 'Information Technology (IT)', 'testing', '2026-04-08 17:17:27', '2026-04-08 17:17:27'),
(36, 'Md Shahabuddin', 'Ansari@gmail.com', '8292176161', 'Digital Marketing', 'Testing purpose', '2026-05-25 13:10:54', '2026-05-25 13:10:54');

-- --------------------------------------------------------

--
-- Table structure for table `enroll_nows`
--

CREATE TABLE `enroll_nows` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mode` varchar(255) DEFAULT NULL,
  `occupation` varchar(255) NOT NULL,
  `candidate_name` varchar(255) NOT NULL,
  `father_name` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `phone` varchar(255) NOT NULL,
  `alt_phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `permanent_address` text NOT NULL,
  `present_address` text NOT NULL,
  `edu_twe_degree` varchar(255) NOT NULL,
  `edu_twe_year` varchar(255) NOT NULL,
  `edu_twe_status` varchar(255) NOT NULL,
  `edu_ug_degree` varchar(255) DEFAULT NULL,
  `edu_ug_year` varchar(255) DEFAULT NULL,
  `edu_ug_status` varchar(255) DEFAULT NULL,
  `edu_pg_degree` varchar(255) DEFAULT NULL,
  `edu_pg_year` varchar(255) DEFAULT NULL,
  `edu_pg_status` varchar(255) DEFAULT NULL,
  `course` varchar(255) NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `batch_location` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`batch_location`)),
  `why_join` text NOT NULL,
  `hear_about` varchar(255) NOT NULL,
  `other_specify_here` text DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `registration_no` varchar(255) DEFAULT NULL,
  `payment_response` longtext DEFAULT NULL,
  `amount` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enroll_nows`
--

INSERT INTO `enroll_nows` (`id`, `mode`, `occupation`, `candidate_name`, `father_name`, `gender`, `dob`, `phone`, `alt_phone`, `email`, `permanent_address`, `present_address`, `edu_twe_degree`, `edu_twe_year`, `edu_twe_status`, `edu_ug_degree`, `edu_ug_year`, `edu_ug_status`, `edu_pg_degree`, `edu_pg_year`, `edu_pg_status`, `course`, `batch_id`, `batch_location`, `why_join`, `hear_about`, `other_specify_here`, `payment_status`, `order_id`, `registration_no`, `payment_response`, `amount`, `created_at`, `updated_at`) VALUES
(168, NULL, 'Student', 'testing', 'xyz', 'Male', '1998-07-25', '7898798796', NULL, 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', '2024', 'Completed', 'Advanced in Digital Marketing 3 Months', 22, '[\"1\"]', 'Testing', 'Google', NULL, 'failed', 'ORD_1770789620', NULL, '{\"order_id\":\"ORD_1770789620\",\"tracking_id\":\"114293098658\",\"bank_ref_no\":\"null\",\"order_status\":\"Timeout\",\"failure_message\":\"\",\"payment_mode\":\"\",\"card_name\":\"\",\"status_code\":\"null\",\"status_message\":\"\",\"currency\":\"INR\",\"amount\":\"500.00\",\"billing_name\":\"testing\",\"billing_address\":\"\",\"billing_city\":\"\",\"billing_state\":\"\",\"billing_zip\":\"\",\"billing_country\":\"\",\"billing_tel\":\"7898798796\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"500.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"11\\/02\\/2026 11:30:21\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '500', '2026-02-11 11:30:20', '2026-02-11 11:45:57'),
(169, NULL, 'Student', 'xyz', 'abc', 'Male', '1999-11-11', '8998798798', NULL, 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2016', 'Completed', 'Post Graduate', '2024', 'Completed', 'Advanced in Digital Marketing 3 Months', 22, '[\"2\"]', 'test', 'Google', NULL, 'failed', 'ORD_1770800137', NULL, '{\"order_id\":\"ORD_1770800137\",\"tracking_id\":\"114293732920\",\"bank_ref_no\":\"null\",\"order_status\":\"Timeout\",\"failure_message\":\"\",\"payment_mode\":\"\",\"card_name\":\"\",\"status_code\":\"null\",\"status_message\":\"\",\"currency\":\"INR\",\"amount\":\"500.00\",\"billing_name\":\"xyz\",\"billing_address\":\"\",\"billing_city\":\"\",\"billing_state\":\"\",\"billing_zip\":\"\",\"billing_country\":\"\",\"billing_tel\":\"8998798798\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"500.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"11\\/02\\/2026 14:25:38\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '500', '2026-02-11 14:25:37', '2026-02-11 14:40:53'),
(170, NULL, 'Student', 'Test', 'Test', 'Male', '1999-02-05', '8999898988', NULL, 'asdfgh123@gmail.com', 'Delhi', 'Delhi', '12th', '2019', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', '2024', 'Completed', 'Advanced in Digital Marketing 3 Months', 22, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1771232358', NULL, NULL, '500', '2026-02-16 14:29:18', '2026-02-16 14:29:19'),
(171, NULL, 'Student', 'Test1', 'Test', 'Male', '1999-02-05', '8999898988', NULL, 'asdfgh123@gmail.com', 'Delhi', 'Delhi', '12th', '2019', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', '2024', 'Completed', 'Master in Digital Marketing 6 Months', 22, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1771232909', NULL, NULL, '500', '2026-02-16 14:38:29', '2026-02-16 14:38:29'),
(172, NULL, 'Student', 'Test2', 'Test', 'Male', '1999-02-05', '8999898988', NULL, 'asdfgh123@gmail.com', 'Delhi', 'Delhi', '12th', '2019', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', '2024', 'Completed', 'Weekend Classes for Digital Marketing 6 Months', 36, '\"3\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1771232955', NULL, NULL, '500', '2026-02-16 14:39:15', '2026-02-16 14:39:16'),
(174, NULL, 'Student', 'testing', 'xyz', 'Male', '1999-02-05', '8798798988', NULL, 'testing1234@gmail.com', 'Noida', 'Noida', '12th', '2016', 'Completed', 'Under Graduate', '2024', 'Completed', 'Post Graduate', '2026', 'Appearing', 'Advanced in Digital Marketing 3 Months', 23, '\"2\"', 'testing', 'Google', NULL, 'pending', 'ORD_1771237113', NULL, NULL, '500', '2026-02-16 15:48:33', '2026-02-16 15:48:34'),
(175, NULL, 'Student', 'Test', 'abc', 'Male', '1999-02-05', '8989898798', NULL, 'tech.thinkadvertizing@gmail.com', 'test', 'test', '12th', '2018', 'Completed', 'Under Graduate', '2023', 'Completed', 'Post Graduate', '2025', 'Completed', 'Web Designing 6 Months', 27, '\"2\"', 'test', 'Google', NULL, 'pending', 'ORD_1771329085', NULL, NULL, '500', '2026-02-17 17:21:25', '2026-02-17 17:21:25'),
(178, NULL, 'Student', 'dfgfhfgnhgc', 'rdghygvjn', 'Female', '2000-02-02', '7889789879', NULL, 'tech.thinkadvertizing@gmail.com', 'fdgfdh', 'fdgfdh', '12th', '2011', 'Completed', 'Under Graduate', '2013', 'Completed', 'Post Graduate', '2016', 'Completed', 'Master in Digital Marketing 6 Months', 36, '\"2\"', 'testing', 'Google', NULL, 'pending', 'ORD_1771842227', NULL, NULL, '500', '2026-02-23 15:53:47', '2026-02-23 15:53:47'),
(184, NULL, 'Student', 'test', 'testq', 'Male', '1998-07-25', '9867878978', NULL, 'ashfjk@gmail.com', 'Noida', 'Noida', '12th', '2016', 'Completed', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Master in Digital Marketing 6 Months', 36, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1773900210', NULL, NULL, '500', '2026-03-19 11:33:30', '2026-03-19 11:33:30'),
(185, NULL, 'Student', 'test', 'testq', 'Male', '1998-07-25', '9867878978', NULL, 'ashfjk@gmail.com', 'Noida', 'Noida', '12th', '2016', 'Completed', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Weekend Classes for Digital Marketing 6 Months', 36, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1773900228', NULL, NULL, '500', '2026-03-19 11:33:48', '2026-03-19 11:33:48'),
(186, NULL, 'Student', 'test', 'testq', 'Male', '1998-07-25', '9867878978', NULL, 'ashfjk@gmail.com', 'Noida', 'Noida', '12th', '2016', 'Completed', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 36, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1773900238', NULL, NULL, NULL, '2026-03-19 11:33:58', '2026-03-19 11:33:58'),
(187, NULL, 'Student', 'test', 'testq', 'Male', '1998-07-25', '9867878978', NULL, 'ashfjk@gmail.com', 'Noida', 'Noida', '12th', '2016', 'Completed', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 36, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1773900252', NULL, NULL, NULL, '2026-03-19 11:34:12', '2026-03-19 11:34:12'),
(188, NULL, 'Student', 'TEST TODAY', 'hwrh', 'Male', '2009-01-18', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2025', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'dva', 'Google', NULL, 'pending', 'ORD_1773910231', NULL, NULL, NULL, '2026-03-19 14:20:31', '2026-03-19 14:20:31'),
(189, NULL, 'Student', 'TEST TODAY', 'hwrh', 'Male', '2010-01-19', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2020', 'Completed', 'Under Graduate', '2020', 'Appearing', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 23, '\"2\"', 'afwa', 'Google', NULL, 'pending', 'ORD_1773910419', NULL, NULL, '500', '2026-03-19 14:23:39', '2026-03-19 14:23:39'),
(190, NULL, 'Student', 'TEST TODAY', 'hwrh', 'Male', '2011-03-03', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2005', 'Completed', 'Under Graduate', '2007', 'Appearing', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 24, '\"2\"', 'jn', 'Google', NULL, 'pending', 'ORD_1773910808', NULL, NULL, '500', '2026-03-19 14:30:08', '2026-03-19 14:30:09'),
(191, NULL, 'Student', 'test', 'testq', 'Male', '2011-02-18', '6586787689', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2020', 'Completed', 'Under Graduate', '2023', 'Completed', 'Post Graduate', '2025', 'Completed', 'Basic in Digital Marketing 3 Months', 24, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1773914068', NULL, NULL, '500', '2026-03-19 15:24:28', '2026-03-19 15:24:28'),
(192, NULL, 'Student', 'test', 'testq', 'Male', '2011-02-18', '6586787689', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2020', 'Completed', 'Under Graduate', '2023', 'Completed', 'Post Graduate', '2025', 'Completed', 'Master in Digital Marketing 6 Months', 24, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1773914321', NULL, NULL, '500', '2026-03-19 15:28:41', '2026-03-19 15:28:41'),
(193, NULL, 'Student', 'test', 'testq', 'Male', '2011-02-18', '6586787689', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2020', 'Completed', 'Under Graduate', '2023', 'Completed', 'Post Graduate', '2025', 'Completed', 'Weekend Classes for Digital Marketing 6 Months', 24, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1773914349', NULL, NULL, '500', '2026-03-19 15:29:09', '2026-03-19 15:29:10'),
(194, NULL, 'Student', 'test', 'testq', 'Male', '2011-02-18', '6586787689', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2020', 'Completed', 'Under Graduate', '2023', 'Completed', 'Post Graduate', '2025', 'Completed', 'Basic in Digital Marketing 3 Months', 24, '\"2\"', 'Test', 'Social Media', NULL, 'pending', 'ORD_1773914366', NULL, NULL, '1', '2026-03-19 15:29:26', '2026-03-19 15:29:26'),
(195, NULL, 'Student', 'Test1', 'testqtuir', 'Male', '2011-03-15', '8292176161', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'Test', 'Google', NULL, 'paid', 'ORD_1773916512', 'SG1903202600001', '{\"order_id\":\"ORD_1773916512\",\"tracking_id\":\"114374245931\",\"bank_ref_no\":\"368291528191\",\"order_status\":\"Success\",\"failure_message\":\"\",\"payment_mode\":\"Unified Payments\",\"card_name\":\"UPI\",\"status_code\":\"null\",\"status_message\":\"Transaction Successful-NA-0\",\"currency\":\"INR\",\"amount\":\"1.00\",\"billing_name\":\"Test1\",\"billing_address\":\"Delhi\",\"billing_city\":\"New Delhi\",\"billing_state\":\"New Delhi\",\"billing_zip\":\"110025\",\"billing_country\":\"India\",\"billing_tel\":\"8292176161\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"1.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"19\\/03\\/2026 16:05:13\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '1', '2026-03-19 16:05:12', '2026-03-19 16:05:53'),
(196, NULL, 'Student', 'Test Ansari', 'testqeeee', 'Male', '2008-10-18', '6878798989', '7898798798', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"3\"', 'Test', 'Social Media', NULL, 'paid', 'ORD_1773917743', 'SG1903202600002', '{\"order_id\":\"ORD_1773917743\",\"tracking_id\":\"114374283689\",\"bank_ref_no\":\"175045476260\",\"order_status\":\"Success\",\"failure_message\":\"\",\"payment_mode\":\"Unified Payments\",\"card_name\":\"UPI\",\"status_code\":\"null\",\"status_message\":\"Transaction Successful-NA-0\",\"currency\":\"INR\",\"amount\":\"1.00\",\"billing_name\":\"Test Ansari\",\"billing_address\":\"Delhi\",\"billing_city\":\"New Delhi\",\"billing_state\":\"New Delhi\",\"billing_zip\":\"110025\",\"billing_country\":\"India\",\"billing_tel\":\"6878798989\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"1.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"19\\/03\\/2026 16:25:43\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '1', '2026-03-19 16:25:43', '2026-03-19 16:26:33'),
(197, NULL, 'Student', 'Test Ansari', 'Ansari', 'Male', '2011-03-10', '8292176161', '7676867867', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 23, '\"2\"', 'Test', 'Social Media', NULL, 'paid', 'ORD_1773918299', 'SG1903202600003', '{\"order_id\":\"ORD_1773918299\",\"tracking_id\":\"114374304206\",\"bank_ref_no\":\"440007178351\",\"order_status\":\"Success\",\"failure_message\":\"\",\"payment_mode\":\"Unified Payments\",\"card_name\":\"UPI\",\"status_code\":\"null\",\"status_message\":\"Transaction Successful-NA-0\",\"currency\":\"INR\",\"amount\":\"1.00\",\"billing_name\":\"Test Ansari\",\"billing_address\":\"Delhi\",\"billing_city\":\"New Delhi\",\"billing_state\":\"New Delhi\",\"billing_zip\":\"110025\",\"billing_country\":\"India\",\"billing_tel\":\"8292176161\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"1.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"19\\/03\\/2026 16:35:00\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '1', '2026-03-19 16:34:59', '2026-03-19 16:35:41'),
(198, NULL, 'Student', 'Test', 'Wyeydhc', 'Male', '2011-03-10', '8959568988', NULL, 'shshdxh@gmail.com', 'Delhi', 'Delhi', '12th', '2009', 'Completed', 'Under Graduate', '2020', 'Completed', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1773921914', NULL, NULL, '500', '2026-03-19 17:35:14', '2026-03-19 17:35:14'),
(199, NULL, 'Student', 'Test it', 'Testqqqq', 'Male', '2011-03-12', '8989595988', NULL, 'sjshsddhch@gmail.com', 'Delhi', 'Delhi', '12th', '2021', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'Web Designing 6 Months', 38, '\"3\"', 'Delhi', 'Social Media', NULL, 'pending', 'ORD_1773922011', NULL, NULL, '500', '2026-03-19 17:36:51', '2026-03-19 17:36:51'),
(200, NULL, 'Student', 'Test it', 'Testqqqq', 'Male', '2011-03-12', '8989595988', NULL, 'sjshsddhch@gmail.com', 'Delhi', 'Delhi', '12th', '2021', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'PHP 6 Months', 38, '\"3\"', 'Delhi', 'Social Media', NULL, 'pending', 'ORD_1773922020', NULL, NULL, '500', '2026-03-19 17:37:00', '2026-03-19 17:37:01'),
(201, NULL, 'Student', 'Test it', 'Testqqqq', 'Male', '2011-03-12', '8989595988', NULL, 'sjshsddhch@gmail.com', 'Delhi', 'Delhi', '12th', '2021', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'JAVA 6 Months', 38, '\"3\"', 'Delhi', 'Social Media', NULL, 'pending', 'ORD_1773922031', NULL, NULL, '500', '2026-03-19 17:37:11', '2026-03-19 17:37:11'),
(202, NULL, 'Student', 'siya', 'ssp', 'Female', '2005-02-24', '6789000000', NULL, 'pc.thinkadvertizing@gmail.com', 'noida', 'noida', '12th', '2025', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 23, '\"3\"', 'for digital knowledge', 'Google', NULL, 'pending', 'ORD_1774264845', NULL, NULL, '500', '2026-03-23 16:50:45', '2026-03-23 16:50:45'),
(203, NULL, 'Student', 'TEST TT', 'TEST', 'Male', '2011-03-27', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2014', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'hello', 'Google', NULL, 'pending', 'ORD_1774684892', NULL, NULL, '500', '2026-03-28 13:31:32', '2026-03-28 13:31:32'),
(204, NULL, 'Student', 'Test', 'Test', 'Male', '2011-03-15', '9717339995', NULL, 'rizwanalam.srm@gmail.com', '930431438360', '930431438360', '12th', '2001', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 23, '\"3\"', 'jhgkhg', 'Google', NULL, 'pending', 'ORD_1774797947', NULL, NULL, '500', '2026-03-29 20:55:47', '2026-03-29 20:55:48'),
(205, NULL, 'Student', 'test', 'testqtuir', 'Male', '2011-03-30', '8989898989', NULL, 'tech.thinkadvertizing@gmail.com', 'Noida', 'Noida', '12th', '2012', 'Completed', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 23, '\"2\"', 'Test', 'Google', NULL, 'failed', 'ORD_1774933088', NULL, '{\"order_id\":\"ORD_1774933088\",\"tracking_id\":\"114402219434\",\"bank_ref_no\":\"null\",\"order_status\":\"Timeout\",\"failure_message\":\"\",\"payment_mode\":\"\",\"card_name\":\"\",\"status_code\":\"null\",\"status_message\":\"\",\"currency\":\"INR\",\"amount\":\"500.00\",\"billing_name\":\"test\",\"billing_address\":\"\",\"billing_city\":\"\",\"billing_state\":\"\",\"billing_zip\":\"\",\"billing_country\":\"\",\"billing_tel\":\"8989898989\",\"billing_email\":\"tech.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"500.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"31\\/03\\/2026 10:28:09\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '500', '2026-03-31 10:28:08', '2026-03-31 10:43:15'),
(206, NULL, 'Student', 'TEST TODAY', 'hwrh', 'Male', '2011-03-16', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2012', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'hjv', 'Google', NULL, 'failed', 'ORD_1774954302', NULL, '{\"order_id\":\"ORD_1774954302\",\"tracking_id\":\"114403097209\",\"bank_ref_no\":\"null\",\"order_status\":\"Timeout\",\"failure_message\":\"\",\"payment_mode\":\"\",\"card_name\":\"\",\"status_code\":\"null\",\"status_message\":\"\",\"currency\":\"INR\",\"amount\":\"500.00\",\"billing_name\":\"TEST TODAY\",\"billing_address\":\"\",\"billing_city\":\"\",\"billing_state\":\"\",\"billing_zip\":\"\",\"billing_country\":\"\",\"billing_tel\":\"9717339995\",\"billing_email\":\"ravikumar.thinkadvertizing@gmail.com\",\"delivery_name\":\"\",\"delivery_address\":\"\",\"delivery_city\":\"\",\"delivery_state\":\"\",\"delivery_zip\":\"\",\"delivery_country\":\"\",\"delivery_tel\":\"\",\"merchant_param1\":\"\",\"merchant_param2\":\"\",\"merchant_param3\":\"\",\"merchant_param4\":\"\",\"merchant_param5\":\"\",\"vault\":\"N\",\"offer_type\":\"null\",\"offer_code\":\"null\",\"discount_value\":\"0.0\",\"mer_amount\":\"500.00\",\"eci_value\":\"null\",\"retry\":\"N\",\"response_code\":\"null\",\"billing_notes\":\"\",\"trans_date\":\"31\\/03\\/2026 16:34:20\",\"bin_country\":\"\",\"auth_ref_num\":\"\"}', '500', '2026-03-31 16:21:42', '2026-03-31 16:49:35'),
(207, NULL, 'Student', 'TEST TODAY', 'hwrh', 'Male', '2011-03-30', '9717339995', '9717339995', 'ravikumar.thinkadvertizing@gmail.com', 'New Ashok Nagar', 'New Ashok Nagar', '12th', '2016', 'Appearing', 'Under Graduate', NULL, NULL, 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'hjbkjb', 'Google', NULL, 'pending', 'ORD_1774957626', NULL, NULL, '500', '2026-03-31 17:17:06', '2026-03-31 17:17:07'),
(208, NULL, 'Student', 'Test Ansari', 'testq', 'Male', '2011-03-23', '8798798989', NULL, 'tech.thinkadvertizing@gmail.com', 'Delhi', 'Delhi', '12th', '2016', 'Completed', 'Under Graduate', '2021', 'Completed', 'Post Graduate', NULL, NULL, 'Basic in Digital Marketing 3 Months', 22, '\"2\"', 'Test', 'Google', NULL, 'pending', 'ORD_1775018691', NULL, NULL, '500', '2026-04-01 10:14:51', '2026-04-01 10:14:52');

-- --------------------------------------------------------

--
-- Table structure for table `faculties`
--

CREATE TABLE `faculties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `profile` varchar(255) DEFAULT NULL,
  `experience` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faculties`
--

INSERT INTO `faculties` (`id`, `name`, `profile`, `experience`, `image`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Nasim Akhtar', 'SEO', '4 Year', 'faculties/t3oVE75x6YDQ3mfkc0Eq66qQnHso4oNiosFiFt59.webp', 1, '2025-12-20 13:03:54', '2025-12-20 19:01:26'),
(3, 'Vishal', 'Video', '5 Year', 'faculties/1ZRKsSuzVBREQQENIFy7VPkfiDs0GFdvGbIMQOYW.png', 1, '2025-12-20 13:04:59', '2025-12-22 04:13:01'),
(4, 'Ravi Kant', 'SEO', '4 Year', 'faculties/e02aRwVH9LoCfHCZERjG3YzOj22Cvhr1ZicKvu2W.webp', 1, '2025-12-20 13:05:47', '2025-12-22 04:17:27'),
(6, 'Saloni', 'SMO', '4 Year', 'faculties/HrJgnOctcK01iJMpcyEOfpDEHN6IZLoJ8DVgdS2K.png', 1, '2025-12-20 13:06:57', '2025-12-22 04:14:18'),
(7, 'Praveen', 'Graphics', '5 Year', 'faculties/ynJPm7xe3B1WvfLvPbcDbxtltVM6U8GUOGhwZ3rB.png', 1, '2025-12-20 13:07:48', '2025-12-22 04:14:30'),
(10, 'Md Shahabuddin', 'Digital Marketing', '5 Years', 'faculties/8V7mduFcuic1bQUooz3U4rD8Lyz5Img1czODxxq5.jpg', 1, '2026-02-21 15:48:17', '2026-04-10 16:53:32');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `header_settings`
--

CREATE TABLE `header_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `working_hours` varchar(255) DEFAULT NULL,
  `show_facebook` tinyint(1) NOT NULL DEFAULT 1,
  `facebook_url` varchar(255) DEFAULT NULL,
  `show_twitter` tinyint(1) NOT NULL DEFAULT 1,
  `twitter_url` varchar(255) DEFAULT NULL,
  `show_instagram` tinyint(1) NOT NULL DEFAULT 1,
  `instagram_url` varchar(255) DEFAULT NULL,
  `show_linkedin` tinyint(1) NOT NULL DEFAULT 1,
  `linkedin_url` varchar(255) DEFAULT NULL,
  `show_youtube` tinyint(1) NOT NULL DEFAULT 1,
  `youtube_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `header_settings`
--

INSERT INTO `header_settings` (`id`, `email`, `phone`, `whatsapp`, `address`, `working_hours`, `show_facebook`, `facebook_url`, `show_twitter`, `twitter_url`, `show_instagram`, `instagram_url`, `show_linkedin`, `linkedin_url`, `show_youtube`, `youtube_url`, `created_at`, `updated_at`) VALUES
(1, 'Enquiry@skillsgrow.co.in', '9711555224', '9711555226', 'AltF Mohan Cooperative – Plot No A 26, Block B, 3rd Floor TR-319, New Delhi, Delhi 110044', 'Monday -Saturday at 10:00am-5:00pm', 1, 'https://www.facebook.com/profile.php?id=61578467524641', 1, 'https://x.com/skillsgrow_', 1, 'https://www.instagram.com/skillsgrowofficial/', 1, 'https://www.linkedin.com/company/skillsgrowofficial/?viewAsMember=true', 1, 'https://www.youtube.com/@skillsgrow_official', '2025-12-05 00:36:49', '2026-02-14 14:56:31');

-- --------------------------------------------------------

--
-- Table structure for table `hire_staff_requests`
--

CREATE TABLE `hire_staff_requests` (
  `id` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `contact_person` varchar(255) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `message` text DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL,
  `otp_verified` tinyint(1) NOT NULL DEFAULT 0,
  `otp_sent_at` timestamp NULL DEFAULT NULL,
  `otp_attempts` tinyint(4) NOT NULL DEFAULT 0,
  `state` varchar(100) NOT NULL,
  `district` varchar(100) DEFAULT NULL,
  `hiring_for` varchar(255) DEFAULT NULL,
  `experience` varchar(50) DEFAULT NULL,
  `openings` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `hire_staff_requests`
--

INSERT INTO `hire_staff_requests` (`id`, `company_name`, `contact_person`, `mobile`, `email`, `address`, `message`, `otp`, `otp_verified`, `otp_sent_at`, `otp_attempts`, `state`, `district`, `hiring_for`, `experience`, `openings`, `created_at`, `updated_at`) VALUES
(1, 'concentrix pvt ltd', 'Neha', '8750767778', 'abc@gmail.com', 'bihar', NULL, NULL, 0, NULL, 0, 'Bihar', 'Banka', 'web_developer', '5+', 2, '2026-01-22 09:10:25', NULL),
(2, 'Thinkadvertizing pvt ltd', 'Neha', '8750767780', 'testinquiry@gmail.com', 'Delhi', NULL, NULL, 0, NULL, 0, 'Delhi', 'Central Delhi', 'web_designer', '5+', 1, '2026-01-22 09:11:43', NULL),
(3, 'concentrix', 'abc', '8750767790', 'vikaskumar.think09@gmail.com', 'Noida', 'Testing', NULL, 0, NULL, 0, 'Uttar Pradesh', 'Noida', 'web_developer', '5+', 2, '2026-01-23 08:57:50', NULL),
(4, 'abc', 'xyz', '8750767792', 'testinquiry@gmail.com', 'noida', 'noooo', NULL, 0, NULL, 0, 'Uttar Pradesh', 'Lucknow', 'web_developer', '5+', 2, '2026-01-23 09:41:57', NULL),
(5, 'google', 'test', '8750767779', 'tech.thinkadvertizing@gmail.com', 'noida', 'assd sdas', '373226', 0, '2026-01-23 15:57:00', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:27:00', NULL),
(6, 'google', 'test', '8750767779', 'tech.thinkadvertizing@gmail.com', 'noida', 'assd sdas', '835587', 0, '2026-01-23 15:57:00', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:27:00', NULL),
(7, 'google', 'test', '8750767779', 'abc@gmail.com', 'wdqw', 'sdadqwsd', '378450', 0, '2026-01-23 15:58:31', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:28:31', NULL),
(8, 'google', 'test', '8750767779', 'abc@gmail.com', 'wdqw', 'sdadqwsd', '143159', 0, '2026-01-23 16:01:51', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:31:51', NULL),
(9, 'google', 'test', '8750767779', 'abc@gmail.com', 'wdqw', 'sdadqwsd', '569818', 0, '2026-01-23 16:01:59', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:31:59', NULL),
(10, 'google', 'test', '8750767779', 'abc@gmail.com', 'wdqw', 'sdadqwsd', '610986', 0, '2026-01-23 16:02:03', 0, '26', 'Noida', 'web_developer', '5+', 2, '2026-01-23 10:32:03', NULL),
(71, 'think', 'abc', '8750767778', 'vikaskumar.think09@gmail.com', 'asdas asdasd', 'sadasda sdasd', '938516', 1, '2026-01-27 16:56:43', 0, 'Chhattisgarh', 'Bemetara', 'smo_executive', '1–2', 2, '2026-01-27 16:56:43', '2026-01-27 16:57:16'),
(72, 'test', 'zyx', '8989897656', 'tech.thinkadvertizing@gmail.com', 'noida', NULL, '224525', 1, '2026-01-28 10:30:26', 0, 'Bihar', 'Begusarai', 'seo_executive', '0–1', 6, '2026-01-28 10:30:26', '2026-01-28 10:30:54'),
(73, 'Test', 'Test', '7887788777', 'tech.thinkadvertizing@gmail.com', 'Banka', NULL, '932846', 1, '2026-01-28 10:35:19', 0, 'Bihar', 'Banka', 'seo_executive', '1–2', 2, '2026-01-28 10:35:19', '2026-01-28 10:35:47'),
(74, 'Test', 'Test', '9493949597', 'tech.thinkadvertizing@gmail.com', 'noida', NULL, '524173', 1, '2026-01-29 11:19:52', 0, 'Bihar', 'Araria', 'seo_executive', '1–2', 5, '2026-01-29 11:19:52', '2026-01-29 11:20:33');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_applications`
--

CREATE TABLE `job_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `apply_for` varchar(255) NOT NULL,
  `experience` varchar(255) NOT NULL,
  `last_salary` int(11) DEFAULT NULL,
  `expected_salary` int(11) DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL,
  `otp_verified` tinyint(1) NOT NULL DEFAULT 0,
  `resume` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `otp_sent_at` timestamp NULL DEFAULT NULL,
  `otp_attempts` tinyint(4) NOT NULL DEFAULT 0,
  `voice` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_applications`
--

INSERT INTO `job_applications` (`id`, `name`, `phone`, `email`, `state`, `district`, `apply_for`, `experience`, `last_salary`, `expected_salary`, `otp`, `otp_verified`, `resume`, `created_at`, `updated_at`, `otp_sent_at`, `otp_attempts`, `voice`) VALUES
(1, 'Test', '8750768682', 'vikaskumar.think09@gmail.com', 'Andhra Pradesh', 'Anantapur', 'SEO-TL', '3-4', 200000, 300000, NULL, 1, 'job_applications/resumes/G7Gm9zjj3tAC3E6AuDNidjwZ9Tj7Hq73uYMI2iqf.pdf', '2026-01-21 06:56:58', '2026-01-28 16:56:56', NULL, 0, NULL),
(2, 'Kayum', '8750876578', 'kayum87098@gmail.com', NULL, NULL, 'Web Developer', '3-4', NULL, NULL, NULL, 1, 'job_applications/resumes/CmK7arkt4OGBYPEN71OeSwICJeTBOxdCfaynyg3v.pdf', '2026-01-21 17:10:08', '2026-01-21 17:10:54', NULL, 0, NULL),
(3, 'abc', '3454345456', 'ravikumar.thinkadvertizing@gmail.com', NULL, NULL, 'Web Developer', '3-4', NULL, NULL, NULL, 1, 'job_applications/resumes/rpFb1WNIABBiJ4ZzZZhRkmm0jBCWd40nykc0YEht.pdf', '2026-01-21 17:14:33', '2026-01-21 17:15:15', NULL, 0, NULL),
(4, 'test', '9717339995', 'manager.saet@gmail.com', NULL, NULL, 'SMO', '0-6', NULL, NULL, NULL, 1, NULL, '2026-01-22 21:02:47', '2026-01-23 10:03:23', NULL, 0, NULL),
(5, 'Md Shahabuddin', '8292176161', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'New Delhi', 'Web Designer', '2-3', 300000, 25000, '401913', 0, NULL, '2026-01-27 10:47:53', '2026-01-27 10:47:53', '2026-01-27 10:47:53', 0, NULL),
(6, 'Test for mobile', '7878877889', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'New Delhi', 'Web Developer', '2-3', 300000, 25000, NULL, 1, 'job_applications/resumes/jUXeBY94VS71uNZd8KFBdKH4cjqKIUWWUzIoDYTs.pdf', '2026-01-27 11:19:55', '2026-01-27 11:27:01', NULL, 0, NULL),
(7, 'test for web', '7897890790', 'tech.thinkadvertizing@gmail.com', 'Uttar Pradesh', 'Noida', 'Web Developer', '2-3', 300000, 25000, '635152', 0, NULL, '2026-01-27 11:45:04', '2026-01-27 11:45:04', '2026-01-27 11:45:04', 0, NULL),
(8, 'test', '7878898978', 'kayum87098@gmail.com', 'Andhra Pradesh', 'Alluri Sitharama Raju', 'SEO', '0', 120, 120, NULL, 1, 'job_applications/resumes/iLGaA9u2LTLfpJwVvEY6m5MEi8ESFfdMb7bDqYTS.pdf', '2026-01-27 11:56:40', '2026-01-27 11:58:05', NULL, 0, NULL),
(9, 'test for web', '7898989879', 'tech.thinkadvertizing@gmail.com', 'Chhattisgarh', 'Balrampur', 'Graphics', '1-2', 3000, 30, NULL, 1, 'job_applications/resumes/h4RVZzah0kdQAqQrT3xXo8qGOxliNv4i3Md3b0zf.pdf', '2026-01-27 11:59:17', '2026-01-27 12:02:43', NULL, 0, NULL),
(10, 'Test', '8297689789', 'tech.thinkadvertizing@gmail.com', 'Bihar', 'Banka', 'SMO-TL', '0-6', 34000, 5500, NULL, 1, NULL, '2026-01-27 12:03:31', '2026-01-27 12:04:51', NULL, 0, NULL),
(11, 'test for web', '7899978787', 'tech.thinkadvertizing@gmail.com', 'Bihar', 'Darbhanga', 'Video Editor', '1-2', 400000, 30000, NULL, 1, 'job_applications/resumes/J6aqgQ9NG2KKdF5Otf063LrMIpkJ5ZwlaybuXpQL.pdf', '2026-01-27 12:06:59', '2026-01-27 12:09:47', NULL, 0, NULL),
(12, 'testing', '8979658798', 'tech.thinkadvertizing@gmail.com', 'Bihar', 'Siwan', 'SEO-TL', '1-2', 300000, 25000, NULL, 1, 'job_applications/resumes/QEiyPwiQRiybW715gVRGPfPPG9w5I51JhKeQADVr.pdf', '2026-01-27 13:15:15', '2026-01-27 13:15:49', NULL, 0, NULL),
(13, 'Xyz for mobile', '7675757585', 'tech.thinkadvertizing@gmail.com', 'Delhi', 'New Delhi', 'Web Developer', '1-2', 400000, 30000, NULL, 1, 'job_applications/resumes/vUMX5k69kMlDybb0Td1Y2XtNZ82GehVFbd5zP50d.pdf', '2026-01-28 10:07:46', '2026-01-28 10:08:35', NULL, 0, NULL),
(14, 'abc', '9879878998', 'tech.thinkadvertizing@gmail.com', 'Bihar', 'Siwan', 'Web Developer', '0-6', 400000, 35000, NULL, 1, 'job_applications/resumes/C9urt2XJ6YCp9zNcsK2LuT9RK9k3v74aohCxAFmK.docx', '2026-01-28 10:09:45', '2026-01-28 10:14:19', NULL, 0, NULL),
(15, 'testing for web', '8787878989', 'tech.thinkadvertizing@gmail.com', 'Andhra Pradesh', 'Anakapalli', 'Graphics', '2-3', 400000, 45000, NULL, 1, 'job_applications/resumes/LIpKwAfR0tShghjmvl4QX7VYqEPa8ZOomxLmWgN5.docx', '2026-01-28 10:20:02', '2026-01-28 10:20:35', NULL, 0, NULL),
(16, 'Test', '7688796789', 'tech.thinkadvertizing@gmail.com', 'Uttar Pradesh', 'Etawah', 'SEO-TL', '2-3', 300000, 500000, '463822', 0, NULL, '2026-01-29 10:42:18', '2026-01-29 10:42:18', '2026-01-29 10:42:18', 0, NULL),
(17, 'test', '8778987989', 'tech.thinkadvertizing@gmail.com', 'Bihar', 'Patna', 'SMO', '1-2', 300000, 500000, '569086', 0, NULL, '2026-01-29 10:44:55', '2026-01-29 10:44:55', '2026-01-29 10:44:55', 0, NULL),
(18, 'test', '7987897898', 'tech.thinkadvertizing@gmail.com', 'Dadra and Nagar Haveli and Daman & Diu', 'Dadra and Nagar Haveli', 'Video Editor', '1-2', 300000, 500000, NULL, 1, 'job_applications/resumes/xJyzRQ5gErvgSvIxKb3Y4SuxzNKeLvRWK44T8umY.pdf', '2026-01-29 10:47:24', '2026-01-29 10:48:40', NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(5, '2025_12_02_101141_create_banners_table', 2),
(6, '2025_12_03_114014_create_about_us_table', 3),
(7, '2025_12_04_054103_create_contacts_table', 4),
(10, '2025_12_04_093933_create_batches_table', 5),
(12, '2025_12_04_123414_create_header_settings_table', 6),
(16, '2025_12_06_051337_create_enroll_nows_table', 7),
(17, '2025_12_06_111829_create_placements_table', 8),
(18, '2025_12_08_061653_create_blogs_table', 9),
(19, '2025_12_08_065720_create_courses_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `online_payments`
--

CREATE TABLE `online_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `course` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `online_payments`
--

INSERT INTO `online_payments` (`id`, `name`, `email`, `phone`, `course`, `amount`, `message`, `order_id`, `payment_status`, `created_at`, `updated_at`) VALUES
(6, 'Amir', 'aamir.think4@gmail.com', '2222222222', 'IT - PHP - Web Development', '200', NULL, NULL, NULL, '2025-12-30 12:24:49', '2025-12-30 12:24:49'),
(7, 'Binda devi', 'kriya296170@gmail.com', '8454900744', 'other', '2000', NULL, NULL, NULL, '2026-01-09 07:20:19', '2026-01-09 07:20:19'),
(8, 'Binda devi', 'kriya296170@gmail.com', '8454900744', 'other', '2000', NULL, NULL, NULL, '2026-01-09 07:20:22', '2026-01-09 07:20:22'),
(9, 'Binda devi', 'kriya296170@gmail.com', '8454900744', 'other', '2000', NULL, NULL, NULL, '2026-01-09 07:20:23', '2026-01-09 07:20:23'),
(10, 'Test', 'rizwanalam.srm@gmail.com', '9717339995', 'Advanced in Digital Marketing', '2', NULL, NULL, NULL, '2026-01-15 02:24:07', '2026-01-15 02:24:07'),
(12, 'Md Shahabuddin', 'ansarimdshahabuddin8@gmail.com', '8292176161', 'Advanced in Digital Marketing', '1', NULL, NULL, NULL, '2026-01-15 05:33:09', '2026-01-15 05:33:09'),
(13, 'test', 'test@gmail.com', '7867564534', 'other', '7878', 'jh', NULL, NULL, '2026-01-15 05:33:58', '2026-01-15 05:33:58'),
(14, 'test', 'testing@gmail.com', '7898786756', 'IT - PHP - Web Development', '1', NULL, NULL, NULL, '2026-01-15 05:49:02', '2026-01-15 05:49:02'),
(15, 'test', 'kayum87098@gmail.com', '7867564534', 'IT - Web Designing', '40000', NULL, 'OP_1768462562', 'pending', '2026-01-15 07:36:02', '2026-01-15 07:36:02'),
(16, 'test', 'kayum87098@gmail.com', '7656453423', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1768462791', 'pending', '2026-01-15 07:39:51', '2026-01-15 07:39:51'),
(17, 'testing', 'kayum87098@gmail.com', '7867564534', 'PHP 6 Months', '1', NULL, 'OP_1768463639', 'paid', '2026-01-15 07:53:59', '2026-01-15 08:51:46'),
(18, 'Md Shahabuddin', 'ansarimdshahabuddin8@gmail.com', '8292176161', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1768467581', 'paid', '2026-01-15 08:59:41', '2026-01-15 09:00:40'),
(19, 'Md Shahabuddin', 'ansarimdshahabuddin8@gmail.com', '8292176161', 'JAVA 6 Months', '1', NULL, 'OP_1768467884', 'paid', '2026-01-15 09:04:44', '2026-01-15 09:06:14'),
(20, 'sfhkdjsfd', 'ansarimdshahabuddin8@gmail.com', '8292176161', 'JAVA 6 Months', '80000', NULL, 'OP_1768468913', 'failed', '2026-01-15 09:21:53', '2026-01-15 09:37:14'),
(21, 'testing', 'testing@gmail.com', '7867564534', 'Advanced in Digital Marketing 3 Months', '40000', NULL, 'OP_1768471752', 'pending', '2026-01-15 10:09:12', '2026-01-15 10:09:12'),
(22, 'test', 'tech.thinkadvertizing@gmail.com', '8292176161', 'PHP 6 Months', '1', NULL, 'OP_1768569788', 'paid', '2026-01-16 13:23:08', '2026-01-16 13:24:12'),
(23, 'Md Shahabuddin', 'tech.thinkadvertizing@gmail.com', '7867564534', 'Web Designing 6 Months', '1', NULL, 'OP_1768570672', 'paid', '2026-01-16 13:37:52', '2026-01-16 13:39:07'),
(24, 'test', 'think.advertizing@gmail.com', '7867564534', 'JAVA 6 Months', '250', NULL, 'OP_1768572178', 'pending', '2026-01-16 14:02:58', '2026-01-16 14:02:58'),
(25, 'kayum', 'kayum87098@gmail.com', '7867564534', 'JAVA 6 Months', '1', NULL, 'OP_1768632975', 'pending', '2026-01-17 06:56:15', '2026-01-17 06:56:15'),
(26, 'kayum', 'kayum87098@gmail.com', '7867564534', 'JAVA 6 Months', '1', NULL, 'OP_1768633228', 'paid', '2026-01-17 07:00:28', '2026-01-17 07:01:26'),
(27, 'kayum', 'kayum87098@gmail.com', '7867654534', 'PHP 6 Months', '1', NULL, 'OP_1768634080', 'paid', '2026-01-17 07:14:40', '2026-01-17 07:15:25'),
(28, 'xyz', 'abc@gmail.com', '7897897898', 'Advanced in Digital Marketing 3 Months', '250', NULL, 'OP_1768799108', 'failed', '2026-01-19 05:05:08', '2026-01-19 05:20:40'),
(29, 'test user', 'tech.thinkadvertizing@gmail.com', '7867987867', 'JAVA 6 Months', '1', NULL, 'OP_1768805736', 'failed', '2026-01-19 06:55:36', '2026-01-19 07:01:05'),
(30, 'testing', 'tech.thinkadvertizing@gmail.com', '7867564534', 'JAVA 6 Months', '1', NULL, 'OP_1768806190', 'paid', '2026-01-19 07:03:10', '2026-01-19 07:09:25'),
(31, 'testing user', 'tech.thinkadvertizing@gmail.com', '7867564567', 'PHP 6 Months', '1', NULL, 'OP_1768809375', 'paid', '2026-01-19 07:56:16', '2026-01-19 07:56:49'),
(32, 'test', 'test@gmail.com', '7878675645', 'JAVA 6 Months', '250', NULL, 'OP_1768828259', 'failed', '2026-01-19 13:10:59', '2026-01-19 13:13:19'),
(33, 'test', 'test@gmail.com', '7867564534', 'Advanced in Digital Marketing 3 Months', '500', NULL, 'OP_1768979617', 'pending', '2026-01-21 07:13:37', '2026-01-21 07:13:37'),
(34, 'test', 'tech.thinkadvertizing@gmail.com', '7867564535', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1768980952', 'paid', '2026-01-21 07:35:52', '2026-01-21 07:36:28'),
(35, 'test', 'tech.thinkadvertizing@gmail.com', '7867564543', 'PHP 6 Months', '1', NULL, 'OP_1768981090', 'paid', '2026-01-21 07:38:10', '2026-01-21 07:38:46'),
(36, 'test', 'tech.thinkadvertizing@gmail.com', '7876655443', 'JAVA 6 Months', '1', NULL, 'OP_1768992511', 'paid', '2026-01-21 16:18:31', '2026-01-21 16:19:17'),
(37, 'test', 'test@gmail.com', '8765544332', 'Master in Digital Marketing 6 Months', '1', NULL, 'OP_1768996727', 'pending', '2026-01-21 17:28:47', '2026-01-21 17:28:47'),
(38, 'test', 'test@gmail.com', '8765544332', 'Master in Digital Marketing 6 Months', '1000', NULL, 'OP_1768996738', 'pending', '2026-01-21 17:28:58', '2026-01-21 17:28:58'),
(39, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1769000035', 'pending', '2026-01-21 18:23:55', '2026-01-21 18:23:55'),
(40, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'Advanced in Digital Marketing 3 Months', '2000', NULL, 'OP_1769000047', 'pending', '2026-01-21 18:24:07', '2026-01-21 18:24:07'),
(41, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'Master in Digital Marketing 6 Months', '4354', NULL, 'OP_1769000057', 'pending', '2026-01-21 18:24:17', '2026-01-21 18:24:17'),
(42, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'Weekend Classes for Digital Marketing 6 Months', '6767', NULL, 'OP_1769000073', 'pending', '2026-01-21 18:24:33', '2026-01-21 18:24:33'),
(43, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'Web Designing 6 Months', '456', NULL, 'OP_1769000089', 'pending', '2026-01-21 18:24:49', '2026-01-21 18:24:49'),
(44, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'PHP 6 Months', '678768', NULL, 'OP_1769000149', 'pending', '2026-01-21 18:25:49', '2026-01-21 18:25:49'),
(45, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'JAVA 6 Months', '78987', NULL, 'OP_1769000170', 'pending', '2026-01-21 18:26:10', '2026-01-21 18:26:10'),
(46, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'other', '1', 'fdgfg', 'OP_1769000189', 'pending', '2026-01-21 18:26:29', '2026-01-21 18:26:29'),
(47, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'other', '1', 'fdgfg', 'OP_1769000229', 'pending', '2026-01-21 18:27:09', '2026-01-21 18:27:09'),
(48, 'sajkhfsdkj', 'hsdfjkdbvk@gmail.com', '9056856768', 'other', '1', 'fdgfg', 'OP_1769000355', 'pending', '2026-01-21 18:29:15', '2026-01-21 18:29:15'),
(49, 'test', 'test@gmail.com', '8767554347', 'other', '2', 'want to know about tester course', 'OP_1769058247', 'pending', '2026-01-22 10:34:07', '2026-01-22 10:34:07'),
(50, 'test', 'test@gmail.com', '8767554347', 'other', '2', 'want to know about tester course', 'OP_1769058952', 'pending', '2026-01-22 10:45:52', '2026-01-22 10:45:52'),
(51, 'test', 'test@gmail.com', '8776655443', 'other', '1', 'want to know about the tester course', 'OP_1769059206', 'pending', '2026-01-22 10:50:06', '2026-01-22 10:50:06'),
(52, 'test', 'kayum87098@gmail.com', '8776655443', 'other', '1', 'want to know about the tester course', 'OP_1769059557', 'paid', '2026-01-22 10:55:57', '2026-01-22 10:56:36'),
(53, 'test', 'tech.thinkadvertizing@gmail.com', '7867654543', 'other', '1', 'want to know about tester course', 'OP_1769061128', 'paid', '2026-01-22 11:22:08', '2026-01-22 11:23:05'),
(54, 'test', 'tech.thinkadvertizing@gmail.com', '8767655443', 'other', '1', 'want to know about full stack course', 'OP_1769061434', 'paid', '2026-01-22 11:27:14', '2026-01-22 11:27:56'),
(55, 'asdas', 'abc@gmail.com', '8750787656', 'PHP 6 Months', '1', NULL, 'OP_1769068399', 'failed', '2026-01-22 13:23:19', '2026-01-22 13:39:18'),
(56, 'tryudfhj', 'tech.thinkadvertizing@gmail.com', '7878686766', 'other', '1', 'Testing', 'OP_1769141720', 'failed', '2026-01-23 09:45:20', '2026-01-23 10:00:26'),
(57, 'xyz', 'tech.thinkadvertizing@gmail.com', '6789798979', 'Web Designing 6 Months', '1', NULL, 'OP_1769854626', 'pending', '2026-01-31 15:47:06', '2026-01-31 15:47:06'),
(58, 'Test', 'ravikumar.thinkadvertizing@gmail.com', '9504665703', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1770869537', 'pending', '2026-02-12 09:42:17', '2026-02-12 09:42:17'),
(59, 'Test', 'ravi@gmail.com', '9504665703', 'PHP 6 Months', '1', NULL, 'OP_1770891939', 'pending', '2026-02-12 15:55:39', '2026-02-12 15:55:39'),
(60, 'Test', 'ravi@gmail.com', '9504665703', 'PHP 6 Months', '1', NULL, 'OP_1770891959', 'failed', '2026-02-12 15:55:59', '2026-02-12 16:11:43'),
(61, 'fhgghn', 'dxfgfh@gmail.com', '7898798799', 'Master in Digital Marketing 6 Months', '40000', NULL, 'OP_1771842318', 'pending', '2026-02-23 15:55:18', '2026-02-23 15:55:18'),
(64, 'mohammad rizwan alam', 'rizwanalam.srm@gmail.com', '9999999999', 'PHP 6 Months', '1', NULL, 'OP_1773913642', 'paid', '2026-03-19 15:17:22', '2026-03-19 15:17:55'),
(65, 'Test for web', 'tech.thinkadvertizing@gmail.com', '8292176161', 'Advanced in Digital Marketing 3 Months', '1', NULL, 'OP_1773915387', 'failed', '2026-03-19 15:46:27', '2026-03-19 15:57:23'),
(66, 'uh', 'tripmastermap@gmail.com', '8448076906', 'PHP 6 Months', '10', NULL, 'OP_1775277802', 'failed', '2026-04-04 10:13:22', '2026-04-04 10:13:42'),
(67, 'Amir Think', 'aamir.think4@gmail.com', '1234567890', 'Advanced in Digital Marketing 3 Months', '100', NULL, 'OP_1776337122', 'pending', '2026-04-16 16:28:42', '2026-04-16 16:28:42'),
(68, 'Rizwan', 'rizwanalam.srm@gmail.com', '9939999995', 'Master in Digital Marketing 6 Months', '1', NULL, 'OP_1781440581', 'paid', '2026-06-14 18:06:21', '2026-06-14 18:07:06');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `placements`
--

CREATE TABLE `placements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `job_profile` varchar(255) DEFAULT NULL,
  `package` varchar(255) DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `placements`
--

INSERT INTO `placements` (`id`, `name`, `job_profile`, `package`, `company`, `image`, `status`, `created_at`, `updated_at`) VALUES
(15, 'MD Shahabuddin', 'Software Testing', '3.0 LPA', 'Think Advertizing Media', 'placements/L68okkp5vzLhvEzEbOJdCBjwxL0CmdMjbDVeFuxO.jpg', 1, '2026-01-07 09:47:22', '2026-01-07 09:47:22');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2ayTDLgI8AeJakcDUHghDXq0dwqOycUKlwhHIL4x', NULL, '74.7.227.26', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; GPTBot/1.4; +https://openai.com/gptbot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFVNRklibVJDNXNUNGlmM2RKTTF3OHZRQ0ZVY1Z6Y2J6UnNETHdRRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vY29udGFjdC11cyI7czo1OiJyb3V0ZSI7czoxMToid2ViLmNvbnRhY3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782793786),
('6c9zwS5jIxfhxxCMoHppw9mMZ2AiCjRGWyO9fahe', NULL, '82.152.133.56', 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/69.2.0.1713 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVFLYnJVUWVneVI2S3g2UURPa0RENUE1b3k5Z2gxMXVxS3Z1UnpYdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9lbnJvbGwtbm93LWl0IjtzOjU6InJvdXRlIjtzOjEzOiJ3ZWIuZW5yb2xsLml0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782793908),
('84T9qEx3vLDrthI9ChjOQwSqzPNLEvsdTivmtUjI', NULL, '176.31.139.25', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWENEVGFUelN4ZU5DZGpHa2l0ZDQ5RWZnSUdJd3RqY0RpZmRRQWlISSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9ibG9nL3doeS1kaWdpdGFsLW1hcmtldGluZy1pcy1pbXBvcnRhbnQiO3M6NToicm91dGUiO3M6MTY6IndlYi5ibG9nLWRldGFpbHMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782815245),
('84zPx7cqVl0mqa4z1U2JByuHsRRkUte6dD2x62Kb', NULL, '177.53.8.240', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/86.0.4240.75 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlJkZGQwR255ZTJrcVFmUWFSeGdRNlBhelkwTlkyNFJyQUxoODI2NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9yZWZ1bmQiO3M6NToicm91dGUiO3M6MTA6IndlYi5yZWZ1bmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782799052),
('ah4k2hc5RRzH2NVMaXpRkjCfjnyrZouCAyOpbqg3', NULL, '113.190.33.3', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_2) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.79 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGR3cXNsUE9JT2UxMjI3SGZJR0FGYUdJZGlBc0lqM2VLaFJUa1RaUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vY29udGFjdC11cyI7czo1OiJyb3V0ZSI7czoxMToid2ViLmNvbnRhY3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782792295),
('BU4doJQ9icw8uUfblXQB4KaRwQdYURPcV5YS1AEA', NULL, '129.146.229.36', 'Scrapy/2.16.0 (+https://scrapy.org)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3d4Y1J0OXI2NlhhRW1ReDl2U0h0cnN4RHJ6Vks3U0VSa25vbEg0ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTE2OiJodHRwczovL3NraWxsc2dyb3cuY28uaW4vYmxvZy9tYXN0ZXItaW4tZGVtYW5kaW5nLXNraWxscy13aXRoLXRoZS1iZXN0LWRpZ2l0YWwtbWFya2V0aW5nLXRyYWluaW5nLWluc3RpdHV0ZS1pbi1ub2lkYSI7czo1OiJyb3V0ZSI7czoxNjoid2ViLmJsb2ctZGV0YWlscyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782801583),
('Ctc8VxiMolqXNIOYyZVN0k49iP0JdFJroLDwcv24', NULL, '14.161.88.118', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_1_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.146 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzNVRDd6c3R5NkxxVWVKUkQzallqNGpJWnM2UjJTSUdQbktjSVVsOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9wbGFjZW1lbnQiO3M6NToicm91dGUiO3M6MTM6IndlYi5wbGFjZW1lbnQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782808597),
('D8oCv4nYZ08FBZjXxh6ZFcwaxfhCSDnFSwfdCWiL', NULL, '92.222.108.96', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0kzODJZS3RsSDdWOGF6VnBzRVR0TmlIbTNRVEQ0YnJNTXlaU1RXciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9jYXRlZ29yeS9kaWdpdGFsLXNlcnZpY2VzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782807188),
('dM0mDfspnMMt1RcD9MbvFdtfe9QExdq6llqxPweA', NULL, '217.113.194.62', 'Mozilla/5.0 (compatible; Barkrowler/0.9; +https://babbar.tech/crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOENRTk5wRzVIQ0pwTGtpOU5CY1VMejYzUFhvc0pKMFp2a2QxZnV6dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi93ZWVrZW5kLWNsYXNzZXMtZm9yLWRpZ2l0YWwtbWFya2V0aW5nIjtzOjU6InJvdXRlIjtzOjExOiJ3ZWIud2Vla2VuZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782812875),
('dSRCx6fJVxUtiin44V1lET2NX9bS6jaf2PwgVI8h', NULL, '47.128.44.56', 'Mozilla/5.0 (Linux; Android 5.0) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36 (compatible; Bytespider; spider-feedback@bytedance.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlhjTDhqeEl3ZllQT01JV0lybW4yYW1sMWxjb0w0cU50RlpsSFF2RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9ibG9nIjtzOjU6InJvdXRlIjtzOjg6IndlYi5ibG9nIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782777667),
('dxTVD9UYQBDMG2h09Q3RQon11iSay0ClPwONUHVK', NULL, '74.7.229.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36; compatible; OAI-SearchBot/1.4; +https://openai.com/searchbot', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3VYZ0JyblRmNWZrWEx5OG9ZSDd5ejhUdHBSZDVTaTdncDFJVFdXTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9iYXNpYy1pbi1kaWdpdGFsLW1hcmtldGluZyI7czo1OiJyb3V0ZSI7czoxMjoid2ViLmFkdmFuY2VkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782800068),
('E3t22xXZzRfTK0IQOqcb5x3E1tmqXulm7KyAtOHO', NULL, '198.11.177.243', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjNxQ29heEdrRXFQV2JmUHpFVXZmZVI1RTdOZEo5Zk1KUTZ3dGtYVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4iO3M6NToicm91dGUiO3M6NDoiaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782779016),
('EZAg8XrxjVRYsMSqOPlyUva4U4JbVsndhDJY3mrn', NULL, '103.162.3.31', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/99.0.4886.93 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHhFTkM0M1FUeElZaHhJTlpVbUo1MHhPV3RpSlJBaVQwbzBicExoVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9qYXZhIjtzOjU6InJvdXRlIjtzOjg6IndlYi5qYXZhIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782803503),
('f1JLyeBZyvAaYueyHUkr3CbeLGaVW0993Q8fnH9S', NULL, '103.186.226.10', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.45 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoick9wSmtHZ29WMXdvUVV6QUVycWZ1UmJDdm9pUHJ5VUxBdkE0Z1V2eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vY29udGFjdC11cyI7czo1OiJyb3V0ZSI7czoxMToid2ViLmNvbnRhY3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782792275),
('fVdaTU5CHsOgMDLHVYeE2vhRvC0nYEpaCWFjOocG', NULL, '190.173.67.17', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.63 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0FtdnhBdnI4UkJ2TXBqdGlhb2x0Uld0Uk9QUzYwcXdyanpVcndGViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4iO3M6NToicm91dGUiO3M6NDoiaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782814044),
('gGYeW0YlnMCGSJIoOTBMSsWIyZiF8bSteDwIsYhe', NULL, '46.4.119.217', 'AgencyIndexBot/1.0 (+https://agencyindex.ai/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkl5MnVMTFJCdnc2Q1pMdFV3elhZenRmcWtFWjJZTnJUMkE0ODlXTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782776879),
('gWFBRrplkH5ryNcFKOeqNLfY65qjB3jDVXwupSjY', NULL, '14.186.1.180', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/94.0.4606.81 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibVZqYW1SemJ1T1lmUmx4aUNuRld3bGxyT0JtakVOVjNubUpMTjhPNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDI6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vZW5yb2xsLW5vdy1pdCI7czo1OiJyb3V0ZSI7czoxMzoid2ViLmVucm9sbC5pdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782806924),
('hJrELqrEnsN4jRVluxOFBEPTlTSCY5mLUoX6IgrW', NULL, '46.4.119.217', 'AgencyIndexBot/1.0 (+https://agencyindex.ai/bot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0toT1FRUHo2MWNwdUt3b3RJMG9yZVdrZXZJa1ZLZHUyMUozZm9BdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782813329),
('hXpuwKAz60xWfeZcP5mUNha35sXpSF2h1gKb9vcF', NULL, '193.186.4.187', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHZ2cGg0TENycVZhZXFNdkRUc1EwUEw2ZkFwQ2ZsMVdKdVdpUzhkaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782801311),
('IHRCmVfqugAcEp4yM8LOJzRF37NsTXdtn1Cjk4oR', NULL, '18.188.68.109', 'CheckMarkNetwork/1.0 (+http://www.checkmarknetwork.com/spider.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGFySmUzZnNxZ3Z4N2hOT3hzS3lWSE1ETEE3OTYzUWRvWUVMeEZXVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782787429),
('jbMYGABwWv0ns8uU76X08GQQkHiADQWLO6spyG3b', NULL, '191.45.57.249', 'Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.93 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2J1TUs5em5MWDhjUXN4ZVo4UTFSS3JYN21QclZjbW1pV3BKTXpPdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTE6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9iYXNpYy1pbi1kaWdpdGFsLW1hcmtldGluZyI7czo1OiJyb3V0ZSI7czoxMjoid2ViLmFkdmFuY2VkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782782074),
('jcJN8ahrpxmrdOVz8USY8nIgSLVXNYYd0f2OejWQ', NULL, '41.143.162.136', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_6) AppleWebKit/537.36 (KHTML, like Gecko) Brave Chrome/78.0.3904.108 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2NKQ0hRUWRJZXRlR3ZhRVlaN0tKbDA2eXFPZ2FsTXdPNUt4cWtrcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9mYWN1bHR5IjtzOjU6InJvdXRlIjtzOjExOiJ3ZWIuZmFjdWx0eSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782807686),
('jMiurhmW3S4zkVLXJOuzHvCuxGJv55zjdUXPuPnM', NULL, '74.7.229.135', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36; compatible; OAI-SearchBot/1.4; +https://openai.com/searchbot', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmxkMG5abUt3ZzZJcUFiOFdFaWI2bW9keE9meThyaGpXblA4UFRldCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9hYm91dC11cyI7czo1OiJyb3V0ZSI7czo5OiJ3ZWIuYWJvdXQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782789319),
('lDgj2QjnpJTeGIEEu0YjUdwGKWeUrmCGW0poeax3', NULL, '79.98.114.42', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.93 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnBMYko2VlVMTVRjbkVHbHF6UjhCZjRHQlNwNlgzT0N5ZTFZTUsybiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTY6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vbWFzdGVyLWluLWRpZ2l0YWwtbWFya2V0aW5nIjtzOjU6InJvdXRlIjtzOjEwOiJ3ZWIubWFzdGVyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782820210),
('LuxFaEBhvYrTEftyvpQkXde7EbZ1QCGhPXKOxdsF', NULL, '144.124.192.187', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_7_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/27.0.1453.93 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnpRTVVVYm9ra2dxU0g5Ujllb1VXUU9YSmIzVUhIMGNRakN5MHNPMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTEyOiJodHRwczovL3NraWxsc2dyb3cuY28uaW4vYmxvZy9za2lsbC1iYXNlZC1pdC1jb3Vyc2VzLWluLWluZGlhLWJhY2tlZC1ieS1wcmFjdGljYWwtdHJhaW5pbmctYW5kLXBsYWNlbWVudC1zdXBwb3J0IjtzOjU6InJvdXRlIjtzOjE2OiJ3ZWIuYmxvZy1kZXRhaWxzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782779909),
('NbjPLsnZa4jjow5mTmDviyFBBuzfL6vMIijA514I', NULL, '54.236.1.51', 'Mozilla/5.0 (compatible; Pinterestbot/1.0; +http://www.pinterest.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEdqeEdTTjQ5SGZPb240Z2NPWDdZSUtHbDE5ek9wMkk0WW9IMWVNeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9waHAiO3M6NToicm91dGUiO3M6Nzoid2ViLnBocCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782777499),
('o2lsYcqYw3U0D4bmICbfRh8novXB9A5yxs82oAtY', NULL, '157.38.0.241', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXBlck1yNUFGYkNhd3A0OWg1VWp2TktNaGpXclF1QzhiUmRsUHdZaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782797548),
('O3Jet2HSJG8ELV0eDjqdo1Yz449tGR1zy6mYCFas', NULL, '112.110.50.17', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidW9PMVBMSzBlSXhScWprNG1xYmNBRHZ4WVJXb25tUHFOZUozY2htOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782800578),
('OKqPCEPXmFw9Q3RIcEM8m8FwqDN4vaNNOoJHGQK7', NULL, '45.238.235.165', 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/89.0.4389.116 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2xid3VCTmFTcEF2MmVaSVRXbWJyeE01NHlCWEJUZWVXbnNRZlZQNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi93ZWVrZW5kLWNsYXNzZXMtZm9yLWRpZ2l0YWwtbWFya2V0aW5nIjtzOjU6InJvdXRlIjtzOjExOiJ3ZWIud2Vla2VuZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782815614),
('OSokTX58mukTlpNp2ykCClvwADk5tYqBMkBEZ393', NULL, '47.128.44.224', 'Mozilla/5.0 (Linux; Android 5.0) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36 (compatible; Bytespider; spider-feedback@bytedance.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVJoS3dJNjZNZHBjTzZ0R2NySTU1Q1V0dGdxblRUdDNHamJZTndueSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vYmxvZyI7czo1OiJyb3V0ZSI7czo4OiJ3ZWIuYmxvZyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782780371),
('pHcTsNJRWIVGWrzzyqVujybDIO6UQlk6Y2n5Y2WP', NULL, '103.108.58.177', 'FaviconHash-API/1.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYTJjVW9oaDhPejY1ZEZJR3Q1enlhSFFOV1h3SW1hb3ZDN0llSzg2RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782795325),
('PQtpMvOeIMB945kzRLAykHmNdutHCV6eg2t1ilg3', NULL, '94.139.60.127', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1pmdFFvcXJBMXBiaGxQdXdaNXVPeG5SbW51akF3cGt4Tzg2UVBRYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi93ZWVrZW5kLWNsYXNzZXMtZm9yLWRpZ2l0YWwtbWFya2V0aW5nIjtzOjU6InJvdXRlIjtzOjExOiJ3ZWIud2Vla2VuZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782804905),
('q14bMgfV77FqNUSYPhZqys7eZknXrFaqsfcicXbv', NULL, '18.188.68.109', 'CheckMarkNetwork/1.0 (+http://www.checkmarknetwork.com/spider.html)', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoic1p2VllKdVhvWDN3cUd3N2d6QW8xZzlIU1pQdEU3cnU5M0R5bThRQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782787427),
('QKbD3RKxHRD0H6rkWuIrKpd2eRnonGDzx84ksION', NULL, '103.130.174.195', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.212 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiREQzenRwQkxQSXJMR1NuM0lDNndaZnZEYlhPbFF1T1Y5eUR5WGJ5cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9waHAiO3M6NToicm91dGUiO3M6Nzoid2ViLnBocCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782784227),
('Qs7wrEpagpCkncKCyas5mtvSyQao4cr6iskXMdpt', NULL, '27.147.242.101', 'Mozilla/5.0 (Windows NT 5.1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/31.0.1650.16 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieERNTHNsY0lwT21QMVFDY3lQaHJiQk9jZk9GeWYyU0REdlN6dzZqMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vd2ViaW5hciI7czo1OiJyb3V0ZSI7czoxMjoid2ViaW5hci5mb3JtIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782811772),
('R2zahqGqFAGlzXjsuOv6mt39Gh45Itj9RDeItf3b', NULL, '217.113.194.67', 'Mozilla/5.0 (compatible; Barkrowler/0.9; +https://babbar.tech/crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidVV2WlZUeGlBV0VndG03UUZpYXB1cU1sV1VZTnM4eE4yazh4VHJhdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vcGhwIjtzOjU6InJvdXRlIjtzOjc6IndlYi5waHAiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782812863),
('ry1Oq02muFELBlnul55Wgf6C7B2iMEwZ7ypNlIfD', NULL, '189.192.83.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/80.0.3987.132 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkVZREtYeTdtU2ttWE9LUHZlZlc5UnBzaHZhVmJMdmxVN0Z0ejFiVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9vbmxpbmUtcGF5bWVudCI7czo1OiJyb3V0ZSI7czoxODoid2ViLm9ubGluZS5wYXltZW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782806535),
('ujuxPvrX0e9AgwBr993LiCAk1dWG7qlWwA5avmAM', NULL, '179.49.80.169', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_6) AppleWebKit/537.36 (KHTML, like Gecko) Brave Chrome/89.0.4389.72 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTU53UlVFU0lBakJtdWtXUGFSRXg0QlVCT0lNd2ptbGN4elNtWFFLSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vcmVmdW5kIjtzOjU6InJvdXRlIjtzOjEwOiJ3ZWIucmVmdW5kIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782786208),
('VCjSHlrd30NJmCvyi9gTEwZk65jc1S2Zws295eai', NULL, '47.11.15.189', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHM5NXNvN0pIQ3JrbzNDODhWSTRnZFRFbnR1R0lsaGh2aE1OTThjYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782808672),
('vhY5PziWjbkqCZThlYpjhGNkgpOOM7M5vbhR21QC', NULL, '54.174.58.240', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; HubSpot Crawler; +https://www.hubspot.com) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkdIYW1iN1IxWlAzRmNNV1k0WkdHRG55TEYyWWwweEwwalBGV1hSUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NjI6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi93ZWVrZW5kLWNsYXNzZXMtZm9yLWRpZ2l0YWwtbWFya2V0aW5nIjtzOjU6InJvdXRlIjtzOjExOiJ3ZWIud2Vla2VuZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782803002),
('vJaP4Vr86gnlL0npRPDOYUvbgDWK3tBxJNf1ZWrz', NULL, '217.113.194.215', 'Mozilla/5.0 (compatible; Barkrowler/0.9; +https://babbar.tech/crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1FXdWlweENka1R0YmMxQXZmVEhyN3h5TVhxS3FrYUNKTWsyUVBSZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vY29udGFjdC11cyI7czo1OiJyb3V0ZSI7czoxMToid2ViLmNvbnRhY3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782812879),
('WSuP5lkNHjXYAErH9GRmaCERsLjHipr2MawCmDNu', NULL, '162.120.184.14', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0FoNDd0TUZuYjhqdGFhUldvcGoyNDFWemlRb0dqV3Jja3dlcVhMbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbiI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782805337),
('wufIvu22k7CsNKzZ8iHqRQz3o9vKTRKEFPACBvNa', NULL, '54.174.58.246', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; HubSpot Crawler; +https://www.hubspot.com) Chrome/131.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoib294TEN1TTZlYW9EZTZEZUV3Rk51Sk5jVkxPM3RwdThDQUdZWGZ4WSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1782803001),
('WZVMIMlPyBaVBHOZwA2tFvxoqgJj0WSYNqxBkWZD', NULL, '113.187.4.186', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/104.0.5112.102 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1pLYlNOb0pSQWNXY3dMN28yNzJlSlJKenlDN1hTMmVva09KUThOeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vYmxvZyI7czo1OiJyb3V0ZSI7czo4OiJ3ZWIuYmxvZyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782798747),
('xreGrP8loPcFskoph5HhNeVpf2GQaZ4C6NcLFbf4', NULL, '187.109.206.0', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_12_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.192 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnFBYlA2RjhPQk9mOU5sa1BuWXhZQWhuRGppS0RNZzZyNnpscndnTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vd3d3LnNraWxsc2dyb3cuY28uaW4vamF2YSI7czo1OiJyb3V0ZSI7czo4OiJ3ZWIuamF2YSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1782820599),
('yhp4O2i2vUn3DKQbPzDvWIubNHpsNvsAVGaAhNg2', NULL, '170.82.105.133', 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/89.0.4389.116 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnNpNkVQME8yZ0pxWjNiakh1eXlkbktwTk52b3FPVTV2bzg4TWF0ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi9hYm91dC11cyI7czo1OiJyb3V0ZSI7czo5OiJ3ZWIuYWJvdXQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782804090),
('yO2jdpzva60PTXSJzR9SnlqRsWCNSm6y5Cl9U0Ee', NULL, '217.113.194.245', 'Mozilla/5.0 (compatible; Barkrowler/0.9; +https://babbar.tech/crawler)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV0hwSjV2c3Rkc3g5NHIzdVJ2Rk5MRHlzYmpwV0VtV0dOOXprVk5mciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vc2tpbGxzZ3Jvdy5jby5pbi90ZXJtcyI7czo1OiJyb3V0ZSI7czo5OiJ3ZWIudGVybXMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1782812859);

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `state_code` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `name`, `state_code`, `created_at`, `updated_at`) VALUES
(1, 'Andhra Pradesh', 'AP', NULL, NULL),
(2, 'Arunachal Pradesh', 'AR', NULL, NULL),
(3, 'Assam', 'AS', NULL, NULL),
(4, 'Bihar', 'BR', NULL, NULL),
(5, 'Chhattisgarh', 'CG', NULL, NULL),
(6, 'Goa', 'GA', NULL, NULL),
(7, 'Gujarat', 'GJ', NULL, NULL),
(8, 'Haryana', 'HR', NULL, NULL),
(9, 'Himachal Pradesh', 'HP', NULL, NULL),
(10, 'Jharkhand', 'JH', NULL, NULL),
(11, 'Karnataka', 'KA', NULL, NULL),
(12, 'Kerala', 'KL', NULL, NULL),
(13, 'Madhya Pradesh', 'MP', NULL, NULL),
(14, 'Maharashtra', 'MH', NULL, NULL),
(15, 'Manipur', 'MN', NULL, NULL),
(16, 'Meghalaya', 'ML', NULL, NULL),
(17, 'Mizoram', 'MZ', NULL, NULL),
(18, 'Nagaland', 'NL', NULL, NULL),
(19, 'Odisha', 'OD', NULL, NULL),
(20, 'Punjab', 'PB', NULL, NULL),
(21, 'Rajasthan', 'RJ', NULL, NULL),
(22, 'Sikkim', 'SK', NULL, NULL),
(23, 'Tamil Nadu', 'TN', NULL, NULL),
(24, 'Telangana', 'TS', NULL, NULL),
(25, 'Tripura', 'TR', NULL, NULL),
(26, 'Uttar Pradesh', 'UP', NULL, NULL),
(27, 'Uttarakhand', 'UK', NULL, NULL),
(28, 'West Bengal', 'WB', NULL, NULL),
(29, 'Andaman and Nicobar Islands', 'AN', NULL, NULL),
(30, 'Chandigarh', 'CH', NULL, NULL),
(31, 'Dadra and Nagar Haveli and Daman & Diu', 'DH', NULL, NULL),
(32, 'Delhi', 'DL', NULL, NULL),
(33, 'Jammu and Kashmir', 'JK', NULL, NULL),
(34, 'Ladakh', 'LA', NULL, NULL),
(35, 'Lakshadweep', 'LD', NULL, NULL),
(36, 'Puducherry', 'PY', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Amir', 'admin@gmail.com', NULL, '$2y$12$F9AHTPhbemNzrghpr/W8AeBLyAq7gwsx4XuqeFdhb7WC9GTyIKoy.', 'PYZIhB1y237GN2grv2wVhcbFhN6oZgP3MO24zrplfJIxoDIaZHvkPSfesSfz', '2025-12-02 04:15:31', '2025-12-02 04:15:31');

-- --------------------------------------------------------

--
-- Table structure for table `webinar_registrations`
--

CREATE TABLE `webinar_registrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `course` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 100.00,
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `transaction_id` varchar(255) DEFAULT NULL,
  `payment_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payment_response`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `webinar_registrations`
--

INSERT INTO `webinar_registrations` (`id`, `order_id`, `name`, `email`, `phone`, `course`, `address`, `amount`, `payment_status`, `transaction_id`, `payment_response`, `created_at`, `updated_at`) VALUES
(1, 'WEBREG13022026251', 'Ravi', 'ravikumar.thinkadvertizing@gmail.com', '9504665703', 'Digital Marketing', 'Noida', 1.00, 'paid', NULL, '\"{\\\"order_id\\\":\\\"WEBREG13022026251\\\",\\\"tracking_id\\\":\\\"114297941265\\\",\\\"bank_ref_no\\\":\\\"641091660058\\\",\\\"order_status\\\":\\\"Success\\\",\\\"failure_message\\\":\\\"\\\",\\\"payment_mode\\\":\\\"Unified Payments\\\",\\\"card_name\\\":\\\"UPI\\\",\\\"status_code\\\":\\\"null\\\",\\\"status_message\\\":\\\"Transaction Successful-NA-0\\\",\\\"currency\\\":\\\"INR\\\",\\\"amount\\\":\\\"1.00\\\",\\\"billing_name\\\":\\\"Ravi\\\",\\\"billing_address\\\":\\\"dehre\\\",\\\"billing_city\\\":\\\"seeg4weg\\\",\\\"billing_state\\\":\\\"Andhra Pradesh\\\",\\\"billing_zip\\\":\\\"545145\\\",\\\"billing_country\\\":\\\"India\\\",\\\"billing_tel\\\":\\\"9504665703\\\",\\\"billing_email\\\":\\\"ravikumar.thinkadvertizing@gmail.com\\\",\\\"delivery_name\\\":\\\"\\\",\\\"delivery_address\\\":\\\"\\\",\\\"delivery_city\\\":\\\"\\\",\\\"delivery_state\\\":\\\"\\\",\\\"delivery_zip\\\":\\\"\\\",\\\"delivery_country\\\":\\\"\\\",\\\"delivery_tel\\\":\\\"\\\",\\\"merchant_param1\\\":\\\"\\\",\\\"merchant_param2\\\":\\\"\\\",\\\"merchant_param3\\\":\\\"\\\",\\\"merchant_param4\\\":\\\"\\\",\\\"merchant_param5\\\":\\\"\\\",\\\"vault\\\":\\\"N\\\",\\\"offer_type\\\":\\\"null\\\",\\\"offer_code\\\":\\\"null\\\",\\\"discount_value\\\":\\\"0.0\\\",\\\"mer_amount\\\":\\\"1.00\\\",\\\"eci_value\\\":\\\"null\\\",\\\"retry\\\":\\\"N\\\",\\\"response_code\\\":\\\"null\\\",\\\"billing_notes\\\":\\\"\\\",\\\"trans_date\\\":\\\"13\\\\\\/02\\\\\\/2026 10:05:21\\\",\\\"bin_country\\\":\\\"\\\",\\\"auth_ref_num\\\":\\\"\\\"}\"', '2026-02-13 10:05:19', '2026-02-13 10:06:09'),
(2, 'WEBREG13022026906', 'Test', 'ravikantkr108108@gmail.com', '9504665553', 'Digital Marketing', 'dehre', 1.00, 'paid', NULL, '\"{\\\"order_id\\\":\\\"WEBREG13022026906\\\",\\\"tracking_id\\\":\\\"114297971975\\\",\\\"bank_ref_no\\\":\\\"641098946140\\\",\\\"order_status\\\":\\\"Success\\\",\\\"failure_message\\\":\\\"\\\",\\\"payment_mode\\\":\\\"Unified Payments\\\",\\\"card_name\\\":\\\"UPI\\\",\\\"status_code\\\":\\\"null\\\",\\\"status_message\\\":\\\"Transaction Successful-NA-0\\\",\\\"currency\\\":\\\"INR\\\",\\\"amount\\\":\\\"1.00\\\",\\\"billing_name\\\":\\\"Test\\\",\\\"billing_address\\\":\\\"dehre\\\",\\\"billing_city\\\":\\\"seeg4weg\\\",\\\"billing_state\\\":\\\"Andhra Pradesh\\\",\\\"billing_zip\\\":\\\"545145\\\",\\\"billing_country\\\":\\\"India\\\",\\\"billing_tel\\\":\\\"9504665553\\\",\\\"billing_email\\\":\\\"ravikantkr108108@gmail.com\\\",\\\"delivery_name\\\":\\\"\\\",\\\"delivery_address\\\":\\\"\\\",\\\"delivery_city\\\":\\\"\\\",\\\"delivery_state\\\":\\\"\\\",\\\"delivery_zip\\\":\\\"\\\",\\\"delivery_country\\\":\\\"\\\",\\\"delivery_tel\\\":\\\"\\\",\\\"merchant_param1\\\":\\\"\\\",\\\"merchant_param2\\\":\\\"\\\",\\\"merchant_param3\\\":\\\"\\\",\\\"merchant_param4\\\":\\\"\\\",\\\"merchant_param5\\\":\\\"\\\",\\\"vault\\\":\\\"N\\\",\\\"offer_type\\\":\\\"null\\\",\\\"offer_code\\\":\\\"null\\\",\\\"discount_value\\\":\\\"0.0\\\",\\\"mer_amount\\\":\\\"1.00\\\",\\\"eci_value\\\":\\\"null\\\",\\\"retry\\\":\\\"N\\\",\\\"response_code\\\":\\\"null\\\",\\\"billing_notes\\\":\\\"\\\",\\\"trans_date\\\":\\\"13\\\\\\/02\\\\\\/2026 10:13:15\\\",\\\"bin_country\\\":\\\"\\\",\\\"auth_ref_num\\\":\\\"\\\"}\"', '2026-02-13 10:13:14', '2026-02-13 10:13:59'),
(3, 'WEBREG13022026842', 'Rizwan', 'rizwanalam.srm@gmail.com', '9939999995', 'Digital Marketing', '109, B Block', 100.00, 'pending', NULL, NULL, '2026-02-13 14:55:13', '2026-02-13 14:55:13'),
(4, 'WEBREG18022026772', 'Aakansha Singh', 'aakanshasingh769@gmail.com', '9876549873', 'Digital Marketing', 'Shree niwas Pg , noida', 100.00, 'pending', NULL, NULL, '2026-02-18 22:57:03', '2026-02-18 22:57:03'),
(5, 'WEBREG19022026897', 'Test', 'ravikuopmar.thinkadvertizing@gmail.com', '9717339995', 'Digital Marketing', 'New Ashok Nagar', 100.00, 'pending', NULL, NULL, '2026-02-19 17:02:45', '2026-02-19 17:02:45'),
(6, 'WEBREG19022026372', 'Testt', 'ravmar.thinkadvertizing@gmail.com', '9717339558', 'Digital Marketing', 'New Ashok Nagar', 100.00, 'pending', NULL, NULL, '2026-02-19 17:05:04', '2026-02-19 17:05:04'),
(7, 'WEBREG19022026073', 'Ravi Test today', 'ravikumaxr.thinkadvertizing@gmail.com', '9504653352', 'Digital Marketing', 'Motihari', 100.00, 'pending', NULL, NULL, '2026-02-19 17:13:54', '2026-02-19 17:13:54'),
(8, 'WEBREG19022026794', 'Test', 'test@gmail.com', '7989897998', 'IT', 'Delhi', 100.00, 'pending', NULL, NULL, '2026-02-19 17:22:02', '2026-02-19 17:22:02'),
(9, 'WEBREG20022026779', 'Test web', 'tech.thinkadvertizing@gmail.com', '7898989799', 'IT', 'delhi', 100.00, 'pending', NULL, NULL, '2026-02-20 08:50:54', '2026-02-20 08:50:54'),
(10, 'WEBREG20022026036', 'Test web', 'tech.thinkadvertizing1@gmail.com', '8790908970', 'IT', 'Noida', 100.00, 'pending', NULL, NULL, '2026-02-20 08:53:58', '2026-02-20 08:53:58'),
(11, 'WEBREG20022026455', 'Ravi', 'ravikumar.thinkaqdvertizing@gmail.com', '9717339972', 'IT', 'New Ashok Nagar', 100.00, 'pending', NULL, NULL, '2026-02-20 09:53:39', '2026-02-20 09:53:39'),
(12, 'WEBREG20022026906', 'Test for mobile', 'tech.thinkadvertizing12@gmail.com', '8291331644', 'IT', 'Delhi', 100.00, 'pending', NULL, NULL, '2026-02-20 10:22:54', '2026-02-20 10:22:54'),
(13, 'WEBREG20022026776', 'Test for mobiles', 'tech.thinkadvertizing123@gmail.com', '8291331646', 'IT', 'Delhi', 100.00, 'pending', NULL, NULL, '2026-02-20 10:23:58', '2026-02-20 10:23:58'),
(14, 'WEBREG20022026711', 'test sdjhfkj', 'sdjkfdsh@gmail.com', '7809897089', 'Digital Marketing', 'dfgfb', 100.00, 'pending', NULL, NULL, '2026-02-20 10:25:00', '2026-02-20 10:25:00'),
(15, 'WEBREG21022026794', '2345678', 'wqertyui@gmqail.com', '2345665567', 'IT', 'retykl', 100.00, 'pending', NULL, NULL, '2026-02-21 12:22:37', '2026-02-21 12:22:37'),
(16, 'WEBREG21022026899', 'testing', 'asdft@gmail.com', '9898987998', 'Digital Marketing', 'sdfhjkd', 100.00, 'pending', NULL, NULL, '2026-02-21 15:40:23', '2026-02-21 15:40:23'),
(17, 'WEBREG19032026369', 'Pc Thinkadvertizing', 'pc.thinkadvertizing@gmail.com', '6789000000', 'Digital Marketing', 'noida', 100.00, 'pending', NULL, NULL, '2026-03-19 18:10:21', '2026-03-19 18:10:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us`
--
ALTER TABLE `about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batches`
--
ALTER TABLE `batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batch_locations`
--
ALTER TABLE `batch_locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batch_months`
--
ALTER TABLE `batch_months`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brochures`
--
ALTER TABLE `brochures`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brochure_downloads`
--
ALTER TABLE `brochure_downloads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `state_id` (`state_id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enroll_nows`
--
ALTER TABLE `enroll_nows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enroll_nows_batch_id_foreign` (`batch_id`);

--
-- Indexes for table `faculties`
--
ALTER TABLE `faculties`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `header_settings`
--
ALTER TABLE `header_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hire_staff_requests`
--
ALTER TABLE `hire_staff_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `online_payments`
--
ALTER TABLE `online_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `placements`
--
ALTER TABLE `placements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `webinar_registrations`
--
ALTER TABLE `webinar_registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `webinar_registrations_registration_id_unique` (`order_id`),
  ADD UNIQUE KEY `webinar_registrations_email_unique` (`email`),
  ADD UNIQUE KEY `webinar_registrations_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us`
--
ALTER TABLE `about_us`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `batches`
--
ALTER TABLE `batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `batch_locations`
--
ALTER TABLE `batch_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `batch_months`
--
ALTER TABLE `batch_months`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `brochures`
--
ALTER TABLE `brochures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brochure_downloads`
--
ALTER TABLE `brochure_downloads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=801;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `enroll_nows`
--
ALTER TABLE `enroll_nows`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT for table `faculties`
--
ALTER TABLE `faculties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `header_settings`
--
ALTER TABLE `header_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hire_staff_requests`
--
ALTER TABLE `hire_staff_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_applications`
--
ALTER TABLE `job_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `online_payments`
--
ALTER TABLE `online_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `placements`
--
ALTER TABLE `placements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `webinar_registrations`
--
ALTER TABLE `webinar_registrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_ibfk_1` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `enroll_nows`
--
ALTER TABLE `enroll_nows`
  ADD CONSTRAINT `enroll_nows_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 11, 2024 at 07:37 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `django`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add user', 6, 'add_users'),
(22, 'Can change user', 6, 'change_users'),
(23, 'Can delete user', 6, 'delete_users'),
(24, 'Can view user', 6, 'view_users'),
(25, 'Can add events', 7, 'add_events'),
(26, 'Can change events', 7, 'change_events'),
(27, 'Can delete events', 7, 'delete_events'),
(28, 'Can view events', 7, 'view_events');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(7, 'meeting', 'events'),
(6, 'meeting', 'users'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2023-11-27 01:46:58.801894'),
(2, 'contenttypes', '0002_remove_content_type_name', '2023-11-27 01:46:58.895193'),
(3, 'auth', '0001_initial', '2023-11-27 01:46:59.027477'),
(4, 'auth', '0002_alter_permission_name_max_length', '2023-11-27 01:46:59.052084'),
(5, 'auth', '0003_alter_user_email_max_length', '2023-11-27 01:46:59.056090'),
(6, 'auth', '0004_alter_user_username_opts', '2023-11-27 01:46:59.061596'),
(7, 'auth', '0005_alter_user_last_login_null', '2023-11-27 01:46:59.065629'),
(8, 'auth', '0006_require_contenttypes_0002', '2023-11-27 01:46:59.067628'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2023-11-27 01:46:59.070628'),
(10, 'auth', '0008_alter_user_username_max_length', '2023-11-27 01:46:59.075649'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2023-11-27 01:46:59.079648'),
(12, 'auth', '0010_alter_group_name_max_length', '2023-11-27 01:46:59.093661'),
(13, 'auth', '0011_update_proxy_permissions', '2023-11-27 01:46:59.096666'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2023-11-27 01:46:59.100666'),
(15, 'meeting', '0001_initial', '2023-11-27 01:46:59.256135'),
(16, 'admin', '0001_initial', '2023-11-27 01:46:59.322289'),
(17, 'admin', '0002_logentry_remove_auto_add', '2023-11-27 01:46:59.328800'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2023-11-27 01:46:59.334315'),
(19, 'meeting', '0002_events_ees1_events_ees2', '2023-11-27 01:46:59.380897'),
(20, 'meeting', '0003_remove_events_venue', '2023-11-27 01:46:59.395937'),
(21, 'sessions', '0001_initial', '2023-11-27 01:46:59.423311');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('1mcg0aiayx8y85ku390ys2zldqkpbjec', '.eJxVjDsOwyAQBe9CHSHMZzEp0_sMaGGX4CTCkj9VlLtHSC6S9s3Me4uIx17jsfEaZxJXMYjL75YwP7l1QA9s90Xmpe3rnGRX5Ek3OS3Er9vp_h1U3GqvDdiRikdkXVwgCMrYBB6hBG3RhwxcNEMYFSvjkvaQBkfEyTtduIjPF-vqOFA:1rN2l0:HASeLJqVjE5neB3TEVQ-jXijHwK8Lhu1eHSRT30zdLY', '2024-01-23 03:26:26.188865'),
('htc1lvgaptiq7f62um1m6zicz0mh4dit', '.eJxVjDsOwyAQBe9CHSHMZzEp0_sMaGGX4CTCkj9VlLtHSC6S9s3Me4uIx17jsfEaZxJXMYjL75YwP7l1QA9s90Xmpe3rnGRX5Ek3OS3Er9vp_h1U3GqvDdiRikdkXVwgCMrYBB6hBG3RhwxcNEMYFSvjkvaQBkfEyTtduIjPF-vqOFA:1rNNbk:jO-BgSs3qB8U0TuW2lRt54j1TysuEF5uGcZDLJtG92c', '2024-01-24 01:42:16.187884');

-- --------------------------------------------------------

--
-- Table structure for table `meeting_events`
--

CREATE TABLE `meeting_events` (
  `id` bigint(20) NOT NULL,
  `name` varchar(128) NOT NULL,
  `description` varchar(256) DEFAULT NULL,
  `remarks` varchar(256) DEFAULT NULL,
  `staff_emails` varchar(512) NOT NULL,
  `start` datetime(6) NOT NULL,
  `end` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `ees1` tinyint(1) NOT NULL,
  `ees2` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meeting_events`
--

INSERT INTO `meeting_events` (`id`, `name`, `description`, `remarks`, `staff_emails`, `start`, `end`, `user_id`, `ees1`, `ees2`) VALUES
(1, 'Meeting dengan bos', 'blablabla', 'bawak notes', '[\"nuraziraazman0105@gmail.com\",\"aziraazman0105@gmail.com\"]', '2023-11-21 10:00:00.000000', '2023-11-21 11:00:00.000000', 2, 1, 1),
(2, 'Meeting 1', 'blablabla', 'bawak makanan', '[\"nuraziraazman0105@gmail.com\",\"aziraazman0105@gmail.com\",\"s59083@ocean.umt.edu.my\"]', '2023-11-28 15:56:00.000000', '2023-11-28 15:56:10.000000', 3, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `meeting_users`
--

CREATE TABLE `meeting_users` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `phone` varchar(64) DEFAULT NULL,
  `position` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meeting_users`
--

INSERT INTO `meeting_users` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `phone`, `position`) VALUES
(1, 'pbkdf2_sha256$600000$yWYEEngk29AxiH45m61Us0$LxHp4YsojI7HMVCtCLm2l4YhE2st/pWHbnicBA/UkYU=', '2024-01-10 01:42:16.184833', 1, 'admin', '', '', 'nuraziraazman0105@gmail.com', 1, 1, '2023-11-27 01:56:43.812412', NULL, NULL),
(2, 'pbkdf2_sha256$600000$NeTTg7pMFEFkUwT2kuY5hF$AsaiBE9O/+oiLj4Kgt2vXH8qejrBrGtaQSd50kl83bU=', '2023-11-27 02:03:28.426172', 0, 'aziraazman', 'Azira', 'Azman', 'aziraazman0105@gmail.com', 0, 1, '2023-11-27 01:58:15.174175', '01115022253', 'Intern'),
(3, 'pbkdf2_sha256$600000$sOwUsN8yIfCzmHhobLMAcg$CzpBnz/ZjBDuPC3f9k6O8OfXJD3JyiB6Z98NMBdcQvE=', '2023-12-01 01:33:28.316416', 0, 'shu123', 'syahirah', 'shuhaily', 's59083@ocean.umt.edu.my', 0, 1, '2023-11-27 02:14:52.151305', '01112345678', 'intern'),
(4, 'pbkdf2_sha256$600000$zSH4bnUqOx70FypLmPQqZl$hlBdSt8XeUMtcjR+UtpGTi3iNreRbpS5DoWw1EJqARg=', NULL, 0, 'wannural', 'Wan', 'Nur', 'wannurwy@umt.edu.my', 0, 1, '2023-12-01 01:32:50.181140', '01234567899', 'Lecturer');

-- --------------------------------------------------------

--
-- Table structure for table `meeting_users_groups`
--

CREATE TABLE `meeting_users_groups` (
  `id` bigint(20) NOT NULL,
  `users_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meeting_users_user_permissions`
--

CREATE TABLE `meeting_users_user_permissions` (
  `id` bigint(20) NOT NULL,
  `users_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_meeting_users_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `meeting_events`
--
ALTER TABLE `meeting_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meeting_events_user_id_6f53ae37_fk_meeting_users_id` (`user_id`);

--
-- Indexes for table `meeting_users`
--
ALTER TABLE `meeting_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `meeting_users_groups`
--
ALTER TABLE `meeting_users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `meeting_users_groups_users_id_group_id_4b405206_uniq` (`users_id`,`group_id`),
  ADD KEY `meeting_users_groups_group_id_15136903_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `meeting_users_user_permissions`
--
ALTER TABLE `meeting_users_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `meeting_users_user_permi_users_id_permission_id_902c8f94_uniq` (`users_id`,`permission_id`),
  ADD KEY `meeting_users_user_p_permission_id_0f4f4c77_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `meeting_events`
--
ALTER TABLE `meeting_events`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `meeting_users`
--
ALTER TABLE `meeting_users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `meeting_users_groups`
--
ALTER TABLE `meeting_users_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meeting_users_user_permissions`
--
ALTER TABLE `meeting_users_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_meeting_users_id` FOREIGN KEY (`user_id`) REFERENCES `meeting_users` (`id`);

--
-- Constraints for table `meeting_events`
--
ALTER TABLE `meeting_events`
  ADD CONSTRAINT `meeting_events_user_id_6f53ae37_fk_meeting_users_id` FOREIGN KEY (`user_id`) REFERENCES `meeting_users` (`id`);

--
-- Constraints for table `meeting_users_groups`
--
ALTER TABLE `meeting_users_groups`
  ADD CONSTRAINT `meeting_users_groups_group_id_15136903_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `meeting_users_groups_users_id_5a684c59_fk_meeting_users_id` FOREIGN KEY (`users_id`) REFERENCES `meeting_users` (`id`);

--
-- Constraints for table `meeting_users_user_permissions`
--
ALTER TABLE `meeting_users_user_permissions`
  ADD CONSTRAINT `meeting_users_user_p_permission_id_0f4f4c77_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `meeting_users_user_p_users_id_5dd8b97e_fk_meeting_u` FOREIGN KEY (`users_id`) REFERENCES `meeting_users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 30, 2026 lúc 06:12 PM
-- Phiên bản máy phục vụ: 11.4.14-MariaDB
-- Phiên bản PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `cvproof`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `candidate`
--

CREATE TABLE `candidate` (
  `user_id` int(11) NOT NULL,
  `headline` varchar(150) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `years_experience` tinyint(4) DEFAULT NULL,
  `desired_job_title` varchar(100) DEFAULT NULL,
  `desired_location` varchar(100) DEFAULT NULL,
  `desired_salary` decimal(12,0) DEFAULT NULL,
  `is_searchable` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `candidateskill`
--

CREATE TABLE `candidateskill` (
  `candidate_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `level` varchar(20) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `company`
--

CREATE TABLE `company` (
  `id` int(11) NOT NULL,
  `recruiter_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `logo_url` varchar(500) DEFAULT NULL,
  `website` varchar(500) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cv`
--

CREATE TABLE `cv` (
  `CV_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `template_id` int(11) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `target_role` varchar(100) DEFAULT NULL,
  `source` varchar(20) NOT NULL,
  `file_url` varchar(500) DEFAULT NULL,
  `extracted_text` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cvreview`
--

CREATE TABLE `cvreview` (
  `id` int(11) NOT NULL,
  `cv_id` int(11) NOT NULL,
  `job_post_id` int(11) DEFAULT NULL,
  `target_role` varchar(100) DEFAULT NULL COMMENT 'Vị trí ứng tuyển người dùng tự nhập khi không chọn tin tuyển dụng',
  `overall_score` tinyint(4) NOT NULL,
  `content_score` tinyint(4) NOT NULL,
  `skills_score` tinyint(4) NOT NULL,
  `formatting_score` tinyint(4) NOT NULL,
  `clarity_score` tinyint(4) NOT NULL,
  `report` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`report`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  CONSTRAINT `chk_review_overall` CHECK (`overall_score` between 0 and 100),
  CONSTRAINT `chk_review_content` CHECK (`content_score` between 0 and 100),
  CONSTRAINT `chk_review_skills` CHECK (`skills_score` between 0 and 100),
  CONSTRAINT `chk_review_formatting` CHECK (`formatting_score` between 0 and 100),
  CONSTRAINT `chk_review_clarity` CHECK (`clarity_score` between 0 and 100)
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cvsection`
--

CREATE TABLE `cvsection` (
  `id` int(11) NOT NULL,
  `cv_id` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`content`)),
  `display_order` int(11) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cvsuggestion`
--

CREATE TABLE `cvsuggestion` (
  `id` int(11) NOT NULL,
  `cv_section_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `suggested_text` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cvtemplate`
--

CREATE TABLE `cvtemplate` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `preview_url` varchar(500) DEFAULT NULL,
  `layout` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`layout`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `githubaccount`
--

CREATE TABLE `githubaccount` (
  `github_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `github_user_id` bigint(20) NOT NULL,
  `username` varchar(100) NOT NULL,
  `access_token_enc` varchar(500) DEFAULT NULL,
  `linked_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `githubproject`
--

CREATE TABLE `githubproject` (
  `githubProject_id` int(11) NOT NULL,
  `github_id` int(11) NOT NULL,
  `github_repo_id` bigint(20) NOT NULL,
  `repo_name` varchar(200) NOT NULL,
  `repo_url` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `tech_stack` varchar(500) DEFAULT NULL,
  `project_role` varchar(100) DEFAULT NULL,
  `synced_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `interviewquestion`
--

CREATE TABLE `interviewquestion` (
  `id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `question_order` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text DEFAULT NULL,
  `ai_feedback` text DEFAULT NULL,
  `score` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `interviewsession`
--

CREATE TABLE `interviewsession` (
  `id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `cv_id` int(11) DEFAULT NULL,
  `job_post_id` int(11) DEFAULT NULL,
  `job_description` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'IN_PROGRESS',
  `overall_score` tinyint(4) DEFAULT NULL,
  `overall_feedback` text DEFAULT NULL,
  `started_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `jobapplication`
--

CREATE TABLE `jobapplication` (
  `jobApplication_id` int(11) NOT NULL,
  `job_post_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `cv_id` int(11) DEFAULT NULL,
  `cv_file_url` varchar(500) NOT NULL,
  `cover_letter` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'SUBMITTED',
  `applied_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `jobpost`
--

CREATE TABLE `jobpost` (
  `jobPost_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `job_type` varchar(20) NOT NULL,
  `salary_min` decimal(12,0) DEFAULT NULL,
  `salary_max` decimal(12,0) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'DRAFT',
  `deadline` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `jobpostskill`
--

CREATE TABLE `jobpostskill` (
  `job_post_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `jobrecommendation`
--

CREATE TABLE `jobrecommendation` (
  `jobRecommendation_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `job_post_id` int(11) NOT NULL,
  `match_score` tinyint(4) NOT NULL,
  `reason` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `learningresource`
--

CREATE TABLE `learningresource` (
  `learningResource_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `url` varchar(500) NOT NULL,
  `type` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauthaccount`
--

CREATE TABLE `oauthaccount` (
  `OAuth_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `provider` varchar(50) NOT NULL,
  `provider_user_id` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `profileitem`
--

CREATE TABLE `profileitem` (
  `profileItem_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `title` varchar(150) NOT NULL,
  `organization` varchar(150) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `resetpasswordtoken`
--

CREATE TABLE `resetpasswordtoken` (
  `resetToken_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roadmap`
--

CREATE TABLE `roadmap` (
  `id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `cv_id` int(11) DEFAULT NULL,
  `target_role` varchar(100) NOT NULL,
  `summary` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roadmapitem`
--

CREATE TABLE `roadmapitem` (
  `id` int(11) NOT NULL,
  `roadmap_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `step_order` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'TODO'
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `skill`
--

CREATE TABLE `skill` (
  `skill_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `role` varchar(10) DEFAULT 'CANDIDATE',
  `status` varchar(10) DEFAULT 'ACTIVE',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `candidate`
--
ALTER TABLE `candidate`
  ADD PRIMARY KEY (`user_id`);

--
-- Chỉ mục cho bảng `candidateskill`
--
ALTER TABLE `candidateskill`
  ADD PRIMARY KEY (`candidate_id`,`skill_id`),
  ADD KEY `fk_cskill_skill` (`skill_id`);

--
-- Chỉ mục cho bảng `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_recruiter` (`recruiter_id`);

--
-- Chỉ mục cho bảng `cv`
--
ALTER TABLE `cv`
  ADD PRIMARY KEY (`CV_id`),
  ADD KEY `fk_cv_candidate` (`candidate_id`),
  ADD KEY `fk_cv_template` (`template_id`);

--
-- Chỉ mục cho bảng `cvreview`
--
ALTER TABLE `cvreview`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_review_cv` (`cv_id`),
  ADD KEY `fk_review_job` (`job_post_id`);

--
-- Chỉ mục cho bảng `cvsection`
--
ALTER TABLE `cvsection`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_section_cv` (`cv_id`);

--
-- Chỉ mục cho bảng `cvsuggestion`
--
ALTER TABLE `cvsuggestion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_suggestion_section` (`cv_section_id`);

--
-- Chỉ mục cho bảng `cvtemplate`
--
ALTER TABLE `cvtemplate`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `githubaccount`
--
ALTER TABLE `githubaccount`
  ADD PRIMARY KEY (`github_id`),
  ADD UNIQUE KEY `uq_github_user` (`user_id`),
  ADD UNIQUE KEY `uq_github_uid` (`github_user_id`);

--
-- Chỉ mục cho bảng `githubproject`
--
ALTER TABLE `githubproject`
  ADD PRIMARY KEY (`githubProject_id`),
  ADD UNIQUE KEY `uq_github_repo` (`github_id`,`github_repo_id`);

--
-- Chỉ mục cho bảng `interviewquestion`
--
ALTER TABLE `interviewquestion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_question_order` (`session_id`,`question_order`);

--
-- Chỉ mục cho bảng `interviewsession`
--
ALTER TABLE `interviewsession`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_session_candidate` (`candidate_id`),
  ADD KEY `fk_session_cv` (`cv_id`),
  ADD KEY `fk_session_job` (`job_post_id`);

--
-- Chỉ mục cho bảng `jobapplication`
--
ALTER TABLE `jobapplication`
  ADD PRIMARY KEY (`jobApplication_id`),
  ADD UNIQUE KEY `uq_application` (`job_post_id`,`candidate_id`),
  ADD KEY `fk_app_candidate` (`candidate_id`),
  ADD KEY `fk_app_cv` (`cv_id`);

--
-- Chỉ mục cho bảng `jobpost`
--
ALTER TABLE `jobpost`
  ADD PRIMARY KEY (`jobPost_id`),
  ADD KEY `fk_jobpost_company` (`company_id`);

--
-- Chỉ mục cho bảng `jobpostskill`
--
ALTER TABLE `jobpostskill`
  ADD PRIMARY KEY (`job_post_id`,`skill_id`),
  ADD KEY `fk_jpskill_skill` (`skill_id`);

--
-- Chỉ mục cho bảng `jobrecommendation`
--
ALTER TABLE `jobrecommendation`
  ADD PRIMARY KEY (`jobRecommendation_id`),
  ADD UNIQUE KEY `uq_recommendation` (`candidate_id`,`job_post_id`),
  ADD KEY `fk_rec_job` (`job_post_id`);

--
-- Chỉ mục cho bảng `learningresource`
--
ALTER TABLE `learningresource`
  ADD PRIMARY KEY (`learningResource_id`),
  ADD KEY `fk_resource_skill` (`skill_id`);

--
-- Chỉ mục cho bảng `oauthaccount`
--
ALTER TABLE `oauthaccount`
  ADD PRIMARY KEY (`OAuth_id`),
  ADD UNIQUE KEY `uq_oauth_provider` (`provider`,`provider_user_id`),
  ADD KEY `fk_oauth_user` (`user_id`);

--
-- Chỉ mục cho bảng `profileitem`
--
ALTER TABLE `profileitem`
  ADD PRIMARY KEY (`profileItem_id`),
  ADD KEY `fk_profileitem_candidate` (`candidate_id`);

--
-- Chỉ mục cho bảng `resetpasswordtoken`
--
ALTER TABLE `resetpasswordtoken`
  ADD PRIMARY KEY (`resetToken_id`),
  ADD KEY `fk_reset_user` (`user_id`);

--
-- Chỉ mục cho bảng `roadmap`
--
ALTER TABLE `roadmap`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_roadmap_candidate` (`candidate_id`),
  ADD KEY `fk_roadmap_cv` (`cv_id`);

--
-- Chỉ mục cho bảng `roadmapitem`
--
ALTER TABLE `roadmapitem`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roadmap_step` (`roadmap_id`,`step_order`),
  ADD KEY `fk_ritem_skill` (`skill_id`);

--
-- Chỉ mục cho bảng `skill`
--
ALTER TABLE `skill`
  ADD PRIMARY KEY (`skill_id`),
  ADD UNIQUE KEY `uq_skill_name` (`name`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_user_email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `company`
--
ALTER TABLE `company`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cv`
--
ALTER TABLE `cv`
  MODIFY `CV_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cvreview`
--
ALTER TABLE `cvreview`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cvsection`
--
ALTER TABLE `cvsection`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cvsuggestion`
--
ALTER TABLE `cvsuggestion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cvtemplate`
--
ALTER TABLE `cvtemplate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `githubaccount`
--
ALTER TABLE `githubaccount`
  MODIFY `github_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `githubproject`
--
ALTER TABLE `githubproject`
  MODIFY `githubProject_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `interviewquestion`
--
ALTER TABLE `interviewquestion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `interviewsession`
--
ALTER TABLE `interviewsession`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `jobapplication`
--
ALTER TABLE `jobapplication`
  MODIFY `jobApplication_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `jobpost`
--
ALTER TABLE `jobpost`
  MODIFY `jobPost_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `jobrecommendation`
--
ALTER TABLE `jobrecommendation`
  MODIFY `jobRecommendation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `learningresource`
--
ALTER TABLE `learningresource`
  MODIFY `learningResource_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `oauthaccount`
--
ALTER TABLE `oauthaccount`
  MODIFY `OAuth_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `profileitem`
--
ALTER TABLE `profileitem`
  MODIFY `profileItem_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `resetpasswordtoken`
--
ALTER TABLE `resetpasswordtoken`
  MODIFY `resetToken_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `roadmap`
--
ALTER TABLE `roadmap`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `roadmapitem`
--
ALTER TABLE `roadmapitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `skill`
--
ALTER TABLE `skill`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `candidate`
--
ALTER TABLE `candidate`
  ADD CONSTRAINT `fk_candidate_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `candidateskill`
--
ALTER TABLE `candidateskill`
  ADD CONSTRAINT `fk_cskill_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cskill_skill` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`);

--
-- Các ràng buộc cho bảng `company`
--
ALTER TABLE `company`
  ADD CONSTRAINT `fk_company_recruiter` FOREIGN KEY (`recruiter_id`) REFERENCES `user` (`user_id`);

--
-- Các ràng buộc cho bảng `cv`
--
ALTER TABLE `cv`
  ADD CONSTRAINT `fk_cv_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cv_template` FOREIGN KEY (`template_id`) REFERENCES `cvtemplate` (`id`);

--
-- Các ràng buộc cho bảng `cvreview`
--
ALTER TABLE `cvreview`
  ADD CONSTRAINT `fk_review_cv` FOREIGN KEY (`cv_id`) REFERENCES `cv` (`CV_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_job` FOREIGN KEY (`job_post_id`) REFERENCES `jobpost` (`jobPost_id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `cvsection`
--
ALTER TABLE `cvsection`
  ADD CONSTRAINT `fk_section_cv` FOREIGN KEY (`cv_id`) REFERENCES `cv` (`CV_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `cvsuggestion`
--
ALTER TABLE `cvsuggestion`
  ADD CONSTRAINT `fk_suggestion_section` FOREIGN KEY (`cv_section_id`) REFERENCES `cvsection` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `githubaccount`
--
ALTER TABLE `githubaccount`
  ADD CONSTRAINT `fk_github_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `githubproject`
--
ALTER TABLE `githubproject`
  ADD CONSTRAINT `fk_ghproject_account` FOREIGN KEY (`github_id`) REFERENCES `githubaccount` (`github_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `interviewquestion`
--
ALTER TABLE `interviewquestion`
  ADD CONSTRAINT `fk_question_session` FOREIGN KEY (`session_id`) REFERENCES `interviewsession` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `interviewsession`
--
ALTER TABLE `interviewsession`
  ADD CONSTRAINT `fk_session_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_session_cv` FOREIGN KEY (`cv_id`) REFERENCES `cv` (`CV_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_session_job` FOREIGN KEY (`job_post_id`) REFERENCES `jobpost` (`jobPost_id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `jobapplication`
--
ALTER TABLE `jobapplication`
  ADD CONSTRAINT `fk_app_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`),
  ADD CONSTRAINT `fk_app_cv` FOREIGN KEY (`cv_id`) REFERENCES `cv` (`CV_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_app_job` FOREIGN KEY (`job_post_id`) REFERENCES `jobpost` (`jobPost_id`);

--
-- Các ràng buộc cho bảng `jobpost`
--
ALTER TABLE `jobpost`
  ADD CONSTRAINT `fk_jobpost_company` FOREIGN KEY (`company_id`) REFERENCES `company` (`id`);

--
-- Các ràng buộc cho bảng `jobpostskill`
--
ALTER TABLE `jobpostskill`
  ADD CONSTRAINT `fk_jpskill_job` FOREIGN KEY (`job_post_id`) REFERENCES `jobpost` (`jobPost_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_jpskill_skill` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`);

--
-- Các ràng buộc cho bảng `jobrecommendation`
--
ALTER TABLE `jobrecommendation`
  ADD CONSTRAINT `fk_rec_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rec_job` FOREIGN KEY (`job_post_id`) REFERENCES `jobpost` (`jobPost_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `learningresource`
--
ALTER TABLE `learningresource`
  ADD CONSTRAINT `fk_resource_skill` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`);

--
-- Các ràng buộc cho bảng `oauthaccount`
--
ALTER TABLE `oauthaccount`
  ADD CONSTRAINT `fk_oauth_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `profileitem`
--
ALTER TABLE `profileitem`
  ADD CONSTRAINT `fk_profileitem_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `resetpasswordtoken`
--
ALTER TABLE `resetpasswordtoken`
  ADD CONSTRAINT `fk_reset_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `roadmap`
--
ALTER TABLE `roadmap`
  ADD CONSTRAINT `fk_roadmap_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidate` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_roadmap_cv` FOREIGN KEY (`cv_id`) REFERENCES `cv` (`CV_id`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `roadmapitem`
--
ALTER TABLE `roadmapitem`
  ADD CONSTRAINT `fk_ritem_roadmap` FOREIGN KEY (`roadmap_id`) REFERENCES `roadmap` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ritem_skill` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ph... SQLINES DEMO ***
-- ve... SQLINES DEMO ***
-- SQLINES DEMO *** admin.net/
--
-- Ho... SQLINES DEMO ***
-- SQLINES DEMO *** Oct 23, 2025 at 09:36 PM
-- SQLINES DEMO *** 0.4.32-MariaDB
-- PH... SQLINES DEMO ***

/* SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO"; */
START TRANSACTION;
time_zone := "+00:00";


/* SQLINES DEMO *** CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/* SQLINES DEMO *** CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/* SQLINES DEMO *** COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/* SQLINES DEMO ***  utf8mb4 */;

--
-- Da... SQLINES DEMO ***
--

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `advisers`
--

-- SQLINES FOR EVALUATION USE ONLY (14 DAYS)
CREATE TABLE advisers (
  id int NOT NULL,
  name varchar(100) DEFAULT NULL,
  email varchar(100) DEFAULT NULL,
  department_id int DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `announcements`
--

CREATE TABLE announcements (
  id int NOT NULL,
  sender_id int NOT NULL,
  title varchar(255) NOT NULL,
  message text NOT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `announcement_recipients`
--

CREATE TABLE announcement_recipients (
  id int NOT NULL,
  announcement_id int NOT NULL,
  recipient_id int NOT NULL,
  is_read smallint DEFAULT 0
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `departments`
--

CREATE TABLE departments (
  id int NOT NULL,
  name varchar(100) NOT NULL,
  logo varchar(255) DEFAULT NULL,
  status varchar(30) check (status in ('active','inactive')) NOT NULL DEFAULT 'active',
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  deleted_at timestamp(0) NULL DEFAULT NULL
) ;

--
-- SQLINES DEMO *** table `departments`
--

INSERT INTO departments (id, name, logo, status, created_at, deleted_at) VALUES
(3, 'CBA', NULL, 'active', '2025-06-06 06:12:57', NULL),
(4, 'Tourism and Hospitality Management', NULL, 'active', '2025-06-06 11:30:31', NULL),
(5, 'Computer Studies and Technology', NULL, 'active', '2025-06-06 12:50:11', NULL),
(9, 'bsit', NULL, 'active', '2025-10-15 09:50:42', NULL);

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `documents`
--

CREATE TABLE documents (
  id int NOT NULL,
  student_id int DEFAULT NULL,
  document_name varchar(150) NOT NULL,
  status varchar(30) check (status in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  uploaded_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  department_id int DEFAULT NULL,
  certificate_of_completion varchar(255) DEFAULT NULL,
  daily_time_record varchar(30) check (daily_time_record in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  performance_evaluation varchar(30) check (performance_evaluation in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  narrative_report varchar(30) check (narrative_report in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  printed_journal varchar(30) check (printed_journal in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  company_profile varchar(30) check (company_profile in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  ojt_program_evaluation varchar(30) check (ojt_program_evaluation in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  ojt_evaluation_form varchar(30) check (ojt_evaluation_form in ('Not Signed In','Approved','Pending','Rejected')) DEFAULT 'Pending',
  updated_at timestamp(0) NOT NULL DEFAULT current_timestamp() /* ON UPDATE current_timestamp() */
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `monitoring`
--

CREATE TABLE monitoring (
  id int NOT NULL,
  student_id int NOT NULL,
  activity varchar(255) NOT NULL,
  remarks text DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  document_type varchar(50) DEFAULT NULL,
  status varchar(20) DEFAULT NULL,
  submission_date date DEFAULT NULL
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `partners`
--

CREATE TABLE partners (
  id int NOT NULL,
  name varchar(150) NOT NULL,
  year year NOT NULL,
  logo varchar(255) DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  logo_url varchar(255) DEFAULT NULL,
  website_url varchar(255) DEFAULT NULL,
  female_count int DEFAULT 0,
  male_count int DEFAULT 0
) ;

--
-- SQLINES DEMO *** table `partners`
--

INSERT INTO partners (id, name, year, logo, created_at, logo_url, website_url, female_count, male_count) VALUES
(1, 'bsit', '2025', NULL, '2025-06-06 13:17:55', '', '', 0, 0);

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `partner_programs`
--

CREATE TABLE partner_programs (
  id int NOT NULL,
  partner_id int DEFAULT NULL,
  program_id int DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `password_resets`
--

CREATE TABLE password_resets (
  id int NOT NULL,
  email varchar(100) NOT NULL,
  token varchar(255) NOT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `programs`
--

CREATE TABLE programs (
  id int NOT NULL,
  name varchar(100) NOT NULL,
  department_id int NOT NULL,
  logo_url varchar(255) DEFAULT NULL,
  status varchar(30) check (status in ('active','inactive')) NOT NULL DEFAULT 'active',
  female_count int DEFAULT 0,
  male_count int DEFAULT 0,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

--
-- SQLINES DEMO *** table `programs`
--

INSERT INTO programs (id, name, department_id, logo_url, status, female_count, male_count, created_at) VALUES
(3, 'BSBA', 3, NULL, 'active', 0, 0, '2025-06-06 06:13:10'),
(4, 'BSE', 3, NULL, 'active', 0, 0, '2025-06-06 06:13:15'),
(5, 'BSA', 3, NULL, 'active', 0, 0, '2025-06-06 06:17:55'),
(6, 'BS Hospitality Management', 4, NULL, 'active', 0, 0, '2025-06-06 11:30:44'),
(7, 'BS Tourism Management', 4, NULL, 'active', 0, 0, '2025-06-06 11:30:55'),
(8, 'BS Information Technology', 5, NULL, 'active', 0, 0, '2025-06-06 12:50:25'),
(9, 'BS Information System', 5, NULL, 'active', 0, 0, '2025-06-06 12:50:35'),
(13, 'web games', 9, NULL, 'active', 0, 0, '2025-10-15 09:51:43');

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `sections`
--

CREATE TABLE sections (
  id int NOT NULL,
  name varchar(255) NOT NULL,
  department_id int NOT NULL,
  program_id int DEFAULT NULL,
  adviser_id int DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

--
-- SQLINES DEMO *** table `sections`
--

INSERT INTO sections (id, name, department_id, program_id, adviser_id, created_at) VALUES
(2, '4B', 3, 3, NULL, '2025-06-07 03:54:53');

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `section_adviser`
--

CREATE TABLE section_adviser (
  section_id int NOT NULL,
  adviser_id int NOT NULL
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `students`
--

CREATE TABLE students (
  id int NOT NULL,
  student_id varchar(20) NOT NULL,
  name varchar(255) NOT NULL,
  section_id int NOT NULL,
  gender varchar(30) check (gender in ('Male','Female')) NOT NULL DEFAULT 'Male',
  company varchar(100) DEFAULT NULL,
  hours_completed int DEFAULT 0,
  total_hours int DEFAULT 400,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp()
) ;

--
-- SQLINES DEMO *** table `students`
--

INSERT INTO students (id, student_id, name, section_id, gender, company, hours_completed, total_hours, created_at) VALUES
(32, '23-23001', 'Juan Dela Cruz', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(33, '23-23002', 'Boy Benta', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(34, '23-23003', 'Aling Maliit', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(35, '23-23004', 'Mang Kanor', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(36, '23-23005', 'Bebang Tiktilaok', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(37, '23-23006', 'Dodong Kalbo', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(38, '23-23007', 'Inday Tisay', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(39, '23-23008', 'Papang Tambay', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(40, '23-23009', 'Kulot Itlog', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(41, '23-23010', 'Tisay Palaban', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(42, '23-23011', 'Berto Bangenge', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(43, '23-23012', 'Neneng Talangka', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(44, '23-23013', 'Jojo Palaka', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(45, '23-23014', 'Lola Buding', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(46, '23-23015', 'Totoy Sipag', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(47, '23-23016', 'Kaka Tikboy', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(48, '23-23017', 'Manang Bola', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(49, '23-23018', 'Jun-Jun Panot', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(50, '23-23019', 'Bong Bongga', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(51, '23-23020', 'Ateng Kaladkarin', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(52, '23-23021', 'Utoy Tagilid', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(53, '23-23022', 'Mang Tomasino', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(54, '23-23023', 'Pipay Sumakit', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(55, '23-23024', 'Baby Takaw', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(56, '23-23025', 'Choknat Bigote', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(57, '23-23026', 'Diday Sabaw', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(58, '23-23027', 'Boy Tsismis', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(59, '23-23028', 'Luningning Labandera', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(60, '23-23029', 'Nognog Ngiting-aso', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53'),
(61, '23-23030', 'Titang Laging-late', 2, 'Male', NULL, 0, 400, '2025-06-07 03:54:53');

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `student_documents`
--

CREATE TABLE student_documents (
  id int NOT NULL,
  student_id int NOT NULL,
  document_type varchar(30) check (document_type in ('Registration','Monitoring','Recommendation','Acceptance','Training Plan','Viewer','MCA')) NOT NULL,
  status varchar(30) check (status in ('Approved','Pending','Missing')) DEFAULT 'Missing',
  date_submitted date DEFAULT NULL,
  file_path varchar(255) DEFAULT NULL,
  remarks text DEFAULT NULL,
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  updated_at timestamp(0) NOT NULL DEFAULT current_timestamp() /* ON UPDATE current_timestamp() */
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `student_programs`
--

CREATE TABLE student_programs (
  id int NOT NULL,
  student_id int DEFAULT NULL,
  program_id int DEFAULT NULL,
  completed smallint DEFAULT 0
) ;

-- SQLINES DEMO *** ---------------------------------------

--
-- SQLINES DEMO *** or table `users`
--

CREATE TABLE users (
  id int NOT NULL,
  username varchar(100) NOT NULL,
  email varchar(100) NOT NULL,
  password_hash varchar(255) NOT NULL,
  role varchar(30) check (role in ('admin','user','coordinator')) NOT NULL DEFAULT 'user',
  created_at timestamp(0) NOT NULL DEFAULT current_timestamp(),
  department_id int DEFAULT NULL,
  phone varchar(20) DEFAULT NULL
) ;

--
-- SQLINES DEMO *** table `users`
--

INSERT INTO users (id, username, email, password_hash, role, created_at, department_id, phone) VALUES
(1, 'admin', 'jastinetolentino4@gmail.com', '$2y$10$hMvtDveQ/qJEZ1smP4BfLu0xIajV9TTyU9X6PXiphy.l31ZzcrZiO', 'admin', '2025-06-06 04:32:14', NULL, NULL),
(3, 'ccstcoordinator', 'CCSTOJTCOORDINATOR@gmail.com', '$2y$10$pbAyKsZn13dyQKXpElSPKesz.bzaOSFDKW/6qp3DiOUf7U1nBQ9uq', 'coordinator', '2025-06-06 07:29:19', NULL, NULL),
(4, 'cbacoordinators', 'cbacoordinators@gmail.com', '$2y$10$6zVg/9Ofuu2/XjD/F8xMc.R2btnQOgKLjSW0HQrYKeWfb.2o2j07y', 'coordinator', '2025-06-06 08:33:16', 3, NULL),
(5, 'hmcoordinator', 'hmcoordinator@gmail.com', '$2y$10$Nb2vjfSZISKmZ9gjjxVGaOqrKZsjEkrrgteZbXMEtQhxLXjClCwHS', 'coordinator', '2025-06-06 11:38:36', 4, NULL),
(6, 'ccstcoordinato', 'ccstcoordinator@gmail.com', '$2y$10$h83WHNNZtKIxy3nVXoW3J.mk0qCAHDi92Y1usWJJJhC0.XCLzwPLS', 'coordinator', '2025-06-06 12:52:04', 5, NULL),
(8, 'test', 'test123@gmail.com', '$2y$10$eZ7MHISIHT.QXnzKD.Mov.MiiHbU4oWJxpwQ8dBSBtClFxdNc0naS', 'coordinator', '2025-06-16 13:06:14', NULL, NULL),
(10, 'bsit4B', 'bsit4B@mail.com', '$2y$10$5YinhZ3nDSOUqOrRQO7ur.hc4Gp/Gcm5kfBZAPHMaqLrnjuMPzo5e', 'coordinator', '2025-10-15 09:53:59', 9, NULL);

--
-- SQLINES DEMO *** d tables
--

--
-- SQLINES DEMO ***  `advisers`
--
ALTER TABLE advisers
  ADD PRIMARY KEY (id),
  ADD KEY department_id (department_id);

--
-- SQLINES DEMO ***  `announcements`
--
ALTER TABLE announcements
  ADD PRIMARY KEY (id),
  ADD KEY fk_announcements_sender (sender_id),
  ADD KEY idx_announcements_created (created_at);

--
-- SQLINES DEMO ***  `announcement_recipients`
--
ALTER TABLE announcement_recipients
  ADD PRIMARY KEY (id),
  ADD KEY announcement_id (announcement_id),
  ADD KEY idx_announcement_recipients_recipient (recipient_id);

--
-- SQLINES DEMO ***  `departments`
--
ALTER TABLE departments
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY name (name);

--
-- SQLINES DEMO ***  `documents`
--
ALTER TABLE documents
  ADD PRIMARY KEY (id),
  ADD KEY student_id (student_id),
  ADD KEY department_id (department_id);

--
-- SQLINES DEMO ***  `monitoring`
--
ALTER TABLE monitoring
  ADD PRIMARY KEY (id),
  ADD KEY student_id (student_id);

--
-- SQLINES DEMO ***  `partners`
--
ALTER TABLE partners
  ADD PRIMARY KEY (id);

--
-- SQLINES DEMO ***  `partner_programs`
--
ALTER TABLE partner_programs
  ADD PRIMARY KEY (id),
  ADD KEY partner_id (partner_id),
  ADD KEY program_id (program_id);

--
-- SQLINES DEMO ***  `password_resets`
--
ALTER TABLE password_resets
  ADD PRIMARY KEY (id);

--
-- SQLINES DEMO ***  `programs`
--
ALTER TABLE programs
  ADD PRIMARY KEY (id),
  ADD KEY department_id (department_id);

--
-- SQLINES DEMO ***  `sections`
--
ALTER TABLE sections
  ADD PRIMARY KEY (id),
  ADD KEY department_id (department_id),
  ADD KEY fk_program (program_id),
  ADD KEY fk_sections_adviser (adviser_id);

--
-- SQLINES DEMO ***  `section_adviser`
--
ALTER TABLE section_adviser
  ADD PRIMARY KEY (section_id,adviser_id),
  ADD KEY adviser_id (adviser_id);

--
-- SQLINES DEMO ***  `students`
--
ALTER TABLE students
  ADD PRIMARY KEY (id),
  ADD KEY section_id (section_id);

--
-- SQLINES DEMO ***  `student_documents`
--
ALTER TABLE student_documents
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY student_id (student_id,document_type);

--
-- SQLINES DEMO ***  `student_programs`
--
ALTER TABLE student_programs
  ADD PRIMARY KEY (id),
  ADD KEY student_id (student_id),
  ADD KEY program_id (program_id);

--
-- SQLINES DEMO ***  `users`
--
ALTER TABLE users
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY username (username),
  ADD UNIQUE KEY email (email),
  ADD KEY department_id (department_id);

--
-- SQLINES DEMO *** r dumped tables
--

--
-- SQLINES DEMO *** r table `advisers`
--
ALTER TABLE advisers
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `announcements`
--
ALTER TABLE announcements
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `announcement_recipients`
--
ALTER TABLE announcement_recipients
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `departments`
--
ALTER TABLE departments
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=10;

--
-- SQLINES DEMO *** r table `documents`
--
ALTER TABLE documents
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `monitoring`
--
ALTER TABLE monitoring
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `partners`
--
ALTER TABLE partners
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=2;

--
-- SQLINES DEMO *** r table `partner_programs`
--
ALTER TABLE partner_programs
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `password_resets`
--
ALTER TABLE password_resets
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `programs`
--
ALTER TABLE programs
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=14;

--
-- SQLINES DEMO *** r table `sections`
--
ALTER TABLE sections
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=4;

--
-- SQLINES DEMO *** r table `students`
--
ALTER TABLE students
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=62;

--
-- SQLINES DEMO *** r table `student_documents`
--
ALTER TABLE student_documents
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `student_programs`
--
ALTER TABLE student_programs
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY;

--
-- SQLINES DEMO *** r table `users`
--
ALTER TABLE users
  MODIFY id int NOT NULL GENERATED ALWAYS AS IDENTITY, AUTO_INCREMENT=11;

--
-- SQLINES DEMO *** umped tables
--

--
-- SQLINES DEMO *** able `advisers`
--
ALTER TABLE advisers
  ADD CONSTRAINT fk_advisers_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE SET NULL;

--
-- SQLINES DEMO *** able `announcements`
--
ALTER TABLE announcements
  ADD CONSTRAINT fk_announcements_sender FOREIGN KEY (sender_id) REFERENCES users (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `announcement_recipients`
--
ALTER TABLE announcement_recipients
  ADD CONSTRAINT fk_announcement_recipients FOREIGN KEY (announcement_id) REFERENCES announcements (id) ON DELETE CASCADE,
  ADD CONSTRAINT fk_announcement_recipients_announcement FOREIGN KEY (announcement_id) REFERENCES announcements (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `documents`
--
ALTER TABLE documents
  ADD CONSTRAINT fk_documents_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_documents_student FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE SET NULL;

--
-- SQLINES DEMO *** able `monitoring`
--
ALTER TABLE monitoring
  ADD CONSTRAINT fk_monitoring_student FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `partner_programs`
--
ALTER TABLE partner_programs
  ADD CONSTRAINT partner_programs_ibfk_1 FOREIGN KEY (partner_id) REFERENCES partners (id),
  ADD CONSTRAINT partner_programs_ibfk_2 FOREIGN KEY (program_id) REFERENCES programs (id);

--
-- SQLINES DEMO *** able `programs`
--
ALTER TABLE programs
  ADD CONSTRAINT fk_program_department FOREIGN KEY (department_id) REFERENCES departments (id),
  ADD CONSTRAINT fk_programs_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `sections`
--
ALTER TABLE sections
  ADD CONSTRAINT fk_sections_adviser FOREIGN KEY (adviser_id) REFERENCES advisers (id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_sections_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE,
  ADD CONSTRAINT fk_sections_program FOREIGN KEY (program_id) REFERENCES programs (id) ON DELETE SET NULL;

--
-- SQLINES DEMO *** able `section_adviser`
--
ALTER TABLE section_adviser
  ADD CONSTRAINT fk_section_adviser_adviser FOREIGN KEY (adviser_id) REFERENCES advisers (id) ON DELETE CASCADE,
  ADD CONSTRAINT fk_section_adviser_section FOREIGN KEY (section_id) REFERENCES sections (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `students`
--
ALTER TABLE students
  ADD CONSTRAINT fk_students_section FOREIGN KEY (section_id) REFERENCES sections (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `student_documents`
--
ALTER TABLE student_documents
  ADD CONSTRAINT fk_student_documents FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE CASCADE;

--
-- SQLINES DEMO *** able `student_programs`
--
ALTER TABLE student_programs
  ADD CONSTRAINT fk_student_programs_program FOREIGN KEY (program_id) REFERENCES programs (id) ON DELETE SET NULL,
  ADD CONSTRAINT fk_student_programs_student FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE SET NULL;

--
-- SQLINES DEMO *** able `users`
--
ALTER TABLE users
  ADD CONSTRAINT fk_users_department FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE SET NULL;
COMMIT;

/* SQLINES DEMO *** CTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/* SQLINES DEMO *** CTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/* SQLINES DEMO *** TION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- ============================================
-- UNIVERSITY EVENT MANAGEMENT SYSTEM
-- CREATE 9 TABLES
-- ============================================


-- 1. STUDENTS
CREATE TABLE Students (
    student_id SERIAL PRIMARY KEY,
    student_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    faculty VARCHAR(100),
    year_level INT
);


-- 2. CLUBS
CREATE TABLE Clubs (
    club_id SERIAL PRIMARY KEY,
    club_name VARCHAR(100) NOT NULL,
    description TEXT
);


-- 3. VENUES
CREATE TABLE Venues (
    venue_id SERIAL PRIMARY KEY,
    venue_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    capacity INT NOT NULL,
    venue_type VARCHAR(50)
);


-- 4. EVENTS
CREATE TABLE Events (
    event_id SERIAL PRIMARY KEY,
    club_id INT NOT NULL,
    venue_id INT NOT NULL,
    event_name VARCHAR(150) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    max_participants INT,
    event_status VARCHAR(30) DEFAULT 'Upcoming',

    FOREIGN KEY (club_id)
        REFERENCES Clubs(club_id),

    FOREIGN KEY (venue_id)
        REFERENCES Venues(venue_id)
);


-- 5. REGISTRATIONS
CREATE TABLE Registrations (
    registration_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    event_id INT NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    registration_status VARCHAR(30) DEFAULT 'Registered',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (event_id)
        REFERENCES Events(event_id),

    UNIQUE (student_id, event_id)
);


-- 6. ATTENDANCE
CREATE TABLE Attendance (
    attendance_id SERIAL PRIMARY KEY,
    registration_id INT NOT NULL UNIQUE,
    attendance_status VARCHAR(30) DEFAULT 'Absent',
    check_in_time TIMESTAMP,

    FOREIGN KEY (registration_id)
        REFERENCES Registrations(registration_id)
);


-- 7. FEEDBACK
CREATE TABLE Feedback (
    feedback_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    event_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    feedback_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (event_id)
        REFERENCES Events(event_id),

    UNIQUE (student_id, event_id)
);


-- 8. EVENT_EXPENSES
CREATE TABLE Event_Expenses (
    expense_id SERIAL PRIMARY KEY,
    event_id INT NOT NULL,
    expense_name VARCHAR(100) NOT NULL,
    expense_category VARCHAR(50),
    amount NUMERIC(12,2) NOT NULL,
    expense_date DATE,
    description TEXT,

    FOREIGN KEY (event_id)
        REFERENCES Events(event_id)
);


-- 9. EVENT_ANNOUNCEMENTS
CREATE TABLE Event_Announcements (
    announcement_id SERIAL PRIMARY KEY,
    event_id INT NOT NULL,
    announcement_title VARCHAR(150) NOT NULL,
    announcement_content TEXT NOT NULL,
    announcement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (event_id)
        REFERENCES Events(event_id)
);


-- ============================================
-- ALL 9 TABLES CREATED
-- ============================================

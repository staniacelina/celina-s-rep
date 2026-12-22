CREATE DATABASE IF NOT EXISTS consultation_booking;
USE consultation_booking;

CREATE TABLE lecturer (
    lecturer_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    department VARCHAR(50) NOT NULL
);

CREATE TABLE student (
    student_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    major VARCHAR(50) NOT NULL
);

CREATE TABLE consultation_slot (
    slot_id VARCHAR(10) PRIMARY KEY,
    lecturer_id VARCHAR(10) NOT NULL,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    place VARCHAR(100) NOT NULL,
    quota INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'available',
    FOREIGN KEY (lecturer_id) REFERENCES lecturer(lecturer_id)
);

CREATE TABLE booking (
    booking_id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10) NOT NULL,
    slot_id VARCHAR(10) NOT NULL,
    booking_time DATETIME NOT NULL,
    note TEXT,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (slot_id) REFERENCES consultation_slot(slot_id)
);

DROP TABLE IF EXISTS booking;
DROP TABLE IF EXISTS consultation_slot;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS lecturer;

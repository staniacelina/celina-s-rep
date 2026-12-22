USE consultation_booking;

INSERT INTO lecturer (lecturer_id, name, department, email, phone)
VALUES
('L001', 'Prof. Alexander', 'Computer Science', 'L001@nanxinda.edu', NULL),
('L002', 'Assoc. Prof. Althea', 'Computer Science', 'L002@nanxinda.edu', NULL),
('L003', 'Asst. Prof. Xu yalin', 'Mathematics and Statistics', 'L003@nanxinday.edu', NULL),
('L004', 'Dr. Andrew', 'Mathematics and Statistics', 'L004@nanxinda.edu', NULL),
('L005', 'Prof. Nathania', 'Electrical Engineering', 'L005@nanxinda.edu', NULL),
('L006', 'Assoc. Prof. Dewi Lestari', 'Electrical Engineering', 'L006@nanxinday.edu', NULL),
('L007', 'Asst. Travis', 'Mechanical Engineering', 'L007@nanxinda.edu', NULL),
('L008', 'Dr. Nathania', 'Mechanical Engineering', 'L008@nanxinda.edu', NULL),
('L009', 'Prof. Andreas', 'Civil Engineering', 'L009@nanxinda.edu', NULL),
('L010', 'Assoc. Prof. Jeno', 'Civil Engineering', 'L010@nanxinda.edu', NULL),
('L011', 'Asst. Prof. Joshua', 'Civil Engineering', 'L011@nanxinda.edu', NULL),
('L012', 'Dr. Farrel', 'Computer Science', 'L012@nanxinda.edu', NULL),
('L013', 'Prof. Avril', 'Electrical Engineering', 'L013@nanxinda.edu', NULL),
('L014', 'Assoc. Prof. Celina', 'Computer Science', 'L014@nanxinda.edu', NULL),
('L015', 'Asst. Prof. Virginia', 'Electrical Engineering', 'L015@nanxinda.edu', NULL);


INSERT INTO student (student_id, name, major, email)
VALUES
('S001', 'Gavriel', 'Computer Science', 'S001@nanxinda.edu'),
('S002', 'Merry', 'Computer Science', 'S002@nanxinda.edu'),
('S003', 'Alyssa', 'Mathematics and Statistics', 'S003@nanxinda.edu'),
('S004', 'Dellyn', 'Mathematics and Statistics', 'S004@nanxinda.edu'),
('S005', 'Tamara', 'Electrical Engineering', 'S005@nanxinda.edu'),
('S006', 'Avril', 'Electrical Engineering', 'S006@nanxinda.edu'),
('S007', 'Cassie', 'Mechanical Engineering', 'S007@nanxinda.edu'),
('S008', 'Dearly', 'Mechanical Engineering', 'S008@nanxinda.edu'),
('S009', 'Rynaldi', 'Civil Engineering', 'S009@nanxinda.edu'),
('S010', 'Rachel', 'Civil Engineering', 'S010@nanxinda.edu'),
('S011', 'Aurelle', 'Mathematics and statistics', 'S011@nanxinda.edu'),
('S012', 'Claudia', 'Computer Science', 'S012@nanxinda.edu'),
('S013', 'Eiko', 'Mathematics and Statistics', 'S013@nanxinda.edu'),
('S014', 'Krystely', 'Computer Science', 'S014@nanxinda.edu'),
('S015', 'Victoria', 'Computer Science', 'S015@nanxinda.edu'),
('S016', 'Sheila', 'Civil Engineering', 'S016@nanxinda.edu'),
('S017', 'Gracello', 'Computer Science', 'S017@nanxinda.edu'),
('S018', 'Morgan', 'Computer Science', 'S018@nanxinda.edu'),
('S019', 'Steven', 'Mathematics and Statistics', 'S019@nanxinda.edu'),
('S020', 'Clara ', 'Mathematics and Statistics', 'S020@nanxinda.edu');


INSERT INTO consultation_slot (slot_id, lecturer_id, date, start_time, end_time, place, quota, status)
VALUES
('SL001','L001','2026-12-14','09:00:00','10:00:00','Mingde N003',5,'available'),
('SL002','L002','2026-12-14','10:00:00','11:00:00','Changwang S203',5,'available'),
('SL003','L003','2026-12-15','08:30:00','09:30:00','Mingde N501',5,'available'),
('SL004','L004','2026-12-15','14:00:00','15:00:00','Wende N207',5,'available'),
('SL005','L005','2026-12-16','09:30:00','10:30:00','Mingde N201',5,'available'),
('SL006','L006','2026-12-16','11:00:00','12:00:00','Online Zoom',5,'available'),
('SL007','L007','2026-12-14','10:30:00','11:30:00','Wende N302',5,'available'),
('SL008','L008','2026-12-17','13:30:00','14:30:00','Reading S203',5,'available'),
('SL009','L009','2026-12-14','08:00:00','09:00:00','Reading C203',5,'available'),
('SL010','L010','2026-12-17','14:00:00','15:00:00','Mingde S202',5,'available'),
('SL011','L011','2026-12-15','15:00:00','16:00:00','Linjiang B707',5,'available'),
('SL012','L012','2026-12-16','09:00:00','10:00:00','Lanjiang S203',5,'available'),
('SL013','L013','2026-12-15','13:00:00','14:00:00','Binjiang S305',5,'available'),
('SL014','L014','2026-12-17','10:00:00','11:00:00','Changwang S502',5,'available'),
('SL015','L015','2026-12-14','11:30:00','12:30:00','Linjiang B607',5,'available');
 

INSERT INTO booking (booking_id, student_id, slot_id, booking_time, note, status)
VALUES
('B001','S001','SL001','2026-12-12 09:00:00','Discuss database project','Confirmed'),
('B002','S003','SL004','2026-12-12 09:10:00','Ask about statistics problems','Confirmed'),
('B003','S005','SL006','2026-12-12 09:20:00','Ask about circuit assignment','Pending'),
('B004','S007','SL008','2026-12-12 09:30:00','Discuss mechanical design task','Confirmed'),
('B005','S009','SL010','2026-12-12 09:40:00','Cannot attend the session','Cancelled'),
('B006','S011','SL012','2026-12-12 09:50:00','Ask about calculus exercise','Confirmed'),
('B007','S013','SL014','2026-12-12 10:00:00','Discuss algorithm homework','Pending'),
('B009','S002','SL003','2026-12-12 10:10:00','Ask about discrete mathematics','Confirmed'),
('B010','S004','SL005','2026-12-12 10:20:00','Discuss electrical lab report','Failed');


SELECT * FROM lecturer;
SELECT * FROM student;
SELECT * FROM consultation_slot;
SELECT * FROM booking;


SELECT 
    b.booking_id,
    s.name AS student_name,
    l.name AS lecturer_name,
    cs.date,
    cs.place,
    b.note,
    b.status
FROM booking b
JOIN student s ON b.student_id = s.student_id
JOIN consultation_slot cs ON b.slot_id = cs.slot_id
JOIN lecturer l ON cs.lecturer_id = l.lecturer_id;




-- DELETE FROM booking;
-- DELETE FROM consultation_slot;
-- DELETE FROM student;
-- DELETE FROM lecturer;


UPDATE lecturer SET email = 'L003@nanxinda.edu' WHERE lecturer_id = 'L003';
UPDATE lecturer SET email = 'L004@nanxinda.edu' WHERE lecturer_id = 'L004';
UPDATE lecturer SET email = 'L005@nanxinda.edu' WHERE lecturer_id = 'L005';
UPDATE lecturer SET email = 'L006@nanxinda.edu' WHERE lecturer_id = 'L006';
UPDATE lecturer SET email = 'L007@nanxinda.edu' WHERE lecturer_id = 'L007';
UPDATE lecturer SET email = 'L008@nanxinda.edu' WHERE lecturer_id = 'L008';

SELECT * FROM lecturer;


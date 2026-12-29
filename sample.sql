-- Use a fresh schema. All students and events are synthetic.
INSERT INTO students (student_number,first_name,last_name,email)
SELECT 'DEMO-' || n, 'Student', n::text, 'student' || n || '@example.org'
FROM generate_series(1,4) AS n;
INSERT INTO clubs (club_name) VALUES ('Campus Computing');
INSERT INTO venues (venue_name,capacity) VALUES ('Lab A',20);
INSERT INTO events (club_id,venue_id,event_name,event_date,start_time,end_time)
VALUES (1,1,'Network workshop','2026-05-01','10:00','11:00'),
       (1,1,'Database clinic','2026-05-02','10:00','11:00'),
       (1,1,'Open lab','2026-05-03','10:00','11:00');
INSERT INTO registrations(student_id,event_id,registration_status)
VALUES (1,1,'Registered'),(2,1,'Registered'),(3,1,'Registered'),
       (4,1,'Cancelled'),(1,2,'Registered');
INSERT INTO attendance(registration_id,attendance_status)
VALUES (1,'Present'),(2,'Present'),(3,'Absent');

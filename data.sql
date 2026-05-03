INSERT INTO Dept_Info VALUES (1, 'Computer Science');
INSERT INTO Dept_Info VALUES (2, 'Software Engineering');
INSERT INTO Dept_Info VALUES (3, 'Information Technology');
INSERT INTO Dept_Info VALUES (4, 'Data Science');
INSERT INTO Dept_Info VALUES (5, 'Cyber Security');
INSERT INTO Dept_Info VALUES (6, 'Artificial Intelligence');
INSERT INTO Dept_Info VALUES (7, 'Business IT');
select * from Dept_Info


INSERT INTO Students VALUES (101, 'Ali', 'Male', 20, 1, 3);
INSERT INTO Students VALUES (102, 'Sara', 'Female', 21, 2, 4);
INSERT INTO Students VALUES (103, 'Ahmed', 'Male', 19, 3, 2);
INSERT INTO Students VALUES (104, 'Ayesha', 'Female', 22, 4, 5);
INSERT INTO Students VALUES (105, 'Usman', 'Male', 23, 5, 6);
INSERT INTO Students VALUES (106, 'Zara', 'Female', 20, 6, 3);
INSERT INTO Students VALUES (107, 'Bilal', 'Male', 21, 7, 4);
select * from Students 


INSERT INTO Instructors VALUES (201, 'Dr. Khan', 1);
INSERT INTO Instructors VALUES (202, 'Dr. Ahmed', 2);
INSERT INTO Instructors VALUES (203, 'Dr. Sara', 3);
INSERT INTO Instructors VALUES (204, 'Dr. Ali', 4);
INSERT INTO Instructors VALUES (205, 'Dr. Fatima', 5);
INSERT INTO Instructors VALUES (206, 'Dr. Hassan', 6);
INSERT INTO Instructors VALUES (207, 'Dr. Noor', 7);
select * from Instructors


INSERT INTO Courses VALUES (301, 'Database Systems', 1, 201);
INSERT INTO Courses VALUES (302, 'OOP', 2, 202);
INSERT INTO Courses VALUES (303, 'Networking', 3, 203);
INSERT INTO Courses VALUES (304, 'Data Mining', 4, 204);
INSERT INTO Courses VALUES (305, 'Cyber Security', 5, 205);
INSERT INTO Courses VALUES (306, 'Machine Learning', 6, 206);
INSERT INTO Courses VALUES (307, 'E-Commerce', 7, 207);
select * from Courses


INSERT INTO Enrollments VALUES (1, 101, 301);
INSERT INTO Enrollments VALUES (2, 102, 302);
INSERT INTO Enrollments VALUES (3, 103, 303);
INSERT INTO Enrollments VALUES (4, 104, 304);
INSERT INTO Enrollments VALUES (5, 105, 305);
INSERT INTO Enrollments VALUES (6, 106, 306);
INSERT INTO Enrollments VALUES (7, 107, 307);
select * from Enrollments


INSERT INTO Attendance VALUES (1, 101, 301, 85);
INSERT INTO Attendance VALUES (2, 102, 302, 78);
INSERT INTO Attendance VALUES (3, 103, 303, 90);
INSERT INTO Attendance VALUES (4, 104, 304, 88);
INSERT INTO Attendance VALUES (5, 105, 305, 70);
INSERT INTO Attendance VALUES (6, 106, 306, 95);
INSERT INTO Attendance VALUES (7, 107, 307, 80);
select * from Attendance


INSERT INTO Results VALUES (1, 101, 301, 85, 'A');
INSERT INTO Results VALUES (2, 102, 302, 78, 'B');
INSERT INTO Results VALUES (3, 103, 303, 90, 'A');
INSERT INTO Results VALUES (4, 104, 304, 88, 'A');
INSERT INTO Results VALUES (5, 105, 305, 70, 'C');
INSERT INTO Results VALUES (6, 106, 306, 95, 'A');
INSERT INTO Results VALUES (7, 107, 307, 80, 'B');
select * from Results

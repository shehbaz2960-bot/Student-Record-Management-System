CREATE TABLE Dept_Info (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50) UNIQUE NOT NULL
);


CREATE TABLE Students (
    student_id NUMBER PRIMARY KEY,
    name VARCHAR2(50) NOT NULL,
    gender VARCHAR2(10),
    age NUMBER CHECK (age >= 16),
    dept_id NUMBER,
    semester NUMBER CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES Dept_Info(dept_id)
);


CREATE TABLE Instructors (
    instructor_id NUMBER PRIMARY KEY,
    name VARCHAR2(50) NOT NULL,
    dept_id NUMBER,
    CONSTRAINT fk_instr_dept FOREIGN KEY (dept_id) REFERENCES Dept_Info(dept_id)
);


CREATE TABLE Courses (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(50) NOT NULL,
    dept_id NUMBER,
    instructor_id NUMBER,
    CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) REFERENCES Dept_Info(dept_id),
    CONSTRAINT fk_course_instr FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);


CREATE TABLE Enrollments (
    enroll_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    course_id NUMBER,
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


CREATE TABLE Attendance (
    attendance_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    course_id NUMBER,
    attendance_percent NUMBER CHECK (attendance_percent BETWEEN 0 AND 100),
    CONSTRAINT fk_att_student FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_att_course FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


CREATE TABLE Results (
    result_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    course_id NUMBER,
    marks NUMBER CHECK (marks BETWEEN 0 AND 100),
    grade VARCHAR2(2),
    CONSTRAINT fk_res_student FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_res_course FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


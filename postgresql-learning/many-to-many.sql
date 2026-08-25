CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);


CREATE TABLE student_courses (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

INSERT INTO students (name)
VALUES
('Yashu'),
('Rahul'),
('Priya'),
('Aman');


INSERT INTO courses (course_name)
VALUES
('PostgreSQL'),
('React'),
('TypeScript'),
('Node.js');


INSERT INTO student_courses (student_id, course_id)
VALUES
(1, 1), -- Yashu → PostgreSQL
(1, 2), -- Yashu → React
(1, 3), -- Yashu → TypeScript
(2, 1), -- Rahul → PostgreSQL
(2, 4), -- Rahul → Node.js
(3, 2), -- Priya → React
(3, 3), -- Priya → TypeScript
(4, 1), -- Aman → PostgreSQL
(4, 2); -- Aman → React






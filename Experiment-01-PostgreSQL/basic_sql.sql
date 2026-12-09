-- Experiment 1: Basic SQL commands

CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    email VARCHAR(120) UNIQUE
);

INSERT INTO students (student_id, name, department, semester, email) VALUES
    (1, 'Aarav Sharma', 'Computer Science', 5, 'aarav@example.com'),
    (2, 'Diya Patel', 'Information Technology', 5, 'diya@example.com'),
    (3, 'Kabir Singh', 'Computer Science', 3, 'kabir@example.com'),
    (4, 'Meera Nair', 'Data Science', 5, 'meera@example.com')
ON CONFLICT (student_id) DO NOTHING;

-- Read rows
SELECT * FROM students ORDER BY student_id;

-- Filter rows
SELECT name, department
FROM students
WHERE department = 'Computer Science';

-- Update a row
UPDATE students
SET semester = 6
WHERE student_id = 1;

-- Read the updated row
SELECT * FROM students WHERE student_id = 1;

-- Delete a row
DELETE FROM students
WHERE student_id = 3;

-- Verify the final table
SELECT * FROM students ORDER BY student_id;

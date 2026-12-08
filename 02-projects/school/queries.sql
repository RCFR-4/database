-- Show all records from the main tables
SELECT *
FROM students;

SELECT *
FROM teachers;

SELECT *
FROM subjects;

SELECT *
FROM classes;

SELECT *
FROM enrollments;

-- Show students with their classes and enrollment dates
SELECT
    students.full_name,
    classes.class_code,
    classes.school_term,
    enrollments.enrollment_date
FROM students, classes, enrollments
WHERE students.id = enrollments.student_id
AND classes.id = enrollments.class_id;

-- Show classes with their subjects
SELECT
    classes.class_code,
    subjects.name AS subject_name
FROM classes, subjects
WHERE classes.subject_id = subjects.id;

-- Show classes with their teachers
SELECT
    classes.class_code,
    teachers.full_name AS teacher_name
FROM classes, teachers
WHERE classes.teacher_id = teachers.id;

-- Show students enrolled in each class
SELECT
    classes.class_code,
    students.full_name AS student_name
FROM classes, students, enrollments
WHERE classes.id = enrollments.class_id
AND students.id = enrollments.student_id;

-- Show full class information
SELECT
    classes.class_code,
    subjects.name AS subject_name,
    teachers.full_name AS teacher_name
FROM classes, subjects, teachers
WHERE classes.subject_id = subjects.id
AND classes.teacher_id = teachers.id;

-- Show students born after a specific date
SELECT
    full_name,
    birth_date
FROM students
WHERE birth_date > '2005-01-01';

-- Show subjects with workload greater than 60
SELECT
    name,
    workload
FROM subjects
WHERE workload > 60;

-- Count students by class
SELECT
    classes.id,
    classes.class_code,
    classes.school_term,
    COUNT(enrollments.id) AS total_students
FROM classes, enrollments
WHERE classes.id = enrollments.class_id
GROUP BY classes.id, classes.class_code, classes.school_term;

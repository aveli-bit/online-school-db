PRAGMA foreign_keys = ON;

BEGIN;

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL CHECK (length(trim(full_name)) > 0),
    email TEXT NOT NULL COLLATE NOCASE UNIQUE
);

CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL CHECK (length(trim(title)) > 0),
    description TEXT NOT NULL
);

CREATE TABLE lessons (
    id INTEGER PRIMARY KEY,
    course_id INTEGER NOT NULL,
    position INTEGER NOT NULL CHECK (typeof(position) = 'integer' AND position > 0),
    title TEXT NOT NULL CHECK (length(trim(title)) > 0),
    UNIQUE (course_id, position),
    UNIQUE (id, course_id),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

CREATE TABLE enrollments (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_on TEXT NOT NULL CHECK (
        date(enrolled_on, '+0 days') IS NOT NULL
        AND date(enrolled_on, '+0 days') = enrolled_on
    ),
    status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed')),
    UNIQUE (student_id, course_id),
    UNIQUE (id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

CREATE TABLE grades (
    enrollment_id INTEGER NOT NULL,
    lesson_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    score INTEGER NOT NULL CHECK (typeof(score) = 'integer' AND score BETWEEN 0 AND 100),
    graded_on TEXT NOT NULL CHECK (
        date(graded_on, '+0 days') IS NOT NULL
        AND date(graded_on, '+0 days') = graded_on
    ),
    PRIMARY KEY (enrollment_id, lesson_id),
    FOREIGN KEY (enrollment_id, course_id)
        REFERENCES enrollments(id, course_id) ON DELETE CASCADE,
    FOREIGN KEY (lesson_id, course_id)
        REFERENCES lessons(id, course_id) ON DELETE CASCADE
);

CREATE INDEX idx_enrollments_course ON enrollments(course_id);
CREATE INDEX idx_grades_lesson ON grades(lesson_id, course_id);

COMMIT;

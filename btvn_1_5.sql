-- TẠO CSDL
CREATE DATABASE IF NOT EXISTS EduPro;
USE EduPro;

-- TẠO BẢNG GIẢNG VIÊN
CREATE TABLE teachers (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

-- TẠO BẢNG KHÓA HỌC
CREATE TABLE courses (
    id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id VARCHAR(10),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

-- TẠO BẢNG SINH VIÊN
CREATE TABLE students (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL
);

-- TẠO BẢNG ĐIỂM (ĐĂNG KÝ)
CREATE TABLE enrollments (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    score DECIMAL(4, 2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

-- CHÈN DỮ LIỆU GIẢNG VIÊN
INSERT INTO teachers (id, full_name) VALUES
('GV01', 'Nguyễn Tiến A'),
('GV02', 'Trần Thị B');

-- CHÈN DỮ LIỆU KHÓA HỌC (C03 cố tình không có giảng viên)
INSERT INTO courses (id, course_name, teacher_id) VALUES
('C01', 'Lập trình Web', 'GV01'),
('C02', 'Cơ sở dữ liệu', 'GV02'),
('C03', 'Tiếng Anh IT', NULL);

-- CHÈN DỮ LIỆU SINH VIÊN (SV01 và SV03 sinh năm 2005)
INSERT INTO students (id, full_name, birth_date) VALUES
('SV01', 'Lê Văn C', '2005-05-15'),
('SV02', 'Phạm Thị D', '2004-10-20'),
('SV03', 'Hoàng Văn E', '2005-12-01');

-- CHÈN DỮ LIỆU BẢNG ĐIỂM
INSERT INTO enrollments (student_id, course_id, score) VALUES
('SV01', 'C01', 8.5),
('SV02', 'C01', 7.0),
('SV03', 'C01', 9.5),
('SV01', 'C02', 8.0),
('SV03', 'C03', 7.5);

-- TRUY VẤN 1: KHÓA HỌC VÀ GIẢNG VIÊN (KỂ CẢ CHƯA CÓ GV)
SELECT 
    c.course_name AS Ten_Khoa_Hoc, 
    t.full_name AS Ten_Giang_Vien
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

-- TRUY VẤN 2: SINH VIÊN SINH NĂM 2005
SELECT * 
FROM students 
WHERE YEAR(birth_date) = 2005;

-- TRUY VẤN 3: BẢNG ĐIỂM MÔN LẬP TRÌNH WEB (GIẢM DẦN)
SELECT 
    s.full_name AS Ten_SV, 
    s.id AS Ma_SV, 
    e.score AS Diem_Thi
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

-- TRUY VẤN 4: BÁO CÁO TỔNG HỢP TOÀN TRUNG TÂM
SELECT 
    s.full_name AS Ten_Sinh_Vien, 
    c.course_name AS Ten_Khoa_Hoc, 
    t.full_name AS Ten_Giang_Vien
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;
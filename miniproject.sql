create database student_miniproject;
use student_miniproject;
CREATE TABLE Instructor (
    instructor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL, -- Bắt buộc phải có tên
    email VARCHAR(100) UNIQUE        -- Email không được trùng
);
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,                        -- Kiểu ngày tháng (Năm-Tháng-Ngày)
    email VARCHAR(100) UNIQUE
);
CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    sessions INT,
    instructor_id VARCHAR(10),
    -- Ràng buộc Khóa ngoại: Móc nối với bảng Instructor
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);
CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enrollment_date DATE,
    -- Gom 2 cột làm Khóa chính: Giúp 1 sinh viên KHÔNG THỂ đăng ký 1 môn 2 lần
    PRIMARY KEY (student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
CREATE TABLE Result (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    midterm_score FLOAT CHECK (midterm_score >= 0 AND midterm_score <= 10), -- Ràng buộc điểm 0-10
    final_score FLOAT CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id), -- Mỗi môn chỉ có 1 điểm
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
-- chức năng thêm dữ liệu 
-- thêm 5 Giảng viên
INSERT INTO Instructor (instructor_id, full_name, email) VALUES
('GV01', 'Nguyen Van A', 'gv.a@truong.edu.vn'),
('GV02', 'Tran Thi B', 'gv.b@truong.edu.vn'),
('GV03', 'Le Van C', 'gv.c@truong.edu.vn'),
('GV04', 'Pham Thi D', 'gv.d@truong.edu.vn'),
('GV05', 'Hoang Van E', 'gv.e@truong.edu.vn');

-- thêm 5 Sinh viên
INSERT INTO Student (student_id, full_name, dob, email) VALUES
('SV01', 'Trinh Quy T', '2004-05-15', 'sv.t@gmail.com'),
('SV02', 'Nguyen Mai L', '2003-12-10', 'sv.l@gmail.com'),
('SV03', 'Le Hoang K', '2004-02-28', 'sv.k@gmail.com'),
('SV04', 'Phan Bao N', '2005-08-08', 'sv.n@gmail.com'),
('SV05', 'Vu Tuan H', '2003-11-20', 'sv.h@gmail.com');

-- thêm 5 Khóa học
INSERT INTO Course (course_id, course_name, description, sessions, instructor_id) VALUES
('KH01', 'Lap trinh C', 'Co ban ve C', 30, 'GV01'),
('KH02', 'JavaScript', 'Hoc JS tu A-Z', 40, 'GV02'),
('KH03', 'Co so du lieu', 'SQL can ban', 35, 'GV03'),
('KH04', 'Thiet ke Figma', 'UI/UX voi Figma', 20, 'GV04'),
('KH05', 'Tieng Anh IT', 'Tieng Anh chuyen nganh', 45, 'GV05');

-- thêm Đăng ký học
INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
('SV01', 'KH01', '2026-04-01'),
('SV01', 'KH02', '2026-04-02'),
('SV02', 'KH03', '2026-04-05'),
('SV03', 'KH04', '2026-04-10'),
('SV04', 'KH05', '2026-04-12');

-- thêm Kết quả học tập
INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
('SV01', 'KH01', 7.5, 8.0),
('SV01', 'KH02', 8.0, 9.5),
('SV02', 'KH03', 6.0, 7.0),
('SV03', 'KH04', 9.0, 9.0),
('SV04', 'KH05', 5.5, 6.5); 

-- chức năng cập nhật dữ liệu 
-- cập nhật email cho sinh viên SV02
UPDATE Student
SET email = 'mail_moi_cua_L@gmail.com'
WHERE student_id = 'SV02';

-- cập nhật mô tả cho khóa học KH03
UPDATE Course
SET description = 'SQL can ban va nang cao tren MySQL'
WHERE course_id = 'KH03';

-- cập nhật điểm cuối kỳ cho sinh viên SV01 ở môn KH01
UPDATE Result
SET final_score = 8.5
WHERE student_id = 'SV01' AND course_id = 'KH01';
-- xoá dữ liệu: 
-- xóa kết quả học tập của SV04 môn KH05 trước
DELETE FROM Result
WHERE student_id = 'SV04' AND course_id = 'KH05';

-- sau đó mới xóa lượt đăng ký học của SV04 môn KH05
DELETE FROM Enrollment
WHERE student_id = 'SV04' AND course_id = 'KH05'; 
-- truy vấn dữ liệu 
--  danh sách tất cả sinh viên
SELECT * FROM Student;

--  danh sách giảng viên
SELECT * FROM Instructor;

--  danh sách các khóa học
SELECT * FROM Course;

--  thông tin các lượt đăng ký khóa học
SELECT * FROM Enrollment;

--  thông tin các lần đánh giá kết quả
SELECT * FROM Result; 
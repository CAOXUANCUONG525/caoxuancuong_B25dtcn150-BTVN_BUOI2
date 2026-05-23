-- Tạo bảng trung gian Enrollment kết nối Student và Subject
CREATE TABLE Enrollment (
    StudentID VARCHAR(20),
    SubjectID VARCHAR(20),
    EnrollmentDate DATE DEFAULT DATE(),
    
    -- Khóa chính phức hợp ngăn sinh viên đăng ký trùng một môn
    PRIMARY KEY (StudentID, SubjectID), 
    
    -- Thiết lập các khóa ngoại
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);

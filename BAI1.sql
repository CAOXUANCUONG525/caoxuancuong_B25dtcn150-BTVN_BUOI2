-- Tạo bảng Class trước để làm gốc cho khóa ngoại
CREATE TABLE Class (
    ClassID VARCHAR(20) PRIMARY KEY,
    ClassName NVARCHAR(100) NOT NULL,
    SchoolYear INT NOT NULL
);

-- Tạo bảng Student chứa khóa ngoại tham chiếu đến Class
CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    ClassID VARCHAR(20),
    FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);

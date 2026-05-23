-- Tạo bảng Student độc lập
CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL
);

-- Tạo bảng Subject với ràng buộc CHECK cho số tín chỉ
CREATE TABLE Subject (
    SubjectID VARCHAR(20) PRIMARY KEY,
    SubjectName NVARCHAR(100) NOT NULL UNIQUE, 
    Credits INT NOT NULL CHECK (Credits > 0)    
);

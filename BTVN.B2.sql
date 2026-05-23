CREATE TABLE Class (
    ClassId VARCHAR(20) PRIMARY KEY,
    ClassName VARCHAR(100) NOT NULL,
    SchoolYear INT NOT NULL
);

CREATE TABLE Student (
    StudentId VARCHAR(20) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassId VARCHAR(20),
    CONSTRAINT FK_Student_Class FOREIGN KEY (ClassId) REFERENCES Class(ClassId)
);

CREATE TABLE Subject (
    SubjectId VARCHAR(20) PRIMARY KEY,
    SubjectName VARCHAR(100) NOT NULL UNIQUE,
    Credits INT NOT NULL,
    CONSTRAINT CHK_Subject_Credits CHECK (Credits > 0)
);

CREATE TABLE Enrollment (
    StudentId VARCHAR(20),
    SubjectId VARCHAR(20),
    EnrollmentDate DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (StudentId, SubjectId), 
    CONSTRAINT FK_Enrollment_Student FOREIGN KEY (StudentId) REFERENCES Student(StudentId),
    CONSTRAINT FK_Enrollment_Subject FOREIGN KEY (SubjectId) REFERENCES Subject(SubjectId)
);

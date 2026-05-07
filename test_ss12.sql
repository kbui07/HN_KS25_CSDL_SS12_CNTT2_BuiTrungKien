create database stu_management;
use stu_management;

create table department (
	deptId varchar(5) primary key,
    deptName varchar(50)
);

create table student (
	studentId varchar(6) primary key,
    fullName varchar(50),
    gender varchar(10),
	birthDate date,
    deptId varchar(5),
    foreign key (deptId) references department (deptId)
);

create table course (
	courseId varchar(6) primary key,
    courseName varchar(50),
    creadits int
);

create table enrollment (
	studentId varchar(6),
    courseId varchar(6),
    score decimal(4,2),
    primary key (studentId, courseId),
    foreign key (studentId) references student(studentId),
	foreign key (courseId) references course(courseId)
);

INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

insert into course values
('C00001', 'Database Systems', 10),
('C00002', 'Dev App', 9),
('C00003', 'Security', 8);

insert into enrollment values
('S00001', 'C00001', 9),
('S00002', 'C00001', 8),
('S00003', 'C00001', 7),
('S00004', 'C00001', 8);

-- Câu 1
create view ViewStudentBasic as
	select studentID, fullName, deptName
    from student s
    join department d on s.deptId = d.deptId;

select * from ViewStudentBasic;

-- Câu 2
create index idxFullName on student(fullName);

-- Câu 3
delimiter //
create procedure GetStudentsIT()
begin
    select s.studentId, s.fullName, d.deptName
    from student s
    join department d on s.deptId = d.deptId
    where d.deptName = 'INFORMATION TECHNOLOGY';
end //
delimiter ;

call GetStudentsIT();

-- Câu 4
create view ViewStudentCountByDept as
	select d.deptName, count(s.studentId) TotalStudents
    from department d
    join student s on d.deptId = s.deptId
    group by d.deptId, d.deptName;

select * from ViewStudentCountByDept
order by TotalStudents desc
limit 1;

-- Câu 5 
delimiter //
create procedure GetTopScoreStudent(in varCourseID varchar(6))
begin
    select s.studentId, s.fullName, e.score, c.courseName
    from enrollment e
    join student s on e.studentId = s.studentId
    join course c on e.courseId = c.courseId
    where e.courseId = varCourseID
    order by e.score desc
    limit 1;
end //
delimiter ;

call GetTopScoreStudent('C0001');
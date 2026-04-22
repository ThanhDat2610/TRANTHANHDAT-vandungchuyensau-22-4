create database vandungchuyensau;
use vandungchuyensau;


create table students(
	studentId int,
    studentName varchar(50)
);

create table payments(
	paymentId int,
    amount int,
    dateOfPayment date,
    studentId int,
    foreign key (studentId) references students(studentId)
);

SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM payments p
    WHERE p.studentId = s.studentId
      AND YEAR(p.dateOfPayment) = 2024
);

-- NOT IN:
-- + Subquery phai chay het va tra ve toan bo danh sach studentId
-- + Database phai so sanh tung student voi ca danh sach do
-- + Neu co NULL trong subquery → co the sai ket qua
-- + Khong co co che dung som → ton CPU va RAM

-- NOT EXISTS:
-- + Chay theo tung student o bang ngoai
--  + Voi moi student, database tim trong payments
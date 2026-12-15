-- 1)
INSERT INTO Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID)
VALUES (200100, 'Sama', 'Mostafa', '2004-04-25', 'elnemis, asyut', 'F', 15000.00, 100714, 30);
-- 2)

INSERT INTO Employee (EmpID, FName, LName, BDate, Address, Sex, DeptID)
VALUES (200200, 'Nouran', 'Mohammad', '2004-03-05', 'feryal, asyut', 'F', 30);

-- 3)
INSERT INTO Department (DeptID, DeptName, MgrEmpID, MgrStartDate) VALUES
    (40, 'Ground Handling',100305, '2026-11-01');

select * from Department;
-- 4)
INSERT INTO Department (DeptID, DeptName, MgrEmpID, MgrStartDate) VALUES
    (100, 'Billing',200200, '2016-12-31');
update Employee set DeptID=100 where EmpID=200200;
    
-- 5)
UPDATE Department SET MgrEmpID = 200100 WHERE DeptID = 10;
-- 6)
UPDATE Employee SET DeptID = 10 WHERE EmpID = 200100;
UPDATE Department SET MgrStartDate = '2026-12-15' WHERE DeptID = 10;
-- 7)
UPDATE Employee SET SuperEmpID = 200100 WHERE EmpID = 200200;

-- 8)
SELECT * FROM CrewFamilyMember WHERE EmpID = 100305;
SELECT * FROM Department WHERE MgrEmpID = 100305;
SELECT * FROM Employee WHERE SuperEmpID = 100305;
SELECT * FROM FlightAssignment  WHERE EmpID = 100305;

delete from CrewFamilyMember where EmpID=100305;
delete from FlightAssignment where EmpID=100305;

update Department set MgrEmpID=null ,MgrStartDate=null where MgrEmpID=100305;
update Employee set SuperEmpID = 200100 where SuperEmpID = 100305;

delete from Employee where EmpID=100305;

-- 9)
update Employee set Salary=Salary*1.15 where EmpID = 200100;

-- 10)
select* from Employee;

-- 11)
select FName,LName, salary,DeptID from Employee;

-- 12)
select FlightName, Origin, Destination, DeptID from flight;

-- 13)
select FName, LName,salary*12*0.08 as ANNUAL_BONUS from Employee;

-- 14)
select EmpID, FName, LName from Employee where salary>1500;

-- 15)
select EmpID, FName, LName from Employee where salary*12>18000;

-- 16)
select FName,LName, salary from Employee where Sex='F';

-- 17)
select DeptID, DeptName from Department where MgrEmpID=100714;

-- 18)
select FlightNo,FlightName, Destination from Flight where DeptID=10;

-- C)
-- 1)
SELECT FlightName, Origin
FROM Flight as f
WHERE f.Destination = 'Aswan';

-- 2)
SELECT FName, LName, Address, Salary
FROM Employee
WHERE Salary > 2000;

-- D)
-- 1)
SELECT DeptName, MgrStartDate
FROM Department
WHERE MgrStartDate>='2016-01-01'
  AND MgrStartDate<'2017-01-01';

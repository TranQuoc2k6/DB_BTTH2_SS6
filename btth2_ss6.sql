create database btth2_ss6;
use btth2_ss6;

create table employees (
	emp_id int primary key,
    full_name varchar(100),
    department varchar(100)
);

insert into employees (emp_id, full_name, department) values
(101, 'Nguyen Van Tuan', 'it'),
(102, 'Tran Mai Phuong', 'it'),
(103, 'Le Quoc Bao', 'sales'),
(104, 'Pham Hai Yen', 'sales'),
(105, 'Hoang Minh Tri', 'sales'),
(106, 'Dang Thi Hoa', 'marketing'),
(107, 'Vu Trong Phung', null);

select department, count(emp_id) as total_employees
from employees
where department is not null
group by department
having total_employees >= 2;
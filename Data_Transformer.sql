CREATE DATABASE Data_Transformer;
USE Data_Transformer;

create table Customers(
  Customer_id int primary key,
  FirstName varchar (50),
  LastName varchar (50),
  Email varchar (50),
  RegistrationDate Date
);

insert into Customers
values
(1, 'John', 'Doe', 'john.doe@gmail.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@gmail.com', '2021-11-02'),
(3, 'Amit', 'Patel', 'amit.patel@gmail.com', '2022-06-10'),
(4, 'Priya', 'Shah', 'priya.shah@gmail.com', '2023-01-20'),
(5, 'Rahul', 'Mehta', 'rahul.mehta@gmail.com', '2023-04-12'),
(6, 'Neha', 'Joshi', 'neha.joshi@gmail.com', '2023-08-25'),
(7, 'Karan', 'Desai', 'karan.desai@gmail.com', '2024-02-14'),
(8, 'Sneha', 'Trivedi', 'sneha.trivedi@gmail.com', '2024-05-18');

select * from Customers;

create table Orders(
  OrderId int primary key,
  Customer_id int,
  OrderDate date,
  TotalAmount decimal (10,2),
  foreign key (Customer_id) References Customers(Customer_id)
);

insert into Orders
values
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-10', 650.00),
(104, 3, '2023-09-15', 1200.00),
(105, 4, '2023-10-05', 450.00),
(106, 5, '2023-11-20', 800.00),
(107, 2, '2023-12-12', 1500.00),
(108, 3, '2024-01-08', 300.00),
(109, 6, '2024-02-14', 550.00),
(110, 4, '2024-03-18', 2200.00),
(111, 5, '2024-04-22', 950.00),
(112, 7, '2024-05-10', 700.00),
(113, 1, '2024-06-15', 1800.00),
(114, 6, '2024-07-25', 400.00),
(115, 2, '2024-08-30', 1100.00);

select * from Orders;

create table Employees(
  EmployeeID int primary key,
  FirstName varchar (50),
  LastName varchar(50),
  Department varchar (50),
  HireDate date,
  salary decimal (10,2)
);

insert into Employees
values
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000),
(3, 'Amit', 'Patel', 'IT', '2022-05-10', 35000),
(4, 'Priya', 'Shah', 'Finance', '2019-07-12', 75000),
(5, 'Rahul', 'Mehta', 'Sales', '2023-02-18', 25000),
(6, 'Neha', 'Joshi', 'IT', '2021-09-25', 60000),
(7, 'Karan', 'Desai', 'HR', '2024-01-05', 40000),
(8, 'Sneha', 'Trivedi', 'Finance', '2020-11-30', 90000);

select * from Employees;

-- 1 
  select * from Customers
  Inner join Orders
  on Customers.Customer_id = Orders.Customer_id;

-- 2
  select * from Customers
  Left join Orders
  on Customers.Customer_id = Orders.Customer_id;

-- 3
  select * from Customers
  Right join Orders
  on Customers.Customer_id = Orders.Customer_id;

-- 4 
  select * from Customers
  Left join Orders
  on Customers.Customer_id = Orders.Customer_id

  union

  select * from Customers
  Right join Orders
  on Customers.Customer_id = Orders.Customer_id;

-- 5
  select * from Customers
  Right join Orders
  on Customers.Customer_id = Orders.Customer_id
  where Orders.TotalAmount > (select avg(TotalAmount) from Orders);

-- 6 
  select FirstName,salary
  from Employees
  where salary > (select avg(salary) from Employees);

-- 7 
  select OrderId , OrderDate ,
  extract(year from OrderDate) as OrderYear,
  extract(month from OrderDate) as OrderMonth
  from Orders;

-- 8
  select OrderId , OrderDate ,
  datediff(curdate(), OrderDate) as DaysDifference
  from Orders;

-- 9
  select OrderId , OrderDate ,
  date_format(OrderDate ,'%d-%b-%Y') as FormatDate
  from Orders;

-- 10
  select FirstName , LastName ,
  concat(FirstName," " ,LastName) as FullName
  from Employees;

-- 11
  select FirstName,
  replace(FirstName,"John","Jonathan") as UpdateName
  from Customers;

select * from Customers;

-- 12
  select upper(FirstName) as UpdateFirstName ,lower(LastName) as UpdateLastName 
  from Customers;

-- 13
  select Email,
  trim(Email) as TrimedEmail
  from Customers;

-- 14
  select OrderId ,OrderDate,TotalAmount,
  sum(TotalAmount) over(order by OrderDate) as RunningAmount
  from Orders;

-- 15
  select OrderId,TotalAmount,
  rank() over(order by TotalAmount DESC) as OrderRank
  from Orders;

-- 16
  select OrderId, TotalAmount,
  case
    when TotalAmount > 1000 then "10%"
    when TotalAmount > 500 then "5%"
  else "0%"
  end as Discount
  from Orders;

-- 17
-- 17. Categorize employee salary
  SELECT
      FirstName,
      Salary,
      CASE
          WHEN Salary > 60000 THEN 'High'
          WHEN Salary > 30000 THEN 'Medium'
          ELSE 'Low'
      END AS SalaryCategory
  FROM Employees;
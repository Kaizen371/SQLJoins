/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */
select p.Name, c.Name from products as p
left join categories as c
on p.CategoryID = c.CategoryID;
 
/* joins: find all product names, product prices, and products ratings that have a rating of 5 */
select p.Name, p.Price, r.Rating from products as p
inner join reviews as r
on p.ProductID = r.ProductID where r.Rating = 5;
 
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */
select e.Firstname, e.LastName, sum(s.Quantity) as quantity, e.EmployeeID from employees as e
inner join sales as s
on e.EmployeeID = s.EmployeeID
group by e.EmployeeID
order by quantity desc
limit 1;

/* joins: find the name of the department, and the name of the category for Appliances and Games */
select c.name, d.name from categories as c
inner join departments as d
on c.DepartmentID = d.DepartmentID where c.name = "Games" and c.name = "Appliances";

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */
select p.name, sum(s.quantity) as quantity, sum(s.priceperunit) as price from products as p
inner join sales as s
on p.ProductID = s.ProductID where p.name = "Eagles: Hotel California";

/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
select p.name, r.reviewer, r.comment, r.rating from products as p
inner join reviews as r
on p.ProductID = r.ProductID
order by r.rating asc
limit 1;


-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */
select e.employeeID, e.Firstname, e.Lastname, p.name, sum(s.quantity) as quantity from employees as e
left join sales as s
on e.EmployeeID = s.EmployeeID
inner join products as p
on s.ProductID = p.ProductID
group by e.EmployeeID, p.name
order by e.EmployeeID;

--  Retrieve the total number of books sold for each genre:
Select sum(Quantity),Genre
from [dbo].[Orders] as O
Join [dbo].[Books] as B
on O.Book_ID = B.Book_ID
group by B.Genre;

-- Average price of books in  the "Fantasy"Genre;
Select cast(avg(price) as numeric(10,2))
from [dbo].[Books]
where Genre='Fantasy';

-- List customers who have placed at least 2 orders;
Select O.Customer_ID,Count(Order_ID),Name
from [dbo].[Orders] O
join [dbo].[Customers] C
on O.Customer_ID = C.Customer_ID
group by O.Customer_ID,Name
Having count(Order_ID) >=2; 

-- find the most frequently Ordered Book;
Select O.Book_ID,count(Order_ID),B.Title
from [dbo].[Orders] O
join [dbo].[Books] B
on O.Book_ID = B.Book_ID
group by O.Book_ID,B.Title
Having count(Order_ID) =4;

-- Highest order 
Select count(Order_ID),Book_ID
from [dbo].[Orders]
group by Book_ID
Order by count(Order_ID) DESC;

--  Find all books in the "Fiction" genre:
select * from [dbo].[Books]
where Genre ='fiction';

-- Find books published after the year 1950:
select * from [dbo].[Books]
where Published_Year > 1950
Order by Published_Year;

-- List all customers from the Canada:
select * from [dbo].[Customers]
where Country = 'Canada';
-- Show orders placed in November 2023:

select * from [dbo].[Orders]
where Order_Date between '2023-11-01' And '2023-11-30';

-- Retrieve the total stock of books available;
select sum(Stock) Stock_Of_Books_Avaliable
from [dbo].[Books];


-- Retrieve the total stock of books available;
select
Book_ID,
Title,
Stock
from [dbo].[Books]
order by Stock DESC;

-- Find the details of the most expensive Book;
Select Top (1) * from [dbo].[Books]
Order by Price DESC;

-- List customers who have placed more than 1 quantity of a book:
Select * from [dbo].[Orders]
where Quantity > 1;

-- Retrieve all orders where the total amount exceeds $20:
Select * from [dbo].[Orders]
where Total_Amount > 20;

-- List all genres available in the books table;
Select distinct(Genre)
from [dbo].[Books];

-- Find the book with the lowest stock:
Select * from [dbo].[Books]
Where Stock = 0;

-- Calculate the total revenue generated from all orders:
Select cast(sum(Total_Amount)As Numeric (10,2))
from [dbo].[Orders];

-- Show the top 3 most expensive books of 'Fantasy' Genre :
select Top (3) Book_ID,Title,sum(Price),Genre
from [dbo].[Books]
where Genre = 'Fantasy'
group by Book_ID,Title,Genre
order by sum(Price) DESC;

Select Top (3) * from [dbo].[Books]
where Genre = 'Fantasy'
order by Price DESC;

--  Retrieve the total quantity of books sold by each author:
Select sum(O.Quantity),B.Author
from [dbo].[Orders] O
join [dbo].[Books] B
On O.Book_ID = B.Book_ID
group by B.Author
Order By sum(O.Quantity) DESC;

--  List the cities where customers who spent over $30 are located:
Select C.Customer_ID,C.Name,CAST(Total_Amount as numeric(10,2)) Total_Amount_Spent,City
from [dbo].[Customers] C
join [dbo].[Orders] O
on C.Customer_ID = O.Customer_ID
Where Total_Amount > 30
Order By Total_Amount DESC;

--  Find the customer who spent the most on orders:
SELECT TOP (1)
    C.Customer_ID,
    C.Name,
    CAST(SUM(O.Total_Amount) AS NUMERIC(10, 2)) AS Total_Amount
FROM [dbo].[Customers] C
JOIN [dbo].[Orders] O
    ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Name
ORDER BY Total_Amount DESC;


-- Calculate the stock remaining after fulfilling all orders:
Select b.Book_ID,b.Title,b.Stock,coalesce(sum(quantity),0) As Order_Quantity

from [dbo].[Books] b
left join [dbo].[Orders] o
on b.Book_ID = o.Book_ID
group by b.Book_ID,b.Title,b.Stock;

Select b.Book_ID,b.Title,b.Stock,coalesce(sum(quantity),0) As Order_Quantity,
b.Stock - coalesce(sum(quantity),0) As remaining_quantity
from [dbo].[Books] b
left join [dbo].[Orders] o
on b.Book_ID = o.Book_ID
group by b.Book_ID,b.Title,b.Stock
Order by b.Book_ID;
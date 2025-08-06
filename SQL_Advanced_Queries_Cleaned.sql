-- 1) Retrieve the total number of books sold for each genre:
select b.genre,sum (o.quantity) from books as b
join
orders as o on b.book_id=o.book_id
group by b.genre


-- 2) Find the average price of books in the "Fantasy" genre:
select genre, avg(price)as avg_Fantasy_book_price from books
where genre='Fantasy'
group by genre

-- 3) List customers who have placed at least 2 orders:
select customer_id,count (quantity) from orders
group by customer_id
having count(quantity)>=2



-- 4) Find the most frequently ordered book:
select b.book_id,b.title,count(o.quantity) from orders as o
join books as b
on b.book_id = o.book_id
group by b.book_id,b.title
order by count(o.quantity) desc limit 1


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
select title,genre,price from books
where genre='Fantasy'
order by price desc limit 3

-- 6) Retrieve the total quantity of books sold by each author:
select b.author,sum (o.quantity) as total_book_sold
from books b
join orders o on b.book_id=o.book_id
group by b.author


-- 7) List the cities where customers who spent over $30 are located:

select distinct c.city,o.total_amount
from customers c
join orders o on c.customer_id = o.customer_id
where total_amount>30
order by total_amount

-- 8) Find the customer who spent the most on orders:

select c.name, sum (o.total_amount) as most_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.name 
order by most_spent desc 
limit 1


--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;
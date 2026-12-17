-- TIER 1
-- Q1
select title, price
from books
order by price desc;

-- Q2
select title, publication_year
from books
where publication_year > 2000;

-- Q3
select *
from customers
where country = 'USA';

-- Q4
select distinct country
from customers;

-- Q5
select title, price
from books 
order by price limit 5;

-- Q6
select *
from books
where title like '%Foundation%';

-- Q7
select *
from books
where stock_quantity = 0;

-- TIER 2
-- Q8
select count(*) 
from books;

-- Q9
select round(avg(price),2)
from books;

-- Q10
select min(price), max(price) 
from books;

-- Q11
select distinct name, count(*)
from books
join genres
on books.genre_id = genres.genre_id
group by name;

-- Q12 
select distinct genre_id, sum(stock_quantity)
from books
group by genre_id;

-- Q13 
select genre_id
from books
group by genre_id
having count(stock_quantity) > 3;

-- Q14
select distinct status, count(status)
from orders
group by status;

-- TIER 3
-- Q15
select title, first_name, last_name
from books
join authors
on books.author_id = authors.author_id;

-- Q16 
select title, name
from books
join genres 
on books.genre_id = genres.genre_id;

-- Q17
select order_id, order_date, first_name, last_name
from orders
join customers
on orders.customer_id = customers.customer_id;

-- Q18
select title, quantity, unit_price
from order_items
join books
on order_items.book_id = books.book_id;

-- Q19
select distinct first_name, last_name, count(title)
from authors
left join books
on authors.author_id = books.author_id
group by first_name, last_name;

-- Q20
select first_name, last_name, count(order_id)
from customers
left join orders
on customers.customer_id = orders.customer_id
group by first_name, last_name;

-- Q21
select title, round(avg(rating),1) AS rating
from books
right join reviews
on books.book_id = reviews.book_id
group by title;

-- TIER 4
-- Q22
select title
from books
where price > (select avg(price) from books);

-- Q23 ?
select title
from books
where book_id not in (select book_id from order_items where book_id is not null);

-- Q24 ?
select concat(first_name, " ", last_name) as CustomerName
from customers
where customer_id not in (select customer_id from orders);

-- Q25 ?
select title, count(review_id) AS TotalReviews
from books
join reviews
on books.book_id = reviews.book_id
group by title
limit 1; 

-- TIER 5
-- Q26 ?
select title, sum(quantity) as total_copies_sold
from books
left join order_items
on books.book_id = order_items.book_id
group by title
limit 1; 

-- Q27
select name, (quantity * unit_price) as  total_revenue
from genres
join books
on genres.genre_id = books.genre_id
join order_items
on books.genre_id = order_items.genre_id
group by name;
-- Q28
select concat(first_name, " ", last_name) as customer_name, sum(unit_price) as amount_spent
from customers
join orders
on customers.customer_id = orders.customer_id

-- Q29

-- Q30
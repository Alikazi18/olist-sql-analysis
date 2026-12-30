CREATE database olist_ecomm;
use olist_ecomm;

CREATE TABLE Customers (
customer_id varchar (100),
customer_unique_id varchar (10),
customer_zip_code_prefix varchar (10),
customer_city varchar (20),
customer_state varchar (20)
);

CREATE TABLE Geolocation (
geolocation_zip_code_prefix VARCHAR (100),
geolocation_lat numeric (50),
geolocation_long numeric (50),
geolocation_city varchar (10),
geolocation_state VARCHAR (5)
);

CREATE TABLE Order_Items (
Order_id VARCHAR (100),
order_item_id numeric (5),
product_id VARCHAR (100),
seller_id VARCHAR (100),
shipping_limit_date datetime,
Price float (5),
freight_value float(5)
);

CREATE TABLE Order_Payments (
order_id VARCHAR (100),
payment_sequential numeric (5),
payment_type varchar(15),
payment_installments numeric(5),
payment_value float(10)
);

CREATE TABLE Order_Review (
review_id VARCHAR (100),
order_id VARCHAR (100),
review_score numeric(5),
review_comment_title VARCHAR (100),
review_comment_message VARCHAR (100),
review_creation_date datetime,
review_answer_timestamp datetime
);

CREATE TABLE Orders (
order_id VARCHAR (100),
customer_id VARCHAR (100),
order_status VARCHAR (10),
order_purchase_timestamp datetime,
order_approved_at datetime,
order_delivered_carrier_date datetime,
order_delivered_customer_date datetime,
order_estimated_delivery_date datetime
);

CREATE TABLE Products (
product_id VARCHAR (100),
product_category_name varchar(50),
product_name_lenght numeric(5),
product_description_lenght numeric(5),
product_photos_qty  numeric(5),
product_weight_g numeric(5),
product_length_cm numeric(5),
product_height_cm numeric(5),
product_width_cm  numeric(5)
);

CREATE TABLE Sellers (
seller_id VARCHAR (100),
seller_zip_code_prefix numeric(10),
seller_city VARCHAR (10),
seller_state VARCHAR (3)
);

CREATE TABLE Product_category_name (
product_category_name varchar(20),
product_category_name_english varchar(20)
);

ALTER TABLE Customers 
Modify customer_unique_id varchar (100);

SET GLOBAL local_infile = 1;
truncate Table Customers;

-- Importing Data to the customers table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_customers_dataset.csv'
INTO TABLE Customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Importing Data to the Geolocation table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_geolocation_dataset.csv'
INTO TABLE Geolocation 
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

 -- Importing Data to the Order_Items table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_order_items_dataset.csv'
INTO TABLE Order_Items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES terminated by '\n'
ignore 1 rows;

 -- Importing Data to the Order_Payements table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_order_payments_dataset.csv'
INTO TABLE Order_Payments
FIELDS terminated by ',' enclosed by '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

 -- Importing Data to the Order_Review table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_order_reviews_dataset.csv'
INTO TABLE Order_Review
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

 -- Importing Data to the Orders table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_orders_dataset.csv'
INTO TABLE Orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

 -- Importing Data to the Products table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_products_dataset.csv'
INTO TABLE Products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Importing Data to the Sellers table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/olist_sellers_dataset.csv'
INTO TABLE Sellers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Importing Data to the  Product_category_name table --
LOAD DATA LOCAL INFILE 'D:/SQL-Project/product_category_name_translation.csv'
INTO TABLE Product_category_name 
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Checking if every table has loaded properly or not --
SELECT 'Customers' AS 'Table_Name', COUNT(*) AS Total_Count FROM Customers
UNION ALL
SELECT 'Geolocation' AS 'Table_Name', COUNT(*) AS Total_Count FROM Geolocation
UNION ALL
SELECT 'Order_Item' AS 'Table_Name', COUNT(*) AS Total_Count FROM Order_Items
UNION ALL
SELECT 'Order_Payments' AS 'Table_Name', COUNT(*) AS Total_Count FROM Order_Payments
UNION ALL
SELECT 'Order_Review' AS 'Table_Name', COUNT(*) AS Total_Count FROM Order_Review
UNION ALL
SELECT 'Orders' AS 'Table_Name', COUNT(*) AS Total_Count FROM Orders
UNION ALL
SELECT 'Products' AS 'Table_Name', COUNT(*) AS Total_Count FROM Products
UNION ALL
SELECT 'Sellers' AS 'Table_Name', COUNT(*) AS Total_Count FROM Sellers
UNION ALL
SELECT 'Product_Name' AS 'Table_Name', COUNT(*) AS Total_Count FROM Product_category_name;
-----------------------------------------------------------------------------------------------------------------------------
-- Fix customer_city --
ALTER TABLE Customers MODIFY customer_city VARCHAR(100);
TRUNCATE TABLE Customers;

-- Check: expect 99,441 rows and a max length above 20
SELECT COUNT(*), MAX(LENGTH(customer_city)) FROM Customers;

-- Checking Null values for all the columns in the Customers table --
select count(*) AS Total_Rows,
	sum(customer_id is Null) AS Null_customer_id,
	sum(customer_unique_id is Null) AS Null_customer_unique_id,
	sum(customer_zip_code_prefix is Null) AS Null_customer_zip_code_prefix,
	sum(customer_city is Null) AS Null_customer_city,
	sum(customer_state is Null) AS Null_customer_state
from Customers;

-- Checking for Duplicates Values in Customers table --
SELECT customer_id,customer_unique_id,customer_zip_code_prefix,customer_city,customer_state
FROM Customers 
GROUP BY customer_id,customer_unique_id,customer_zip_code_prefix,customer_city,customer_state
HAVING COUNT(*) > 1;
-- No Duplicates record --

-- Checking for all the zip code has the same lenght or not 
select distinct (length(customer_zip_code_prefix)) AS Zip_code_lenght
from Customers;
-- All zip code has same lenght 5. --

-- Total order per customer ID
select customer_unique_id,(COUNT(customer_unique_id)) AS TOTAL_ORDERS
from Customers
group by customer_unique_id;

-- Checking for total orders and total customes --
Select count(*) as Total_rows, count(distinct customer_unique_id) AS Unique_Customers
from Customers;
-- 99441 total orders and 96069 unique customers --
-----------------------------------------------------------------------------------------------------------------------------
-- In the table Geolocation the column city has varchar(10) converting it to a bigger number --
alter table Geolocation
modify column geolocation_city varchar(100);


-- Checking for Null values for all the columns in the Geolocation Table --
SELECT
	 count(*) As Total_Rows,
     SUM(geolocation_zip_code_prefix is null) As Null_geolocation_zip_code_prefix,
     SUM(geolocation_lat is null) As Null_geolocation_lat,
     SUM(geolocation_long is null) As Null_geolocation_long,
     SUM(geolocation_city is null) As Null_geolocation_city,
     SUM(geolocation_state is null) As Null_geolocation_state
from Geolocation;
-- No Null Values Present --

-- Checking Duplicates records for all the customers as there would be cases where customer could share same geographical location --
select geolocation_zip_code_prefix,geolocation_lat,geolocation_long,geolocation_city,geolocation_state
from Geolocation
group by geolocation_zip_code_prefix,geolocation_lat,geolocation_long,geolocation_city,geolocation_state
having count(*) > 1;

-- Checking for Unique count for the geolocation_zip_code_prefix column --
select count(distinct geolocation_zip_code_prefix)
from Geolocation;
-- It has over 19015 distinct zip code in the columns. --

-- Checking if all the zip code share same zip code lenght --
select distinct length(geolocation_zip_code_prefix) AS Zip_code_lenght
from Geolocation;
-- Hence all the zip code has same lenght '5'.
-----------------------------------------------------------------------------------------------------------------------------
SELECT * FROM Order_Items
limit 10;

-- Checking Null values count for each column in the Order_Items table --
select 
	 count(*) AS Total_Rows,
     sum(Order_id is Null) AS Null_Order_id,
     sum(order_item_id is Null) AS Null_order_item_id,
     sum(product_id is Null) AS Null_product_id,
     sum(seller_id is Null) AS Null_seller_id,
     sum(shipping_limit_date is Null) AS Null_shipping_limit_date,
     sum(Price is Null) AS Null_Price,
     sum(freight_value is Null) AS Null_freight_value
from Order_Items;
-- No Null values present in this table --

-- Checking for duplicates values for the Order_id column --
select Order_id,order_item_id
from Order_Items
group by Order_id,order_item_id
having count(*) > 1;
-- No Duplicate value presnt --

-- Checking for Minimum, Maximum, Average for Price table --
select max(Price) AS Max_Price, min(Price) AS Min_Price, round(avg(Price),0) AS Avg_Price
from Order_Items;
-- Minimum is 0.85, Maximum is 6735, Average is 121

-- Checking for Minimum, Maximum, Average for freight_value table --
select max(freight_value) AS Max_freight_value, min(freight_value) AS Min_freight_value, round(avg(freight_value),0) AS Avg_freight_value
from Order_Items;
-- Minimum is 0, Maximum is 409, Average is 20 --

-- Checking for the start and end date for the orders --
select min(shipping_limit_date) AS Start_shipping_date, max(shipping_limit_date) AS End_shipping_date
from Order_Items;
--------------------------------------------------------------------------------------------------------------------------------
-- Checking for Null values for thre Order_Payments table --
select 
	  count(*),
      sum(order_id is null) As Null_order_id,
      sum(payment_sequential is null) As Null_payment_sequential,
      sum(payment_type is null) As Null_payment_type,
      sum(payment_value is null) As Null_payment_value
from Order_Payments;
-- No Null Present --

-- Checking Unique values for the payment_type column --
select distinct payment_type
from Order_Payments;
-- Other than payments type there are rows with not_defined values --

select *
from Order_Payments
where payment_type = 'not_defined';
-- There are 6 total rows in which payment_value is 0. --

-- Checking if payment_value contains any negative value --
select min(payment_value)
from Order_Payments;
-- No negative value present --

select *
from Order_Payments
where payment_value = 0;
-- Only voucher and not_defined has payment_value as 0 --
--------------------------------------------------------------------------------------------------------------------------------------------
-- Fix Orders --
ALTER TABLE Orders MODIFY order_status VARCHAR(30);
TRUNCATE TABLE Orders;

select * from Orders limit 10;
-- Checking for Null values for thre Orders table --
select 
	  count(*),
      sum(order_id is null) as Null_order_id,
      sum(customer_id is null) as Null_customer_id,
      sum(order_status is null) as Null_order_status,
      sum(order_purchase_timestamp is null) as Null_order_purchase_timestamp,
      sum(order_approved_at is null) as Null_order_approved_at,
      sum(order_delivered_carrier_date is null) as Null_order_delivered_carrier_date,
      sum(order_delivered_customer_date is null) as Null_order_delivered_customer_date,
      sum(order_estimated_delivery_date is null) as Null_order_estimated_delivery_date
from Orders;
-- No Null values Present accept the column order_delivered_carrier_date with over 1783 Null Values  -- 

-- Checking for duplicates values for the order_id col becoz it should be Unique --
select count(*)
from Orders 
group by order_id 
having count(*) > 1;
-- No Duplicate records --

-- Checking for unique values for the order_status columns --
select distinct order_status
from orders;
-- No unsual records -- 
----------------------------------------------------------------------------------------------------------------------------------------------------
select * from Products limit 10;

-- Checking for Null Values for the Products Table --
select 
	 count(*),
     sum(product_id is null) AS Null_product_id,
     sum(product_category_name is null) AS Null_product_category_name,
     sum(product_name_lenght is null) AS Null_product_name_lenght,
     sum(product_description_lenght is null) AS Null_product_description_lenght,
     sum(product_photos_qty is null) AS Null_product_photos_qty,
     sum(product_weight_g is null) AS Null_product_weight_g,
     sum(product_length_cm is null) AS Null_product_length_cm,
     sum(product_height_cm is null) AS Null_product_height_cm,
     sum(product_width_cm is null) AS Null_product_width_cm
from Products;
-- No Null values present --

-- Checking for duplicates value for the product_id --
select product_id 
from Products 
group by product_id
having count(*) > 1; 
-- No Duplicates found -- 

-- Their are about 610 rows with balnk data so replacing them with 'Unkonwn' --
UPDATE Products
SET product_category_name  = 'Unknown'
WHERE product_category_name  LIKE ''
	OR TRIM(product_category_name) = '';

-- Checking if any height,weight has 0 as a value -- 
select 
	 min(product_weight_g) AS product_weight_g,
	 min(product_length_cm) AS product_length_cm,
     min(product_height_cm) AS product_height_cm,
     min(product_width_cm) AS product_width_cm
from Products;

-- Checking for Empty values in Products table --
select count(*) 
from Products 
where product_category_name = '';
-- Their are about 610 emplty values --
----------------------------------------------------------------------------------------------------------------------------------------------
select * from Sellers limit 10;

-- Checking for Null Values for the Products Table --
select 
	 count(*),
     sum(seller_id is null) AS Null_seller_id,
     sum(seller_zip_code_prefix is null) AS Null_seller_id,
     sum(seller_city is null) AS Null_seller_city,
     sum(seller_state is null) AS Null_seller_state
from Sellers;
-- No Null values present --

-- Checking for blank values --
select *
from Sellers
where seller_city = ''
or seller_state = '';
-- No blank records found --
----------------------------------------------------------------------------------------------------------------------------------------------
-- Fix product_category_name table --
ALTER TABLE product_category_name
  MODIFY product_category_name VARCHAR(100),
  MODIFY product_category_name_english VARCHAR(100);
TRUNCATE TABLE product_category_name;

select * from Product_category_name limit 10;

-- Checking for Null Values for the Product_category_name Table --
select 
	 count(*) AS Total_Rows,
     sum(Product_category_name is null) AS Product_category_name,
     sum(product_category_name_english is null) AS product_category_name_english
from Product_category_name;
-- No Null values present --

-- Checking for blank values --
select *
from Product_category_name
where Product_category_name =''
or product_category_name_english ='';
-- No blank records found --
-----------------------------------------------------------------------------------------------------------------------------------------------
																-- ====================  DATA VALIDATION: TABLE RELATIONSHIPS ==================== --
select * from Order_Items limit 5;
select * from Orders limit 5;

-- Checking orders whose customer_id has no match in customers --
select O.customer_id 
from Orders O
where O.customer_id not in (select C.customer_id
							from Customers C);
-- Result: 0 rows, every order has a matching customer --

-- Check: customers who have no order in orders --
select customer_id 
from Customers
where customer_id not in (select customer_id
						  from Orders);
-- Result : Every Customer has an order --

-- Checking order_items whose order_id has no match in orders --
select Order_id 
from Order_Items
where Order_id not in (select Order_id
					   from Orders);
-- Result: 0 rows, every item belongs to an existing order --

-- Checking orders that have no rows in order_items (orders with no items) --
select distinct order_status
from Orders
where order_id not in (select order_id
					   from Order_Items);
-- Result: 775 orders. Statuses: unavailable, canceled, created, shipped, invoiced

															-- ==================== Assigning PRIMARY AND FOREIGN KEYS ==================== --
-- Adding primary key Customers: customer_id
ALTER TABLE Customers
ADD PRIMARY KEY(customer_id);

-- Adding primary key Orders : orders_id
ALTER TABLE Orders
ADD PRIMARY KEY(order_id);

-- Adding Primary key for the Order_Items table : order_id + order_item_id --
ALTER table Order_Items
ADD PRIMARY KEY(order_id,order_item_id) ;

-- Adding Primary key for the Products table : product_id
ALTER TABLE Products
ADD PRIMARY KEY(product_id);

-- Adding Primary key for the Sellers table : seller_id
ALTER TABLE Sellers
ADD PRIMARY KEY(seller_id);

-- Adding Primary key for Order_Payments table : order_id + payment_sequential -- 
ALTER TABLE Order_Payments
ADD PRIMARY KEY(order_id,payment_sequential);
------------------------------------------------------------------------------------
-- Adding Foreign key Orders : customer_id
ALTER TABLE Orders
add foreign key (customer_id)
REFERENCES Customers(customer_id);

-- while adding Foreign key for the Orders there is an error which is related to the 0000-00-0000 date value in the order_delivered_carrier_date  column --
SELECT count(order_id)
FROM Orders
WHERE CAST(order_delivered_carrier_date AS CHAR) LIKE '0000-00-00%';
-- About 1783 rows have the same date 0000-000..

-- Replacing all the date with Null --
UPDATE Orders
SET order_delivered_carrier_date = NULL
WHERE order_id IS NOT NULL
AND CAST(order_delivered_carrier_date AS CHAR) LIKE '0000-00-00%';

-- Same error of the 0000-00-0000 date value in the order_delivered_customer_date column --
SELECT COUNT(*)
FROM Orders
WHERE CAST(order_delivered_customer_date AS CHAR)
LIKE '0000-00-00%';

-- Same error of the 0000-00-0000 date value in the order_approved_at  column --
-- Replacing all those values --
UPDATE Orders
SET order_approved_at = NULL
WHERE CAST(order_approved_at AS CHAR)
LIKE '0000-00-00%';

-- Same error of the 0000-00-0000 date value in the order_delivered_customer_date  column --
-- Replacing all those values --
UPDATE Orders
SET order_delivered_customer_date = NULL
WHERE CAST(order_delivered_customer_date AS CHAR)
LIKE '0000-00-00%';

-- Adding Foreign key for the Orders table : customer_id
ALTER TABLE Orders
add foreign key (customer_id)
REFERENCES Customers(customer_id);

-- Adding Foreign key for the Order_Items table : Order_id, order_item_id, seller_id, product_id
ALTER TABLE Order_Items
ADD FOREIGN KEY (Order_id)
REFERENCES Orders(order_id);

ALTER TABLE Order_Items
ADD FOREIGN KEY (product_id)
REFERENCES Products(product_id);

ALTER TABLE Order_Items
ADD FOREIGN KEY (seller_id)
REFERENCES Sellers(seller_id);

-- Adding Foreign key to the Order_Payments table : order_id
ALTER TABLE Order_Payments
ADD FOREIGN KEY(order_id)
REFERENCES Orders(order_id);

-- Adding Foreign key to the Order_Review table : order_id
ALTER TABLE Order_Review
ADD FOREIGN KEY(order_id)
REFERENCES Orders(order_id);

-- The same error as befor about the 000 00.. date in the column --
UPDATE Order_Review
SET review_creation_date = NULL
WHERE CAST(review_creation_date AS CHAR)
LIKE '0000-00-00%';

UPDATE Order_Review
SET review_answer_timestamp = NULL
WHERE CAST(review_answer_timestamp AS CHAR)
LIKE '0000-00-00%';

													-- ==================== EDA AND BUSINESS INSIGHTS ==================== --
-- Q:- finding thr Monthly revenue trend..

-- Tables Used:- Orders joined to Order_Items on order_id
SELECT 
	  COUNT(DISTINCT oi.order_id) AS Total_Orders ,
	  ROUND(SUM(oi.Price),2) AS Total_Revenue,
      DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS Months
FROM Order_Items oi
JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY Months
ORDER BY Total_Revenue desc;
-- Findings : 1.Sep 2016 and Dec 2016 have only 1 order deliverd each so the lowest sales.
		--    2.Nov 2017 and May 2018 have over 7289 and 6749 ordes deliverd with the highest sales of 987765.37, 977544.69 respectively. 
        
-- Q:- Finding Average Order Value (AOV)

-- Tables : Orders_Items Joined Orders On Order_id

SELECT 
	  ROUND(
			SUM(oi.Price) / COUNT(DISTINCT o.order_id),2
		) AS Avg_Orders
FROM Order_Items oi
JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';
-- The Average value for an order is 137.04 --
        
-- Q:- Finding revenue by state --

-- Tables : Customers joined Order on customer_id then Orders joined Order_Items order_id --

SELECT
	  c.customer_state AS STATE,
      ROUND(
			SUM(oi.Price),2) 
		AS Total_Sales,
      ROUND(
			SUM(oi.Price) / SUM(SUM(oi.Price)) OVER() * 100,2
		) AS Total_Percentage
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Items oi
ON o.order_id = oi.Order_id
WHERE o.order_status = 'delivered'
GROUP BY customer_state
ORDER BY Total_Sales DESC
LIMIT 10;

-- Findings : The State SP has the highest sales with 5067633.16 covering 38.33 percentage of total sales 
	       -- Second highest sales is by RJ state with sales 1759651.13 covering 13.31 percentage of total sales 

-- Q:- Order Status Distribution What percentage of orders are delivered, cancelled, shipped, processing, or unavailable 	

-- Tables : orders 

SELECT 
    order_status,
    ROUND(
        COUNT(order_id) / SUM(COUNT(order_id)) OVER() * 100,
        2
    ) AS Percentage
FROM Orders 
GROUP BY order_status;

-- Findings :- Over 97% of the order has delivered and 3% are in different stages --

-- Q:- New customers per month

-- Tables : Customers joined Order on customer_id 

WITH first_orders AS (
    SELECT
        c.customer_unique_id,
        MIN(o.order_purchase_timestamp) AS first_order_date
    FROM Customers c
    JOIN Orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    DATE_FORMAT(first_order_date, '%Y-%m') AS first_order_month,
    COUNT(customer_unique_id) AS new_customers
FROM first_orders
GROUP BY first_order_month
ORDER BY first_order_month;

-- Findings: Highest month is 2017-11 with 7304 new customers

-- Q:- one-time vs repeat customers. ---

-- Tables : Customers joined Order on customer_id 

WITH One_Time AS 
	(SELECT 
		c.customer_unique_id AS One_Time_Cust,
        COUNT(o.order_id) AS total_orders
	FROM Customers c
JOIN Orders o
	ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
)
SELECT 
	COUNT(One_Time_Cust) AS Customer_Count,
    CASE 
		WHEN total_orders = 1 
			THEN 'One_Time_Customer'
		WHEN total_orders > 1
			THEN 'Repeat_Customer'
	END AS Cust_Type,
    ROUND(
		COUNT(One_Time_Cust) / SUM(COUNT(One_Time_Cust)) OVER () * 100,2)
	AS Total_Percentage
FROM One_Time
GROUP BY Cust_Type;

-- Findings: Almost all customers never come back about 97%, so retention is the main growth gap --

-- Q:- Finding what are the things that are having the retention so low --

-- Tables : Customers joined Order on customer_id 

SELECT
    CASE
        WHEN DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date)
            THEN 'Late'
        ELSE 'On_Time'
    END AS delivery_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(orr.review_score), 2) AS avg_review_score
FROM Orders o
JOIN Order_Review orr
    ON o.order_id = orr.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;

-- Findings: late orders average 2.27 stars vs 4.29 for on-time, a gap of about 2 points -- 

-- Q:- Top 5  product categories with the Highest Sales --

-- Tables :- Order joined Order_Items on Order_id, Order_Items joined Products on product_id, Products joined Product_category_name on product_category_name --

SELECT
	COUNT(DISTINCT o.order_id) AS Total_orders,
	pc.product_category_name_english AS Category,
	ROUND(SUM(oi.PRICE),2) AS Total_Sales
FROM Orders o
JOIN  Order_Items oi
	ON o.Order_id = oi.Order_id
JOIN Products p
	ON p.product_id = oi.product_id
LEFT JOIN Product_category_name pc
	ON pc.product_category_name =  p.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category 
ORDER BY Total_Sales DESC
LIMIT 5; 

-- Findings :- The highest product is health_beauty with over 1233131.72 sales --
		   --  The Second highest product is watches_gifts with over 1166176.98 sales --
           --  The Third highest product is bed_bath_table with over 1023434.76 sales --

-- Q:- Finding Bottom 5  product categories with the Lowest Sales --

-- Tables:- Order joined Order_Items on Order_id, Order_Items joined Products on product_id, Products joined Product_category_name on product_category_name --
SELECT
	COUNT(DISTINCT o.order_id) AS Total_orders,
	pc.product_category_name_english AS Category,
	ROUND(SUM(oi.PRICE),2) AS Total_Sales
FROM Orders o
JOIN  Order_Items oi
	ON o.Order_id = oi.Order_id
JOIN Products p
	ON p.product_id = oi.product_id
LEFT JOIN Product_category_name pc
	ON pc.product_category_name =  p.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category 
ORDER BY Total_Sales ASC
LIMIT 5;

-- Findings :- The Lowest product is 'security_and_services' with over '283.29' sales --
		   --  The Second Lowest product is 'fashion_childrens_clothes' with over '519.95' sales --
           --  The Third Lowest product is 'cds_dvds_musicals' with over '730' sales --
           
-- Q:- Which product categories have the lowest customer satisfaction

SELECT 
	pe.product_category_name_english AS Product_cat, 
    ROUND(AVG(orr.review_score)) Avg_review_score,
    COUNT(orr.review_id) AS Review_count
FROM Product_category_name pe
JOIN Products p
	ON p.product_category_name = pe.product_category_name
JOIN Order_Items oi
	ON oi.product_id = p.product_id
JOIN Orders o
	ON o.order_id = oi.order_id
JOIN Order_Review orr
	ON o.order_id = orr.order_id
GROUP BY Product_cat
ORDER BY Avg_review_score ASC
LIMIT 5;

-- Findings:- Three product categories have an average review score of 3, while the remaining two categories have an average score of 4 and 5

-- Q:- Analysing Customer Payment Methods Which payment methods are most commonly used --

SELECT 
	COUNT(DISTINCT o.order_id) AS Total_orders,
    op.payment_type AS Payment_type,
    ROUND(COUNT(DISTINCT o.order_id) / SUM(COUNT(DISTINCT o.order_id)) OVER() * 100,2) AS Percentage
FROM Orders o
JOIN Order_Payments op
	ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.Payment_type
ORDER BY Total_orders DESC;

-- Findings :- Finding: credit card is the most used type '75.31 %', then boleto '19.45 %'
-- 			   voucher is 3.73 % and debit card is 1.51 %

-- Q:- Finding the Average Delivery Time. How many days does Olist take, on average, to deliver an order -- 

SELECT 
	ROUND(AVG
		(DATEDIFF(order_delivered_customer_date,order_purchase_timestamp))) AS Avg_delivery_date
    FROM Orders
WHERE order_status = 'delivered';
-- Findings:- It takes over 12 days for a order to be Delivered 
           

-- Q:- Which geographical regions experience poor delivery performance, and how does delivery performance affect customer satisfaction?

SELECT 
	DISTINCT c.customer_state AS customer_state,
    COUNT(DISTINCT o.order_id) AS Late_Orders,
    ROUND(AVG(orr.review_score),2) AS Avg_review_score
FROM Customers c
JOIN Orders o
	ON o.customer_id = c.customer_id
JOIN Order_Review orr
	ON o.order_id = orr.order_id
WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date
GROUP BY customer_state
ORDER BY Avg_review_score ASC;

-- Findings:- (RJ) recorded an average review score of 2.13 across 1,623 late-delivered orders.--
--            (SP), despite having the highest number of late deliveries (2,349), recorded a comparatively higher average review score of 2.91.

-- Q:- At which stage of the delivery process do delays occur?
SELECT 
	ROUND(AVG(DATEDIFF(order_approved_at,order_purchase_timestamp))) AS avg_days_to_approve,
    ROUND(AVG(DATEDIFF(order_delivered_carrier_date,order_approved_at))) AS avg_days_to_handover,      
    ROUND(AVG(DATEDIFF(order_delivered_customer_date,order_delivered_carrier_date))) AS avg_days_courier          
FROM Orders
WHERE order_status = 'delivered';

-- Findings:- approval takes about 1 day, seller handover about 3 days, courier delivery about 9 days










use olist_ecomm;
COMMIT;
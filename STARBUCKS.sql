CREATE TABLE store_prj 
(
  manager_id INT NOT NULL,
  store_name VARCHAR(50) NOT NULL,
  location VARCHAR(30) NOT NULL,
  store_id INT NOT NULL,
  PRIMARY KEY (store_id)
);

CREATE TABLE employee_prj  (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50),
    store_id INT,
    CONSTRAINT fk_employee_store FOREIGN KEY (store_id) REFERENCES store_prj(store_id)
);


CREATE TABLE menuitems_prj 
(
  item_id INT NOT NULL,
  item_name VARCHAR(30) NOT NULL,
  category_ VARCHAR(30) NOT NULL,
  price INT NOT NULL,
  PRIMARY KEY (item_id)
);

CREATE TABLE loyaltyacc_prj 
(
  loyalty_id INT NOT NULL,
  points INT NOT NULL,
  mem_level VARCHAR(30) NOT NULL,
  PRIMARY KEY (loyalty_id)
);

CREATE TABLE payment_prj 
(
  payment_id INT NOT NULL,
  amount VARCHAR(15) NOT NULL,
  payment_type VARCHAR(30) NOT NULL,
  PRIMARY KEY (payment_id)
);

CREATE TABLE customer_prj 
(
  phn_no VARCHAR(15) NOT NULL,
  email VARCHAR(20) NOT NULL,
  name CHAR(30) NOT NULL,
  cust_id INT NOT NULL,
  loyalty_id INT NOT NULL,
  PRIMARY KEY (cust_id),
  FOREIGN KEY (loyalty_id) REFERENCES loyaltyacc(loyalty_id)
);

CREATE TABLE orders_prj 
(
  order_date DATE NOT NULL,
  order_id INT NOT NULL,
  cust_id INT NOT NULL,
  store_id INT NOT NULL,
  payment_id INT NOT NULL,
  item_id INT NOT NULL,
  PRIMARY KEY (order_id),
  FOREIGN KEY (cust_id) REFERENCES customer_prj(cust_id),
  FOREIGN KEY (store_id) REFERENCES store_prj(store_id),
  FOREIGN KEY (payment_id) REFERENCES payment_prj(payment_id),
  FOREIGN KEY (item_id) REFERENCES menuitems_prj(item_id)
);


INSERT INTO store_prj (manager_id, store_name, location, store_id) VALUES
(101, 'Starbucks - Times Square', 'New York', 1),
(102, 'Starbucks - Hollywood Blvd', 'Los Angeles', 2),
(103, 'Starbucks - The Magnificent Mile', 'Chicago', 3),
(104, 'Starbucks - Miami Beach', 'Miami', 4),
(105, 'Starbucks - Pike Place', 'Seattle', 5),
(106, 'Starbucks - Market Street', 'San Francisco', 6);


INSERT INTO employee_prj (emp_id, name, role, store_id) VALUES
(201, 'Alice Smith', 'Barista', 1),
(202, 'Bob Johnson', 'Manager', 2),
(203, 'Clara Lee', 'Cashier', 3),
(204, 'David Kim', 'Barista', 4),
(205, 'Ella Martinez', 'Manager', 5),
(206, 'Frank Brown', 'Barista', 6);


INSERT INTO menuitems_prj (item_id, item_name, category_, price) VALUES
(301, 'Latte', 'Beverage', 5),
(302, 'Espresso', 'Beverage', 4),
(303, 'Blueberry Muffin', 'Food', 3),
(304, 'Cold Brew', 'Beverage', 5),
(305, 'Bagel', 'Food', 2),
(306, 'Mocha', 'Beverage', 6);


INSERT INTO loyaltyacc_prj (loyalty_id, points, mem_level) VALUES
(401, 120, 'Gold'),
(402, 50, 'Green'),
(403, 200, 'Platinum'),
(404, 80, 'Green'),
(405, 150, 'Gold'),
(406, 60, 'Green');


INSERT INTO customer_prj (phn_no, email, name, cust_id, loyalty_id) VALUES
(1234567890, 'alice@mail.com', 'Alice', 501, 401),
(2345678901, 'bob@mail.com', 'Bob', 502, 402),
(3456789012, 'clara@mail.com', 'Clara', 503, 403),
(4567890123, 'david@mail.com', 'David', 504, 404),
(5678901234, 'ella@mail.com', 'Ella', 505, 405),
(6789012345, 'frank@mail.com', 'Frank', 506, 406);


INSERT INTO payment_prj (payment_id, amount, payment_type) VALUES
(601, 10, 'Card'),
(602, 6, 'Cash'),
(603, 8, 'Apple Pay'),
(604, 5, 'Card'),
(605, 7, 'Cash'),
(606, 9, 'Apple Pay');



INSERT INTO orders_prj (order_date, order_id, cust_id, store_id, payment_id, item_id) VALUES
('2024-04-01', 701, 501, 1, 601, 302),
('2024-04-02', 702, 502, 2, 602, 304),
('2024-04-03', 703, 503, 3, 603, 301),
('2024-04-04', 704, 504, 4, 604, 301),
('2024-04-05', 705, 505, 5, 605, 305),
('2024-04-06', 706, 506, 6, 606, 302);



SELECT 
    c.name AS customer_name,
    m.item_name,
    SUM(p.amount) AS total_spent
FROM 
    orders_prj o
INNER JOIN customer_prj c ON o.cust_id = c.cust_id
INNER JOIN menuitems_prj m ON o.item_id = m.item_id
INNER JOIN payment_prj p ON o.payment_id = p.payment_id
GROUP BY 
    c.name, m.item_name
ORDER BY 
    total_spent DESC;

#TOP 3 PRODUCTS SOLD
CREATE VIEW top_3_menuitems AS
SELECT 
    m.item_name,
    COUNT(o.order_id) AS times_ordered
FROM 
    orders_prj o
JOIN 
    menuitems_prj m ON o.item_id = m.item_id
GROUP BY 
    m.item_name
ORDER BY 
    times_ordered DESC
LIMIT 3;


#MOST POPULAR PAYMENT METHOD
CREATE VIEW most_popular_payment AS
SELECT 
    payment_type,
    COUNT(*) AS times_used
FROM 
    payment_prj
GROUP BY 
    payment_type
ORDER BY 
    times_used DESC
LIMIT 3;

#TOP 4 SPENDERS
CREATE VIEW top_spenders AS
SELECT 
    c.name AS customer_name,
    SUM(p.amount) AS total_spent
FROM 
    orders_prj o
JOIN customer_prj c ON o.cust_id = c.cust_id
JOIN payment_prj p ON o.payment_id = p.payment_id
GROUP BY 
    c.name
ORDER BY 
    total_spent DESC
LIMIT 4;

#HIGHEST TOTAL REVENUE
CREATE VIEW highest_revenue AS
SELECT 
    m.item_name,
    SUM(p.amount) AS total_revenue
FROM 
    orders_prj o
JOIN menuitems_prj m ON o.item_id = m.item_id
JOIN payment_prj p ON o.payment_id = p.payment_id
GROUP BY 
    m.item_name
ORDER BY 
    total_revenue DESC
LIMIT 3;

#EMPLOYEES WORKING IN EACH STORE
CREATE VIEW employees_working_in_stores AS 
SELECT 
    s.store_name,
    COUNT(e.emp_id) AS total_employees
FROM 
    employee_prj e
JOIN store_prj s ON e.store_id = s.store_id
GROUP BY 
    s.store_name
ORDER BY 
    total_employees DESC;






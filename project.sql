SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;

-- Customers
CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

-- Products
CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    name TEXT,
    category TEXT,
    price REAL
);

-- Orders
CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    date TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Order Items
CREATE TABLE Order_Items (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Customers
INSERT INTO Customers VALUES (1, 'Alice', 'Delhi');
INSERT INTO Customers VALUES (2, 'Bob', 'Mumbai');

-- Products
INSERT INTO Products VALUES (101, 'Laptop', 'Electronics', 50000);
INSERT INTO Products VALUES (102, 'Phone', 'Electronics', 20000);
INSERT INTO Products VALUES (103, 'Shoes', 'Fashion', 3000);

-- Orders
INSERT INTO Orders VALUES (1, 1, '2026-04-01');
INSERT INTO Orders VALUES (2, 2, '2026-04-02');

-- Order Items
INSERT INTO Order_Items VALUES (1, 101, 1);
INSERT INTO Order_Items VALUES (1, 103, 2);
INSERT INTO Order_Items VALUES (2, 102, 1);

--Top-Selling Products
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;

--Most Valuable Customers
SELECT c.name, SUM(p.price * oi.quantity) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;

--Monthly Revenue
SELECT strftime('%Y-%m', date) AS month,
       SUM(p.price * oi.quantity) AS revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY month;

--Category-wise Sales
SELECT p.category, SUM(oi.quantity) AS total_sales
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.category;

--Inactive customers
SELECT name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM Orders
);
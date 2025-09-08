-- Qusetion 1

USE salesdb;

CREATE TABLE ProductDetail(
OrderId INT,
CustomerName VARCHAR(100),
Product VARCHAR(50)
);

INSERT INTO ProductDetail(OrderId, CustomerName,Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse');

-- Question 2

CREATE TABLE Orders(
OrderId INT PRIMARY KEY,
CustomerName VARCHAR(100)
);

CREATE TABLE OrderDetails(
OrderId INT,
Product VARCHAR(50),
Quantity INT,
PRIMARY KEY (OrderId, Product),
FOREIGN KEY(OrderId) REFERENCES Orders(OrderId)
);

INSERT INTO Orders (OrderId, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

INSERT INTO OrderDetails(OrderId, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);
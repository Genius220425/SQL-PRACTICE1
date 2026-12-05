---CREATE THE DATABASE----
CREATE DATABASE Dblaq;
USE Dblaq;
CREATE THE CUSTOMERS TABLE
create table customers(
    -> customer_ID INT PRIMARY KEY,
    -> Name VARCHAR(255),
    -> Email VARCHAR (255),
    -> Address VARCHAR(255),
    -> Phone_number VARCHAR(20),
    -> Items VARCHAR(255),
    -> Quantity INT,
    -> Unit_Sold INT,
    -> Unit_Price DECIMAL (10, 2),
    -> Total_Price DECIMAL (10,2),
    -> Order_date DATE
  );
Alter table customers add city VARCHAR(100);
 Alter table customers modify Name VARCHAR(255) NOT NULL;
Alter table customers drop column Quantity;
Alter table customers modify customer_ID INT AUTO_INCREMENT;
 DESCRIBE customers;
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('James', 'jmkase@gmail.com', 'Mankessim', '0207846092', 'Laptop', 5, 2800.00, 14000.00, '2026-12-05', 'Mankessim');
SELECT * FROM customers;
DELETE FROM customers WHERE customer_ID = 2;
SELECT * FROM customers;
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Agabos Collins', 'omanse12@gmail.com', 'Cape Coast', '0543798276', 'T.V', 12, 2350.00, 28200.00, '2026-11-02', 'Cape Coast');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Lesly Von', 'lesslyprep1@gmail.com', 'Winneba', '0553844893', 'Deep Freezer', 26, 9000.00, 234000.00, '2026-11-22', 'Winneba');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Mensah Hayford', 'hayford009@gmail.com', 'Nkawkaw', '0502346798', 'Air Conditioner', 8, 3000.00, 24000.00, '2026-10-18', 'Nkawkaw');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Vicentia Awudza', 'vincentawud2@gmail.com', 'HO', '0254980311', 'Hair Drier', 21, 450.00, 9450.00, '2026-09-23', 'HO');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Judith Martins', 'judith990@gmail.com', 'Dzodze', '0248529157', 'Oven', 280, 45.00, 12600.00, '2026-08-27', 'Dzodze');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Bright CLinton', 'clintbright@gmail.com', 'Hohoe', '0243501853', 'Laptop Charger', 170, 50.00, 8500.00, '2026-09-09', 'Hohoe');
Insert into customers (Name, Email, Address, Phone_number, Items, Unit_Sold, Unit_Price, Total_Price, Order_date, city) Values ('Bright CLinton', 'clintbright@gmail.com', 'Hohoe', '0243501853', 'Laptop Charger', 170, 50.00, 8500.00, '2026-09-09', 'Hohoe');
UPDATE customers SET Name = 'Favour Newton' WHERE customer_ID = 8;
 UPDATE customers
    -> SET Items = 'Mobile Phones',
    -> Phone_number = '0243789309',
    -> Unit_Sold = 98,
    -> Unit_Price = 105.00,
    -> Total_Price = 10290.00,
    -> Order_date ='2026-08-24',
    -> city = 'Elmina'
    -> WHERE customer_ID = 8;
SELECT * FROM customers;
UPDATE customers SET Email = 'favournew2@gmail.com'
    -> WHERE customer_ID = 8;
 SELECT * FROM customers;
SELECT DISTINCT city FROM customers;
SELECT COUNT(DISTINCT city) FROM customers;
SELECT DISTINCT Items FROM customers;
SELECT * FROM customers ORDER By Items ASC;
SELECT * FROM customers ORDER BY city ASC, Name DESC;
SELECT * FROM customers WHERE Address = 'Winneba' AND Order_date = '2026-08-24';
SELECT * FROM customers WHERE Address = 'Winneba' AND Order_date = '2026-11-22';
SELECT * FROM customers WHERE city = 'HO' OR city = 'Nkawkaw';
select * from customers where city in ('HO', 'Hohoe', 'Mankessim', 'Dzodze');
select * from customers where city in ('HO', 'Hohoe', 'Mankessim', 'Winneba', 'Cape Coast') and not city = 'Elmina' order by Total_Price desc;
select * from customers where unit_sold < 50 and Unit_Sold not between 8 and 12 order by unit_sold desc;


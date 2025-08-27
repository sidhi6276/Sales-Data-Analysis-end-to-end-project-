drop table if exists Sales_Orders ;
drop table if exists Customers ;
drop table if exists Regions ;
drop table if exists State_Regions ;
drop table if exists Products ;
drop table if exists budgets_2017 ;

create table Sales_Orders(
OrderNumber	varchar(40) primary key,
OrderDate date,
Customer_Name_Index	int,--fk--
Channel	varchar(20),
Currency_Code varchar (20),
Warehouse_Code varchar(20),	
Delivery_Region_Index int, --fk--
Product_Description_Index int , --fk--
Order_Quantity	int,
Unit_Price numeric(10,2),
Line_Total	numeric(12,2),
Total_Unit_Cost numeric (12,2)
);

create table Customers(
customer_index int primary key , ---pk---
customer_names varchar(20)
);

create table Regions(
id int primary key ,
name varchar(29),
county varchar(29),
state_code varchar(20),
state varchar(10),
type varchar(20),
latitude numeric(7,5),
longitude numeric(8,9),
area_code int,
population int,
households int,
median_income int,
land_area int,
water_area int,
time_zone varchar(50)
);

create table State_Regions(
state_code varchar(23) primary key ,
state varchar(24),
region varchar(23)
);

create table Products(
index int primary key , ---pk---
product_name varchar(19)
)

create table budgets_2017 (
product_name varchar(20),
budgets_2017 numeric(9,2)
)

------------------foreign key---------

-- Sales_Orders → Customers
ALTER TABLE Sales_Orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (Customer_Name_Index)
REFERENCES Customers(customer_index);

-- Sales_Orders → Regions
ALTER TABLE Sales_Orders
ADD CONSTRAINT fk_region
FOREIGN KEY (Delivery_Region_Index)
REFERENCES Regions(id);

-- Sales_Orders → Products
ALTER TABLE Sales_Orders
ADD CONSTRAINT fk_product
FOREIGN KEY (Product_Description_Index)
REFERENCES Products(product_index);

-- Regions → State_Regions
ALTER TABLE Regions
ADD CONSTRAINT fk_state_region
FOREIGN KEY (state_code)
REFERENCES State_Regions(state_code);

-- budgets_2017 → Products (by product_name instead of index)
ALTER TABLE Products
ADD CONSTRAINT uq_product_name UNIQUE (product_name);

ALTER TABLE budgets_2017
ADD CONSTRAINT fk_budget_product
FOREIGN KEY (product_name)
REFERENCES Products(product_name);

CREATE DATABASE FoodDeliverySystem;
GO
USE FoodDeliverySystem;
GO

CREATE TABLE Address(
Address_ID INT PRIMARY KEY,
Address_Type NVARCHAR(50),
District NVARCHAR(50) NOT NULL,
Street NVARCHAR(100) NOT NULL,
PostalCode VARCHAR(10), 
City NVARCHAR(50) NOT NULL
);

CREATE TABLE Customer(
Customer_ID INT PRIMARY KEY,
Phone_Number VARCHAR(15)
UNIQUE
CHECK(LEN(Phone_Number) >= 10),
Email VARCHAR(100) UNIQUE NOT NULL,
PassWord VARCHAR(100) NOT NULL,
Registration_Date Date DEFAULT GETDATE(),
Full_Name NVARCHAR(100) NOT NULL,
Address_ID INT,
CONSTRAINT FK_Customer_Address
	FOREIGN KEY(Address_ID)
	REFERENCES Address(Address_ID)
);

CREATE TABLE Menu_Item(
Item_ID INT PRIMARY KEY,
Item_Name NVARCHAR(100) NOT NULL,
Description NVARCHAR(255),
Category NVARCHAR(50),
UNITPRICE DECIMAL(10,2) NOT NULL,
Availability_Status NVARCHAR(20),
Preparation_Time INT
CHECK(
Preparation_Time >= 0)
);

CREATE TABLE Restaurant(
Restaurant_ID INT PRIMARY KEY,
Restaurant_Name NVARCHAR(100) NOT NULL,
Address NVARCHAR(200) NOT NULL,
Phone_Number VARCHAR(15)
UNIQUE
CHECK(
LEN(Phone_Number) >= 10
),
Operating_Hours NVARCHAR(50),
Rating DECIMAL(2,1)
CHECK(
Rating BETWEEN 1 AND 5),
Item_ID INT,
CONSTRAINT FK_Restaurant_Menu_Item
	FOREIGN KEY(Item_ID)
	REFERENCES Menu_Item(Item_ID)
);

CREATE TABLE DeliverDriver(
Driver_ID INT PRIMARY KEY,
Name NVARCHAR(100) NOT NULL,
Phone_Number VARCHAR(15)
UNIQUE
CHECK(
LEN(Phone_Number)>=10
),
Vehicle_Type NVARCHAR(30),
LicensePlate_Number VARCHAR(20)
UNIQUE,
Employment_Status NVARCHAR(20)
 CHECK(
 Employment_Status IN('Active', 'Inactive') 
 )
);

CREATE TABLE Payment(
Payment_ID INT PRIMARY KEY,
Payment_Method NVARCHAR(30),
Payment_Amount DECIMAL(10,2)
CHECK(
Payment_Amount >= 0),
Payment_Status NVARCHAR(20)
CHECK(
Payment_Status IN('Pending', 'Completed', 'Cancelled')
),
Transaction_Timestamp DATETIME DEFAULT GETDATE()
);

CREATE TABLE Review(
Review_ID INT PRIMARY KEY,
Rating INT
CHECK(
Rating BETWEEN 1 AND 5),
Comments NVARCHAR(255),
Review_Date Date DEFAULT GETDATE()
);

CREATE TABLE Orders(
Order_ID INT PRIMARY KEY,
Order_Date DATETIME,
Order_Status NVARCHAR(20)
CHECK(
Order_Status IN('Pending', 'Preparation', 'Delivering', 'Completed', 'Cancelled')
),
Estimate_Delivery_Time DATETIME,
Delivery_Fee Decimal(10,2)
CHECK(
Delivery_Fee >= 0 
),
Total_Amount DECIMAL(10,2)
CHECK(
Total_Amount >= 0
),
Customer_ID INT,
Address_ID INT,
Driver_ID INT,
Restaurant_ID INT,
Payment_ID INT,
Review_ID INT,
CONSTRAINT FK_Order_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES Customer(Customer_ID),
CONSTRAINT FK_Order_Address
        FOREIGN KEY(Address_ID)
        REFERENCES Address(Address_ID),
CONSTRAINT FK_Order_Driver
        FOREIGN KEY(Driver_ID)
        REFERENCES DeliverDriver(Driver_ID),
CONSTRAINT FK_Order_Restaurant
        FOREIGN KEY(Restaurant_ID)
        REFERENCES Restaurant(Restaurant_ID),
CONSTRAINT FK_Order_Payment
        FOREIGN KEY(Payment_ID)
        REFERENCES Payment(Payment_ID),
CONSTRAINT FK_Order_Review
        FOREIGN KEY(Review_ID)
        REFERENCES Review(Review_ID)
);

CREATE TABLE OrderDetail(
Order_ID INT,
Item_ID INT,
Quantity INT
CHECK (
    Quantity > 0
),
ItemPrice DECIMAL(10,2)
CHECK (
    ItemPrice >= 0
),
SpecialInstructions NVARCHAR(255),  
CONSTRAINT PK_OrderDetail
        PRIMARY KEY(Order_ID, Item_ID),
CONSTRAINT FK_OrderDetail_Order
        FOREIGN KEY(Order_ID)
        REFERENCES Orders(Order_ID),
CONSTRAINT FK_OrderDetail_MenuItem
        FOREIGN KEY(Item_ID)
        REFERENCES Menu_Item(Item_ID)
);
INSERT INTO Address
(Address_ID, Address_Type, District, Street, PostalCode, City)
VALUES
(1, N'Home', N'District 1', N'Nguyen Hue', '700000', N'Ho Chi Minh'),

(2, N'Office', N'District 3', N'Vo Van Tan', '700000', N'Ho Chi Minh'),

(3, N'Home', N'Binh Thanh', N'Dien Bien Phu', '700000', N'Ho Chi Minh'),

(4, N'Apartment', N'Go Vap', N'Quang Trung', '700000', N'Ho Chi Minh'),

(5, N'Home', N'Tan Binh', N'Cong Hoa', '700000', N'Ho Chi Minh'),

(6, N'Office', N'Phu Nhuan', N'Nguyen Kiem', '700000', N'Ho Chi Minh'),

(7, N'Home', N'Thu Duc', N'Vo Van Ngan', '700000', N'Ho Chi Minh'),

(8, N'Apartment', N'District 7', N'Nguyen Thi Thap', '700000', N'Ho Chi Minh'),

(9, N'Home', N'District 10', N'3 Thang 2', '700000', N'Ho Chi Minh'),

(10, N'Office', N'Tan Phu', N'Luy Ban Bich', '700000', N'Ho Chi Minh');

INSERT INTO Customer
(Customer_ID, Phone_Number, Email, Password, Full_Name, Address_ID)
VALUES
(1, '0901234567', 'an@gmail.com', '123456', N'Nguyễn Văn An', 1),

(2, '0902345678', 'binh@gmail.com', '123456', N'Trần Thị Bình', 2),

(3, '0903456789', 'cuong@gmail.com', '123456', N'Lê Văn Cường', 3),

(4, '0904567890', 'dung@gmail.com', '123456', N'Phạm Thị Dung', 4),

(5, '0905678901', 'hai@gmail.com', '123456', N'Hoàng Minh Hải', 5),

(6,'0961111111','khanh@gmail.com','123456',N'Nguyễn Khánh',6),

(7,'0972222222','linh@gmail.com','123456',N'Trần Linh',7),

(8,'0983333333','nam@gmail.com','123456',N'Lê Hoàng Nam',8),

(9,'0994444444','phuong@gmail.com','123456',N'Phạm Phương',9),

(10,'0905555555','tuan@gmail.com','123456',N'Võ Anh Tuấn',10);

INSERT INTO Menu_Item
(Item_ID, Item_Name, Description, Category, UnitPrice, Availability_Status, Preparation_Time)
VALUES
(1, N'Phở Bò', N'Vietnamese beef noodle soup', N'Noodles', 65000, N'Available', 15),

(2, N'Pizza Hải Sản', N'Seafood pizza with cheese', N'Pizza', 180000, N'Available', 25),

(3, N'Cơm Tấm Sườn', N'Grilled pork with broken rice', N'Rice', 70000, N'Available', 20),

(4, N'Trà Sữa Trân Châu', N'Milk tea with pearls', N'Drink', 45000, N'Available', 5),

(5, N'Gà Rán', N'Crispy fried chicken', N'Fast Food', 95000, N'Out of Stock', 18),

(6,N'Hamburger',N'Beef hamburger',N'Fast Food',85000,N'Available',15),

(7,N'Spaghetti',N'Spaghetti Bolognese',N'Pasta',120000,N'Available',20),

(8,N'Sushi',N'Salmon sushi',N'Japanese',160000,N'Available',25),

(9,N'Coca Cola',N'Soft drink',N'Drink',25000,N'Available',2),

(10,N'French Fries',N'Crispy fries',N'Snack',45000,N'Available',8);

INSERT INTO Restaurant
(Restaurant_ID, Restaurant_Name, Address, Phone_Number, Operating_Hours, Rating, Item_ID)
VALUES
(1, N'Phở 24', N'12 Lê Lợi, Quận 1, TP.HCM', '02838221234', N'06:00 - 22:00', 4.8, 1),

(2, N'Pizza Hut', N'50 Nguyễn Huệ, Quận 1, TP.HCM', '02838224567', N'09:00 - 22:00', 4.5, 2),

(3, N'Cơm Tấm Cali', N'85 Võ Văn Tần, Quận 3, TP.HCM', '02839334455', N'07:00 - 21:00', 4.6, 3),

(4, N'Tocotoco', N'120 Quang Trung, Gò Vấp, TP.HCM', '02839778899', N'08:00 - 23:00', 4.4, 4),

(5, N'KFC', N'200 Cộng Hòa, Tân Bình, TP.HCM', '02838119988', N'09:00 - 22:30', 4.3, 5),

(6,N'Lotteria',N'Nguyen Trai, District 5','02838881111',N'08:00-22:00',4.2,6),

(7,N'Pizza 4P''s',N'Le Thanh Ton, District 1','02838882222',N'09:00-22:00',4.9,7),

(8,N'Sushi Kei',N'Vincom Dong Khoi','02838883333',N'10:00-22:00',4.8,8),

(9,N'Circle K',N'District 10','02838884444',N'24 Hours',4.1,9),

(10,N'McDonald''s',N'Dien Bien Phu','02838885555',N'07:00-23:00',4.5,10);

INSERT INTO DeliverDriver
(Driver_ID, Name, Phone_Number, Vehicle_Type, LicensePlate_Number, Employment_Status)
VALUES
(1, N'Nguyễn Minh Quân', '0912345678', N'Motorbike', '59A1-12345', N'Active'),

(2, N'Trần Quốc Bảo', '0923456789', N'Motorbike', '59A2-23456', N'Active'),

(3, N'Lê Thanh Tùng', '0934567890', N'Car', '51H-34567', N'Active'),

(4, N'Phạm Gia Huy', '0945678901', N'Motorbike', '59P2-45678', N'Inactive'),

(5, N'Hoàng Đức Anh', '0956789012', N'Electric Bike', '50M1-56789', N'Active'),

(6,N'Đỗ Minh Đức','0966666666',N'Motorbike','59A3-66666',N'Active'),

(7,N'Nguyễn Gia Bảo','0977777777',N'Car','51K-77777',N'Active'),

(8,N'Vũ Anh Tú','0988888888',N'Electric Bike','50M2-88888',N'Inactive'),

(9,N'Phan Quốc Huy','0999999999',N'Motorbike','59P3-99999',N'Active'),

(10,N'Trịnh Minh Khang','0910101010',N'Motorbike','59X1-10101',N'Active');

INSERT INTO Payment
(Payment_ID, Payment_Method, Payment_Amount, Payment_Status)
VALUES
(1, N'Cash', 80000, N'Completed'),

(2, N'MoMo', 180000, N'Completed'),

(3, N'Bank Transfer', 120000, N'Pending'),

(4, N'Cash', 95000, N'Completed'),

(5, N'Credit Card', 210000, N'Cancelled'),

(6,N'MoMo',85000,N'Completed'),

(7,N'Cash',120000,N'Completed'),

(8,N'Credit Card',160000,N'Pending'),

(9,N'Bank Transfer',25000,N'Completed'),

(10,N'Cash',45000,N'Cancelled');

INSERT INTO Review
(Review_ID, Rating, Comments)
VALUES
(1, 5, N'Excellent food and fast delivery'),

(2, 4, N'Food was delicious'),

(3, 3, N'Delivery was a little late'),

(4, 2, N'Food was cold'),

(5, 5, N'Highly recommended'),

(6,5,N'Very delicious'),

(7,4,N'Fast service'),

(8,5,N'Perfect'),

(9,3,N'Average'),

(10,2,N'Need improvement');

INSERT INTO Orders
(Order_ID, Order_Date, Order_Status, Estimate_Delivery_Time, Delivery_Fee, Total_Amount, Customer_ID, Address_ID, Driver_ID, Restaurant_ID, Payment_ID, Review_ID)
VALUES
(1,'2026-07-03 10:00', 'Completed', '2026-07-03 10:30', 15000, 80000, 1, 1, 1, 1, 1, 1),
(2,'2026-07-03 11:00', 'Completed', '2026-07-03 11:35', 20000, 180000, 2, 2, 2, 2, 2, 2),
(3,'2026-07-03 12:00', 'Delivering', '2026-07-03 12:40', 15000, 120000, 3, 3, 3, 3, 3, 3),
(4,'2026-07-03 13:00', 'Pending', '2026-07-03 13:45', 25000, 95000, 4, 4, 4, 4, 4, 4),
(5,'2026-07-03 14:00', 'Cancelled', '2026-07-03 14:30', 20000, 210000, 5, 5, 5, 5, 5, 5),
(6,'2026-07-04 09:00','Completed','2026-07-04 09:30', 15000, 85000, 6, 6, 6, 6, 6, 6),
(7,'2026-07-04 10:00','Completed','2026-07-04 10:35', 20000, 120000, 7, 7, 7, 7, 7, 7),
(8,'2026-07-04 11:00','Delivering','2026-07-04 11:45', 25000, 160000, 8, 8, 8, 8, 8,8),
(9,'2026-07-04 12:00','Pending','2026-07-04 12:40', 15000, 25000, 9, 9, 9, 9, 9, 9),
(10,'2026-07-04 13:00','Completed','2026-07-04 13:30', 15000, 45000, 10, 10, 10, 10, 10, 10);

INSERT INTO OrderDetail
(Order_ID, Item_ID, Quantity, ItemPrice, SpecialInstructions)
VALUES
-- Order 1
(1, 1, 1, 65000, N'Ít hành'),
(1, 4, 1, 45000, N'Ít đá'),
-- Order 2
(2, 2, 1, 180000, N'Thêm phô mai'),
(2, 5, 2, 95000, N'Tương cà nhiều'),
-- Order 3
(3, 3, 2, 70000, N'Cơm thêm'),
(3, 4, 1, 45000, N'Ít đường'),
-- Order 4
(4, 5, 1, 95000, N'Cay vừa'),
(4, 1, 1, 65000, N'Không hành'),
-- Order 5
(5, 2, 1, 180000, N'Đế mỏng'),
(5, 3, 1, 70000, N'Thêm trứng'),
-- Order 6
(6,6,1,85000,N'Extra cheese'),
(6,9,1,25000,N'Less ice'),
-- Order 7
(7,7,1,120000,N'Spicy'),
-- Order 8
(8,8,1,160000,N'No wasabi'),
(8,9,2,25000,N'Cold'),
-- Order 9
(9,9,1,25000,N'No ice'),
-- Order 10
(10,10,2,45000,N'Extra ketchup'),
(10,6,1,85000,N'Less onion');
GO

CREATE PROCEDURE sp_RestaurantRevenue
AS
BEGIN
    SELECT
        R.Restaurant_ID,
        R.Restaurant_Name,
        ISNULL(SUM(
            CASE
                WHEN O.Order_Status='Completed'
                THEN O.Total_Amount
                ELSE 0
            END
        ),0) AS Revenue
    FROM Restaurant R
    LEFT JOIN Orders O
        ON R.Restaurant_ID = O.Restaurant_ID
    GROUP BY
        R.Restaurant_ID,
        R.Restaurant_Name
    ORDER BY Revenue DESC;
END;
GO

CREATE PROCEDURE sp_MostPopularFood
AS
BEGIN
    SELECT
        M.Item_ID,
        M.Item_Name,
        SUM(OD.Quantity) AS TotalSold
    FROM Menu_Item M
    JOIN OrderDetail OD
        ON M.Item_ID = OD.Item_ID
    GROUP BY
        M.Item_ID,
        M.Item_Name
    ORDER BY TotalSold DESC;
END;
GO

CREATE PROCEDURE sp_DriverPerformance
AS
BEGIN
    SELECT
        D.Driver_ID,
        D.Name,
        COUNT(O.Order_ID) AS TotalOrders,
        SUM(
            CASE
                WHEN O.Order_Status='Completed'
                THEN 1
                ELSE 0
            END
        ) AS SuccessfulOrders
    FROM DeliverDriver D
    LEFT JOIN Orders O
        ON D.Driver_ID = O.Driver_ID
    GROUP BY
        D.Driver_ID,
        D.Name
    ORDER BY SuccessfulOrders DESC;
END;
GO

CREATE PROCEDURE sp_CustomerHistory
(
    @CustomerID INT
)
AS
BEGIN
    SELECT
        O.Order_ID,
        O.Order_Date,
        O.Order_Status,
        O.Total_Amount,
        R.Restaurant_Name
    FROM Orders O JOIN Restaurant R ON O.Restaurant_ID = R.Restaurant_ID
    WHERE O.Customer_ID = @CustomerID
    ORDER BY O.Order_Date DESC;
END;
GO

CREATE PROCEDURE sp_CancelStatistics
AS
BEGIN
    SELECT
        COUNT(*) AS CancelledOrders,
        CAST(
            COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Orders) AS DECIMAL(5,2)) 
        AS CancelRate
    FROM Orders
    WHERE Order_Status='Cancelled';
END;
GO

CREATE PROCEDURE sp_DeliverySuccess
AS
BEGIN
    SELECT
        COUNT(
            CASE
            WHEN Order_Status='Completed'
            THEN 1
            END
        ) AS Successful,
        COUNT(*) AS Total,
        CAST(COUNT(
            CASE
            WHEN Order_Status='Completed'
            THEN 1
             END
        ) * 100.0 /COUNT(*) AS DECIMAL(5,2))
        AS SuccessRate
    FROM Orders;
END;
GO

CREATE FUNCTION fn_RestaurantRevenue
( @RestaurantID INT )
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Revenue DECIMAL(10,2);
    SELECT @Revenue = ISNULL(SUM(Total_Amount),0)
    FROM Orders
    WHERE Restaurant_ID=@RestaurantID
    AND Order_Status='Completed';
    RETURN @Revenue;
END;
GO

CREATE FUNCTION fn_TotalOrders
( @CustomerID INT )
RETURNS INT
AS
BEGIN
    DECLARE @Total INT;
    SELECT @Total = COUNT(*)
    FROM Orders
    WHERE Customer_ID=@CustomerID;
    RETURN @Total;
END;
GO

CREATE FUNCTION fn_TotalSpent
(
    @CustomerID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Money DECIMAL(10,2);
    SELECT @Money = ISNULL(SUM(Total_Amount),0)
    FROM Orders
    WHERE Customer_ID=@CustomerID
    AND Order_Status='Completed';
    RETURN @Money;
END;
GO

CREATE FUNCTION fn_AverageRating
(
    @RestaurantID INT
)
RETURNS DECIMAL(3,2)
AS
BEGIN
    DECLARE @Average DECIMAL(3,2);
    SELECT @Average =
        AVG(CAST(RV.Rating AS DECIMAL(3,2)))
    FROM Orders O
    JOIN Review RV
    ON O.Review_ID = RV.Review_ID
    WHERE O.Restaurant_ID=@RestaurantID;
    RETURN ISNULL(@Average,0);
END;
GO

CREATE TRIGGER trg_PreventDeleteMenuItem
ON Menu_Item
INSTEAD OF DELETE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM OrderDetail OD
        JOIN deleted D
            ON OD.Item_ID = D.Item_ID
    )
    BEGIN
        RAISERROR('Cannot delete a menu item that has been ordered.',16,1);
        RETURN;
    END
    DELETE FROM Menu_Item
    WHERE Item_ID IN (SELECT Item_ID FROM deleted);

END;
GO

CREATE TRIGGER trg_UpdatePaymentStatus
ON Orders
AFTER UPDATE
AS
BEGIN
    UPDATE P
    SET Payment_Status='Completed'
    FROM Payment P
    JOIN inserted I
        ON P.Payment_ID = I.Payment_ID
    WHERE I.Order_Status='Completed';

END;
GO

CREATE TRIGGER trg_UpdateOrderTotal
ON OrderDetail
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE O
    SET Total_Amount = ISNULL(T.Total,0)
    FROM Orders O JOIN (
        SELECT
            Order_ID,
            SUM(Quantity * ItemPrice) AS Total
        FROM OrderDetail
        GROUP BY Order_ID
    ) T
    ON O.Order_ID = T.Order_ID
    WHERE O.Order_ID IN (
        SELECT Order_ID FROM inserted
        UNION
        SELECT Order_ID FROM deleted
    );
END;
GO

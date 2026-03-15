

USE master;
GO

-- Đóng tất cả kết nối đến database
DECLARE @kill varchar(8000) = '';
SELECT @kill = @kill + 'kill ' + CONVERT(varchar(5), spid) + ';'
FROM master..sysprocesses
WHERE dbid = db_id('FootballShopDB')
AND spid > 50;

IF LEN(@kill) > 0
BEGIN
    EXEC (@kill);
    PRINT 'Đã đóng tất cả kết nối đến database FootballShopDB';
END
GO

-- Xóa database cũ nếu tồn tại
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'FootballShopDB')
BEGIN
    DROP DATABASE FootballShopDB;
    PRINT 'Database cũ đã được xóa.';
END
GO

-- Tạo database mới
CREATE DATABASE FootballShopDB;
GO

USE FootballShopDB;
GO

-- Tạo Categories table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500) NULL
);
GO

-- Tạo Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(200) NOT NULL,
    CategoryID INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Description NVARCHAR(1000) NULL,
    ImageUrl NVARCHAR(500) NULL,
    Quantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
GO

-- Tạo Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(50) NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(500) NULL,
    Phone NVARCHAR(20) NULL,
    Email NVARCHAR(100) NULL,
    Role NVARCHAR(20) NOT NULL DEFAULT 'User'
);
GO

-- Tạo Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2) NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'pending',
    Address NVARCHAR(500) NULL,
    Phone NVARCHAR(20) NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- Tạo OrderDetails table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

-- Insert Categories
INSERT INTO Categories (CategoryName, Description) VALUES 
(N'Áo CLB', N'Áo thi đấu của các câu lạc bộ bóng đá hàng đầu thế giới'),
(N'Áo ĐTQG', N'Áo thi đấu của các đội tuyển quốc gia'),
(N'Áo Thi Đấu', N'Áo thi đấu không logo, màu sắc đa dạng');
GO

-- Insert Products
INSERT INTO Products (ProductName, CategoryID, Price, Description, ImageUrl, Quantity) VALUES 
-- Áo CLB
(N'Áo Manchester United Home', 1, 450000, N'Áo thi đấu sân nhà Manchester United mùa 2023/24', 'https://i.imgur.com/1A2b3cD.jpg', 50),
(N'Áo Manchester United Away', 1, 450000, N'Áo thi đấu sân khách Manchester United mùa 2023/24', 'https://i.imgur.com/4D5e6fG.jpg', 45),
(N'Áo Liverpool Home', 1, 450000, N'Áo thi đấu sân nhà Liverpool mùa 2023/24', 'https://i.imgur.com/7G8h9iJ.jpg', 60),
(N'Áo Liverpool Away', 1, 450000, N'Áo thi đấu sân khách Liverpool mùa 2023/24', 'https://i.imgur.com/10JkLmN.jpg', 40),
(N'Áo Arsenal Home', 1, 450000, N'Áo thi đấu sân nhà Arsenal mùa 2023/24', 'https://i.imgur.com/OpQrStU.jpg', 55),
(N'Áo Arsenal Away', 1, 450000, N'Áo thi đấu sân khách Arsenal mùa 2023/24', 'https://i.imgur.com/VwXyZaB.jpg', 35),
(N'Áo Chelsea Home', 1, 450000, N'Áo thi đấu sân nhà Chelsea mùa 2023/24', 'https://i.imgur.com/CdEfGhI.jpg', 48),
(N'Áo Chelsea Away', 1, 450000, N'Áo thi đấu sân khách Chelsea mùa 2023/24', 'https://i.imgur.com/JkLmNoP.jpg', 42),
(N'Áo Barcelona Home', 1, 450000, N'Áo thi đấu sân nhà Barcelona mùa 2023/24', 'https://i.imgur.com/QrStUvW.jpg', 52),
(N'Áo Real Madrid Home', 1, 450000, N'Áo thi đấu sân nhà Real Madrid mùa 2023/24', 'https://i.imgur.com/XyZaBcD.jpg', 58),
(N'Áo Juventus Home', 1, 450000, N'Áo thi đấu sân nhà Juventus mùa 2023/24', 'https://i.imgur.com/EfGhIjK.jpg', 38),
(N'Áo PSG Home', 1, 450000, N'Áo thi đấu sân nhà PSG mùa 2023/24', 'https://i.imgur.com/LmNoPqR.jpg', 44),

-- Áo ĐTQG
(N'Áo Việt Nam Home', 2, 350000, N'Áo thi đấu sân nhà đội tuyển Việt Nam', 'https://i.imgur.com/StUvWxY.jpg', 75),
(N'Áo Việt Nam Away', 2, 350000, N'Áo thi đấu sân khách đội tuyển Việt Nam', 'https://i.imgur.com/YzAbCdE.jpg', 65),
(N'Áo Brazil Home', 2, 450000, N'Áo thi đấu sân nhà đội tuyển Brazil', 'https://i.imgur.com/FgHiJkL.jpg', 40),
(N'Áo Argentina Home', 2, 450000, N'Áo thi đấu sân nhà đội tuyển Argentina', 'https://i.imgur.com/MnOpQrS.jpg', 36),
(N'Áo Pháp Home', 2, 450000, N'Áo thi đấu sân nhà đội tuyển Pháp', 'https://i.imgur.com/TuVwXyZ.jpg', 32),
(N'Áo Đức Home', 2, 450000, N'Áo thi đấu sân nhà đội tuyển Đức', 'https://i.imgur.com/AbCdEfG.jpg', 28),
(N'Áo Anh Home', 2, 450000, N'Áo thi đấu sân nhà đội tuyển Anh', 'https://i.imgur.com/HgIjKlM.jpg', 34),

-- Áo Thi Đấu
(N'Áo Thi Đấu Trắng', 3, 299000, N'Áo thi đấu màu trắng không logo', 'https://i.imgur.com/NpQrStU.jpg', 100),
(N'Áo Thi Đấu Đen', 3, 299000, N'Áo thi đấu màu đen không logo', 'https://i.imgur.com/VwXyZaB.jpg', 80),
(N'Áo Thi Đấu Xanh Dương', 3, 299000, N'Áo thi đấu màu xanh dương không logo', 'https://i.imgur.com/CdEfGhI.jpg', 90),
(N'Áo Thi Đầu Đỏ', 3, 299000, N'Áo thi đấu màu đỏ không logo', 'https://i.imgur.com/JkLmNoP.jpg', 85),
(N'Áo Thi Đấu Vàng', 3, 299000, N'Áo thi đấu màu vàng không logo', 'https://i.imgur.com/QrStUvW.jpg', 70);
GO

-- Insert Customers
INSERT INTO Customers (Username, Password, FullName, Address, Phone, Email, Role) VALUES 
('admin', 'admin123', N'Nguyễn Văn Admin', N'123 Nguyễn Huệ, Q.1, TP.HCM', '0901234567', 'admin@footballshop.com', 'Admin'),
('user1', 'user123', N'Trần Văn User1', N'456 Lê Lợi, Q.3, TP.HCM', '0912345678', 'user1@gmail.com', 'User'),
('user2', 'user123', N'Lê Thị User2', N'789 Cách Mạng Tháng 8, Q.10, TP.HCM', '0923456789', 'user2@gmail.com', 'User');
GO

PRINT 'Database FootballShopDB đã được tạo thành công!';
GO

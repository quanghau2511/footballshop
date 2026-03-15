-- CẬP NHẬT TOÀN BỘ HÌNH ẢNH LOCAL
-- Chạy script này để cập nhật tất cả 22 sản phẩm

-- Áo CLB
UPDATE Products SET ImageUrl = 'Images/man-united-home.jpg' WHERE ProductName LIKE N'Manchester United Home%';
UPDATE Products SET ImageUrl = 'Images/man-united-away.jpg' WHERE ProductName LIKE N'Manchester United Away%';
UPDATE Products SET ImageUrl = 'Images/liverpool-home.jpg' WHERE ProductName LIKE N'Liverpool Home%';
UPDATE Products SET ImageUrl = 'Images/liverpool-away.jpg' WHERE ProductName LIKE N'Liverpool Away%';
UPDATE Products SET ImageUrl = 'Images/arsenal-home.jpg' WHERE ProductName LIKE N'Arsenal Home%';
UPDATE Products SET ImageUrl = 'Images/arsenal-away.jpg' WHERE ProductName LIKE N'Arsenal Away%';
UPDATE Products SET ImageUrl = 'Images/chelsea-home.jpg' WHERE ProductName LIKE N'Chelsea Home%';
UPDATE Products SET ImageUrl = 'Images/chelsea-away.jpg' WHERE ProductName LIKE N'Chelsea Away%';
UPDATE Products SET ImageUrl = 'Images/real-madrid-home.jpg' WHERE ProductName LIKE N'Real Madrid%';
UPDATE Products SET ImageUrl = 'Images/barcelona-home.jpg' WHERE ProductName LIKE N'Barcelona%';
UPDATE Products SET ImageUrl = 'Images/juventus-home.jpg' WHERE ProductName LIKE N'Juventus%';

-- Áo ĐTQG
UPDATE Products SET ImageUrl = 'Images/vietnam-home.jpg' WHERE ProductName LIKE N'Việt Nam Home%';
UPDATE Products SET ImageUrl = 'Images/vietnam-away.jpg' WHERE ProductName LIKE N'Việt Nam Away%';
UPDATE Products SET ImageUrl = 'Images/brazil-home.jpg' WHERE ProductName LIKE N'Brazil%';
UPDATE Products SET ImageUrl = 'Images/argentina-home.jpg' WHERE ProductName LIKE N'Argentina%';
UPDATE Products SET ImageUrl = 'Images/france-home.jpg' WHERE ProductName LIKE N'Pháp%';
UPDATE Products SET ImageUrl = 'Images/germany-home.jpg' WHERE ProductName LIKE N'Đức%';
UPDATE Products SET ImageUrl = 'Images/england-home.jpg' WHERE ProductName LIKE N'Anh%';

-- Áo Không Logo
UPDATE Products SET ImageUrl = 'Images/jersey-white.jpg' WHERE ProductName LIKE N'Áo Thi Đấu Trắng%';
UPDATE Products SET ImageUrl = 'Images/jersey-black.jpg' WHERE ProductName LIKE N'Áo Thi Đấu Đen%';
UPDATE Products SET ImageUrl = 'Images/jersey-blue.jpg' WHERE ProductName LIKE N'Áo Thi Đấu Xanh Dương%';
UPDATE Products SET ImageUrl = 'Images/jersey-red.jpg' WHERE ProductName LIKE N'Áo Thi Đấu Đỏ%';
UPDATE Products SET ImageUrl = 'Images/jersey-yellow.jpg' WHERE ProductName LIKE N'Áo Thi Đấu Vàng%';

PRINT 'Đã cập nhật tất cả 22 hình ảnh local!';
GO
SELECT ProductID, ProductName, ImageUrl 
FROM Products 
ORDER BY ProductID;

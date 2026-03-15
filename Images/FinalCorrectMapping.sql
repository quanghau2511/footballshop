-- CẬP NHẬT LẠI MAPPING ĐÚNG SAU KHI ĐỔI TÊN FILE
-- Giờ đây tên file đã đúng với nội dung

-- Áo Manchester United
UPDATE Products SET ImageUrl = 'Images/man-united-home.jpg' WHERE ProductName LIKE N'%Manchester United Home%';
UPDATE Products SET ImageUrl = 'Images/man-united-away.jpg' WHERE ProductName LIKE N'%Manchester United Away%';

-- Áo Liverpool
UPDATE Products SET ImageUrl = 'Images/liverpool-home.jpg' WHERE ProductName LIKE N'%Liverpool Home%';
UPDATE Products SET ImageUrl = 'Images/liverpool-away.jpg' WHERE ProductName LIKE N'%Liverpool Away%';

-- Áo Arsenal
UPDATE Products SET ImageUrl = 'Images/arsenal-home.jpg' WHERE ProductName LIKE N'%Arsenal Home%';
UPDATE Products SET ImageUrl = 'Images/arsenal-away.jpg' WHERE ProductName LIKE N'%Arsenal Away%';

-- Áo Chelsea
UPDATE Products SET ImageUrl = 'Images/chelsea-home.jpg' WHERE ProductName LIKE N'%Chelsea Home%';
UPDATE Products SET ImageUrl = 'Images/chelsea-away.jpg' WHERE ProductName LIKE N'%Chelsea Away%';

-- Áo Real Madrid
UPDATE Products SET ImageUrl = 'Images/real-madrid-home.jpg' WHERE ProductName LIKE N'%Real Madrid%';

-- Áo Barcelona
UPDATE Products SET ImageUrl = 'Images/barcelona-home.jpg' WHERE ProductName LIKE N'%Barcelona%';

-- Áo Juventus
UPDATE Products SET ImageUrl = 'Images/juventus-home.jpg' WHERE ProductName LIKE N'%Juventus%';

-- Áo ĐTQG Việt Nam
UPDATE Products SET ImageUrl = 'Images/vietnam-home.jpg' WHERE ProductName LIKE N'%Việt Nam Home%';
UPDATE Products SET ImageUrl = 'Images/vietnam-away.jpg' WHERE ProductName LIKE N'%Việt Nam Away%';

-- Áo ĐTQG Brazil
UPDATE Products SET ImageUrl = 'Images/brazil-home.jpg' WHERE ProductName LIKE N'%Brazil%';

-- Áo ĐTQG Argentina
UPDATE Products SET ImageUrl = 'Images/argentina-home.jpg' WHERE ProductName LIKE N'%Argentina%';

-- Áo ĐTQG Pháp
UPDATE Products SET ImageUrl = 'Images/france-home.jpg' WHERE ProductName LIKE N'%Pháp%';

-- Áo ĐTQG Đức
UPDATE Products SET ImageUrl = 'Images/germany-home.jpg' WHERE ProductName LIKE N'%Đức%';

-- Áo ĐTQG Anh
UPDATE Products SET ImageUrl = 'Images/england-home.jpg' WHERE ProductName LIKE N'%Anh%';

-- Áo Không Logo
UPDATE Products SET ImageUrl = 'Images/jersey-white.jpg' WHERE ProductName LIKE N'%Trắng%';
UPDATE Products SET ImageUrl = 'Images/jersey-black.jpg' WHERE ProductName LIKE N'%Đen%';
UPDATE Products SET ImageUrl = 'Images/jersey-blue.jpg' WHERE ProductName LIKE N'%Xanh Dương%';
UPDATE Products SET ImageUrl = 'Images/jersey-red.jpg' WHERE ProductName LIKE N'%Đỏ%';
UPDATE Products SET ImageUrl = 'Images/jersey-yellow.jpg' WHERE ProductName LIKE N'%Vàng%';

PRINT 'Đã cập nhật lại mapping đúng với file đã đổi tên!';
GO

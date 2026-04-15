CREATE DATABASE session03_btvn02;
USE session03_btvn02;
CREATE TABLE SHIPPERS (
	ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);
/*
Lỗi 1:
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES('Giao hàng nhanh, '0901234567');
DÒng VALUES thiếu nháy đơn ở giao hàng nhanh, dẫn đến lỗi và không nhận thêm.
*/
-- Sửa 
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES('Giao hàng nhanh', '0901234567');
/*
Lỗi 2:
INSERT INTO SHIPPERS
VALUES ('Viettel Post');
khi không khai báo cột cho dòng INSERT thì mặc định nó sẽ là toàn bộ.
Thêm values như trên dẫn đến lỗi vì lần lượt là id, name, phone => dẫn đến lỗi thêm vì id sẽ không nhận vì đang kiểu INT mà ta chuyền string vô là sai.
và tại sao phone lại NULL vì ta không chuyền giá trị và cx không ép kiểu nên nó sẽ nhận mặc định NULL.
*/
-- Sửa
INSERT INTO SHIPPERS (ShipperName)
VALUES ('Viettel Post');
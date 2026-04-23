create database ShoppingCart_DB;
Use ShoppingCart_DB;

create table CART_ITEMS (
	cartItemID int primary key auto_increment,
    UserID Int,
    ProductID Int,
    Quantity Int,
    AddedDate Datetime default current_timestamp
);

-- Chức năng 1: Add to cart
Insert Into CART_ITEMS (UserID, ProductID, Quantity)
Values (1, 111, 1);

-- Cập nhật số lượng khi khách Add đúng mặt hàng đã có trong giỏ
Update CART_ITEMS
Set Quantity = Quantity + 1
Where UserID = 1 AND ProductID = 111;


-- Chức năng 2: View Cart
Select * 
From CART_ITEMS
Where UserID = 1;

-- Chức năng 3: Update Quantity
Update CART_ITEMS
Set Quantity = 5 
Where UserID = 1 AND ProductID = 111 AND 5 > 0;


-- Chức năng 4: Remove Item
Delete From CART_ITEMS 
Where UserID = 1 AND ProductID = 111;


USE session02;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),  
    Age INT             
);
ALTER TABLE CUSTOMERS 
MODIFY COLUMN Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS 
ADD CONSTRAINT chk_customer_age CHECK (Age > 0);
/* 

1. Cột Email (Thiếu NOT NULL): Bảng ban đầu cho phép cột Email nhận giá trị NULL. Điều này tạo ra "dữ liệu rác" (khách hàng không có email), khiến công cụ gửi thư tự động đọc phải và bị Crash. 
-> Giải pháp: Dùng ALTER TABLE ... MODIFY để ép buộc cột Email phải luôn có dữ liệu (NOT NULL).

2. Cột Age (Thiếu CHECK): Kiểu dữ liệu INT mặc định chấp nhận cả số âm. Việc thiếu điều kiện kiểm tra (Business Rule) khiến hệ thống lọt các giá trị vô lý (ví dụ: -5 tuổi). 
-> Giải pháp: Dùng ALTER TABLE ... ADD CONSTRAINT để kiểm tra CHECK (Age > 0).

* Kết luận: Việc vá lỗi bằng ALTER TABLE giúp nâng cấp cấu trúc bảo vệ bảng mà vẫn giữ nguyên vẹn được tệp dữ liệu khách hàng cũ.
*/
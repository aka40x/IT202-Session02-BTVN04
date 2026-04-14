-- Phân tích:
-- 2 giải pháp:
-- Cách 1: Sửa trực tiếp cột 
-- Cách 2: Tạo cột mới rồi thay thế 
-- Chọn cách 2 vì cách 1 không thể sửa hết tận 2 triệu dữ liệu
-- Câu lệnh sẽ sử dụng: 
ALTER TABLE Users 
	ADD Phone_new VARCHAR(15);

UPDATE Users SET Phone_new = Phone;

ALTER TABLE Users 
	DROP COLUMN Phone;

ALTER TABLE Users 
	CHANGE Phone_new Phone VARCHAR(15);
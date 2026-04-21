-- Bẫy dữ liệu logic WHERE room_id NOT IN (SELECT room_id FROM Bookings)
-- khi dùng cấu trúc này thì nó sẽ hiểu là cái id phòng này không thuộc id khó ngoại của bảng bookings 
-- mô tả theo toán ta có room_id không thuộc { 1, 2, 3, null...}
-- với điều kiện where thì chỉ trả về giá trị nếu là true nhưng đâu nó lại so sánh với null thì nếu so sáng với null thì nó sé trả về không xác định dẫn đến không trả vè kết quả nào


-- Giải pháp khắc phụ này là 
-- WHERE room_id NOT IN (SELECT room_id FROM Bookings WHERE room_id IS NOT NULL)
-- trước khi truy vấn ra pahir kiêm tra luôn nó có phải null không đã và trả về các bản ghi không phải là null

-- Code hoàn chỉnh 

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);


CREATE TABLE Bookings_Room (
    booking_id INT PRIMARY KEY,
    room_id INT,
    customer_name VARCHAR(100),
    booking_date DATE
);

INSERT INTO Rooms (room_id, room_name) VALUES
(101, 'Phòng Standard'),
(102, 'Phòng Superior'),
(103, 'Phòng Deluxe'),
(104, 'Phòng Suite'),
(105, 'Phòng President');

INSERT INTO Bookings_Room (booking_id, room_id, customer_name, booking_date) VALUES
(1, 101, 'Nguyen Van A', '2025-05-01'),
(2, 101, 'Tran Thi B', '2025-06-15'),   
(3, 103, 'Le Van C', '2025-08-20'),   
(4, NULL, 'Khach Vang Lai', '2025-09-10'); 

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
WHERE room_id NOT IN (SELECT room_id FROM Bookings_Room WHERE room_id IS NOT NULL)
/*
Vấn đề nằm ở:
So sánh với NULL (<> NULL) không trả về TRUE hay FALSE, mà là UNKNOWN (theo logic 3 giá trị của SQL)

Khi kết hợp bằng AND:
TRUE AND TRUE AND UNKNOWN → UNKNOWN
Mà WHERE chỉ giữ lại TRUE, còn FALSE và UNKNOWN đều bị loại
=> Kết quả: mọi dòng đều bị loại → trả về 0 rows

*/


/*
Khắc phục dùng : LEFT JOIN + IS NULL

Join Rooms với Bookings
Những room không có booking sẽ có NULL ở phía Bookings

*/

SELECT 
    r.room_id,
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;
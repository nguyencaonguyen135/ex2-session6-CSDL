/* -----------------------------------------------------
   QUERY CŨ (BỊ LỖI ONLY_FULL_GROUP_BY)

   SELECT hotel_id, room_name, MIN(price_per_night)
   FROM Rooms
   GROUP BY hotel_id;

   Vấn đề:
   - GROUP BY hotel_id → mỗi khách sạn chỉ được 1 dòng.
   - Nhưng SELECT thêm room_name → trong 1 khách sạn có nhiều phòng.
   - Database không biết phải chọn room_name nào.
   => MySQL Strict Mode chặn vì dữ liệu mơ hồ (non-deterministic).
----------------------------------------------------- */
-- QUERY ĐÚNG CHUẨN

SELECT 
    hotel_id,                          -- ID khách sạn (dùng để hiển thị danh sách)
    MIN(price_per_night) AS min_price  -- Giá phòng rẻ nhất của khách sạn
FROM Rooms
GROUP BY hotel_id
ORDER BY min_price ASC;
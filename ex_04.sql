-- NOT IN gặp vấn đề với NULL: bất kỳ phần tử NULL trong tập hợp sẽ khiến toàn bộ biểu thức trở thành UNKNOWN.
-- Ví dụ: NOT IN (1,2,NULL) → kết quả không xác định → truy vấn trả về rỗng.
-- Giải pháp: dùng NOT EXISTS để tránh ảnh hưởng của NULL, đảm bảo logic chính xác.

SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);

-- 	Tháng trước, có một đợt hệ thống bị lỗi mạng, sinh ra một vài dòng rác trong bảng Enrollments mà cột course_id bị lưu là NULL. Kết quả là câu truy vấn trên của bạn trả về 0 dòng dữ liệu (Tập hợp rỗng).
-- Marketing không có khóa học nào để chạy Sale và đổ lỗi cho team Tech.
-- Nguyên nhân dẫn đến lỗi này là do khi sử dụng not in nó sẽ trả về giá trị unknown hoặc false nên khiến thoát khỏi lọc và trả về giá trị là 0 
-- Giải pháp tốt hơn ta sử dụng not exists 
-- code 
SELECT * FROM Courses
WHERE id NOT EXISTS  (SELECT course_id FROM Enrollments);

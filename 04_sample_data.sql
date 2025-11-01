-- 1. Thêm thành viên
INSERT INTO Members (full_name, email, phone, date_of_birth, address, status) VALUES
    ('Nguyễn Văn An', 'nguyenvanan@email.com', '0901234567', '1995-05-15', '123 Nguyễn Huệ, TP.HCM', 'active'),
    ('Trần Thị Bình', 'tranthibinh@email.com', '0909876543', '1998-08-20', '456 Lê Lợi, Hà Nội', 'active'),
    ('Lê Chí Bình', 'binhlechi@email.com', '0912345678', '2003-12-10', '789 Trần Hưng Đạo, Đà Nẵng', 'active'),
    ('Phạm Thị Hoa', 'phamthihoa@email.com', '0923456789', '2000-03-25', '321 Hai Bà Trưng, Huế', 'inactive');

-- 2. Thêm tác giả
INSERT INTO Authors (author_name, biography) VALUES
    ('Nguyễn Nhật Ánh', 'Nhà văn nổi tiếng Việt Nam, tác giả nhiều tác phẩm văn học thiếu nhi'),
    ('Tô Hoài', 'Nhà văn lão thành, tác giả cuốn Dế Mèn phiêu lưu ký'),
    ('J.K. Rowling', 'Tác giả bộ truyện Harry Potter nổi tiếng thế giới'),
    ('Haruki Murakami', 'Nhà văn Nhật Bản nổi tiếng với phong cách siêu thực'),
    ('Nguyễn Du', 'Đại thi hào Việt Nam, tác giả Truyện Kiều');

-- 3. Thêm thể loại
INSERT INTO Genres (genre_name, description) VALUES
    ('Văn học Việt Nam', 'Các tác phẩm văn học của tác giả Việt Nam'),
    ('Văn học nước ngoài', 'Các tác phẩm văn học được dịch từ nước ngoài'),
    ('Thiếu nhi', 'Sách dành cho trẻ em và thanh thiếu niên'),
    ('Khoa học viễn tưởng', 'Thể loại văn học khoa học viễn tưởng'),
    ('Tiểu thuyết', 'Thể loại tiểu thuyết'),
    ('Thơ ca', 'Thể loại thơ và ca dao');

-- 4. Thêm sách
INSERT INTO Books (isbn, title, author_id, publication_year, publisher, total_copies, available_copies) VALUES
    ('9786041111111', 'Tôi thấy hoa vàng trên cỏ xanh', 1, 2010, 'NXB Trẻ', 5, 3),
    ('9786041111112', 'Cho tôi xin một vé đi tuổi thơ', 1, 2014, 'NXB Trẻ', 3, 2),
    ('9786041111113', 'Dế Mèn phiêu lưu ký', 2, 1941, 'NXB Kim Đồng', 10, 8),
    ('9780439139595', 'Harry Potter and the Goblet of Fire', 3, 2000, 'Scholastic', 4, 1),
    ('9784087746071', 'Norwegian Wood', 4, 1987, 'Kodansha', 2, 2),
    ('9786041111114', 'Truyện Kiều', 5, 1820, 'NXB Văn học', 15, 12);

-- 5. Thêm liên kết sách - thể loại (Book_Genres)
INSERT INTO Book_Genres (book_id, genre_id) VALUES
    (1, 1),  -- Tôi thấy hoa vàng: Văn học VN
    (1, 5),  -- Tôi thấy hoa vàng: Tiểu thuyết
    (2, 1),  -- Cho tôi xin một vé: Văn học VN
    (2, 3),  -- Cho tôi xin một vé: Thiếu nhi
    (3, 1),  -- Dế Mèn: Văn học VN
    (3, 3),  -- Dế Mèn: Thiếu nhi
    (4, 2),  -- Harry Potter: Văn học nước ngoài
    (4, 4),  -- Harry Potter: Khoa học viễn tưởng
    (5, 2),  -- Norwegian Wood: Văn học nước ngoài
    (5, 5),  -- Norwegian Wood: Tiểu thuyết
    (6, 1),  -- Truyện Kiều: Văn học VN
    (6, 6);  -- Truyện Kiều: Thơ ca

-- 6. Thêm phiếu mượn
INSERT INTO Loans (member_id, book_id, loan_date, due_date, return_date, status) VALUES
    -- Nguyễn Văn An mượn sách
    (1, 1, '2025-01-15', '2025-02-15', NULL, 'borrowed'),
    (1, 4, '2025-01-20', '2025-02-20', NULL, 'borrowed'),
    
    -- Trần Thị Bình mượn và đã trả
    (2, 3, '2025-01-10', '2025-02-10', '2025-02-08', 'returned'),
    (2, 5, '2025-01-25', '2025-02-25', NULL, 'borrowed'),
    
    -- Lê Chí Bình mượn quá hạn
    (3, 1, '2024-12-15', '2025-01-15', NULL, 'overdue'),
    (3, 6, '2025-01-18', '2025-02-18', NULL, 'borrowed');

-- ========================================
-- KIỂM TRA DỮ LIỆU
-- ========================================

-- Đếm số lượng bản ghi trong mỗi bảng
SELECT 'Members' AS table_name, COUNT(*) AS total FROM Members
UNION ALL
SELECT 'Authors', COUNT(*) FROM Authors
UNION ALL
SELECT 'Genres', COUNT(*) FROM Genres
UNION ALL
SELECT 'Books', COUNT(*) FROM Books
UNION ALL
SELECT 'Book_Genres', COUNT(*) FROM Book_Genres
UNION ALL
SELECT 'Loans', COUNT(*) FROM Loans;
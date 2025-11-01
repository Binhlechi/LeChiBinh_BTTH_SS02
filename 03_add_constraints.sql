-- KHÓA NGOẠI CHO BẢNG BOOKS
-- ========================================
ALTER TABLE Books
ADD CONSTRAINT fk_books_author
FOREIGN KEY (author_id) REFERENCES Authors(author_id)
ON DELETE RESTRICT;  -- Không cho xóa tác giả nếu còn sách
-- KHÓA NGOẠI CHO BẢNG BOOK_GENRES
-- ========================================
ALTER TABLE Book_Genres
ADD CONSTRAINT fk_bookgenres_book
FOREIGN KEY (book_id) REFERENCES Books(book_id)
ON DELETE CASCADE;  -- Xóa sách → xóa liên kết thể loại

ALTER TABLE Book_Genres
ADD CONSTRAINT fk_bookgenres_genre
FOREIGN KEY (genre_id) REFERENCES Genres(genre_id)
ON DELETE CASCADE;  -- Xóa thể loại → xóa liên kết
-- KHÓA NGOẠI CHO BẢNG LOANS
-- ========================================
ALTER TABLE Loans
ADD CONSTRAINT fk_loans_member
FOREIGN KEY (member_id) REFERENCES Members(member_id)
ON DELETE RESTRICT;  -- Không cho xóa thành viên nếu còn phiếu mượn

ALTER TABLE Loans
ADD CONSTRAINT fk_loans_book
FOREIGN KEY (book_id) REFERENCES Books(book_id)
ON DELETE RESTRICT;  -- Không cho xóa sách nếu còn phiếu mượn

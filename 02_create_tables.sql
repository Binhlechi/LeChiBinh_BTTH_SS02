-- BẢNG 1: MEMBERS (Thành viên)
-- ========================================
CREATE TABLE Members (
    member_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    date_of_birth DATE,
    address TEXT,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    join_date DATE DEFAULT CURRENT_DATE
);

COMMENT ON TABLE Members IS 'Bảng quản lý thành viên thư viện';
COMMENT ON COLUMN Members.status IS 'Trạng thái: active (hoạt động), inactive (không hoạt động)';

-- ========================================
-- BẢNG 2: AUTHORS (Tác giả)
-- ========================================
CREATE TABLE Authors (
    author_id SERIAL PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL,
    biography TEXT
);

COMMENT ON TABLE Authors IS 'Bảng quản lý tác giả';

-- ========================================
-- BẢNG 3: GENRES (Thể loại)
-- ========================================
CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);
-- BẢNG 4: BOOKS (Sách)
-- ========================================
CREATE TABLE Books (
    book_id SERIAL PRIMARY KEY,
    isbn VARCHAR(13) UNIQUE,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER NOT NULL,
    publication_year INTEGER CHECK (publication_year >= 1000 AND publication_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
    publisher VARCHAR(100),
    total_copies INTEGER NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INTEGER NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
    
    CONSTRAINT chk_available_copies CHECK (available_copies <= total_copies)
);
-- BẢNG 5: BOOK_GENRES (Bảng trung gian N-N)
-- ========================================
CREATE TABLE Book_Genres (
    book_genre_id SERIAL PRIMARY KEY,
    book_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    
    UNIQUE (book_id, genre_id)
);
-- BẢNG 6: LOANS (Phiếu mượn)
-- ========================================
CREATE TABLE Loans (
    loan_id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    loan_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'borrowed' CHECK (status IN ('borrowed', 'returned', 'overdue')),
    
    CONSTRAINT chk_due_date CHECK (due_date > loan_date),
    CONSTRAINT chk_return_date CHECK (return_date IS NULL OR return_date >= loan_date)
);

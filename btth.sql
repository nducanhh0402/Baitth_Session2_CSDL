CREATE DATABASE LibraryManagement;
USE LibraryManagement;
CREATE TABLE BOOK (
    book_id INT AUTO_INCREMENT PRIMARY KEY,        -- Mã sách, tự động tăng
    title VARCHAR(255) NOT NULL,                    -- Tiêu đề sách
    author VARCHAR(100) NOT NULL,                   -- Tác giả
    published_year YEAR,                            -- Năm xuất bản (kiểu YEAR rất tiết kiệm bộ nhớ)
    quantity INT DEFAULT 0 CHECK (quantity >= 0),   -- Số lượng, không được âm
    price DECIMAL(10, 2)                            -- Giá tiền (tối đa 10 chữ số, 2 chữ số thập phân)
);
CREATE TABLE BORROW_BOOKS (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,       -- Mã lượt mượn
    book_id INT NOT NULL,                           -- FK liên kết với bảng BOOK
    borrower_name VARCHAR(100) NOT NULL,            -- Tên người mượn
    borrow_date DATE NOT NULL,                      -- Ngày mượn
    return_date DATE,                               -- Ngày trả (có thể NULL nếu chưa trả)
    status VARCHAR(50) DEFAULT 'Borrowed',          -- Trạng thái: Đang mượn, Đã trả...
    
    -- Thiết lập ràng buộc khóa ngoại
    CONSTRAINT fk_book_borrow FOREIGN KEY (book_id) 
        REFERENCES BOOK(book_id) 
        ON DELETE CASCADE,                          -- Xóa sách thì xóa luôn lịch sử mượn liên quan
        
    -- Ràng buộc logic: Ngày trả phải sau hoặc bằng ngày mượn
    CONSTRAINT chk_dates CHECK (return_date >= borrow_date)
);
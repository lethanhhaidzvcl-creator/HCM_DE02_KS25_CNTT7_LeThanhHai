CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(150) NOT NULL,
    PublishYear INT,
    QuantityAvailable INT DEFAULT 0 CHECK (QuantityAvailable >= 0)
);

CREATE TABLE Reader (
    ReaderID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(20) NOT NULL,
    BirthDate DATE
);

CREATE TABLE Borrow_Card (
    BorrowCardID INT AUTO_INCREMENT PRIMARY KEY,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReaderID INT NOT NULL,
    FOREIGN KEY (ReaderID) REFERENCES Reader(ReaderID)
);

CREATE TABLE Borrow_Detail (
    BorrowCardID INT,
    BookID INT,
    BookCondition ENUM('Mới', 'Cũ') NOT NULL,
    BorrowFee DECIMAL(10,2) DEFAULT 0 CHECK (BorrowFee >= 0),

    PRIMARY KEY (BorrowCardID, BookID),

    FOREIGN KEY (BorrowCardID) REFERENCES Borrow_Card(BorrowCardID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);

ALTER TABLE Reader
ADD Address TEXT;

ALTER TABLE Book
CHANGE PublishYear NamPhatHanh INT;

INSERT INTO Book (Title, Author, NamPhatHanh, QuantityAvailable)
VALUES
('Mắt Biếc', 'Nguyễn Nhật Ánh', 1990, 10),
('Kính Vạn Hoa', 'Nguyễn Nhật Ánh', 1995, 8),
('Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Nguyễn Nhật Ánh', 2010, 12),
('Dế Mèn Phiêu Lưu Ký', 'Tô Hoài', 1941, 7),
('Lão Hạc', 'Nam Cao', 1943, 5);

INSERT INTO Reader (FullName, Email, Phone, BirthDate, Address)
VALUES
('Lê Thanh Hải', 'hai@gmail.com', '0901111111', '2005-01-15', 'Bình Phước'),
('Nguyễn Văn A', 'vana@gmail.com', '0902222222', '2004-03-20', 'TP.HCM'),
('Trần Thị B', NULL, '0903333333', '2003-07-11', 'Đồng Nai'),
('Phạm Văn C', 'phamc@gmail.com', '0904444444', '2002-09-09', 'Hà Nội'),
('Hoàng Thị D', NULL, '0905555555', '2001-12-01', 'Đà Nẵng');

INSERT INTO Borrow_Card (BorrowDate, DueDate, ReaderID)
VALUES
('2026-04-01', '2026-04-10', 1),
('2026-04-02', '2026-04-12', 2),
('2026-04-03', '2026-04-13', 3),
('2026-04-04', '2026-04-14', 4),
('2026-04-05', '2026-04-15', 5);

INSERT INTO Borrow_Detail (BorrowCardID, BookID, BookCondition, BorrowFee)
VALUES
(1, 1, 'Mới', 5000),
(1, 2, 'Cũ', 3000),
(2, 3, 'Mới', 7000),
(3, 4, 'Cũ', 4000),
(4, 5, 'Mới', 6000);

UPDATE Book
SET QuantityAvailable = QuantityAvailable + 5
WHERE Author = 'Nguyễn Nhật Ánh';

DELETE FROM Reader
WHERE Email IS NULL;

DROP TABLE Borrow_Detail;

DROP TABLE Borrow_Card;
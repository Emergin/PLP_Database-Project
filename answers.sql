-- ============================================
-- LIBRARY MANAGEMENT SYSTEM DATABASE
-- ============================================
-- This database manages books, members, authors, and borrowing records
-- Real-world use case: A public or school library system

-- Step 1: Create the main database
-- DROP DATABASE removes existing database (use carefully!)
DROP DATABASE IF EXISTS library_management;

-- CREATE DATABASE makes a new database called 'library_management'
CREATE DATABASE library_management;

-- USE tells MySQL we want to work with this specific database
USE library_management;

-- CREATING TABLES WITH PROPER STRUCTURE

-- Table 1: AUTHORS
-- This stores information about book authors
-- One author can write many books (One-to-Many relationship)
CREATE TABLE authors (
    -- PRIMARY KEY: Unique identifier for each author
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Author's first name - cannot be empty (NOT NULL)
    first_name VARCHAR(50) NOT NULL,
    
    -- Author's last name - cannot be empty
    last_name VARCHAR(50) NOT NULL,
    
    -- Author's birth year - optional field (can be NULL)
    birth_year INT,
    
    -- Author's nationality - optional field
    nationality VARCHAR(50),
    
    -- When this record was created - automatically set to current time
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 2: CATEGORIES
-- This stores different book categories/genres
CREATE TABLE categories (
    -- PRIMARY KEY: Unique identifier for each category
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Category name must be unique (no duplicate categories)
    category_name VARCHAR(100) NOT NULL UNIQUE,
    
    -- Description of the category - optional
    description TEXT,
    
    -- When this record was created
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 3: MEMBERS
-- This stores information about library members who can borrow books
CREATE TABLE members (
    -- PRIMARY KEY: Unique identifier for each member
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Member's first name - required field
    first_name VARCHAR(50) NOT NULL,
    
    -- Member's last name - required field
    last_name VARCHAR(50) NOT NULL,
    
    -- Email address - must be unique (no two members with same email)
    email VARCHAR(100) NOT NULL UNIQUE,
    
    -- Phone number - optional field
    phone VARCHAR(20),
    
    -- Home address - optional field
    address TEXT,
    
    -- When member joined the library
    join_date DATE NOT NULL,
    
    -- Whether member account is active (1 = active, 0 = inactive)
    is_active BOOLEAN DEFAULT TRUE,
    
    -- When this record was created
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 4: BOOKS
-- This is the main table storing all book information
-- Has relationships with authors and categories
CREATE TABLE books (
    -- PRIMARY KEY: Unique identifier for each book
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Book title - required field
    title VARCHAR(200) NOT NULL,
    
    -- ISBN number - unique identifier for books worldwide
    isbn VARCHAR(20) UNIQUE,
    
    -- FOREIGN KEY: Links to authors table
    -- This creates a Many-to-One relationship (many books can have same author)
    author_id INT NOT NULL,
    
    -- FOREIGN KEY: Links to categories table
    -- This creates a Many-to-One relationship (many books can be in same category)
    category_id INT NOT NULL,
    
    -- Publisher name - optional field
    publisher VARCHAR(100),
    
    -- Year the book was published
    publication_year INT,
    
    -- Number of pages in the book
    pages INT,
    
    -- Total copies available in library
    total_copies INT NOT NULL DEFAULT 1,
    
    -- Copies currently available (not borrowed)
    available_copies INT NOT NULL DEFAULT 1,
    
    -- When this record was created
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- FOREIGN KEY CONSTRAINTS
    -- These ensure data integrity by linking to other tables
    FOREIGN KEY (author_id) REFERENCES authors(author_id) 
        ON DELETE RESTRICT,  -- Cannot delete author if they have books
    
    FOREIGN KEY (category_id) REFERENCES categories(category_id) 
        ON DELETE RESTRICT   -- Cannot delete category if it has books
);

-- Table 5: BORROWING RECORDS
-- This tracks which member borrowed which book and when
-- Creates a Many-to-Many relationship between members and books
CREATE TABLE borrowing_records (
    -- PRIMARY KEY: Unique identifier for each borrowing transaction
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- FOREIGN KEY: Which member borrowed the book
    member_id INT NOT NULL,
    
    -- FOREIGN KEY: Which book was borrowed
    book_id INT NOT NULL,
    
    -- Date when book was borrowed
    borrow_date DATE NOT NULL,
    
    -- Date when book should be returned (usually 2 weeks later)
    due_date DATE NOT NULL,
    
    -- Actual date when book was returned (NULL if still borrowed)
    return_date DATE,
    
    -- Fine amount for late return (default 0.00)
    fine_amount DECIMAL(10, 2) DEFAULT 0.00,
    
    -- Status of borrowing (BORROWED, RETURNED, OVERDUE)
    status ENUM('BORROWED', 'RETURNED', 'OVERDUE') DEFAULT 'BORROWED',
    
    -- When this record was created
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- FOREIGN KEY CONSTRAINTS
    FOREIGN KEY (member_id) REFERENCES members(member_id) 
        ON DELETE CASCADE,   -- If member is deleted, remove their borrowing records
    
    FOREIGN KEY (book_id) REFERENCES books(book_id) 
        ON DELETE CASCADE    -- If book is deleted, remove its borrowing records
);

-- Table 6: BOOK_AUTHORS (Junction Table)
-- This handles Many-to-Many relationship between books and authors
-- Some books have multiple authors, some authors write multiple books
CREATE TABLE book_authors (
    -- PRIMARY KEY: Combination of book_id and author_id
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    
    -- The author's role in this book (Author, Co-author, Editor, etc.)
    author_role VARCHAR(50) DEFAULT 'Author',
    
    -- Composite primary key (combination of both IDs must be unique)
    PRIMARY KEY (book_id, author_id),
    
    -- FOREIGN KEY CONSTRAINTS
    FOREIGN KEY (book_id) REFERENCES books(book_id) 
        ON DELETE CASCADE,
    
    FOREIGN KEY (author_id) REFERENCES authors(author_id) 
        ON DELETE CASCADE
);

-- CREATING INDEXES FOR BETTER PERFORMANCE
-- Indexes make searches faster on frequently used columns

-- Index on member email for faster login searches
CREATE INDEX idx_member_email ON members(email);

-- Index on book title for faster book searches
CREATE INDEX idx_book_title ON books(title);

-- Index on ISBN for faster book lookups
CREATE INDEX idx_book_isbn ON books(isbn);

-- Index on borrow_date for faster date-based queries
CREATE INDEX idx_borrow_date ON borrowing_records(borrow_date);

-- Index on member_id and book_id for faster borrowing queries
CREATE INDEX idx_borrowing_member ON borrowing_records(member_id);
CREATE INDEX idx_borrowing_book ON borrowing_records(book_id);

-- ============================================
-- RELATIONSHIP SUMMARY
-- ============================================
-- 1. One-to-Many: One author can write many books (authors -> books)
-- 2. One-to-Many: One category can have many books (categories -> books)  
-- 3. One-to-Many: One member can have many borrowing records (members -> borrowing_records)
-- 4. One-to-Many: One book can have many borrowing records (books -> borrowing_records)
-- 5. Many-to-Many: Books can have multiple authors, authors can write multiple books (book_authors junction table)

-- ============================================
-- CONSTRAINTS SUMMARY
-- ============================================
-- PRIMARY KEY: Each table has a unique identifier
-- FOREIGN KEY: Links between tables to maintain data integrity
-- NOT NULL: Required fields that cannot be empty
-- UNIQUE: Fields that must have unique values (no duplicates)
-- DEFAULT: Automatic values when no value is provided
-- ENUM: Predefined list of acceptable values
-- AUTO_INCREMENT: Automatically generates sequential numbers
   
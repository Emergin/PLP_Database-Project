# Library Management System Database

## 📚 Project Overview

This project is a complete **Library Management System** built using MySQL. It demonstrates a real-world database implementation with proper relational design, constraints, and relationships.

The system manages books, authors, library members, categories, and borrowing transactions - everything needed to run a modern library efficiently.

## 🎯 Assignment Requirements Met

✅ **Real-world use case**: Library Management System  
✅ **Well-structured tables**: 6 normalized tables with clear purposes  
✅ **Proper constraints**: PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE  
✅ **All relationship types**: One-to-One, One-to-Many, Many-to-Many  
✅ **Complete SQL implementation**: Ready to run .sql file  

## 🏗️ Database Architecture

### Tables Structure

| Table Name | Purpose | Key Relationships |
|------------|---------|-------------------|
| `authors` | Store author information | One author → Many books |
| `categories` | Book genres/classifications | One category → Many books |
| `members` | Library member details | One member → Many borrowings |
| `books` | Main book inventory | Links to authors & categories |
| `borrowing_records` | Track borrowing transactions | Links members to books |
| `book_authors` | Junction table for multi-author books | Many-to-Many relationship |

### Entity Relationship Diagram (ERD)
```
AUTHORS (1) -------- (M) BOOKS (M) -------- (M) BORROWING_RECORDS
                           |                        |
                           |                        |
                     (M)   |                        | (M)
                           |                        |
                    CATEGORIES (1)            MEMBERS (1)
                           
                    BOOK_AUTHORS (Junction Table)
                    BOOKS (M) -------- (M) AUTHORS
```

## 🔑 Key Features

### Database Design Patterns
- **Normalization**: Tables follow 3NF to eliminate redundancy
- **Referential Integrity**: Foreign keys maintain data consistency
- **Data Validation**: Constraints prevent invalid data entry
- **Performance Optimization**: Strategic indexes for common queries

### Relationship Types Implemented
1. **One-to-Many**:
   - Author → Books (one author writes multiple books)
   - Category → Books (one category contains multiple books)
   - Member → Borrowing Records (one member has multiple borrowings)

2. **Many-to-Many**:
   - Books ↔ Authors (books can have multiple authors via junction table)

### Constraints Used
- **PRIMARY KEY**: Unique identifiers for all tables
- **FOREIGN KEY**: Links between related tables
- **NOT NULL**: Required fields (names, titles, dates)
- **UNIQUE**: Prevents duplicates (email, ISBN, category names)
- **DEFAULT**: Automatic values (timestamps, status flags)
- **ENUM**: Controlled vocabulary (borrowing status)

## 📋 Installation & Setup

### Prerequisites
- MySQL Server (5.7 or higher)
- MySQL Workbench (optional, for GUI)
- Command line access to MySQL

### Installation Steps

1. **Clone or download** the SQL file
2. **Start MySQL server**
3. **Run the database script**:

```bash
# Method 1: Using MySQL command line
mysql -u username -p < library_management_system.sql

# Method 2: Using MySQL Workbench
# Open MySQL Workbench → File → Run SQL Script → Select the .sql file
```

4. **Verify installation**:
```sql
SHOW DATABASES;
USE library_management;
SHOW TABLES;
```

## 🚀 Usage Examples

### Basic Queries to Test the System

```sql
-- View all tables
SHOW TABLES;

-- Check table structure
DESCRIBE books;
DESCRIBE members;

-- View relationships
SHOW CREATE TABLE books;
SHOW CREATE TABLE borrowing_records;

-- Test indexes
SHOW INDEX FROM books;
```

### Sample Data Operations (Future Enhancement)

```sql
-- Add sample data
INSERT INTO categories (category_name, description) 
VALUES ('Fiction', 'Fictional literature and novels');

INSERT INTO authors (first_name, last_name, birth_year, nationality) 
VALUES ('J.K.', 'Rowling', 1965, 'British');

-- Query examples
SELECT * FROM books WHERE category_id = 1;
SELECT * FROM borrowing_records WHERE status = 'BORROWED';
```

## 📊 Database Statistics

- **Tables**: 6 main tables
- **Relationships**: 8 foreign key constraints
- **Indexes**: 6 performance indexes
- **Constraints**: 15+ data validation rules
- **Data Types**: VARCHAR, INT, DATE, TIMESTAMP, DECIMAL, BOOLEAN, ENUM

## 🔍 Table Details

### Core Tables

**Authors Table**
- Stores author biographical information
- Supports multiple books per author
- Optional fields for birth year and nationality

**Books Table**
- Central table linking authors and categories
- Tracks available vs total copies
- ISBN support for international standards

**Members Table**
- Library member registration
- Email uniqueness for login systems
- Active/inactive status management

**Borrowing Records Table**
- Complete transaction history
- Due date tracking and fine calculations
- Status management (BORROWED, RETURNED, OVERDUE)

### Junction Tables

**Book_Authors Table**
- Handles books with multiple authors
- Supports different author roles (Author, Co-author, Editor)
- Prevents duplicate author-book relationships

## 🛡️ Security Features

- **Data Integrity**: Foreign key constraints prevent orphaned records
- **Input Validation**: NOT NULL and data type constraints
- **Referential Actions**: CASCADE and RESTRICT for safe deletions
- **Unique Constraints**: Prevent duplicate members and categories

## 🚀 Future Enhancements

### Phase 2 Features (Not in current scope)
- Staff/librarian management tables
- Book reservations system
- Digital resources tracking
- Branch/location management
- Advanced reporting views
- Stored procedures for common operations

### Potential Improvements
- Add triggers for automatic fine calculations
- Create views for commonly used queries
- Implement stored procedures for transactions
- Add audit trails for data changes

## 📚 Educational Value

This database demonstrates:

### Database Design Concepts
- **Normalization**: Proper table structure without redundancy
- **Relationships**: Real-world entity connections
- **Constraints**: Data quality and integrity rules
- **Indexing**: Performance optimization strategies

### SQL Skills Covered
- DDL (Data Definition Language): CREATE, ALTER, DROP
- Constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL
- Data Types: Proper selection for different field types
- Relationships: One-to-Many and Many-to-Many implementations

## 🤝 Contributing

This is an educational project. Suggestions for improvements:

1. **Fork** the repository
2. **Create** a feature branch
3. **Add** your enhancements
4. **Test** thoroughly
5. **Submit** a pull request


**Happy Learning! 📚✨**
CREATE DATABASE LBMS;

USE LBMS;

CREATE TABLE Author(
	AuthorID INT PRIMARY KEY,
	FirstName VARCHAR(255),
	LastName VARCHAR(255),
	Biography TEXT
	);

CREATE TABLE Book(
	BookID INT PRIMARY KEY,
	ISBN VARCHAR(20) UNIQUE,
	Title VARCHAR(255),
	Genre VARCHAR(255),
	PublisherID INT
	);

CREATE TABLE Book_Author(
	BookID INT,
	AuthorID INT,
	PRIMARY KEY (BookID, AuthorID),
	FOREIGN KEY (BookID) REFERENCES Book(BookID),
	FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID)
	);

CREATE TABLE Members(
	MemberID INT PRIMARY KEY,
	FirstName VARCHAR(255),
	LastName VARCHAR(255),
	Email VARCHAR(255),
	Phone VARCHAR(255),
	Address VARCHAR(255)
	);

CREATE TABLE Loan(
	LoanID INT PRIMARY KEY,
	BookID INT,
	MemberID INT,
	IssueDate DATE,
	DueDate VARCHAR(255),
	ReturnDate DATE
	FOREIGN KEY (BookID) REFERENCES Book(BookID),
	FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
	);
	
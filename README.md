Library Database Management System
Attached the relational database schema and Table creation..
In this Database 5 tables have been created..
1. Author,
2. Book,
3. Book_Author,
4. Member,
5. LoanTable.
   From this tables, Normalization are achieved..
   Step by step process for Normalization :
       1NF: All attributes are atomic & there are no repeating groups.
       2NF: The table is in 1NF & non-key attributes are fully dependent on the primary key. This is achieved by creating the Author & Member tables to seperate their details from the Book & Loan Tables.
       3NF: The table is in 2NF & there are no transitive dependencies. The Book_Author table handles the many-to-many relationship between Book & Author preventing data duplication.

**Database:** It is an application where data is stored in Tables format. 
A table is a grid: each row is one record and each column is one attribute with a name and a type. 


**SQL (Structured Query Language):** is used to perform operations on the records stored in the database, such as updating records, inserting records, deleting records, creating and modifying database tables, views, etc. SQL is not a database system, but it is a query language


**Types of Databases:**
1. Relational Database (There is a relation between 2 or more tables by using at least 1 common column)
    - EX: MySQL, SQL Server, PostreSQL
2. Non-Relational Database (there is no relation between 2 tables)
    - EX: MangoDB, Hbase


**DESCRIBE** command display the structure of a database table, view, schema and metadata.
- Column Name: The label or identifier for the data field.
- Data Type: The format of the data (e.g., VARCHAR, INT, DATE, FLOAT).
- Nullability: Whether the column is allowed to be empty (YES or NO, or NULL vs. NOT NULL).
- Key Constraints: Whether the column is a Primary Key (PRI), Foreign Key, or has an index (UNI).
- Default Values: Any preset value assigned if none is provided during an insert (DEFAULT).
- Extra Information: Additional attributes like auto_increment


**Keys**
 - A primary key is a column (or set of columns) whose value uniquely identifies each row and is never empty.
- A foreign key is a column whose values must match the primary key of another table; this is how tables are linked.


**CREATE TABLE** statement to define a new table's name, columns, data types, and rules (constraints) in SQL
```SQL
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint,
    column3 datatype constraint
);

```

**SHOW CREATE TABLE <Table_Name>** gives the exact statement is used to create a existing tabel
CONSTRAINT example 
```SQL
CONSTRAINT `fk_payment_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON DELETE RESTRICT ON UPDATE CASCADE,\n  
``` 
- CONSTRAINT fk_payment_customer: Assigns a name to this constraint.
- FOREIGN KEY (customer_id): Specifies that customer_id in the payment table is a foreign key.
- REFERENCES customer(customer_id): Connects it to the customer_id column in the customer table.
- ON DELETE RESTRICT: Prevents deleting a customer if that customer has payment records.
- ON UPDATE CASCADE: If the customer's ID changes, the corresponding customer_id values in the payment table are automatically updated.

<br/>

**Information_schema** is a special, system-defined database schema in SQL that provides metadata about databases, schemas, tables, columns, constraints, indexes, views, and other database objects.
- An INFORMATION_SCHEMA query retrieves information about the database structure itself.
- It does not normally store your application's business data. Instead, it exposes information about the structure and properties of your database.

**INFORMATION_SCHEMA views**
|INFORMATION_SCHEMA view|Purpose|
|---|---|
|TABLES|Lists tables and views|
|COLUMNS|Lists columns and their properties|
|SCHEMATA|Lists available schemas|
|TABLE_CONSTRAINTS|Lists table constraints|
|KEY_COLUMN_USAGE|Identifies columns involved in keys and constraints|
|REFERENTIAL_CONSTRAINTS|Provides foreign-key relationship information|
|VIEWS|Lists views and their definitions, where available|
|ROUTINES|Provides information about stored procedures and functions|
|PARAMETERS|Provides information about routine parameters|
|CHECK_CONSTRAINTS|Provides information about check constraints|


Every column has a data type that controls what it can store. 
|Category |Data Type|Description|
|--- |---|---|
|Numeric |Int |It is used for the integer value/whole numbers|
| |DECIMAL(p,s) |exact numbers with p digits in total, s after the decimal point|
||FLOAT/DOUBLE|approximate numbers|
|String|char(n)|Stores n characters|
||Varchar(n)|text up to n characters|
|specialized string data types|ENUM|allows you to pick only one value from a fixed list|
|specialized string data types|SET|allows you to pick zero, one, or multiple values from a fixed list|
|Date and Time |date|It is used to specify date format YYYY-MM-DD|
||datetime|It is used to specify date and time combination.  YYYY-MM-DD hh:mm:ss:ms|
||Time|It is used to specify the time format. Its format is hh:mm:ss|
||Timestamp|can store timestamp from the current time zone to UTC. Its format is YYYY-MM-DD hh:mm:ss|


- ```<> (Not Equal to)```: is the official ISO/ANSI SQL standard. It works across every SQL database system (PostgreSQL, MySQL, SQL Server, Oracle, SQLite, etc.), making it the safest choice for portable code.

- ```!= (Not Equal to)``` is a non-standard extension. While it is supported by almost all major modern databases, a few older or strict SQL engines may reject it

<br/>

**AND vs OR propority**
```
rating = 'G' OR rating = 'PG' AND rental_rate = 0.99
Evaluated as: rating = 'G' OR (rating = 'PG' AND rental_rate = 0.99)	
All 'G' rated films (regardless of price), PLUS only 'PG' films that cost $0.99.

(rating = 'G' OR rating = 'PG') AND rental_rate = 0.99
Evaluated exactly as written.	
Only films that are rated 'G' or 'PG' AND must also cost exactly $0.99.

The row counts differ because 'AND' has a higher operator precedence than 'OR' in SQL. 
Without parentheses, SQL evaluates the 'AND condition first before evaluating the OR condition'.
```

<br/>

**BETWEEN** operator is inclusive and includes both endpoints.
- ```column BETWEEN A AND B``` behaves identically to writing ```column >= A AND column <= B```. This applies across numbers, text (alphabetical order), and dates
- Datetime columns. If you filter a datetime column using date-only strings (e.g., BETWEEN '2026-01-01' AND '2026-01-31'), SQL interprets the end date as midnight (2026-01-31 00:00:00). Any records from later on January 31st will be excluded
- Negating with ```NOT BETWEEN```. Because BETWEEN includes the endpoints, ```NOT BETWEEN A AND B``` excludes them (acting as column < A OR column > B)
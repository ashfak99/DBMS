-- QUESTION 1
SELECT cust_id, mv_no FROM invoice WHERE cust_id=(SELECT cust_id FROM cust WHERE fname='Ivan');

-- Method 2
SELECT i.cust_id, i.mv_no FROM invoice i INNER JOIN cust c ON i.cust_id = c.cust_id WHERE c.fname='Ivan';

-- QUESTION 2
SELECT CONCAT_WS(' ',c.fname,c.lname) As name, i.mv_no FROM cust c INNER JOIN invoice i ON c.cust_id=i.cust_id;

-- QUESTION 3
SELECT m.title, i.cust_id, m.mv_no FROM invoice i INNER JOIN movie m ON i.mv_no = m.mv_no;

-- QUESTION 4
SELECT m.title, m.type FROM movie m INNER JOIN invoice i ON m.mv_no = i.mv_no INNER JOIN cust c ON i.cust_id = c.cust_id WHERE c.fname = 'Vandana';

-- QUESTION 5
SELECT DISTINCT CONCAT_WS(' ',c.fname, c.lname) as Name FROM cust c INNER JOIN invoice i ON c.cust_id=i.cust_id INNER JOIN movie m ON i.mv_no = m.mv_no WHERE m.type='Drama';

-- QUESTION 6
SELECT CONCAT('This movie taken by ', CONCAT_WS(' ',c.fname,c.lname) , ' is ', m.title,'.') AS movie_info FROM invoice i INNER JOIN cust c ON i.cust_id=c.cust_id INNER JOIN movie m ON i.mv_no=m.mv_no WHERE CAST(m.mv_no AS UNSIGNED) >= 3;

-- QUESTION 7
SELECT CONCAT_WS(' ',c.fname,c.lname) AS Full_Name FROM cust c INNER JOIN invoice i ON c.cust_id=i.cust_id WHERE i.mv_no=9;

-- QUESTION 8
SELECT CONCAT_WS(' ', c.fname, c.lname) AS Name , area FROM cust c INNER JOIN invoice i ON i.cust_id=c.cust_id WHERE i.inv_no='i10';

-- QUESTION 9
SELECT CONCAT_WS(' ',c.fname, c.lname) AS CUSTOMER_NAME, phone_no FROM cust c INNER JOIN invoice i ON c.cust_id=i.cust_id WHERE MONTH(i.issue_date) < 8;

-- QUESTION 10
SELECT m.title FROM movie m INNER JOIN invoice i ON m.mv_no=i.mv_no INNER JOIN cust c ON i.cust_id=c.cust_id WHERE (c.fname='Vandana' OR c.fname='Ivan');

-- QUESTION 11
SELECT m.title, m.mv_no FROM movie m INNER JOIN invoice i ON m.mv_no=i.mv_no;

-- QUESTION 12
SELECT m.type, m.mv_no FROM movie m INNER JOIN invoice i ON m.mv_no=i.mv_no WHERE (i.cust_id='a01' OR i.cust_id='a02');

-- QUESTION 13
SELECT i.cust_id FROM invoice i INNER JOIN movie m ON i.mv_no=m.mv_no WHERE m.star='Tom Cruise';

-- QUESTION 14
SELECT DISTINCT CONCAT_WS(' ',c.fname,c.lname) AS customer_name FROM cust c INNER JOIN invoice i on c.cust_id = i.cust_id;

-- QUESTION 15
SELECT CONCAT_WS(' ', c.fname, c.lname) AS customer_name FROM cust c LEFT JOIN invoice i ON c.cust_id = i.cust_id WHERE i.cust_id IS NULL;
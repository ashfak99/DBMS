CREATE TABLE cust
(
    cust_id VARCHAR(3),
    lname VARCHAR(25),
    fname VARCHAR(25),
    area VARCHAR(2),
    phone_no BIGINT
);

ALTER TABLE cust
ADD CONSTRAINT PRIMARY KEY (cust_id);

---INSERT INTO cust(lname,fname,area) VALUES('Alam','Ashfak','in');

DESC cust;

CREATE TABLE movie
(
    mv_no VARCHAR(2),
    title VARCHAR(25),
    mv_type VARCHAR(20),
    star VARCHAR(25)
);

ALTER TABLE movie
ADD CONSTRAINT PRIMARY KEY (mv_no);

ALTER TABLE movie
ADD price DECIMAL(8,2);

ALTER TABLE movie
DROP COLUMN price;
DESC movie;

CREATE TABLE invoice
(
    inv_id VARCHAR(3),
    mv_no VARCHAR(2),
    cust_id VARCHAR(3),
    issue_date DATE,
    return_date DATE
);

ALTER TABLE invoice
ADD CONSTRAINT PRIMARY KEY (inv_id);

ALTER TABLE invoice
ADD CONSTRAINT fk_inv_cust FOREIGN KEY (cust_id) REFERENCES cust(cust_id);

ALTER TABLE invoice
ADD CONSTRAINT fk_inv_mv 
FOREIGN KEY(mv_no) 
REFERENCES movie(mv_no);

DESC invoice;

show TABLES;

INSERT INTO cust VALUES
('a01','Boyross','Ivan','sa',61225467),
('a02','Saitwal','Vandana','mu',5560379),
('a03','Jaguste','Pramada','da',4563891),
('a04','Navindgi','Basu','ba',6125401),
('a05','Sreedharan','Ravi','va',NULL),
('a06',NULL,'Rukmini','gh',5125274);

INSERT INTO movie VALUES
('1','Vengeance Bloody','Action','Jackie Chan',180.05),
('2','The Firm','Thriller','Tom Cruise',200.00),
('3','Pretty Woman','Romance','Richard Gere',150.55),
('4','Home Alone','Comedy','Macaulay Culkin',150.00),
('5','The Fugitive','Thriller','Harrison Ford',200.00),
('6','Coma','Suspense','Michel Douglas',100.00),
('7','Dracula','Horror','Gary Oldman',150.25),
('8','Quick Change','Comedy','Bill Murray',100.00),
('9','Gone with the Wind','Drama','Clark Gable',200.00),
('10','Carry On Doctor','Comedy','Leslie Phillips',100.00);


INSERT INTO invoice VALUES
('i01','4','a01','1993-07-23','1993-07-25'),
('i02','3','a02','1993-08-12','1993-08-15'),
('i03','1','a02','1993-08-15','1993-08-18'),
('i04','6','a03','1993-09-10','1993-09-12'),
('i05','7','a04','1993-08-05','1993-08-08'),
('i06','2','a06','1993-09-18','1993-09-21'),
('i07','9','a05','1993-07-07','1993-07-10'),
('i08','9','a01','1993-08-11','1993-08-14'),
('i09','5','a03','1993-07-06','1993-07-07'),
('i10','8','a06','1993-09-03','1993-09-06');

SELECT * FROM cust;

SELECT * FROM movie;

SELECT * FROM invoice;

UPDATE cust
SET phone_no=466389
WHERE fname='Pramada';

UPDATE invoice
SET issue_date='1993-04-24'
WHERE cust_id='a01';

UPDATE movie
SET price=250.00
WHERE title="Gone with the Wind";

UPDATE invoice
SET return_date='1993-08-16'
WHERE INV_ID='i08';

UPDATE cust
SET area='vs'
WHERE cust_id='a05';

SELECT CONCAT_WS(' ',fname,lname) AS name FROM cust;

SELECT * FROM cust;

select fname, area from cust;

select DISTINCT mv_type from movie ORDER BY mv_type ASC;

SELECT inv_id, cust_id, mv_no FROM invoice;

SELECT CONCAT_WS(' ',fname,lname) FROM cust
WHERE LOWER(fname) REGEXP '^.[a]';

SELECT CONCAT_WS(' ',fname,lname)
FROM cust
WHERE LOWER(lname) REGEXP '^[sj]';

SELECT fname,area FROM cust
WHERE LOWER(area) REGEXP '^.[a]';
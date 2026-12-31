--Confirm there are no duplicate customer IDs.
SELECT customer_id, full_name, count (*) FROM clean_customer
GROUP BY customer_id, full_name
HAVING COUNT(*) > 1;
--THERE ARE 16 DUPLICATE ROWS FOUND(CREATED NEW TABLE)
CREATE TABLE clean_customers_backup AS SELECT * FROM clean_customer;

--DELETE ALL DUPLICATE CUSTOMER ID 
DELETE FROM clean_customer a
USING clean_customer b
WHERE a.customer_id = b.customer_id                      select*from clean_customer;
  AND a.ctid > b.ctid;
  -- ** ctid is Postgres's hidden unique row number, so it can tell two identical-looking rows apart.

--Confirm State has only 2-letter codes.
SELECT state from clean_customer;

SELECT customer_id, state
FROM clean_customer
WHERE state is null or
    LENGTH(state) <> 2;

UPDATE clean_customer
SET state = CASE state
  WHEN 'Florida'        THEN 'fl'
  WHEN 'COLORADO'       THEN 'CO'
  WHEN 'FLORIDA'        THEN 'FL'
  WHEN 'IOWA'           THEN 'IA'
  WHEN 'MINNESOTA'      THEN 'MN'
  WHEN 'NORTH CAROLINA' THEN 'NC'
  WHEN 'NEVADA'         THEN 'NV'
  WHEN 'OREGON'         THEN 'OR'
  WHEN 'UTAH'           THEN 'UT'
  WHEN 'WASHINGTON'     THEN 'WA'
 ELSE state
   END;

SELECT table_name, column_name, data_type
FROM information_schema.column`s
WHERE table_name LIKE 'clean_`%'
  AND (
       (column_name LIKE '%date%'   AND data_type <> 'date')
    OR (column_name LIKE '%amount%' AND data_type <> 'numeric')
    OR (column_name LIKE '%charge%' AND data_type <> 'numeric')
  );

--Count the total rows in each table.
SELECT COUNT(*)
    FROM raw_customer;
--Total rows in raw_customer 468	

SELECT COUNT(*)
    FROM raw_billing;
--Total rows in raw_customer 1851

SELECT COUNT(*)
     FROM raw_services;
--Total rows in raw_customer 817

SELECT COUNT(*)
    FROM raw_tickets;
--Total rows in raw_customer 700
=================================================
--Check for duplicate Customer IDs.
SELECT customer_id, COUNT(*) AS total
FROM raw_customer
GROUP BY customer_id
HAVING COUNT(*) > 1;
--Look at the distinct values in State, Account Status, Service Type, Payment Method, Priority and Channel.
SELECT DISTINCT  State, account_status
FROM raw_customer;

SELECT DISTINCT service_type as unique_services FROM raw_services;

SELECT DISTINCT priority, channel FROM raw_tickets;

SELECT DISTINCT payment_method from raw_billing;

--Count the NULL or blank values in each column.


SELECT COUNT(*) FROM raw_customer
WHERE customer_id IS NULL or TRIM(customer_id)= '';
SELECT COUNT(*) FROM raw_customer
WHERE full_name IS NULL OR TRIM(full_name) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE email IS NULL OR TRIM(email) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE phone IS NULL OR TRIM(phone) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE adress IS NULL OR TRIM = ' ';
SELECT COUNT(*) FROM raw_customer|
WHERE address IS NULL OR TRIM(address) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE city IS NULL OR TRIM(city) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE state IS NULL OR TRIM(state) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE zip IS NULL OR TRIM(zip) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE sign_up_date IS NULL OR TRIM(sign_up_date) = ' ';
SELECT COUNT(*) FROM raw_customer
WHERE account_status IS NULL OR TRIM(account_status) = ' ';

--raw_billing NULL AND TRIM 

SELECT
  COUNT(*) FILTER (WHERE invoice_id IS NULL OR TRIM(invoice_id) = '') AS invoice_id, 
  COUNT(*) FILTER (WHERE customer_id IS NULL OR TRIM(customer_id) = '') AS cust_id, 
  COUNT(*) FILTER (WHERE billing_month IS NULL OR TRIM(billing_month)= '') AS bill_raw,
  COUNT(*) FILTER (WHERE amount_billed IS NULL OR TRIM(amount_billed) = '')AS amount_bill,
  COUNT(*) FILTER (WHERE amount_paid IS NULL OR TRIM(amount_paid) = '') AS amount_paid,
  COUNT(*) FILTER (WHERE due_date IS NULL OR TRIM(payment_date) = '')AS apyment_date,
  COUNT(*) FILTER (WHERE payment_method IS NULL OR TRIM(payment_method) = '')payment_method,
  COUNT(*) FILTER (WHERE payment_status IS NULL OR TRIM (payment_method) = '')AS payment_status
 FROM raw_billing;




SELECT 
 COUNT(*) FILTER (WHERE ticket_id IS NULL OR TRIM(ticket_id) = '') AS tick_id
 COUNT (*) FILTER (WHERE customer_id IS NULL OR TRIM(customer_id) = '') AS cust_id,
 COUNT(*) FILTER (WHERE channel IS NULL OR TRIM(channel) = '') AS channel,
 COUNT(*) FILTER (WHERE isuue_categogy IS NULL OR TRIM(issue_categogy) = '') AS issue_category,
 COUNT (*) FILTER (WHERE priority is null or trim(priotity) = '') AS priority
 COUNT(*) FILTER (WHERE create_at IS NULL OR TRIM(create_at) = '') AS create_at 
 COUNT(*) FILTER (WHERE closed_at IS NULL OR TRIM (closed_at)= '') AS closed_at
 COUNT (*) filter (WHERE resolution IS NULL OR TRIM(resolution) = '') AS resolution 
 COUNT(*) filter (WHERE agent_name IS NULL OR TRIM(agent_name) = '') AS agent_name
 COUNT(*) FILTER (WHERE csat IS NULL OR  TRIM(cast) = '') AS cast,
 COUNT(*) FILTER (WHERE handle_time_mins IS NULL OR TRIM(handle_time_mins) = '') AS han


SELECT*FROM raw_services;
--NULL AND TRIM in raw_service.
SELECT
 COUNT(*) FILTER (WHERE service_id IS NULL OR TRIM(service_id) = '') AS service_id,
 COUNT(*) FILTER (WHERE customer_id IS NULL OR TRIM(customer_id)='') AS cust_id,
 COUNT(*) FILTER (WHERE service_type IS NULL OR TRIM(service_type)='') AS service_type,
 COUNT(*) FILTER (WHERE plan_name IS NULL OR TRIM(plan_name)='') AS plan_name,
 COUNT(*) FILTER (WHERE montly_charges IS NULL OR TRIM (montly_charges)='') AS montly_charges,
 COUNT(*) FILTER (WHERE contract_term_months IS NULL OR TRIM(contract_term_months)= '') AS contract_months,
  COUNT(*) FILTER (WHERE service_start_date IS NULL OR TRIM(service_start_date::text) = '') AS service_start,
 COUNT(*) FILTER (WHERE service_end_date IS NULL OR TRIM (service_end_date::text)= '') AS service_end
 FROM raw_services;
 


--Check for wrong ZIP lengths.
SELECT zip FROM raw_customer
WHERE  LENGTH (trim(zip::text)) <>5;

--Check for invalid email address 
SELECT email FROM raw_customer
WHERE email NOT LIKE '%@%.%'
OR email is null 
OR TRIM(email)= '';
 

 -- How it works
- % matches any characters.
- %@%.%'
NOT LIKE looks for an @ followed by a dot.
- NOT LIKE finds emails that don't match.
- IS NULL finds missing values.

--Check for invalidand phone numbers.
SELECT phone FROM raw_customers
WHERE phone IS NOT NULL
ORDER BY LENGTH(phone)
LIMIT 20;


--Look for odd values: negative or zero charges, very large charges. 
WHERE NULLIF( TRIM(REPLACE(REPLACE(montly_charges, '$', ''), 'USD', '')),'')::numeric <= 0
OR NULLIF(TRIM(REPLACE(REPLACE(montly_charges, '$', ''), 'USD', '')),'')::numeric > 500;

--CSAT  N/A 
SELECT *
FROM raw_tickets
WHERE TRIM(csat) = 'N/A';

--Check for services whose customer does not exist 

SELECT * FROM raw_customer AS s
 LEFT JOIN raw_services AS c
 ON s.customer_id = c.customer_id
 WHERE c.customer_id IS NULL;

clean_customer data 

UPDATE clean_customer
SET email = LOWER(TRIM(email));


UPDATE clean_customer
SET full_name = INITCAP(TRIM(full_name));

UPDATE clean_customer
SET state = UPPER(TRIM(state));

UPDATE clean_customer
SET account_status = INITCAP(TRIM(account_status));

--CLEAN_SERVICES

UPDATE clean_services
SET service_type = INITCAP(TRIM(service_type));

UPDATE clean_services
SET plan_name = TRIM(plan_name);

UPDATE clean_services
SET montly_charges = TRIM(REPLACE(REPLACE(montly_charges, '$', ''), 'USD', '')
);

UPDATE clean_services
SET service_type = INITCAP(service_type);

UPDATE clean_services
SET service_type = INITCAP(plan_name);      SELECT*FROM clean_services;

--CLEAN_TICKETS

SELECT*FROM Clean_tickets;
update clean_tickets
SET issue_category = INITCAP(issue_category);

Update clean_tickets
SET priority = INITCAP(priority);
UPDATE clean_tickets
SET csat = NULL
WHERE csat = 'N/A';

UPDATE clean_tickets
SET handle_time_mins = NULL
WHERE handle_time_mins = '-1.0';

-- clean_billing
SELECT*FROM clean_billing; 

UPDATE clean_billing
SET payment_date = TO_DATE(payment_date, 'MM, DD, YYYY')
WHERE payment_date LIKE '10-jul-26';

--(copied)
UPDATE clean_billing
SET payment_date = TO_CHAR(TO_DATE(payment_date, 'DD-Mon-YY'), 'MM/DD/YYYY')
WHERE payment_date ~ '^[0-9]{1,2}-[A-Za-z]{3}-[0-9]{2}$';


=========================================================================
----Validate**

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
FROM information_schema.columns
WHERE table_name LIKE 'clean_%'
  AND (
       (column_name LIKE '%date%'   AND data_type <> 'date')
    OR (column_name LIKE '%amount%' AND data_type <> 'numeric')
    OR (column_name LIKE '%charge%' AND data_type <> 'numeric')
  );
all amounts are numbers.
UPDATE clean_billing
SET amount_billed = REPLACE(REPLACE(amount_billed, '$', ''), ',', '');

UPDATE clean_billing
SET amount_paid = REPLACE(REPLACE(amount_paid, '$', ''), ',', '');

select*FROM clean_billing;

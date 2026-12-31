--Clean the data (create new tables)
CREATE TABLE clean_customer AS
SELECT * FROM raw_customer;

CREATE TABLE clean_services AS
SELECT * FROM raw_services;

CREATE TABLE clean_billing AS
SELECT * FROM raw_billing;

CREATE TABLE clean_tickets AS
SELECT * FROM raw_tickets;

SELECT*FROM clean_customer;
SELECT*FROM clean_billing;
SELECT*FROM Clean_tickets;
SELECT*FROM clean_services;

--clean_customer data 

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


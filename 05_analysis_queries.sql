SELECT*FROM clean_customer;
SELECT*FROM clean_billing;
SELECT*FROM Clean_tickets;
SELECT*FROM clean_services;

	   SELECT c.state,
       s.service_type,
       SUM(s.montly_charges) AS revenue 
FROM clean_services s
JOIN clean_customer c ON s.customer_id = c.customer_id
WHERE s.service_end_date IS NULL
GROUP BY c.state, s.service_type
ORDER BY c.state, s.service_type;


--how many customers have Internet only, Internet+Phone, Internet+DIRECTV, or all three.


SELECT*FROM raw_customer;
SELECT*FROM raw_billing;
SELECT*FROM raw_tickets;
SELECT*FROM raw_services;


-- Which service type has the most customers
SELECT service_type, COUNT(DISTINCT customer_id) AS customer_count
FROM raw_services
GROUP BY service_type
ORDER BY customer_count DESC
LIMIT 1;

--What is the average monthly charge for each service type
SELECT
    service_type,
    AVG(REPLACE(REPLACE(UPPER(montly_charges), '$', ''), 'USD', '')::numeric) AS average_charge
FROM raw_services
GROUP BY service_type;

--top issue categories, average handle time, and CSAT by channel and agent.

SELECT issue_category,
       COUNT(*) AS tickets,
       ROUND(AVG(handle_time_mins::numeric), 1) AS avg_handle_time,
       ROUND(AVG(TRIM(csat)::numeric), 2) AS avg_csat
FROM clean_tickets
GROUP BY issue_category
ORDER BY tickets DESC
LIMIT 5;

select*from clean_tickets;


--MRR stands for Monthly Recurring Revenue. It is the total amount of money a company earns every month from its ongoing subscriptions or services.
SELECT s.service_type, SUM(s.montly_charges) AS mrr
FROM clean_services s
JOIN clean_customer c ON s.customer_id = c.customer_id
WHERE s.service_end_date IS NULL
GROUP BY  s.service_type;

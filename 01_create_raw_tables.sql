--TABLE1--
CREATE TABLE raw_customer (
          customerid TEXT,
		  fullname TEXT,
		  email TEXT,
		  phone TEXT,
		  address TEXT,
		  city VARCHAR(20),
		  state VARCHAR(50),
		  zip TEXT,
		  signupdate TEXT,
		  accountstatus VARCHAR(50)
);


SELECT * FROM raw_customer;

--Table2--
CREATE TABLE raw_services(
        Serviceid TEXT,
		Customerid TEXT,
		Servicetype VARCHAR(50),
		Planname VARCHAR(50),
		Montlycharges TEXT,
		ContractTermMonths TEXT,
		ServiceStartDate date,
		ServiceEndDate DATE
		);
		
SELECT*FROM raw_services;		
--Table3--
CREATE TABLE raw_tickets(
    ticketid TEXT,
	customerid TEXT,
	channel VARCHAR(50),
	issuecategory VARCHAR(50),
	priority TEXT,
	createdat TEXT,
	closedat TEXT,
	resolution VARCHAR(50),
	agentname VARCHAR(50),
	csat TEXT,
	handletimemins TEXT
	);

DROP TABLE IF EXISTS raw_tickets;

SELECT * FROM raw_tickets;

--Table4--
CREATE TABLE raw_billing(
            invoiceID text,
			customerid TEXT,
			billingmonth TEXT,
			amountbilled TEXT,
			amountpaid TEXT,
			duedate TEXT,
			paymentdate TEXT,
			paymentmethod TEXT,
			paymentstatus TEXT
			);

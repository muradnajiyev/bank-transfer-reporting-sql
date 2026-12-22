--Bank Transfer Reporting System - Project (Not Full Yet)
--Author - Murad Najiyev

--Creating Tables :

CREATE TABLE currencies (
    currency_code VARCHAR2(3),
    currency_name VARCHAR2(50) NOT NULL,
    currency_symbol VARCHAR2(5),
    is_active NUMBER(1) DEFAULT 1 NOT NULL,

    CONSTRAINT pk_currencies
    PRIMARY KEY (currency_code),

    CONSTRAINT chk_currency_active
    CHECK (is_active IN (0, 1))
);


CREATE TABLE branches (
    branch_id NUMBER GENERATED ALWAYS AS IDENTITY,
    branch_code VARCHAR2(10) NOT NULL,
    branch_name VARCHAR2(100) NOT NULL,
    city VARCHAR2(50) NOT NULL,
    
    CONSTRAINT pk_branches PRIMARY KEY (branch_id),
    
    CONSTRAINT uq_branch_code UNIQUE (branch_code)
);


CREATE TABLE customers (
    customer_id NUMBER GENERATED ALWAYS AS IDENTITY,
    full_name VARCHAR2(150) NOT NULL,
    customer_type VARCHAR2(20) NOT NULL,
    citizenship VARCHAR2(50) NOT NULL,
    transfer_limit NUMBER(15,2) NOT NULL,
    limit_currency_code VARCHAR2(3) NOT NULL,
    
    CONSTRAINT pk_customers
    PRIMARY KEY (customer_id),
    
    CONSTRAINT chk_customer_type
    CHECK (customer_type IN ('INDIVIDUAL', 'LEGAL_ENTITY')),
    
    CONSTRAINT chk_transfer_limit
    CHECK (transfer_limit >= 0),
    
    CONSTRAINT fk_customer_currency
    FOREIGN KEY (limit_currency_code)
    REFERENCES currencies(currency_code)
);


CREATE TABLE exchange_rates (
    currency_code VARCHAR2(3) NOT NULL,
    rate_date DATE NOT NULL,
    rate_to_azn NUMBER(15,6) NOT NULL,
    CONSTRAINT pk_exchange_rates
    PRIMARY KEY (currency_code, rate_date),
    
    CONSTRAINT fk_exchange_currency
    FOREIGN KEY (currency_code)
    REFERENCES currencies(currency_code),

    CONSTRAINT chk_exchange_rate
    CHECK (rate_to_azn > 0)
);


CREATE TABLE transfers (
    transfer_id NUMBER GENERATED ALWAYS AS IDENTITY,
    customer_id NUMBER NOT NULL,
    branch_id NUMBER NOT NULL,
    currency_code VARCHAR2(3) NOT NULL,
    amount NUMBER(15,2) NOT NULL,
    transfer_date DATE DEFAULT SYSDATE NOT NULL,
    transfer_status VARCHAR2(20) DEFAULT 'COMPLETED' NOT NULL,

    CONSTRAINT pk_transfers PRIMARY KEY (transfer_id),

    CONSTRAINT fk_transfer_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CONSTRAINT fk_transfer_branch
    FOREIGN KEY (branch_id)
    REFERENCES branches(branch_id),

    CONSTRAINT fk_transfer_currency
    FOREIGN KEY (currency_code)
    REFERENCES currencies(currency_code),

    CONSTRAINT chk_transfer_amount
    CHECK (amount > 0),

    CONSTRAINT chk_transfer_status
    CHECK (transfer_status IN ('COMPLETED', 'PENDING', 'FAILED'))
);



--Inserts :

INSERT ALL
    INTO currencies VALUES ('AZN', 'Azerbaijani Manat', '₼', 1)
    INTO currencies VALUES ('USD', 'US Dollar', '$', 1)
    INTO currencies VALUES ('EUR', 'Euro', '€', 1)
    INTO currencies VALUES ('TRY', 'Turkish Lira', '₺', 1)
    INTO currencies VALUES ('GBP', 'British Pound', '£', 1)
    INTO currencies VALUES ('RUB', 'Russian Ruble', '₽', 1)
SELECT 1 FROM dual;


INSERT INTO branches (branch_code, branch_name, city)
SELECT 'BAK001', 'Baku Central Branch', 'Baku' FROM dual
UNION ALL
SELECT 'BAK002', 'Nizami Branch', 'Baku' FROM dual
UNION ALL
SELECT 'GNC001', 'Ganja Branch', 'Ganja' FROM dual
UNION ALL
SELECT 'SUM001', 'Sumgait Branch', 'Sumgait' FROM dual
UNION ALL
SELECT 'BAK003', '28 May Branch', 'Baku' FROM dual;




INSERT INTO customers
(full_name, customer_type, citizenship, transfer_limit, limit_currency_code)
SELECT 'Murad Aliyev', 'INDIVIDUAL', 'Azerbaijan', 10000, 'AZN' FROM dual
UNION ALL
SELECT 'Leyla Mammadova', 'INDIVIDUAL', 'Azerbaijan', 15000, 'AZN' FROM dual
UNION ALL
SELECT 'John Smith', 'INDIVIDUAL', 'United Kingdom', 5000, 'USD' FROM dual
UNION ALL
SELECT 'Anna Ivanova', 'INDIVIDUAL', 'Russia', 7000, 'USD' FROM dual
UNION ALL
SELECT 'Mehmet Yilmaz', 'INDIVIDUAL', 'Turkey', 200000, 'TRY' FROM dual
UNION ALL
SELECT 'Caspian Logistics LLC', 'LEGAL_ENTITY', 'Azerbaijan', 100000, 'AZN' FROM dual
UNION ALL
SELECT 'Baku Trade LLC', 'LEGAL_ENTITY', 'Azerbaijan', 75000, 'AZN' FROM dual
UNION ALL
SELECT 'Global Export Ltd', 'LEGAL_ENTITY', 'United Kingdom', 50000, 'USD' FROM dual
UNION ALL
SELECT 'Istanbul Group AS', 'LEGAL_ENTITY', 'Turkey', 500000, 'TRY' FROM dual
UNION ALL
SELECT 'Nordic Solutions AB', 'LEGAL_ENTITY', 'Sweden', 30000, 'EUR' FROM dual;

COMMIT;



INSERT ALL
    INTO exchange_rates VALUES ('AZN', DATE '2026-12-20', 1)
    INTO exchange_rates VALUES ('USD', DATE '2026-12-20', 1.70)
    INTO exchange_rates VALUES ('EUR', DATE '2026-12-20', 1.98)
    INTO exchange_rates VALUES ('TRY', DATE '2026-12-20', 0.039)
    INTO exchange_rates VALUES ('GBP', DATE '2026-12-20', 2.25)
    INTO exchange_rates VALUES ('RUB', DATE '2026-12-20', 0.017)

    INTO exchange_rates VALUES ('AZN', DATE '2026-12-21', 1)
    INTO exchange_rates VALUES ('USD', DATE '2026-12-21', 1.71)
    INTO exchange_rates VALUES ('EUR', DATE '2026-12-21', 1.99)
    INTO exchange_rates VALUES ('TRY', DATE '2026-12-21', 0.0395)
    INTO exchange_rates VALUES ('GBP', DATE '2026-12-21', 2.26)
    INTO exchange_rates VALUES ('RUB', DATE '2026-12-21', 0.0171)

    INTO exchange_rates VALUES ('AZN', DATE '2026-12-22', 1)
    INTO exchange_rates VALUES ('USD', DATE '2026-12-22', 1.72)
    INTO exchange_rates VALUES ('EUR', DATE '2026-12-22', 2.00)
    INTO exchange_rates VALUES ('TRY', DATE '2026-12-22', 0.040)
    INTO exchange_rates VALUES ('RUB', DATE '2026-12-22', 0.0172)

    INTO exchange_rates VALUES ('AZN', DATE '2026-12-23', 1)
    INTO exchange_rates VALUES ('USD', DATE '2026-12-23', 1.73)
    INTO exchange_rates VALUES ('EUR', DATE '2026-12-23', 2.01)
    INTO exchange_rates VALUES ('TRY', DATE '2026-12-23', 0.0405)
    INTO exchange_rates VALUES ('GBP', DATE '2026-12-23', 2.27)

    INTO exchange_rates VALUES ('AZN', DATE '2026-12-24', 1)
    INTO exchange_rates VALUES ('USD', DATE '2026-12-24', 1.74)
    INTO exchange_rates VALUES ('EUR', DATE '2026-12-24', 2.02)
    INTO exchange_rates VALUES ('TRY', DATE '2026-12-24', 0.041)
    INTO exchange_rates VALUES ('GBP', DATE '2026-12-24', 2.28)
    INTO exchange_rates VALUES ('RUB', DATE '2026-12-24', 0.0173)
SELECT 1 FROM dual;


INSERT INTO transfers
(customer_id, branch_id, currency_code, amount, transfer_date, transfer_status)
SELECT 3, 4, 'AZN', 2500, DATE '2026-12-20', 'COMPLETED' FROM dual
UNION ALL
SELECT 3, 5, 'USD', 500, DATE '2026-12-20', 'COMPLETED' FROM dual
UNION ALL
SELECT 4, 4, 'EUR', 1000, DATE '2026-12-21', 'COMPLETED' FROM dual
UNION ALL
SELECT 4, 6, 'AZN', 3000, DATE '2026-12-21', 'PENDING' FROM dual
UNION ALL
SELECT 5, 5, 'USD', 1200, DATE '2026-12-22', 'COMPLETED' FROM dual
UNION ALL
SELECT 6, 6, 'RUB', 50000, DATE '2026-12-23', 'COMPLETED' FROM dual
UNION ALL
SELECT 7, 7, 'TRY', 10000, DATE '2026-12-24', 'COMPLETED' FROM dual
UNION ALL
SELECT 8, 4, 'AZN', 25000, DATE '2026-12-20', 'COMPLETED' FROM dual
UNION ALL
SELECT 8, 5, 'USD', 10000, DATE '2026-12-21', 'COMPLETED' FROM dual
UNION ALL
SELECT 9, 6, 'EUR', 15000, DATE '2026-12-22', 'COMPLETED' FROM dual
UNION ALL
SELECT 9, 4, 'AZN', 20000, DATE '2026-12-23', 'COMPLETED' FROM dual
UNION ALL
SELECT 10, 7, 'GBP', 5000, DATE '2026-12-22', 'COMPLETED' FROM dual
UNION ALL
SELECT 10, 8, 'USD', 8000, DATE '2026-12-24', 'FAILED' FROM dual
UNION ALL
SELECT 11, 5, 'TRY', 100000, DATE '2026-12-23', 'COMPLETED' FROM dual
UNION ALL
SELECT 12, 8, 'EUR', 12000, DATE '2026-12-24', 'COMPLETED' FROM dual
UNION ALL
SELECT 5, 4, 'USD', 750, DATE '2026-12-21', 'COMPLETED' FROM dual
UNION ALL
SELECT 6, 5, 'RUB', 30000, DATE '2026-12-23', 'COMPLETED' FROM dual
UNION ALL
SELECT 7, 6, 'TRY', 25000, DATE '2026-12-22', 'PENDING' FROM dual
UNION ALL
SELECT 12, 7, 'EUR', 5000, DATE '2026-12-20', 'COMPLETED' FROM dual
UNION ALL
SELECT 8, 8, 'USD', 15000, DATE '2026-12-24', 'COMPLETED' FROM dual;

COMMIT;



--Ümumi transfer hesabatı

SELECT
    t.transfer_id,
    c.full_name,
    c.customer_type,
    c.citizenship,
    b.branch_name,
    b.city,
    cur.currency_code,
    t.amount,
    t.transfer_date,
    t.transfer_status
FROM transfers t
INNER JOIN customers c
    ON t.customer_id = c.customer_id
INNER JOIN branches b
    ON t.branch_id = b.branch_id
INNER JOIN currencies cur
    ON t.currency_code = cur.currency_code
WHERE t.transfer_status = 'COMPLETED'
ORDER BY t.transfer_date DESC;



--Filial və valyuta üzrə statistika

SELECT
    b.branch_name,
    t.currency_code,
    COUNT(*) AS transfer_count,
    SUM(t.amount) AS total_amount,
    ROUND(AVG(t.amount), 2) AS average_amount,
    CASE
        WHEN SUM(t.amount) >= 50000 THEN 'HIGH'
        WHEN SUM(t.amount) >= 10000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS transfer_category
FROM transfers t
INNER JOIN branches b
    ON t.branch_id = b.branch_id
GROUP BY
    b.branch_name,
    t.currency_code
HAVING COUNT(*) > 1
ORDER BY total_amount DESC;


--Tarix və mətn funksiyaları

SELECT
    t.transfer_id,
    UPPER(c.full_name) AS customer_name,
    SUBSTR(c.full_name, 1, 5) AS name_part,
    TO_CHAR(t.transfer_date, 'YYYY-MM-DD') AS transfer_day,
    EXTRACT(YEAR FROM t.transfer_date) AS transfer_year,
    EXTRACT(MONTH FROM t.transfer_date) AS transfer_month,
    t.amount
FROM transfers t
INNER JOIN customers c
    ON t.customer_id = c.customer_id
ORDER BY t.transfer_date;


--Set Operators — UNION, INTERSECT, MINUS

-- 5. Fərdi və hüquqi şəxslərin adlarını bir siyahıda birləşdiririk
SELECT full_name, customer_type
FROM customers
WHERE customer_type = 'INDIVIDUAL'
UNION ALL
SELECT full_name, customer_type
FROM customers
WHERE customer_type = 'LEGAL_ENTITY';


-- Fərdi müştərilərin adlarını ayrıca əldə edirik
SELECT customer_id
FROM customers
WHERE customer_type = 'INDIVIDUAL'
INTERSECT
-- Transfer etmiş fərdi müştərilərin ID-lərini tapırıq
SELECT customer_id
FROM transfers
WHERE transfer_status = 'COMPLETED';


-- Bütün müştərilərdən tamamlanmış transfer etməyənləri tapırıq
SELECT customer_id
FROM customers
MINUS
SELECT customer_id
FROM transfers
WHERE transfer_status = 'COMPLETED';


--Subquery və EXISTS — orta məbləğdən yüksək transferlər

-- 6. Orta transfer məbləğindən yüksək transferləri tapırıq
SELECT
    transfer_id,
    customer_id,
    currency_code,
    amount
FROM transfers
WHERE amount > (
    SELECT AVG(amount)
    FROM transfers
)
ORDER BY amount DESC;



-- Tamamlanmış transferi olan müştəriləri tapırıq
SELECT
    c.customer_id,
    c.full_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM transfers t
    WHERE t.customer_id = c.customer_id
      AND t.transfer_status = 'COMPLETED'
);


--VIEW

CREATE OR REPLACE VIEW vw_transfer_details AS
SELECT
    t.transfer_id,
    c.customer_id,
    c.full_name,
    c.customer_type,
    c.citizenship,
    b.branch_name,
    b.city,
    t.currency_code,
    t.amount,
    t.transfer_date,
    t.transfer_status
FROM transfers t
INNER JOIN customers c
    ON t.customer_id = c.customer_id
INNER JOIN branches b
    ON t.branch_id = b.branch_id;


SELECT *
FROM vw_transfer_details
WHERE transfer_status = 'COMPLETED'
ORDER BY transfer_date DESC;


--INDEX və EXECUTION PLAN

CREATE INDEX idx_transfers_customer
ON transfers(customer_id);


CREATE INDEX idx_transfers_date
ON transfers(transfer_date);


CREATE INDEX idx_transfers_customer_date
ON transfers(customer_id, transfer_date);

EXPLAIN PLAN FOR
SELECT *
FROM transfers
WHERE customer_id = 3
  AND transfer_date >= DATE '2026-12-20';

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);



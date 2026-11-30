-- Insert syntax for all the tables with at least 5 records each: 

INSERT INTO FUNDRAISER (first_name, last_name, email, hire_date) VALUES
('Maria',  'Lopez',  'mlopez@luc.edu',  '2015-08-17'),
('James',  'Carter', 'jcarter@luc.edu', '2018-03-05'),
('Priya',  'Shah',   'pshah@luc.edu',   '2019-06-24'),
('Daniel', 'Kim',    'dkim@luc.edu',    '2021-01-11'),
('Olivia', 'Brooks', 'obrooks@luc.edu', '2023-09-05');

INSERT INTO CAMPAIGN (campaign_name, start_date, end_date, goal_amount) VALUES
('Annual Fund 2025-26',       '2025-07-01', '2026-06-30', 500000.00),
('Giving Day 2026',           '2026-04-01', '2026-04-02', 150000.00),
('Scholarship Challenge',     '2025-09-01', '2025-12-31', 250000.00),
('Athletics Booster Drive',   '2026-01-15', '2026-05-15', 100000.00),
('Year-End Appeal 2025',      '2025-11-15', '2025-12-31', 200000.00);

INSERT INTO FUND (fund_name, fund_type, is_active) VALUES
('General Scholarship Fund',  'Scholarship',     1),
('Annual Fund Unrestricted',  'Unrestricted',    1),
('Student Emergency Fund',    'Student Support', 1),
('Athletics Excellence Fund', 'Athletics',       1),
('Library Collections Fund',  'Academic',        0);

INSERT INTO DONOR (first_name, last_name, email, primary_donor_type, all_donor_types, class_year, fundraiser_id) VALUES
('Emily',   'Johnson',  'ejohnson@example.com',  'Alumni',  'Alumni',         2010, 1),
('Robert',  'Nguyen',   'rnguyen@example.com',   'Parent',  'Parent',         NULL, 2),
('Sarah',   'Williams', 'swilliams@example.com', 'Alumni',  'Alumni, Parent', 2004, 1),
('Michael', 'Brown',    'mbrown@example.com',    'Friend',  'Friend',         NULL, NULL),
('Jessica', 'Davis',    'jdavis@example.com',    'Alumni',  'Alumni',         2018, 3),
('David',   'Martinez', 'dmartinez@example.com', 'Parent',  'Parent, Alumni', 1998, 2),
('Karen',   'Thompson', 'kthompson@example.com', 'Friend',  'Friend',         NULL, 4),
('Anthony', 'Garcia',   'agarcia@example.com',   'Alumni',  'Alumni',         2022, NULL);

INSERT INTO GIFT (donor_id, campaign_id, total_amount, payment_method, gift_date) VALUES
(1, 1,    250.00, 'Credit Card',   '2025-08-12'),
(2, 3,   1000.00, 'Check',         '2025-10-05'),
(3, 5,   5000.00, 'Credit Card',   '2025-12-20'),
(4, NULL, 750.00, 'Check',         '2025-09-15'),
(5, 2,    100.00, 'Credit Card',   '2026-04-01'),
(6, 1,  10000.00, 'Wire Transfer', '2025-11-30'),
(7, 4,   2500.00, 'Credit Card',   '2026-02-14'),
(1, 2,    150.00, 'Credit Card',   '2026-04-01'),
(3, 1,   1200.00, 'Check',         '2026-03-10'),
(8, NULL,  50.00, 'Credit Card',   '2026-05-02');

INSERT INTO GIFT_DESIGNATION (gift_id, fund_id, designated_amount) VALUES
(1, 2,   250.00),
(2, 1,   600.00),
(2, 3,   400.00),
(3, 1,  3000.00),
(3, 2,  2000.00),
(4, 2,   750.00),
(5, 3,   100.00),
(6, 1,  5000.00),
(6, 4,  5000.00),
(7, 4,  2500.00),
(8, 2,   150.00),
(9, 1,  1200.00),
(10, 3,   50.00);

-- SELECT Statement for each table

-- SELECT statements for the Fundraiser Table:

-- Query 1: View all fundraisers
SELECT * 
FROM FUNDRAISER;

-- Query 2: Fundraisers hired since 2020 with newest first
SELECT first_name, last_name, hire_date
FROM FUNDRAISER
WHERE hire_date >= '2020-01-01'
ORDER BY hire_date DESC;

-- Query 3: Count of fundraisers with earliest hire date
SELECT COUNT(*) AS total_fundraisers, MIN(hire_date) AS earliest_hire
FROM FUNDRAISER;

-- SELECT statements for the Donor Table:

-- Query 4: View all donors
SELECT * 
FROM DONOR;

-- Query 5: Donors who are both Alumni and Parent
SELECT first_name, last_name, primary_donor_type, all_donor_types
FROM DONOR
WHERE all_donor_types LIKE '%Alumni%'
  AND all_donor_types LIKE '%Parent%';

-- Query 6: Donors with no assigned fundraiser
SELECT donor_id, first_name, last_name, primary_donor_type
FROM DONOR
WHERE fundraiser_id IS NULL;

-- SELECT statements for the Campaign Table

-- Query 7: View all campaigns
SELECT * 
FROM CAMPAIGN;

-- Query 8: Campaigns with a goal of $200,000 or more with largest first
SELECT campaign_name, goal_amount
FROM CAMPAIGN
WHERE goal_amount >= 200000
ORDER BY goal_amount DESC;

-- Query 9: Number of days each campaign ran
SELECT campaign_name, DATEDIFF(end_date, start_date) AS days_running
FROM CAMPAIGN
ORDER BY days_running DESC;

-- SELECT statements for the Fund Table:

-- Query 10: View all funds
SELECT * 
FROM FUND;

-- Query 11: Active funds in alphabetical order
SELECT fund_name, fund_type
FROM FUND
WHERE is_active = 1
ORDER BY fund_name;

-- Query 12: Number of funds by fund type
SELECT fund_type, COUNT(*) AS fund_count
FROM FUND
GROUP BY fund_type;

-- SELECT statements for the GIFT table:

-- Query 13: View all gifts
SELECT * 
FROM GIFT;

-- Query 14: Gifts of $1,000 or more with the largest first
SELECT gift_id, donor_id, total_amount, gift_date
FROM GIFT
WHERE total_amount >= 1000
ORDER BY total_amount DESC;

-- Query 15: Number of gifts and total dollars by payment method
SELECT payment_method, COUNT(*) AS gift_count, SUM(total_amount) AS total_given
FROM GIFT
GROUP BY payment_method;

-- SELECT statements for the GIFT Designation Table:

-- Query 16: View all gift designations
SELECT * 
FROM GIFT_DESIGNATION;

-- Query 17: Designations of $1,000 or more
SELECT gift_id, fund_id, designated_amount
FROM GIFT_DESIGNATION
WHERE designated_amount >= 1000
ORDER BY designated_amount DESC;

-- Query 18: Total dollars designated to each fund by fund_id
SELECT fund_id, SUM(designated_amount) AS total_designated
FROM GIFT_DESIGNATION
GROUP BY fund_id;

-- JOIN QUERIES

-- Query 19:  Donors whose total giving is $1,000 or more
SELECT d.first_name, d.last_name, SUM(g.total_amount) AS total_given
FROM DONOR d
JOIN GIFT g ON d.donor_id = g.donor_id
GROUP BY d.donor_id, d.first_name, d.last_name
HAVING SUM(g.total_amount) >= 1000
ORDER BY total_given DESC;

-- Query 20: Dollars raised per campaign compared to its goal
SELECT c.campaign_name, c.goal_amount, SUM(g.total_amount) AS raised
FROM CAMPAIGN c
JOIN GIFT g ON c.campaign_id = g.campaign_id
GROUP BY c.campaign_id, c.campaign_name, c.goal_amount
ORDER BY raised DESC;

-- Query 21: Funds that have never received a gift

SELECT f.fund_name, f.fund_type
FROM FUND f
LEFT JOIN GIFT_DESIGNATION gd ON f.fund_id = gd.fund_id
WHERE gd.gift_id IS NULL;


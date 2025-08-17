SHOW GLOBAL VARIABLES LIKE 'local_infile';

USE INSURANCE_ANALYTICS;

LOAD DATA LOCAL INFILE '/Users/TEJASWINIM/Downloads/insurance-analytics-sql/data/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(CustomerID, CustomerName, Region, @JoinDate)
SET JoinDate = STR_TO_DATE(@JoinDate, '%Y-%m-%d');

LOAD DATA LOCAL INFILE '/Users/TEJASWINIM/Downloads/insurance-analytics-sql/data/policies.csv'
INTO TABLE policies
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(PolicyNumber, CustomerID, @StartDate, @EndDate, PremiumAmount, PolicyType)
SET StartDate = STR_TO_DATE(@StartDate, '%Y-%m-%d'),
    EndDate   = STR_TO_DATE(@EndDate, '%Y-%m-%d');

LOAD DATA LOCAL INFILE '/Users/TEJASWINIM/Downloads/insurance-analytics-sql/data/claims.csv'
INTO TABLE claims
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(ClaimID, PolicyNumber, ClaimAmount, ClaimType, @Timestamp, @Priority)
SET Timestamp = STR_TO_DATE(@Timestamp, '%Y-%m-%dT%H:%i:%s');
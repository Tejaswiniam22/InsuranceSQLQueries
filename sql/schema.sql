

DROP DATABASE IF EXISTS insurance_analytics;
CREATE DATABASE insurance_analytics CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE insurance_analytics;

-- Customers
CREATE TABLE customers (
  CustomerID VARCHAR(20) PRIMARY KEY,
  CustomerName VARCHAR(150) NOT NULL,
  Region ENUM('East','West','North','South') NOT NULL,
  JoinDate DATE NOT NULL,
  INDEX idx_customers_region (Region),
  INDEX idx_customers_joindate (JoinDate)
);

-- Policies
CREATE TABLE policies (
  PolicyNumber VARCHAR(20) PRIMARY KEY,
  CustomerID VARCHAR(20) NOT NULL,
  StartDate DATE NOT NULL,
  EndDate DATE NOT NULL,
  PremiumAmount INT NOT NULL CHECK (PremiumAmount >= 0),
  PolicyType ENUM('Comprehensive','Third-Party','Health') NOT NULL,
  CONSTRAINT fk_policies_customer FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
  INDEX idx_policies_customer (CustomerID),
  INDEX idx_policies_dates (StartDate, EndDate)
);

-- Claims
CREATE TABLE claims (
  ClaimID VARCHAR(20) PRIMARY KEY,
  PolicyNumber VARCHAR(20) NOT NULL,
  ClaimAmount INT NOT NULL CHECK (ClaimAmount >= 0),
  ClaimType ENUM('Accident','Theft','Health','Fire') NOT NULL,
  Timestamp DATETIME NOT NULL,
  PriorityFlag ENUM('URGENT','NORMAL') NOT NULL,
  CONSTRAINT fk_claims_policy FOREIGN KEY (PolicyNumber) REFERENCES policies(PolicyNumber),
  INDEX idx_claims_policy (PolicyNumber),
  INDEX idx_claims_ts (Timestamp),
  INDEX idx_claims_type (ClaimType),
  INDEX idx_claims_priority (PriorityFlag)
);

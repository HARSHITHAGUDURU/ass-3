USE HCL_SQL_Assessment3;

CREATE TABLE IF NOT EXISTS Account (
    Account_ID INT PRIMARY KEY,
    Account_Name VARCHAR(30) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0)
) ENGINE=InnoDB;

INSERT INTO Account (Account_ID, Account_Name, Balance) VALUES
(1, 'Account A', 10000), (2, 'Account B', 3000)
ON DUPLICATE KEY UPDATE Account_Name = VALUES(Account_Name);

START TRANSACTION;
UPDATE Account SET Balance = Balance - 5000 WHERE Account_ID = 1;
UPDATE Account SET Balance = Balance + 5000 WHERE Account_ID = 2;
COMMIT;

SELECT * FROM Account;

START TRANSACTION;
UPDATE Account SET Balance = Balance - 1000 WHERE Account_ID = 1;
ROLLBACK;
SELECT * FROM Account;

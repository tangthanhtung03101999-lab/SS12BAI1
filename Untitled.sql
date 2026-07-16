CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00
);
INSERT INTO accounts (account_holder, balance) VALUES
('Nguyen Van A', 5000000.00),
('Tran Thi B', 12000000.00),
('Le Hoang C', 150000.00),
('Pham Minh D', 3500000.00),
('Vu Hoang Yen', 8900000.00),
('Ngo Quoc Anh', 4200000.00),
('Do Thuy Linh', 7100000.00),
('Hoang Van Nam', 600000.00),
('Bui Thi Mai', 15000000.00),
('Dang Dinh Hung', 2300000.00);
SELECT account_id, account_holder, balance 
FROM accounts 
WHERE account_id = 1;
START TRANSACTION;
UPDATE accounts 
SET balance = balance + 1000000.00 
WHERE account_id = 1;
COMMIT;
SELECT account_id, account_holder, balance 
FROM accounts 
WHERE account_id = 1;


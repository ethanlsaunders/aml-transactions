-- High-value Transactions, in foreign currency, or to jurisdiction risk
SELECT *
FROM Transactions
WHERE Amount >= 10000
-- AND Currency != 'GBP'
-- AND Location IN ('Cayman Islands', 'Dubai', 'Panama')
ORDER BY Amount DESC
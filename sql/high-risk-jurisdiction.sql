-- High-risk jurisdiction transactions, in foreign currency
SELECT *
FROM Transactions
WHERE Location IN ('Cayman Islands', 'Dubai', 'Panama')
-- AND Currency != 'GBP'
ORDER BY Amount DESC
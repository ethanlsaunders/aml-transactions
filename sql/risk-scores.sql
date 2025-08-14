-- Derive Risk Scores for each transaction
SELECT
  Transaction_ID,
  Sender_ID,
  Receiver_ID,
  Amount,
  Currency,
  Location,
  
  -- Risk Factors
  CASE WHEN Amount >= 10000 THEN 2 ELSE 0 END AS Amount_Score,
  CASE WHEN Amount IN (10000, 15000, 20000, 30000) THEN 1 ELSE 0 END AS Round_Number_Score,
  CASE WHEN Location IN ('Dubai', 'Panama', 'Cayman Islands') THEN 2 ELSE 0 END AS Jurisdiction_Score,
  CASE WHEN Currency != 'GBP' THEN 1 ELSE 0 END AS Currency_Score,
  
  -- Structuring: flag multiple transactions with near-threshold amounts
  CASE WHEN (
    SELECT COUNT(*) FROM Transactions t3
    WHERE t3.Sender_ID = Transactions.Sender_ID AND Amount BETWEEN 9000 AND 9999
      AND t3.Date BETWEEN DATEADD(DAY, -2, Transactions.Date) AND Transactions.Date
  ) >= 3 THEN 3 ELSE 0 END AS Structuring_Score,

  -- Mirror transactions: flag transactions of identical amounts between the same Sender/Receiver
  CASE WHEN EXISTS (
    SELECT 1 FROM Transactions t2
    WHERE t2.Sender_ID = Transactions.Receiver_ID
      AND t2.Receiver_ID = Transactions.Sender_ID
      AND Transactions.Amount = t2.Amount
      --AND ABS(t2.Amount - Transactions.Amount) <= 100
  ) THEN 2 ELSE 0 END AS Mirror_Score,
  
  -- High frequency: flag multiple transactions within a short timeframe
  CASE WHEN (
    SELECT COUNT(*) FROM Transactions t3
    WHERE t3.Sender_ID = Transactions.Sender_ID
      AND t3.Date BETWEEN DATEADD(DAY, -2, Transactions.Date) AND Transactions.Date
  ) >= 3 THEN 2 ELSE 0 END AS Frequency_Score,
  
  -- Total Risk Score
  (
    -- Amount
    CASE WHEN Amount >= 10000 THEN 2 ELSE 0 END +
    -- Round Number
    CASE WHEN Amount IN (10000, 15000, 20000, 30000) THEN 1 ELSE 0 END +
    -- Location
    CASE WHEN Location IN ('Dubai', 'Panama', 'Cayman Islands') THEN 2 ELSE 0 END +
    -- Currency
    CASE WHEN Currency = 'USD' THEN 1 ELSE 0 END +
    -- Structuring
    CASE WHEN (
        SELECT COUNT(*) FROM Transactions t3
        WHERE t3.Sender_ID = Transactions.Sender_ID AND Amount BETWEEN 9000 AND 9999
        ) >= 3 THEN 3 ELSE 0 END +
    -- Mirror
    CASE WHEN EXISTS (
      SELECT 1 FROM Transactions t2
      WHERE t2.Sender_ID = Transactions.Receiver_ID
        AND t2.Receiver_ID = Transactions.Sender_ID
        AND ABS(t2.Amount - Transactions.Amount) <= 100
    ) THEN 2 ELSE 0 END +
    -- Frequency
    CASE WHEN (
      SELECT COUNT(*) 
      FROM Transactions t3
      WHERE t3.Sender_ID = Transactions.Sender_ID
    ) >= 3 THEN 2 ELSE 0 END
  ) AS Risk_Score

FROM Transactions
ORDER BY Risk_Score ASC

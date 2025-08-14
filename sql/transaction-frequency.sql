-- Frequent Withdrawals (including just-below-threshold)
SELECT *
FROM Transactions
WHERE Sender_ID IN (
  SELECT
		a.Sender_ID
	FROM
		(
		  -- Identify Senders with multiple transactions
		  SELECT
				Sender_ID,
				Date,
				Amount
		  FROM Transactions
			WHERE Amount BETWEEN 9000 AND 9999
		  -- WHERE Amount > 10000
		) a
		GROUP BY a.Sender_ID
		HAVING COUNT(a.Date) > 1
)
ORDER BY Sender_ID, Date
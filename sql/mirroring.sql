-- Identify complementary transactions to/from the same senders
SELECT
	t1.Transaction_ID,
	t1.Sender_ID,
	t1.Receiver_ID,
	t1.Date,
	t1.Amount,
	t1.Location,
	t2.Transaction_ID,
	t2.Sender_ID,
	t2.Receiver_ID,
	t2.Date,
	t2.Amount,
	t2.Location
FROM Transactions t1
INNER JOIN Transactions t2
ON t1.Amount = t2.Amount -- transaction amounts are equal
AND t1.Sender_ID = t2.Receiver_ID -- the sender of one transaction is the receiver on another
AND t1.Receiver_ID = t2.Sender_ID -- the receiver on one transaction is the sender of another
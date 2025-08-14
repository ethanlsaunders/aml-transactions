import csv
from random import randint, choice
from faker import Faker
from datetime import datetime, timedelta

faker = Faker()
locations = ['London', 'Manchester', 'Dubai', 'Panama', 'Birmingham', 'Leeds', 'Cayman Islands', 'Edinburgh', 'Glasgow', 'Bristol']
transaction_types = ['Online Transfer', 'Wire Transfer', 'Foreign Transfer', 'ATM Withdrawal']
currency = ['GBP', 'USD']

start_date = datetime.strptime('2025-07-01', '%Y-%m-%d')

with open('aml_transactions.csv', 'w', newline='') as file:
    writer = csv.writer(file)
    writer.writerow(['Transaction_ID', 'Date', 'Sender_ID', 'Receiver_ID', 'Amount', 'Currency', 'Location', 'Transaction_Type', 'Notes'])

    for i in range(1, 101):
        date = start_date + timedelta(days=randint(0, 30))
        tx_id = f'TX{i:03}'
        sender = f'C{randint(1000,9999)}'
        receiver = f'C{randint(1000,9999)}'
        amount = choice([9999, 9800, 9700, 250, 10000, 15000, 30000, randint(200, 9500)])
        note = choice([
            "Just below reporting threshold", 
            "High-risk country", 
            "Frequent small withdrawals", 
            "Structuring pattern", 
            "Mirror transaction", 
            "Round number", 
            "Multiple transfers under threshold", 
            "Single high-value transfer", 
            "High frequency, low amount",
            ""
        ])
        writer.writerow([tx_id, date.strftime('%Y-%m-%d'), sender, receiver, amount, choice(currency), choice(locations), choice(transaction_types), note])

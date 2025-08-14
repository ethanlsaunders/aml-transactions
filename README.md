# Anti-Money Laundering Transaction Monitoring Project

## Overview

This project will show how to carry out the first stage of transaction monitoring as part of AML operations. 

By demonstrating usage of various SQL functions, suspicious activities can be detected by looking at AML concepts such as high-risk cross border transactions and structured transactions.

---

## Objectives

- Generate transaction data for analysis 
- Use to SQL to identify any potential suspicious transactions 
- Apply AML concepts to flag the transactions most at risk 
- Present findings in a report 

---

## Dataset Features

- Auto-generated set of 1000 transactions
- Transaction metadata (sender, receiver, amount, location, currency)
- Multiple transaction types (e.g., Online Transfer, Wire Transfer, Foreign Transfer, ATM Withdrawal)

---

## SQL Analysis

Key SQL queries included:

- Detection of threshold breaches and structuring
- Identification of high-risk jurisdictions
- Frequency analysis of sender/receiver pairs
- Suspicious behavior summaries grouped by flag type
- Escalation logic based on risk score thresholds

---

## AML Flags & Risk Scoring

| Flag Type              | Risk Points |
|------------------------|-------------|
| Amount ≥ £10,000 | +2 |
| Round-number Value (e.g. £10,000, £15,000) | +1 |
| High-Risk Location (Dubai, Panama, Cayman Islands) | +2 |
| Structuring Behavior (multiple just-below-threshold) | +3 |
| Mirror Transactions | +2 |
| Frequent Withdrawals | +2 |
| Foreign Currency Use | +1 |

Each transaction is scored based on flags detected, enabling escalation classification.


## SAR-Style Escalation Report

Includes narrative-style reports for flagged transactions. Should the Risk Score be ≥ 5, action should taken as this means multiple red flags are present. Each case includes:

- Transaction context
- AML rationale
- Recommended action: Escalate, Monitor, or No Further Action


## Files Included

- `transactions.csv`: 1000 auto-generated transaction records
- `transaction_generator.sql`: Python script to generate the transaction records
- `sar.md`: Sample SAR-style write-ups


## Technical Tools Used

- Python (for data generation)
- Microsoft SQL Server (for data storage and querying)
- SQL (for analysing the data)
- Markdown (for documentation)


## Future Enhancements

The suspicious transactions analyzed for my dataset were based on the amount of money sent and the locations the funds were being sent to, without considering any personal 
information about the sender. In a future analysis, I could access a dataset with more personal information about the senders to further determine which transactions require more investigating. 

Personal information worth looking at could be: 

- Occupation and Declared Income – By looking at their occupation it could be determined whether or not the amount of money the person has sent is relative to their annual wage
- Political Ties – Transactions can instantly become more suspicious if the sender is a Politically Exposed Person or a relative of a PEP. 
- Transaction History – By tracking previous transactions it can be observed whether or not transactions looking suspicious on the surface are irregular for the sender in question. 


## How to Use

1. Clone the repository  
2. Import the data into table in a Database Management system like Microsoft SQL Server
3. Run queries to manipulate and summarise the data
5. Review SAR narratives and risk flag summaries


## Author

Ethan Saunders  
ethansaunders.mail@gmail.com


## Notes

This project is for educational and portfolio use.  
All data is fictitious and generated for simulation purposes.
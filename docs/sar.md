# AML - Suspicious Transaction Analysis 

## Executive Summary

This report presents a review of high-risk transactions identified from a synthetic dataset of 1000 financial transfers. Each transaction was scored using a custom AML risk model based on known red flags such as structuring, jurisdictional risk, mirror transactions, and high-value thresholds. Transactions with a **Risk Score ≥ 5** were selected for detailed review.

---

## Risk Scoring Criteria

| Risk Factor                              | Points |
|------------------------------------------|--------|
| Amount ≥ £10,000                         | +2     |
| Round-number value (e.g. £10,000, £15,000)| +1     |
| High-risk location (Dubai, Panama, Cayman Islands) | +2 |
| Foreign currency (USD)                   | +1     |
| Structuring behavior                     | +3     |
| Mirror transactions                      | +2     |
| Frequent withdrawals                     | +2     |

---

## Case Reviews

### Suspicious Transaction 1: Transfer of Money >= 10,000
**Transaction ID**: TX028  
**Sender ID**: C9482   
**Receiver ID**: C8528  
**Amount**: 17,500  
**Currency**: GBP  
**Location**: Glasgow  
**Risk Score**: 2  
**Flag as**: High Value Transfer  
**Reason for Investigation**: In the UK, Money Laundering Regulations state that transfers of over £10,000 require enhanced investigation and scrutiny.  
**Action**: Monitor  

### Suspicious Transaction 2: Transfer above 10,000 Threshold to a Foreign High-Risk Country 
**Transaction ID**: TX620  
**Sender ID**: C6815  
**Receiver ID**: C9170  
**Amount**: 30,000  
**Currency**: USD  
**Location**: Cayman Islands  
**Risk Score**: 6  
**Flag as**: High Value Transfer + Jurisidiction Risk  
**Reason for Investigation**: High-value transactions, and transactions to the Cayman Islands can raise suspicions of tax evasion or potentially money laundering  
**Action**: Escalate  

### Suspicious Transaction/s 3: Multiple Large Transactions from the same sender in the same month 
**Transaction IDs**: TX483, TX999  
**Sender ID**: C2233  
**Receiver IDs**: C9593, C5759  
**Amounts**:  15,000 (C9593), 15,000 (C5759)  
**Currencies**: USD (C9593), GBP (C5759)  
**Locations**:  Bristol (C9593), Glasgow (C5759)  
**Risk Score**: 4    
**Flag as**: Multiple High Value Transfers  
**Reason for Investigation**: Multiple high value transactions over the threshold required for investigation in a short space of time.  
**Action**: Monitor

### Suspicious Transaction/s 4: Same Sender ID making multiple large transactions in the same month, one of which to a High-Risk country. 
**Transaction IDs**: TX607, TX530  
**Sender ID**: C1990  
**Receiver IDs**: C7074, C8334   
**Amounts**: 15,000 (C7074), 30,000 (C8334)  
**Currencies**: USD (C7074), GBP (C8334)  
**Locations**: Bristol (C7074), Panama (C8334)   
**Risk Score**: 5    
**Flag as**: High Value + Jurisdiction   
**Reason for Investigation**: Multiple high value transactions in a short space of time, one of which being to Panama known for being a tax haven and having more lenient AML regulations.   
**Actions**: Escalate
  
### Suspicious Transaction 5: Multiple transactions just below the regulatory threshold 
**Transaction IDs** : TX178, TX966  
**Sender ID**: C1166  
**Receiver IDs**: C1574, C9475  
**Amounts**: 9,300 (C1574), 9,300 (C9475)   
**Currencies**: GBP (C1574), USD (C9475)   
**Locations**: Birmingham (C1574), Cayman Islands (C9475)  
**Risk Score**: 3  
**Flag as**: Structuring behavior + Jurisdiction risk  
**Reason for Investigation**: Multiple transactions just below the threshold of 10000 required to trigger an investigation from the same person suggests a subtle attempt to disguise suspicious activity. Even more so as the money has been transferred to accounts in 2 different countries.   
With the Cayman Islands being one the areas of transfer, this would add to the suspicion of these transactions as it is a known tax haven with greater protection.  
**Action**: Monitor  

### Suspicious Transaction 6: Transaction Mirroring  
**Transaction IDs** TX099, TX087  
**Sender ID**: C6156  
**Receiver ID** C9916 (And vice Versa)  
**Amount**: 7,750  
**Currency**: GBP  
**Locations**: London (C6156), Glasgow (C9916)  
**Risk Score**: 2  
**Flag as**: Mirrored transfer (Same amount going back and forward in the same direction)  
**Reason for Investigation**: A transaction like this can be seen to have no financial purpose, meaning it may be used to obscure financial origin which could be suggestive of money laundering.  
**Action**: Monitor  

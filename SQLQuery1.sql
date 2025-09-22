USE [Bank Loan]
SELECT * FROM financial_loan


--Total Loan Applications--
SELECT COUNT(id) AS Total_loan_applications FROM financial_loan

--MTD loan applications--
SELECT COUNT(id) AS Total_loan_applications FROM financial_loan
WHERE MONTH(issue_date) =12

--PMTD loan applications--
SELECT COUNT(id) AS Total_loan_applications FROM financial_loan
WHERE MONTH(issue_date) =11

--Total Funded Amount--
SELECT SUM(loan_amount) AS Total_Amount_Funded FROM financial_loan

--MTD Total Funded Amount--
SELECT SUM(loan_amount) AS Total_Amount_Funded FROM financial_loan
WHERE MONTH(issue_date)=12

--PMTD Total Funded Amount--
SELECT SUM(loan_amount) AS Total_Amount_Funded FROM financial_loan
WHERE MONTH(issue_date)=11

--Total Amount Received--
SELECT SUM(total_payment) AS Total_Amount_Received FROM financial_loan

--MTD Amount Received--
SELECT SUM(total_payment) AS Total_Amount_Received FROM financial_loan
WHERE MONTH(issue_date) = 12

--PMTD Amount Received--
SELECT SUM(total_payment) AS Total_Amount_Received FROM financial_loan
WHERE MONTH(issue_date) = 11

--Average Interest Rate--
SELECT AVG(int_rate)*100 AS Avg_Int_Rate FROM financial_loan

--MTD Average Interest Rate--
SELECT AVG(int_rate)*100 AS Avg_Int_Rate FROM financial_loan
WHERE MONTH(issue_date) =12

--PMTD Average Interest Rate--
SELECT AVG(int_rate)*100 AS Avg_Int_Rate FROM financial_loan
WHERE MONTH(issue_date) =11


--Average DTI ratio--
SELECT AVG(dti)*100 AS Avg_DTI_Ratio FROM financial_loan

--MTD Average DTI ratio--
SELECT AVG(dti)*100 AS Avg_DTI_Ratio FROM financial_loan
WHERE MONTH(issue_date) =12

--PMTD Average DTI ratio--
SELECT AVG(dti)*100 AS Avg_DTI_Ratio FROM financial_loan
WHERE MONTH(issue_date) =11


--Good Loan Percentage--
SELECT (COUNT(CASE WHEN loan_status='Fully Paid' 
OR loan_status='Current' THEN id END)*100.00)/COUNT(id) 
AS Good_loan_percentage
FROM financial_loan


--Good Loan Applications--
SELECT (COUNT(CASE WHEN loan_status='Fully Paid' 
OR loan_status='Current' THEN id END) )
AS Good_loan_applications
FROM financial_loan

--Good Loan Amount Funded--
SELECT (SUM(CASE WHEN loan_status='Fully Paid' 
OR loan_status='Current' THEN loan_amount END) )
AS Good_loan_Amount_Funded
FROM financial_loan

--Good Loan Amount Paid--
SELECT (SUM(CASE WHEN loan_status='Fully Paid' 
OR loan_status='Current' THEN total_payment END) )
AS Good_loan_Amount_Paid
FROM financial_loan


--Bad Loan Percentage--
SELECT (COUNT(CASE WHEN loan_status='Charged Off' 
THEN id END)*100.00)/COUNT(id) 
AS Bad_loan_percentage
FROM financial_loan

--Bad Loan applications--
SELECT (COUNT(CASE WHEN loan_status='Charged Off' 
THEN id END))
AS Bad_loan_applications
FROM financial_loan

--Bad Loan amount Funded--
SELECT (SUM(CASE WHEN loan_status='Charged Off' 
THEN loan_amount END))
AS Bad_loan_Amount_Funded
FROM financial_loan

--Bad Loan amount Paid--
SELECT (SUM(CASE WHEN loan_status='Charged Off' 
THEN total_payment END))
AS Bad_loan_Amount_Paid
FROM financial_loan

-- Loan status--
SELECT loan_status, COUNT(id) AS Loan_Count,
SUM(loan_amount) AS Amount_Funded,
SUM(total_payment) AS Amount_Paid,
ROUND(AVG(int_rate)*100, 3) AS Avg_Int_Rate,
ROUND(AVG(dti)*100, 3) AS Avg_DTI
FROM financial_loan
GROUP BY loan_status

--Month to Date Loan Status--
SELECT loan_status, COUNT(id) AS Loan_Count,
SUM(loan_amount) AS Amount_Funded,
SUM(total_payment) AS Amount_Paid,
ROUND(AVG(int_rate)*100, 3) AS Avg_Int_Rate,
ROUND(AVG(dti)*100, 3) AS Avg_DTI
FROM financial_loan
WHERE MONTH(issue_date) = 12
GROUP BY loan_status

--Loan Distribution by Month--
SELECT MONTH(issue_date) AS Month_Number,
DATENAME(MONTH, issue_date) AS Month_Name,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Amount_Funded,
SUM(total_payment) AS Amount_Paid
FROM financial_loan
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date)

--Loan status by state--
SELECT
address_state AS State_Address,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Amount_Funded,
SUM(total_payment) AS Amount_Paid
FROM financial_loan
GROUP BY address_state
ORDER BY address_state 

SELECT * FROM financial_loan

--Loan status by term--
SELECT term,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Total_amount_Funded,
SUM(total_payment) AS Total_Amount_Paid,
AVG(int_rate)*100 AS Avg_Interest_rate
FROM financial_loan
GROUP BY term
ORDER BY term


--Loan status by employee length--
SELECT emp_length,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Total_amount_Funded,
SUM(total_payment) AS Total_Amount_Paid
FROM financial_loan
GROUP BY emp_length
ORDER BY Total_amount_Funded DESC

--Loan status by purpose--
SELECT purpose,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Total_amount_Funded,
SUM(total_payment) AS Total_Amount_Paid
FROM financial_loan
GROUP BY purpose
ORDER BY No_of_Applications DESC

--Loan status by home-ownership status--
SELECT home_ownership,
COUNT(id) AS No_of_Applications,
SUM(loan_amount) AS Total_amount_Funded,
SUM(total_payment) AS Total_Amount_Paid
FROM financial_loan
GROUP BY home_ownership
ORDER BY No_of_Applications DESC


--Top 10 defaulters in terms of length of employment, loan term and purpose--
SELECT TOP 10  
(COUNT(CASE WHEN loan_status='Charged Off' 
THEN id END))
AS No_of_Bad_loan_applications,emp_length, term,
purpose
FROM financial_loan
GROUP BY purpose, term, purpose, emp_length
ORDER BY No_of_Bad_loan_applications DESC
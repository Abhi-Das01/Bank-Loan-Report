select * from Bank_loan

-- Total Loan Applications
select count(id) as Total_Loan_Applications from Bank_loan

-- Total Loan Applications MTD (month to date)
select count(id) as Total_Loan_Applications_MTD from Bank_loan
where MONTH(issue_date) = 12 and YEAR(issue_date) = 2021

-- Total Loan Applications PMTD (post month to date)
select count(id) as Total_loan_applications_PMTD from Bank_loan
where MONTH(issue_date) = 11 and YEAR(issue_date) = 2021

-- Total Amount Funded
select SUM(loan_amount) as Total_amt_funded from Bank_loan

-- Total Amount Funded MTD (month to date)
select SUM(loan_amount) as Total_amt_funded_MTD from Bank_loan
where month(issue_date) = 12 and YEAR(issue_date) = 2021

-- Total Amount Funded PMTD (post month to date)
select SUM(loan_amount) as Total_amt_funded_PMTD from Bank_loan
where month(issue_date) = 11 and YEAR(issue_date) = 2021

-- Total Amount Received 
select SUM(total_payment) as Total_amt_received from Bank_loan

--Total Amount Received MTD
select SUM(total_payment) as Total_amt_received_MTD from Bank_loan
where month(issue_date) = 12 and YEAR(issue_date) = 2021

--Total Amount Received PMTD
select SUM(total_payment) as Total_amt_received_PMTD from Bank_loan
where month(issue_date) = 11 and YEAR(issue_date) = 2021

-- Average Interest Rate
select round(AVG(int_rate)* 100, 2) as Avg_int_rate from Bank_loan

-- Average Interest Rate MTD
select round(AVG(int_rate)* 100, 2) as Avg_int_rate from Bank_loan
where month(issue_date) = 12 and YEAR(issue_date) = 2021

-- Average Interest Rate PMTD
select round(AVG(int_rate)* 100, 2) as Avg_int_rate from Bank_loan
where month(issue_date) = 11 and YEAR(issue_date) = 2021

-- Average DTI (Debt-to-Income Ratio)
select ROUND(avg(dti)* 100, 2) as Avg_dti from Bank_loan

-- Average DTI (Debt-to-Income Ratio) MTD
select ROUND(avg(dti)* 100, 2) as Avg_dti from Bank_loan
where month(issue_date) = 12 and YEAR(issue_date) = 2021

-- Average DTI (Debt-to-Income Ratio) PMTD
select ROUND(avg(dti)* 100, 2) as Avg_dti from Bank_loan
where month(issue_date) = 11 and YEAR(issue_date) = 2021

-- Good loans vs Bad loans

-- Good loans percentage
select 
	(count(case when loan_status = 'Fully Paid' or loan_status = 'Current' then id end) * 100)
	/
	count(id) as good_loans_percentage
from Bank_loan

-- Good loans Applications
select count(id) as good_loan_applications from Bank_loan
where loan_status = 'Fully Paid' or loan_status = 'Current'

-- Good loans Amount Funded
select sum(loan_amount) as good_loan_amount_funded from Bank_loan
where loan_status = 'Fully Paid' or loan_status = 'Current'

-- Good loans Amount received
select sum(total_payment) as good_loan_amount_funded from Bank_loan
where loan_status = 'Fully Paid' or loan_status = 'Current'

-- Bad loans percentage
select 
	(count(case when loan_status = 'Charged Off' then id end) * 100)
	/ 
	count(id) as bad_loan_percentage
from Bank_loan

-- Bad loan Applications
select count(id) as bad_loan_applications from Bank_loan
where loan_status = 'Charged Off'

-- Bad loan funded amount
select sum(loan_amount) as bad_loans_funded from Bank_loan
where loan_status = 'Charged Off'

-- Bad loans amount received 
select sum(total_payment) as bad_loans_received from Bank_loan
where loan_status = 'Charged Off'

-- Good Loans and Bad Loans Grid
select 
	loan_status as Loan_Status,
	COUNT(id) as Applications,
	SUM(loan_amount) as Amt_Funded,
	sum(total_payment) as Amt_Received,
	round(avg(int_rate)* 100, 2) as Avg_int_rate,
	round(avg(dti)* 100, 2) as Avg_DTI
from Bank_loan
Group by loan_status

-- Good Loans and Bad Loans Grid MTD
select 
	loan_status as Loan_Status,
	COUNT(id) as Applications,
	SUM(loan_amount) as Amt_Funded,
	sum(total_payment) as Amt_Received,
	round(avg(int_rate)* 100, 2) as Avg_int_rate,
	round(avg(dti)* 100, 2) as Avg_DTI
from Bank_loan
where MONTH(issue_date) = 12
Group by loan_status

-- Month wise loan report
select
	datename(month,issue_date) as Month_name,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by MONTH(issue_date), DATENAME(MONTH, issue_date)
order by Month(issue_date)

-- Regional Loan Report
select
	address_state as State_name,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by address_state
order by address_state

-- Loan Term Report Analysis
select
	term as Loan_term,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by term
order by term

-- Employee Term Report Analysis
select
	emp_length as Emp_term,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by emp_length
order by emp_length

-- Loan Purpose Report Analysis
select
	purpose as Loan_purpose,
	count(id) as Loan_applications,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by purpose
order by Loan_applications desc

-- House Ownership Report 
select
	home_ownership as Home_ownership,
	count(id) as Loan_applications,
	sum(loan_amount) as Amt_funded,
	SUM(total_payment) as Amt_received
from Bank_loan
group by home_ownership
order by Loan_applications desc
Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE proc coredessesion_Rejection @Loanid VARCHAR(MAX),@UserID varchar(50)=null         
 as  
 --declare @Loanid int=82266
select case when Rejection_Reasons_Basic=1 then 'Poor CIBIL'
            when Rejection_Reasons_Basic=2 then 'Poor CIBIL / Irregular Tracks'
			when Rejection_Reasons_Basic=3 then 'Nil Owned Property'
			when Rejection_Reasons_Basic=4 then 'Political / Police/ Lawyer Connection'
			when Rejection_Reasons_Basic=5 then 'Low Vintage without CG'
			when Rejection_Reasons_Basic=6 then 'Promoter more than 60 and second generation not involved in business'
			  end Rejection_Reasons_Basic ,
	   case when Rejection_Reasons_Security_Related=1 then 'Non-Std Machine'
	        when Rejection_Reasons_Security_Related=2 then 'Unacceptable Property'
			when Rejection_Reasons_Security_Related=3 then 'Standard Supplier but High End Machine'
			when Rejection_Reasons_Security_Related=4 then 'High Exposure on Cat-C Machine/s' end  Rejection_Reasons_Security_Related,
	   case when Rejection_Reasons_Financials_Banking_Related=1 then 'High Exposure for Customer Size'
	        when Rejection_Reasons_Financials_Banking_Related=2 then 'High Debts for Customer Size'
			when Rejection_Reasons_Financials_Banking_Related=3 then 'Poor Liquidity (but limit not over-utilized)'
			when Rejection_Reasons_Financials_Banking_Related=4 then 'Poor Liquidity (limit over-utilized)'
			when Rejection_Reasons_Financials_Banking_Related=5 then 'Drastic Turnover Decline'
			when Rejection_Reasons_Financials_Banking_Related=6 then 'Very Low Bank Credits compared to Turnover'
			when Rejection_Reasons_Financials_Banking_Related=8 then 'Very Low Turnover on Books and High Exposure'
			when Rejection_Reasons_Financials_Banking_Related=9 then 'Loss Making'
			when Rejection_Reasons_Financials_Banking_Related=10 then 'Negative Networth'
			when Rejection_Reasons_Financials_Banking_Related=11 then 'Very High Debt-Equity'
			when Rejection_Reasons_Financials_Banking_Related=12 then '	High Amount Stuck with Debtors'
			when Rejection_Reasons_Financials_Banking_Related=13 then 'Working Capital not sufficient for Expansion' 
				end	Rejection_Reasons_Financials_Banking_Related,         
       case when Rejection_Reasons_Business_Related=1 then 'Unacceptable Business Activity'
		    when Rejection_Reasons_Business_Related=2 then 'Very Fast Expansion'
			when Rejection_Reasons_Business_Related=3 then 'Very High Government Dependency'
			when Rejection_Reasons_Business_Related=4 then 'Very High Depedency on Single Customer'
			when Rejection_Reasons_Business_Related=5 then 'Dependency on Unacceptable Industry'
			when Rejection_Reasons_Business_Related=6 then 'In Community Dominated Area'
			when Rejection_Reasons_Business_Related=8 then 'Need of Loan not Justified'
			when Rejection_Reasons_Business_Related=9 then 'Electricity Bill Payment - Irregular'
			when Rejection_Reasons_Business_Related=10 then 'Business Diversification'
			when Rejection_Reasons_Business_Related=11 then 'Major Stake-Holder not residing in India' 
				end Rejection_Reasons_Business_Related
		, Rejection_Reasons_Others,   'Rejection' decision_status      
  FROM Txn_CoreDecisionForm_reject           
  WHERE Lead_ID=@Loanid 

  --------------------------------=================================================

  Select Distinct Rejection_Reasons_Basic From Txn_CoreDecisionForm_reject
  Select Distinct [Rejection Reasons (Basic)] From CoreDecisionDec24_Reject_20250812$
  Select Distinct [Rejection Reasons (Security Related)] From CoreDecisionDec24_Reject_20250812$
  Select Distinct [Rejection Reasons (Business Related)] From CoreDecisionDec24_Reject_20250812$
  Select Distinct [Rejection Reasons (Financials / Banking Related)] From CoreDecisionDec24_Reject_20250812$

  Select * Into Txn_CoreDecisionForm_reject From Txn_CoreDecisionForm_reject

  SELECT Txn_id, Lead_ID
	, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related
	, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related
	, Rejection_Reasons_Others, reject_date
	, userid, TypeValue, Tran_Date
 FROM Txn_CoreDecisionForm_reject

 SELECT [Lead ID], [LOAN_ACCOUNT_NO], [Type of Decicion]
	, [Rejection Reasons (Basic)], [Rejection Reasons (Security Related)]
	, [Rejection Reasons (Business Related)], [Rejection Reasons (Financials / Banking Related)]
	, [Rejection Reasons (Others)]
 FROM CoreDecisionDec24_Reject_20250812$						

 Insert Into Txn_CoreDecisionForm_reject 
	(
	 Lead_ID , TypeValue
	, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related
	, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related
	, Rejection_Reasons_Others, reject_date
	, userid, Tran_Date
	)
SELECT I.JYM_LEAD_ID, Case [Type of Decicion] When 'Sanction' Then 1 When 'Reject' Then 2 When 'Hold' Then 3 END TypeValue
	, [Rejection Reasons (Basic)]
	, [Rejection Reasons (Security Related)]
	, [Rejection Reasons (Business Related)]
	, [Rejection Reasons (Financials / Banking Related)]
	, [Rejection Reasons (Others)]
 FROM CoreDecisionDec24_Reject_20250812$ I						


 ----Fetch

SELECT L.LeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, Case TypeValue When 1 Then 'Sanction' When 2 Then 'Reject' When 3 Then 'Hold' END [Type of Decicion]
	, '' [Rejection Reasons (Basic)]
	, '' [Rejection Reasons (Security Related)]
	, '' [Rejection Reasons (Business Related)]
	, '' [Rejection Reasons (Financials / Banking Related)]
	, '' [Rejection Reasons (Others)]
FROM Txn_CoreDecisionForm_reject	I					
JOIN LeadInfo L ON I.Lead_ID = L.LeadId

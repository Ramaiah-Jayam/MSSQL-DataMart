
USE Pre_Live_EFL_2

Select * Into EELPD_BankAnalysis_20250808$ From [EFL_LIVE_29052025].dbo.EELPD_BankAnalysis_20250808$	--(241566 rows Total records) (241518 rows Migrated lead)


Alter Table EELPD_BankAnalysis_20250808$ ADD JYM_LEAD_ID INT NULL ;
Alter Table EELPD_BankAnalysis_20250808$ ADD JYM_Exist INT NULL ;
Alter Table EELPD_BankAnalysis_20250808$ ADD JYM_Customer_id INT NULL ;


--Update Jym Lead Id to check given data in migrated records or not
	SELECT [Application Number], LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID 
	--UPDATE I SET JYM_LEAD_ID = L.LeadId, JYM_Customer_id = L.AccountID
	FROM EELPD_BankAnalysis_20250808$ I
	JOIN LeadInfo L ON I.[Application Number] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	--(241518 rows affected)



	Select [LOAN_ACCOUNT_NO], [Application Number], [ROW_INDEX], [Month], [Credits_Nos], [Credits_Value], [Chq_Returns_IW]
		, [Field_1], [Field_5], [Field_10], [Field_15], [Field_20], [Field_25], [Average], [IFSC_CODE]
		, [JYM_LEAD_ID], [JYM_Exist], [Customer_id]
	From EELPD_BankAnalysis_20250808$


	----Checking For Existing Records in TXN table
	Select Count(*)
	--SELECT [Application Number], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, I.JYM_Exist, I.JYM_Customer_id
	--UPdate I SET JYM_Exist = 1
	FROM EELPD_BankAnalysis_20250808$ I
	JOIN Txn_Bank_Analysis_details T ON I.JYM_LEAD_ID = T.LeadId  AND I.JYM_Customer_id = T.Customer_id


	Select LeadId, Count(LeadId) Cnt , Customer_id
	From Txn_Bank_Analysis_details
	Group by LeadId , Customer_id
	Having Count(LeadId) > 12
	
	Select Distinct JYM_LEAD_ID
	--INTO #StageTable_LEAD_ID
	FROM EELPD_BankAnalysis_20250808$		--22959

	Select Distinct LeadId
	--INTO #TXNTable_LEAD_ID
	FROM Txn_Bank_Analysis_details		--25545

	SELECT  I.JYM_LEAD_ID , T.LeadId
	FROM #StageTable_LEAD_ID I
	JOIN #TXNTable_LEAD_ID T ON I.JYM_LEAD_ID = T.LeadId	--22956 leads alredy in TXN table

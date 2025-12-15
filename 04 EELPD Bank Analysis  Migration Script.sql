USE EFL_Live_29052025
USE Pre_live_EFL_2
USE EFL_Live_PostActivity_08062025


	Select Count(*) From EELPD_BankAnalysis_20250808$	--241764 (Revised 241566)(241518 are Migrated lead) Select 241566 - 241518 = 48 records 4 leads
		
	--Alter Table EELPD_BankAnalysis_20250808$ ADD JYM_LEAD_ID INT NULL ;
	--Alter Table EELPD_BankAnalysis_20250808$ ADD JYM_Exist INT NULL ;
	--Alter Table EELPD_BankAnalysis_20250808$ ADD Customer_id INT NULL ;

	--Update Jym Lead Id to check given data in migrated records or not
	SELECT [Application Number], LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID 
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELPD_BankAnalysis_20250808$ I
	JOIN LeadInfo L ON I.[Application Number] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	WHERE JYM_LEAD_ID <> L.LeadId

	--(2,41,518 rows affected) Completion time: 2025-08-08T11:24:45.8460720+05:30
	
	SELECT [Application Number], LOAN_ACCOUNT_NO 
	FROM EELPD_BankAnalysis_20250808$ 
	WHERE JYM_LEAD_ID is Not null	--241518 Reccords 22958 Leads (Select 22958 * 12 )
	WHERE JYM_LEAD_ID is null		--48 Reccords 4 Leads
	----('LOAN000005075485' , 'LOAN000005075508' , 'LOAN000005075558' , 'LOAN000005075489' )


	----Checking For Existing Records in TXN table
	SELECT COUNT(*)
	--SELECT [Application Number], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID
	--UPdate I SET JYM_Exist = 1
	FROM EELPD_BankAnalysis_20250808$ I
	JOIN Txn_Bank_Analysis_details T ON I.JYM_LEAD_ID = T.LeadId
	
	--(241494 rows affected) Completion time: 2025-08-08T11:55:14.8924862+05:30

	SELECT --Distinct I.*
			COUNT(Distinct I.JYM_LEAD_ID)
	FROM EELPD_BankAnalysis_20250808$  I
	JOIN [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details	   T ON I.JYM_LEAD_ID = T.LeadId
	-- Data Existed For 22956 Leads in live Table of 241735 records 
	-- Data Existed For 22956 Leads in Stage Table of 241494 records 

	SELECT Count(*) Cnt, [Application Number], [LOAN_ACCOUNT_NO], [JYM_LEAD_ID], [ROW_INDEX], [IFSC_CODE] , [Month]
		--, [Credits_Nos], [Credits_Value], [Chq_Returns_IW]
		--, [Field_1], [Field_5], [Field_10], [Field_15], [Field_20], [Field_25], [Average], [JYM_Exist]
	FROM EELPD_BankAnalysis_20250808$
	GROUP BY [LOAN_ACCOUNT_NO], [Application Number], [JYM_LEAD_ID], [ROW_INDEX], [IFSC_CODE], [Month], Sbo
	HAVING Count(*) > 1
	--Order By [LOAN_ACCOUNT_NO], [Application Number], [JYM_LEAD_ID], [ROW_INDEX]
			-- 381 Records are showing as duplicate 

	SELECT Txn_ID, Sno, Months, Credits_Nos, Credits_Value, Chq_Returns, 1_days, 5_days, 10_days, 15_days, 20_days, 25_days, Average
		, user_id, timestamp, LeadId, Customer_id, IFSCCODE
	FROM [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details		--278780 Records

	Select TOP 1 *  From [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details	--278780

	Select Count(Sno) Cnt ,  LeadId ,	Customer_id 
	From [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details Group by LeadId ,	Customer_id 
	Order by Count(Sno) DESC 
	
	Select Distinct Count(Sno) Cnt ,  LeadId ,	Customer_id , Sno  , Months 
	From [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details Group by LeadId ,	Customer_id , Sno , Months
	Order by Count(Sno) DESC 

	Select * From [EFL_Live_PostActivity_08062025].dbo.Txn_Bank_Analysis_details WHERE LeadId = 87771 AND Customer_id = 162471 order by Txn_ID
	Select Customer_Id ,  * From [EFL_Live_PostActivity_08062025].dbo.Mast_Management_Info WHERE PotentialID = 87771
	Select NAME ,  * From [EFL_Live_PostActivity_08062025].dbo.Mast_Account_Info  WHERE TXN_ID = 154440

	SELECT A.Sno , A.LeadId, A.AccountID, A.IFSC_CODE
		, Left(A.Month, 3) Month
		, A.Credits_Nos, A.Credits_Value, A.Chq_Returns_IW
		, A.Field_1, A.Field_5, A.Field_10, A.Field_15, A.Field_20,	A.Field_25
		, (A.Field_1+A.Field_5+A.Field_10+A.Field_15+A.Field_20+A.Field_25)/6.00	Average
		, A.Average	, 1 , Getdate() 
	FROM (SELECT Row_Number() Over (PARTITION By B.LeadId, B.AccountID, A.IFSC_CODE Order By COnvert(Int, ROW_INDEX)) Sno 
				, Month, Credits_Nos, Credits_Value, Chq_Returns_IW
				, Field_1, Field_5, Field_10, Field_15, Field_20, Field_25, Average, IFSC_CODE
				, B.LeadId, B.AccountID, B.OldLeadId, B.OldLan
		 FROM EELPD_BankAnalysis_20250808$(Nolock) A 
		JOIN LeadInfo B ON A.[Application Number] = B.OldLeadId AND A.LOAN_ACCOUNT_NO = B.OldLan
			--ORDER BY B.LeadId, B.AccountID, A.IFSC_CODE, Sno
		) A 
		--Where A.Sno<=12
		--WHERE A.Sno > 12
	ORDER BY OldLeadId, OldLan, LeadId, IFSC_CODE, Sno


USE EFL_Live_29052025
	Select * From EELPD_BankAnalysis_20250808$

Select top 1000 * From Txn_Bank_Analysis_details order by Txn_ID Desc, LeadId Desc ;

Select top 1000 * From Txn_Bank_Analysis_details WHERE Customer_id = 146140 Order by Txn_ID


Select * From Mast_account_info Where txn_id = 146140

	Select LeadId, Count(LeadId) Cnt , Customer_id
	From Txn_Bank_Analysis_details
	Group by LeadId , Customer_id
	Having Count(LeadId) > 12
	

	---------------------===============================================================
	--Select * Into Txn_Bank_Analysis_details_backup20250808 From Txn_Bank_Analysis_details
	--Select Count(*) From Txn_Bank_Analysis_details_backup20250808
	
	Select * Into #Txn_Bank_Analysis_details From Txn_Bank_Analysis_details Where 1 = 2
	Select * From #Txn_Bank_Analysis_details
	
	Insert Into #Txn_Bank_Analysis_details
		( Sno, Months, Credits_Nos, Credits_Value, Chq_Returns
			, [1_days], [5_days], [10_days], [15_days], [20_days], [25_days], Average
			, user_id, timestamp, LeadId, Customer_id, IFSCCODE 
		)
	SELECT A.Sno , Left(A.Month, 3) , A.Credits_Nos, A.Credits_Value, A.Chq_Returns_IW
		, A.Field_1, A.Field_5, A.Field_10, A.Field_15, A.Field_20,	A.Field_25
		, Convert(Numeric(18,2) , (A.Field_1+A.Field_5+A.Field_10+A.Field_15+A.Field_20+A.Field_25)/6.00) Average
		, 1 , Getdate(), A.LeadId, A.AccountID, IFSC_CODE 
	FROM ( SELECT Row_Number()Over (PARTITION By B.LeadId, B.AccountID, A.IFSC_CODE Order By COnvert(Int, ROW_INDEX)) Sno 
				, Month, Credits_Nos, Credits_Value, Chq_Returns_IW
				, Field_1, Field_5, Field_10, Field_15, Field_20, Field_25, Average, IFSC_CODE
				, B.LeadId, B.AccountID, B.OldLeadId, B.OldLan
			FROM EELPD_BankAnalysis_20250808$(Nolock) A 
			JOIN LeadInfo B ON A.[Application Number] = B.OldLeadId AND A.LOAN_ACCOUNT_NO = B.OldLan
		) A 
	ORDER BY OldLeadId, OldLan, LeadId, IFSC_CODE, Sno

	--(241518 rows affected) Completion time: 2025-08-08T15:23:28.3737271+05:30
	
	SELECT B.OldLan [LOAN_ACCOUNT_NO], B.OldLeadId [Application Number]
		, Sno [ROW_INDEX], Months [Month], Credits_Nos [Credits_Nos], Credits_Value [Credits_Value]
		, Chq_Returns [Chq_Returns_IW]
		, [1_days] [Field_1], [5_days] [Field_5], [10_days] [Field_10], [15_days] [Field_15], [20_days] [Field_20], [25_days] [Field_25]
		, Average [Average], A.IFSCCODE [IFSC_CODE], A.user_id, A.timestamp
	INto EELPD_BankAnalysis_20250808$_MetaData20250808
	From #Txn_Bank_Analysis_details(Nolock) A 
	Join LeadInfo(Nolock) B On A.LeadId = B.LeadId and A.Customer_id = B.AccountID
	
	--(241518 rows affected) Completion time: 2025-08-08T15:25:57.1443139+05:30

	--Dear EFL Analytic Team,
	--	I have migrated EEL PD Bank Analysis into the EFL_Live_29052025 database on the 59.2019 server.
		
	--	Stage table in 59 : EELPD_BankAnalysis_20250808$
	--	Pulled back migration For Data validation: EELPD_BankAnalysis_20250808$_MetaData20250808
		
	--	Please cross-check and confirm if there are any missing fields or updates required.

	---------------------Old Script for reference===============================================================

	
	INSERT INTO #Txn_Bank_Analysis_details
		( Sno, Months, Credits_Nos, Credits_Value, Chq_Returns
			, [1_days], [5_days], [10_days], [15_days], [20_days], [25_days], Average
			, user_id, timestamp, LeadId, Customer_id, IFSCCODE 
		)
	SELECT A.Sno
		, Left(A.Month, 3)
		, A.Credits_Nos, A.Credits_Value, A.Chq_Returns_IW
		, A.Field_1, A.Field_5, A.Field_10, A.Field_15, A.Field_20,	A.Field_25
		, (A.Field_1+A.Field_5+A.Field_10+A.Field_15+A.Field_20+A.Field_25)/6.00
		, 1 , Getdate(), A.LeadId, A.AccountID, IFSC_CODE 
	FROM (
			SELECT Row_Number()Over (PARTITION By B.LeadId, B.AccountID Order By COnvert(Int, ROW_INDEX)) Sno 
				, Month, Credits_Nos, Credits_Value, Chq_Returns_IW
				, Field_1, Field_5, Field_10, Field_15, Field_20, Field_25, Average, IFSC_CODE
				, B.LeadId, B.AccountID, B.OldLeadId
			FROM BankAnalysis_20250110$(Nolock) A 
			JOIN LeadInfo(Nolock) B On A.[LOAN_ACCOUNT_NO]=B.OldLan
		) A --Where A.Sno<=12
	ORDER BY OldLeadId, A.LeadId, Sno



	SELECT B.OldLan [LOAN_ACCOUNT_NO], B.OldLeadId [Application Number]
		, Sno [ROW_INDEX], Months [Month], Credits_Nos [Credits_Nos], Credits_Value [Credits_Value]
		, Chq_Returns [Chq_Returns_IW]
		, [1_days] [Field_1], [5_days] [Field_5], [10_days] [Field_10], [15_days] [Field_15], [20_days] [Field_20], [25_days] [Field_25]
		, Average [Average], A.IFSCCODE [IFSC_CODE], A.user_id, A.timestamp
	From Txn_Bank_Analysis_details(Nolock) A 
	Join LeadInfo(Nolock) B On A.LeadId = B.LeadId and A.Customer_id = B.AccountID


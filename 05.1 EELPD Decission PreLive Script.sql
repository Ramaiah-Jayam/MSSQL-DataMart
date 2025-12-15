USE Pre_live_EFL_2 ;

--Select * Into EELDecisionFormScreenFields_20250811$  From [192.168.1.59].[EFL_migration].dbo.EELDecisionFormScreenFields_20250811$
--(28220 rows affected) Completion time: 2025-08-18T18:41:17.2917715+05:30 

Select * From sys.tables WHERE name like '%$%' Order by modify_date Desc ;

	Select * FROM EELDecisionFormScreenFields_20250811$ 
	
Select Count(*) FROM EELDecisionFormScreenFields_20250811$
Select Count(*) FROM EELDecisionFormScreenFields_20250811$_MetaData20250818
Select Count(*) FROM EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250818

-----------------------==========================================================
	SELECT * FROM MAST_Sanction_Mitigates
	SELECT * FROM Mast_ConditionInfo

	SELECT TXN_ID, Mitigates_Names FROM MAST_Sanction_Mitigates(NOLOCK)	WHERE Flag = 'S'
	SELECT TXN_ID, Mitigates_Names FROM MAST_Sanction_Mitigates(NOLOCK) WHERE Flag = 'R'
	
	Select top 20 * From Mast_save_Sanction_Mitigates order by 1 Desc
	Select top 20 * From Mast_Core_Decision_save_Mitigates_Grid_Data order by 1 Desc
	Select top 20 * From Mast_Reject_Mitigates_Grid_Data  order by 1 Desc
	Select top 20 * From Mast_save_Mitigates_Grid_Data order by 1 Desc

	Select top 2 * From Mast_Core_Decision_save_Mitigates_Grid_Data --Save Sanction mitigates Decission
	Select top 2 * From Mast_Reject_Mitigates_Grid_Data				--Save Rejection mitigates Decission
	Select top 2 * From Mast_save_Mitigates_Grid_Data				--Save Conditions

--1) Master Validation--------

	SELECT Distinct S.Value, Mi.TXN_ID, Mi.Mitigates_Names
	FROM EELDecisionFormScreenFields_20250811$ I
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = mi.Mitigates_Names Collate Database_default
	Order by Mi.TXN_ID
		
	SELECT I.[Lead ID], I.LOAN_ACCOUNT_NO , L.leadid, S.ID,  S.Value, Mi.TXN_ID, Mi.Mitigates_Names
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN LeadInfo L  ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = mi. Mitigates_Names Collate Database_default
	WHERE  Mi.TXN_ID is null
	Order by L.leadid, S.ID

	Select * FROM EELDecisionFormScreenFields_20250811$ Where [Sanction mitigates] like '%Decent Busi%'
	Select * FROM EELDecisionFormScreenFields_20250811$ Where LOAN_ACCOUNT_NO = 'LOAN000005046597'

	---need to update above Sanction mitigates value 'AcceptableApplication, Good Customer profile  , Meets the approval/policy criteria   , Property in prime location  , Decent Networth  , Good family background  , Positive market feedback  , Traditional customer  , No Existing obligations  , Decent Busi'
	--to 'AcceptableApplication, Good Customer profile  , Meets the approval/policy criteria   , Property in prime location  , Decent Networth  , Good family background  , Positive market feedback  , Traditional customer  , No Existing obligations  ,  Decent Business Vintage'

	--UPdate EELDecisionFormScreenFields_20250811$ 
	--SET [Sanction mitigates] = 'AcceptableApplication, Good Customer profile  , Meets the approval/policy criteria   , Property in prime location  , Decent Networth  , Good family background  , Positive market feedback  , Traditional customer  , No Existing obligations  ,  Decent Business Vintage'
	--Where LOAN_ACCOUNT_NO = 'LOAN000005046597'

	
--2) Decision Field Validation
	Select * FROM EELDecisionFormScreenFields_20250811$	WHERE Decision = 'NULL'
	Select * FROM EELDecisionFormScreenFields_20250811$	WHERE Decision is Null ;

	
--3) Update Jym Lead Id to check given data in migrated records or not
	Alter Table EELDecisionFormScreenFields_20250811$ ADD JYM_LEAD_ID INT NULL , JYM_Exist INT NULL ;
		

	SELECT [Lead ID], LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID 
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
		--(28204 rows affected) Completion time: 2025-08-12T10:34:12.2121061+05:30

	SELECT [Lead ID], LOAN_ACCOUNT_NO , JYM_LEAD_ID
	FROM EELDecisionFormScreenFields_20250811$ 
	WHERE JYM_LEAD_ID is null	--16  Records are not in migration list
		
	----Checking For Existing Records in TXN table
	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, T.*
	--UPDATE I SET JYM_Exist = 1
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN Mast_save_Sanction_Mitigates T ON I.JYM_LEAD_ID = T.PotentialNo
	--WHERE JYM_LEAD_ID = 5332
		--(1 row affected JYM_LEAD_ID = 5332) in migration
		
--4) Checking Duplicate records in given data

		Select Count(JYM_LEAD_ID) Cnt, JYM_LEAD_ID 
		FROM EELDecisionFormScreenFields_20250811$ 
		Group by JYM_LEAD_ID 
		Having Count(JYM_LEAD_ID) > 1
		--all are single records

--------------------------------------Insert Mitigates===================================

		--Select * Into Mast_save_Sanction_Mitigates_backup20250818	From Mast_save_Sanction_Mitigates			--(3002 rows affected)
			SELECT Count(*) FROM Mast_save_Sanction_Mitigates_backup20250818
		--Select * Into Mast_Core_Decision_save_Mitigates_Grid_Data_backup20250818 From Mast_Core_Decision_save_Mitigates_Grid_Data 		--(26 rows affected)
			SELECT Count(*) FROM Mast_Core_Decision_save_Mitigates_Grid_Data_backup20250818
			
		Select * Into #Mast_save_Sanction_Mitigates From Mast_save_Sanction_Mitigates Where 1 =2
		Select * FROM #Mast_save_Sanction_Mitigates
	
Insert Into #Mast_save_Sanction_Mitigates
	(
	--Select top 2 TxnID, 
		PotentialNo
		--, Query_raised, Filename, Filepath
		, Applied_loan_amount, Eligible_Amount, Roi, Tenure, Foir, Ltv
		, Decision, EMI_Per_month
		, UserId, LastModifiedDate
		, Sanction_Screen_Terms, Sanction_mitigates, Rejection_mitigates, Reject, Remarks, Applied_amount
		--, [Current_Tranaction_Date], [Tran_Date], [First_tran_date]
	--From Mast_save_Sanction_Mitigates
	)
SELECT I.JYM_LEAD_ID
	--, NULL [Query raised and resolution option], NULL [Latest CAM report], NULL [Document upload]
	, NULL Sanction_Loan_Amount, ISnull(Cast([Eligible loan amount] as Numeric(18,2)), 0) Eligible_Amount
	, cast(I.[ROI] as Money) ROI, cast(I.[Tenure] as Money) Tenure, Isnull(cast(I.FOIR  as Money), 0) FOIR, cast(I.LTV  as Money) LTV
	, Case I.Decision WHEN 'Approve' THEN 1 END Decision, cast([EMI Per month] as Money) EMI_Per_month
	, 1 UserId, Getdate() LastModifiedDate
	, [Sanction Screen Terms & Conditions], NULL [Sanction mitigates], NULL [Rejection mitigates]
	, I.Reject, [Remark], Cast([Applied loan amount] as Money) Applied_amount
FROM EELDecisionFormScreenFields_20250811$  I 
LEFT JOIN Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
WHERE I.JYM_LEAD_ID is not null AND JYM_Exist is null AND SM.PotentialNo is null

--(28203 rows affected) Completion time: 2025-08-18T19:06:08.9739304+05:30

		Select * From Mast_Core_Decision_save_Mitigates_Grid_Data Order by 1 Desc
		Select * Into #Mast_Core_Decision_save_Mitigates_Grid_Data From Mast_Core_Decision_save_Mitigates_Grid_Data Where 1 =2
		Select * FROM #Mast_Core_Decision_save_Mitigates_Grid_Data

	INSERT INTO #Mast_Core_Decision_save_Mitigates_Grid_Data
		( Lead_ID , Condition , Description )
	SELECT I.JYM_LEAD_ID , Mi.TXN_ID , NULL
	FROM EELDecisionFormScreenFields_20250811$  I 
	Join Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = ltrim(rtrim(mi. Mitigates_Names)) Collate Database_default
	WHERE I.JYM_LEAD_ID is not null AND JYM_Exist is null 

--(29839 rows affected) Completion time: 2025-08-18T19:12:03.5704275+05:30

-----------------------Fetch Data ==================================

	SELECT OldLeadId [Lead ID], OldLan [LOAN_ACCOUNT_NO], '' [CIF Number]
		, Case SM.Query_raised When 'S' Then 'Select' When 1 Then 'A' When 2 Then 'B' When 3 Then 'C' When 4 Then 'D' END [Query raised and resolution option]
		, '' [Latest CAM report], Filepath [Document upload]
		, Applied_amount [Applied loan amount], Eligible_Amount [Eligible loan amount], Roi [ROI], Tenure [Tenure]
		, Foir [FOIR], Ltv [LTV]
		, Case Decision When 1 Then 'Sanction' When 2 Then 'Reject' When 3 Then 'Hold' END Decision
		, EMI_Per_month [EMI Per month]
		, Sanction_Screen_Terms [Sanction Screen Terms & Conditions]
		, S.Mitigates_Names [Sanction mitigates]
		, R.Mitigates_Names [Rejection mitigates], Reject [Reject], Remarks [Remark]
		, L.LeadId JYM_LEAD_ID
	--Into EELDecisionFormScreenFields_20250811$_MetaData20250818
	FROM  Mast_save_Sanction_Mitigates SM
	LEFT JOIN LeadInfo L On SM.PotentialNo = L.LeadId
	LEFT JOIN MAST_Sanction_Mitigates S  ON SM.Sanction_mitigates	= S.TXN_ID
	LEFT JOIN MAST_Sanction_Mitigates R  ON SM.Rejection_mitigates	= R.TXN_ID
	WHERE UserId = 1 AND cast(LastModifiedDate as Date) = '2025-08-18' --Cast(Getdate() as Date)
	ORDER BY SM.TxnID 

--(28203 rows affected) Completion time: 2025-08-18T19:17:17.5116056+05:30

Select * From EELDecisionFormScreenFields_20250811$_MetaData20250818

	SELECT G.TxnID, G.Lead_ID, C.Mitigates_Names  Condition, G.Description
	INTO EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250818
	FROM Mast_save_Sanction_Mitigates SM
	JOIN Mast_Core_Decision_save_Mitigates_Grid_Data G ON Case Decision When 1 Then SM.PotentialNo END = G.Lead_ID
	JOIN MAST_Sanction_Mitigates C ON G.Condition = C.Txn_ID AND C.Flag = 'S'
	WHERE UserId = 1 AND cast(LastModifiedDate as Date) = Cast(Getdate() as Date)
	order by SM.TxnID , G.TxnID, G.Lead_ID
	--(29838 rows affected) Completion time: 2025-08-18T19:18:54.3800386+05:30

Select * From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812

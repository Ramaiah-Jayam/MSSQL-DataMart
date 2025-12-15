
USE EFL_Live ;

	Select Count(*) FROM EELDecisionFormScreenFields_20250811$		--28220

	Select top 2 * From Mast_save_Sanction_Mitigates order by 1 Desc
	Select top 2 * From Mast_Core_Decision_save_Mitigates_Grid_Data order by 1 Desc
	Select top 2 * From Mast_Reject_Mitigates_Grid_Data  order by 1 Desc
	Select top 2 * From Mast_save_Mitigates_Grid_Data order by 1 Desc

	SELECT * FROM MAST_Sanction_Mitigates
	SELECT * FROM Mast_ConditionInfo

	SELECT TXN_ID, Mitigates_Names FROM MAST_Sanction_Mitigates(NOLOCK)	WHERE Flag = 'S'	--Sanction Mitigations
	SELECT TXN_ID, Mitigates_Names	FROM MAST_Sanction_Mitigates(NOLOCK) WHERE Flag = 'R'	--Reject Mitigations

	Select * From Mast_Core_Decision_save_Mitigates_Grid_Data	 --Save Sanction mitigates Decission
	Select * From Mast_Reject_Mitigates_Grid_Data				 --Save Rejection mitigates Decission
	Select * From Mast_save_Mitigates_Grid_Data					 --Save Conditions


	SELECT [Lead ID], LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID 
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	WHERE ISNULL(JYM_LEAD_ID, '') <> ISNULL(L.LeadId, '')

		-- out of 28220 Records only 28204 records are in Migrations (Select 28220 - 28204 = 16 are after migration leads)

Select 28202 + 1 + 1 --(Updated + Insert + Existing)
		
----Checking For Existing Records in TXN table

--UPdate EELDecisionFormScreenFields_20250811$ SET JYM_Exist = NULL ;

	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, T.*
	--UPDATE I SET JYM_Exist = 1
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN Mast_save_Sanction_Mitigates T ON I.JYM_LEAD_ID = T.PotentialNo AND Applied_loan_amount IS NOT NULL ;
	WHERE I.JYM_LEAD_ID <> T.PotentialNo
		--(1 row affected JYM_LEAD_ID = 5332) in migration
		--(1 row affected JYM_LEAD_ID = 16660) in Live
		-- 28203 leads alredy created in live table

	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, T.*
	--UPDATE I SET JYM_Exist = 1
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN Mast_save_Sanction_Mitigates T ON I.JYM_LEAD_ID = T.PotentialNo
	WHERE I.JYM_LEAD_ID <> 16660

	Sanction_mitigates , Decision , Rejection_mitigates 

	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, *
	FROM EELDecisionFormScreenFields_20250811$ I
	WHERE JYM_Exist = 1

	SELECT * FROM Mast_save_Sanction_Mitigates WHERE Sanction_Screen_Terms IS NOT NULL ; --3619
	SELECT * FROM Mast_save_Sanction_Mitigates WHERE Applied_loan_amount IS NOT NULL ;
	SELECT * FROM Mast_save_Sanction_Mitigates WHERE Eligible_Amount IS NOT NULL ;
	
	SELECT * FROM Mast_save_Sanction_Mitigates WHERE PotentialNo in ( 5332, 16660)

	SELECT I.JYM_LEAD_ID
		, NULL Sanction_Loan_Amount, ISnull(Cast([Eligible loan amount] as Numeric(18,2)), 0) Eligible_Amount
		, cast(I.[ROI] as Money) ROI, cast(I.[Tenure] as Money) Tenure, Isnull(cast(I.FOIR  as Money), 0) FOIR, cast(I.LTV  as Money) LTV
		, Case I.Decision WHEN 'Approve' THEN 1 END Decision, cast([EMI Per month] as Money) EMI_Per_month
		, 1 UserId, Getdate() LastModifiedDate
		, [Sanction Screen Terms & Conditions], NULL [Sanction mitigates], NULL [Rejection mitigates]
		, I.Reject, [Remark], Cast([Applied loan amount] as Money) Applied_amount
	FROM EELDecisionFormScreenFields_20250811$  I 
	LEFT JOIN Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
	WHERE I.JYM_LEAD_ID   in ( 5332, 16660)
	
	SELECT SM.*
	FROM Mast_save_Sanction_Mitigates SM
	INNER JOIN EELDecisionFormScreenFields_20250811$ I ON SM.PotentialNo = I.JYM_LEAD_ID
	WHERE I.JYM_LEAD_ID IS NOT NULL AND I.JYM_Exist IS NULL;					--==> 28202 records are going to Migrated


--4) Checking Duplicate records in given data

		Select Count(JYM_LEAD_ID) Cnt, JYM_LEAD_ID 
		FROM EELDecisionFormScreenFields_20250811$ 
		Group by JYM_LEAD_ID 
		Having Count(JYM_LEAD_ID) > 1
			--All are single records

		SELECT UserId, LastModifiedDate , Tran_Date, First_tran_date, Reject, Remarks
		FROM Mast_save_Sanction_Mitigates SM

		Select Distinct Reject  From EELDecisionFormScreenFields_20250811$

--------------------------------------Insert Mitigates===================================
	SELECT Count(*) FROM Mast_save_Sanction_Mitigates		--59697 
			--WHERE Migration_Remarks IS NOT NULL	;
			--WHERE Applied_loan_amount IS NOT NULL ;		--3620
			WHERE Applied_loan_amount IS NULL ;				--56077
															--==> Select 59696 + 1		(Total + Inserted)
															--==> Select 3618 +	28202
	SELECT SM.*
	FROM Mast_save_Sanction_Mitigates SM
	INNER JOIN EELDecisionFormScreenFields_20250811$ I ON SM.PotentialNo = I.JYM_LEAD_ID
	WHERE I.JYM_LEAD_ID IS NOT NULL 
		AND I.JYM_Exist IS NULL;



	Select * Into #Mast_save_Sanction_Mitigates From Mast_save_Sanction_Mitigates --Where 1 =2
	
	SELECT Count(*) FROM #Mast_save_Sanction_Mitigates		--59726			= 59727
			WHERE Migration_Remarks IS NOT NULL	;

	--Alter Table #Mast_save_Sanction_Mitigates ADD Migration_Remarks Varchar(255) NULL ;

	UPDATE SM
	SET   SM.Applied_loan_amount   = NULL
		, SM.Eligible_Amount       = ISNULL(CAST(I.[Eligible loan amount] AS NUMERIC(18,2)), 0)
		, SM.Roi                   = CAST(I.[ROI] AS MONEY)
		, SM.Tenure                = CAST(I.[Tenure] AS MONEY)
		, SM.Foir                  = ISNULL(CAST(I.FOIR AS MONEY), 0)
		, SM.Ltv                   = CAST(I.LTV AS MONEY)
		--, SM.Decision              = CASE I.Decision WHEN 'Approve' THEN 1 END
		, SM.EMI_Per_month         = CAST(I.[EMI Per month] AS MONEY)
		, SM.Sanction_Screen_Terms = I.[Sanction Screen Terms & Conditions]
		--, SM.Sanction_mitigates    = NULL
		--, SM.Rejection_mitigates   = NULL
		--, SM.Reject                = I.Reject
		, SM.Remarks               = I.[Remark]
		, SM.Applied_amount        = CAST(I.[Applied loan amount] AS MONEY)
 		--, SM.UserId                = 1
		--, SM.LastModifiedDate      = GETDATE()
		--, [Tran_Date], [First_tran_date]
		, Migration_Remarks		= CONCAT('Updated on ', convert(VARCHAR(50), Cast(Getdate() AS DATE)))
	--Select Count(*)
	FROM #Mast_save_Sanction_Mitigates SM
	INNER JOIN EELDecisionFormScreenFields_20250811$ I ON SM.PotentialNo = I.JYM_LEAD_ID
	WHERE I.JYM_LEAD_ID IS NOT NULL 
		--AND I.JYM_Exist IS NULL;
		AND I.JYM_LEAD_ID <> 16660

		--(28202 rows affected)
	Select Count(*) FROM EELDecisionFormScreenFields_20250811$ 
	Select Reject FROM EELDecisionFormScreenFields_20250811$ WHERE JYM_Exist IS NOT NULL

	INSERT INTO Mast_save_Sanction_Mitigates
		(	PotentialNo
			, Applied_loan_amount, Eligible_Amount, Roi, Tenure, Foir, Ltv
			, Decision, EMI_Per_month
			, UserId, LastModifiedDate
			, Sanction_Screen_Terms, Sanction_mitigates, Rejection_mitigates, Reject, Remarks, Applied_amount
			, Migration_Remarks
		)
	SELECT I.JYM_LEAD_ID
		, NULL Sanction_Loan_Amount, ISnull(Cast([Eligible loan amount] as Numeric(18,2)), 0) Eligible_Amount
		, cast(I.[ROI] as Money) ROI, cast(I.[Tenure] as Money) Tenure, Isnull(cast(I.FOIR  as Money), 0) FOIR, cast(I.LTV  as Money) LTV
		, Case I.Decision WHEN 'Approve' THEN 1 END Decision, cast([EMI Per month] as Money) EMI_Per_month
		, 1 UserId, Getdate() LastModifiedDate
		, [Sanction Screen Terms & Conditions], NULL [Sanction mitigates], NULL [Rejection mitigates]
		, I.Reject, [Remark], Cast([Applied loan amount] as Money) Applied_amount
		, CONCAT('Migrated on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Migration_Remarks
	--Select Count(*)
	FROM EELDecisionFormScreenFields_20250811$  I 
	LEFT JOIN Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
	WHERE I.JYM_LEAD_ID is not null AND JYM_Exist is null AND SM.PotentialNo is null

--LEAD_ID	8764 Records is going to insert

	-- Total Records		= 28220
	-- Migrated Lead ID     = 28204
	-- Existed Records		= 1	(28203 Has to Migrated)
	-- MIgrating Records	= 1	(1 Records is Inserted;  28202 Has to Update)

--------------------------------------Insert Mitigates Grid===================================

		Select * From Mast_Core_Decision_save_Mitigates_Grid_Data Order by 1 Desc
		Select * Into #Mast_Core_Decision_save_Mitigates_Grid_Data From Mast_Core_Decision_save_Mitigates_Grid_Data --Where 1 =2
		Select Count(*) FROM #Mast_Core_Decision_save_Mitigates_Grid_Data		--==> 3932
				
----Checking For Existing Records in TXN table

	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, JYM_Exist, T.*
		--UPDATE I SET JYM_Exist = 1
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN #Mast_Core_Decision_save_Mitigates_Grid_Data T ON I.JYM_LEAD_ID = T.Lead_ID
	WHERE I.JYM_LEAD_ID <> T.Lead_ID
		--(1 row affected JYM_LEAD_ID = 5332) in migration
		--(1 row affected JYM_LEAD_ID = 16660) in migration
		-- LEAD_ID 16660 alredy created in live table

	SELECT JYM_LEAD_ID, 	[Sanction mitigates]	FROM EELDecisionFormScreenFields_20250811$  I  WHERE I.JYM_LEAD_ID in ( 16660 )
	SELECT * FROM #Mast_Core_Decision_save_Mitigates_Grid_Data WHERE Lead_ID  in ( 16660, 5332 )
	
	SELECT I.JYM_LEAD_ID , Mi.TXN_ID , Mitigates_Names
	FROM EELDecisionFormScreenFields_20250811$  I 
	Join Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = ltrim(rtrim(mi. Mitigates_Names)) Collate Database_default
	WHERE I.JYM_LEAD_ID  = 16660 


	INSERT INTO #Mast_Core_Decision_save_Mitigates_Grid_Data
		( Lead_ID , Condition , Description )
	SELECT I.JYM_LEAD_ID , Mi.TXN_ID , NULL
	FROM EELDecisionFormScreenFields_20250811$  I 
	Join #Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = ltrim(rtrim(mi. Mitigates_Names)) Collate Database_default
	WHERE I.JYM_LEAD_ID is not null --AND JYM_Exist is null 
		AND I.JYM_LEAD_ID <> 16660 

		--(29836 rows affected) Completion time: 2025-08-18T19:12:03.5704275+05:30
		--(29837 rows affected) Completion time: 2025-12-13T14:16:51.6773785+05:30

		Select * 
		From Mast_Core_Decision_save_Mitigates_Grid_Data  G
		JOIN Mast_save_Sanction_Mitigates M ON G.LEAD_ID = M.PotentialNo --AND G.Condition = M.TXN_ID
		WHERE Migration_Remarks IS NOT NULL
		
		WHERE Migration_Remarks IS NOT NULL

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
	Into  EELDecisionFormScreenFields_20250811$_MetaData20251213$
	FROM  Mast_save_Sanction_Mitigates SM
	LEFT JOIN LeadInfo L On SM.PotentialNo = L.LeadId
	LEFT JOIN MAST_Sanction_Mitigates S  ON SM.Sanction_mitigates	= S.TXN_ID
	LEFT JOIN MAST_Sanction_Mitigates R  ON SM.Rejection_mitigates	= R.TXN_ID
	WHERE SM.Migration_Remarks IS NOT NULL
	Order by SM.TxnID 
			
			--28203 rows affected
	
	Select Count(*) From EELDecisionFormScreenFields_20250811$_MetaData20251213$
	
	SELECT G.TxnID, G.Lead_ID, C.Mitigates_Names  Condition, G.Description
	INTO  EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20251213$
	FROM Mast_save_Sanction_Mitigates SM
	JOIN Mast_Core_Decision_save_Mitigates_Grid_Data G ON Case Decision When 1 Then SM.PotentialNo END = G.Lead_ID
	JOIN MAST_Sanction_Mitigates C ON G.Condition = C.Txn_ID AND C.Flag = 'S'
	WHERE SM.Migration_Remarks IS NOT NULL
	order by SM.TxnID , G.TxnID, G.Lead_ID
		
		--29836 rows affected
		--(29837 rows affected) Completion time: 2025-12-13T14:18:50.4865991+05:30
	
	Select * From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20251205

			Select Count(*) From EELDecisionFormScreenFields_20250811$_MetaData20251213$
			Select Count(*) From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20251213$

------------------------------------======================================================================
USE EFL_Live

Select top 1 * From [EFL_Datamart].dbo.EELDecisionFormScreenFields_20250811$_MetaData20251205 			

Select top 1 * From [EFL_Datamart].dbo.EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20251205 WHERE LEAD_ID = 8764

Select top 1 * From [EFL_Live].dbo.EELDecisionFormScreenFields_20250811$ WHERE JYM_LEAD_ID = 8764
8764

	SELECT I.JYM_LEAD_ID , Mi.TXN_ID , NULL

	Select [Sanction mitigates], JYM_LEAD_ID, JYM_Exist 
	FROM EELDecisionFormScreenFields_20250811$  I  
	Join Mast_save_Sanction_Mitigates SM ON I.JYM_LEAD_ID = SM.PotentialNo WHERE JYM_LEAD_ID = 8764
	CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
	LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = ltrim(rtrim(mi. Mitigates_Names)) Collate Database_default
	WHERE I.JYM_LEAD_ID is not null AND JYM_Exist is null 

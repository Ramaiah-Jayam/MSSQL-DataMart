USE EFL_Migration
USE Pre_Live_EFL_2
USE EFL_Live

Select * From sys.tables WHERE name like '%$%' Order by modify_date Desc ;

Select Count(*) From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812
Select Count(*) From EELDecisionFormScreenFields_20250811$_MetaData20250812
Select Count(*) From EELDecisionFormScreenFields_20250811$		--28220

-----------------------==========================================================
	SELECT * FROM MAST_Sanction_Mitigates
	SELECT * FROM Mast_ConditionInfo

		SELECT TXN_ID, Mitigates_Names FROM MAST_Sanction_Mitigates(NOLOCK)	WHERE Flag = 'S'	--Sanction Mitigations
		SELECT TXN_ID, Mitigates_Names	FROM MAST_Sanction_Mitigates(NOLOCK) WHERE Flag = 'R'	--Reject Mitigations
			
		Select top 20 * From Mast_save_Sanction_Mitigates order by 1 Desc
		Select top 20 * From Mast_Core_Decision_save_Mitigates_Grid_Data order by 1 Desc
		Select top 20 * From Mast_Reject_Mitigates_Grid_Data  order by 1 Desc
		Select top 20 * From Mast_save_Mitigates_Grid_Data order by 1 Desc

		Select S.PotentialNo
		From Mast_save_Sanction_Mitigates		S
		JOIN Mast_Core_Decision_save_Mitigates_Grid_Data SG ON S.PotentialNo = SG.Lead_ID
		JOIN Mast_Reject_Mitigates_Grid_Data			RG  ON S.PotentialNo = RG.Lead_ID
		JOIN Mast_save_Mitigates_Grid_Data			CG	    ON S.PotentialNo = CG.Lead_ID
			
			Declare @Lead_id Int = 82217
			SELECT --A.* , B.*
			B.TXN_ID, B.Txn_ID ConditionID, B.Condition_Name Condition_Name, Description Decision_Name
			FROM Mast_save_Mitigates_Grid_Data(NOLOCK) A
			JOIN Mast_ConditionInfo(NOLOCK) B ON B.Txn_ID = A.Condition
			WHERE Lead_ID = @Lead_id

			SELECT --A.* , B.*
				TxnID, B.Mitigates_Names Condition, Description, Condition ConditionID
			FROM Mast_Reject_Mitigates_Grid_Data(NOLOCK) A
			JOIN MAST_Sanction_Mitigates(NOLOCK) B ON A.Condition = B.TXN_ID
			WHERE Lead_ID = @Lead_id

			SELECT  --A.* , B.*
				Lead_ID, B.Mitigates_Names Condition, Description, Condition Condition_Id
			FROM Mast_Core_Decision_save_Mitigates_Grid_Data(NOLOCK) A
			JOIN MAST_Sanction_Mitigates(NOLOCK) B ON A.Condition = B.TXN_ID
			WHERE Lead_ID = @Lead_id
			--order by Lead_ID

			SELECT PotentialNo,  Query_raised, Filename, Filepath, Applied_loan_amount, Eligible_Amount, Roi, Tenure, Foir, Ltv
				, Decision, EMI_Per_month, UserId, LastModifiedDate, Sanction_Screen_Terms
				, Sanction_mitigates, Rejection_mitigates, Reject, Remarks, Applied_amount
			FROM Mast_save_Sanction_Mitigates
			WHERE PotentialNo = @Lead_Id

			Select Distinct Query_raised
			FROM Mast_save_Sanction_Mitigates

			SELECT TxnID TXN_ID, Lead_ID
				, CASE WHEN Condition = 1 THEN 'Credit' WHEN Condition = 2 THEN 'Legal' 
						WHEN Condition = 3 THEN 'OPS' WHEN Condition = 4 THEN 'OPS disbursal' 
						WHEN Condition = 5 THEN 'RCU' WHEN Condition = 6 THEN 'Technical' END Condition
				, Condition TxnID, Description
			FROM Mast_save_Mitigates_Grid_Data(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			-------------Insert Queries
			INSERT INTO Mast_save_Sanction_Mitigates 
				( PotentialNo, LanNo, Query_raised, Filename, Filepath, Applied_loan_amount, Eligible_Amount
				, Roi, Tenure, Foir, Ltv, Decision, EMI_Per_month, UserId, LastModifiedDate, Sanction_Screen_Terms, Sanction_mitigates
				, Rejection_mitigates, Reject, Remarks, Applied_amount, Tran_Date, First_tran_date
				)
			VALUES (@Lead_id, @LanNo, @Queryraised, @filename, @filepath, @Amount, @Eligibleamount
				, @Roi, @tenure, @Foir, @Ltv, @decision, @Emi, @UserId, GETDATE(), @scanction, @decisionone
				, @mitigates, @Reject, @Remarks, @Applied_amount, @TranDate, isnull(@FTranDate, @TranDate)
				)

			INSERT INTO Mast_ImageUpload_S3_info (PotentialNo, Doc_Name, Doc_Path)
			SELECT PotentialNo, Filename, REPLACE(Filepath, '../ScanDoc/Uploads', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments')
			FROM Mast_save_Sanction_Mitigates(NOLOCK)
			WHERE PotentialNo = @PotentialNo

			INSERT INTO Mast_Condition_Details (PotentialNo, Condition_Name, Decision_Name)
			SELECT A.Value, B.value, C.Value
			FROM dbo.Udf_Split(@Lead_id, '|') A
			LEFT JOIN dbo.Udf_Split(@Conditionname, '|') B ON A.Id = B.Id
			LEFT JOIN dbo.Udf_Split(@decisiontwo, '|') C ON A.Id = C.Id

			INSERT INTO Mast_save_Mitigates_Grid_Data (Lead_ID, Condition, Description)
			SELECT @LEAD_ID, B.value, C.Value
			FROM dbo.Udf_Split(@Condition, '|') B
			LEFT JOIN dbo.Udf_Split(@Description, '|') C ON B.Id = C.Id

--------------------------------------Validations=======================================================================
USE EFL_Migration ;

			Select * From MAST_Sanction_Mitigates
			SELECT * FROM Mast_ConditionInfo

			Select top 2 * From Mast_save_Sanction_Mitigates

			Select top 2 * From Mast_Core_Decision_save_Mitigates_Grid_Data --Save Sanction mitigates Decission
			Select top 2 * From Mast_Reject_Mitigates_Grid_Data		--Save Rejection mitigates Decission
			Select top 2 * From Mast_save_Mitigates_Grid_Data		--Save Conditions

Select * FROM EELDecisionFormScreenFields_20250811$ 
--From [192.168.1.59,2019].[EFL_Live_29052025].dbo.EELDecisionFormScreenFields_20250811$ 
USE EFL_Migration

--1) Master Validation--------
SELECT --L.leadid, S.ID, 
 Distinct S.Value, Mi.TXN_ID, Mi.Mitigates_Names
FROM EELDecisionFormScreenFields_20250811$ I
JOIN LeadInfo L  ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = mi. Mitigates_Names Collate Database_default
WHERE  Mi.TXN_ID is null
Order by L.leadid, S.ID

--2) Decision Field Validation

	Select * From MAST_Sanction_Mitigates

	Select * FROM EELDecisionFormScreenFields_20250811$
	WHERE Decision = 'NULL'

	
--3) Update Jym Lead Id to check given data in migrated records or not
	
	Select Count(*) From EELDecisionFormScreenFields_20250811$	--28220 
		
	Alter Table EELDecisionFormScreenFields_20250811$ ADD JYM_LEAD_ID INT NULL ;
	--Alter Table EELDecisionFormScreenFields_20250811$ ADD JYM_Exist INT NULL ;
		
	SELECT [Lead ID], LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID 
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
		--(28204 rows affected) Completion time: 2025-08-12T10:34:12.2121061+05:30

	SELECT [Lead ID], LOAN_ACCOUNT_NO , JYM_LEAD_ID
	FROM EELDecisionFormScreenFields_20250811$ 
	WHERE JYM_LEAD_ID is null	--16  Records are not in migration list
		
	----Checking For Existing Records in TXN table
	SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID
	FROM EELDecisionFormScreenFields_20250811$ I
	JOIN Mast_save_Sanction_Mitigates T ON I.JYM_LEAD_ID = T.PotentialNo
		--no rocords in migration
		
--4) Checking Duplicate records in given data

		Select Count(JYM_LEAD_ID) Cnt, JYM_LEAD_ID 
		FROM EELDecisionFormScreenFields_20250811$ 
		Group by JYM_LEAD_ID 
		Having Count(JYM_LEAD_ID) > 1
		--all are single records

--------------------------------------Insert Mitigates===================================
		Select top 10 * From Mast_save_Sanction_Mitigates Order by 1 Desc 

		Select * Into Mast_save_Sanction_Mitigates_backup20250812	From Mast_save_Sanction_Mitigates
		--92 Records

		Select * Into Mast_Core_Decision_save_Mitigates_Grid_Data_backup20250812 From Mast_Core_Decision_save_Mitigates_Grid_Data 
		--67 Records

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
SELECT L.LeadId
	--, NULL [Query raised and resolution option], NULL [Latest CAM report], NULL [Document upload]
	, NULL Sanction_Loan_Amount, ISnull(Cast([Eligible loan amount] as Numeric(18,2)), 0) Eligible_Amount
	, cast([ROI] as Money) ROI, cast([Tenure] as Money) Tenure, Isnull(cast(FOIR  as Money), 0) FOIR, cast(LTV  as Money) LTV
	, Case [Decision] WHEN 'Approve' THEN 1 END Decision, cast([EMI Per month] as Money) EMI_Per_month
	, 1 UserId, Getdate() LastModifiedDate
	, [Sanction Screen Terms & Conditions], NULL [Sanction mitigates], NULL [Rejection mitigates]
	, [Reject], [Remark], Cast([Applied loan amount] as Money) Applied_amount
FROM EELDecisionFormScreenFields_20250811$  I 
JOIN LeadInfo L  ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan

--(28204 rows affected) Completion time: 2025-08-11T18:37:38.2650938+05:30
--(28204 rows affected) Completion time: 2025-08-12T10:48:15.0635565+05:30

Select * From Mast_Core_Decision_save_Mitigates_Grid_Data Order by 1 Desc
		
		Select * Into #Mast_Core_Decision_save_Mitigates_Grid_Data From Mast_Core_Decision_save_Mitigates_Grid_Data Where 1 =2
		Select * FROM #Mast_Core_Decision_save_Mitigates_Grid_Data

INSERT INTO #Mast_Core_Decision_save_Mitigates_Grid_Data
	( Lead_ID , Condition , Description )
SELECT L.LeadId , Mi.TXN_ID , NULL
FROM EELDecisionFormScreenFields_20250811$  I 
JOIN LeadInfo L  ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
LEFT JOin MAST_Sanction_Mitigates mi ON ltrim(rtrim(S.Value)) Collate Database_default  = ltrim(rtrim(mi. Mitigates_Names)) Collate Database_default

--(29840 rows affected) Completion time: 2025-08-12T10:50:26.2250131+05:30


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
	--Into EELDecisionFormScreenFields_20250811$_MetaData20250812
	FROM  #Mast_save_Sanction_Mitigates SM
	LEFT JOIN LeadInfo L On SM.PotentialNo = L.LeadId
	LEFT JOIN MAST_Sanction_Mitigates S  ON SM.Sanction_mitigates	= S.TXN_ID
	LEFT JOIN MAST_Sanction_Mitigates R  ON SM.Rejection_mitigates	= R.TXN_ID
	Order by SM.TxnID 
	--(28204 rows affected) Completion time: 2025-08-12T10:52:44.8713900+05:30
	
	Select * From EELDecisionFormScreenFields_20250811$_MetaData20250812
	
	SELECT G.TxnID, G.Lead_ID, C.Mitigates_Names  Condition, G.Description
	--INTO  EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812
	FROM #Mast_save_Sanction_Mitigates SM
	JOIN #Mast_Core_Decision_save_Mitigates_Grid_Data G ON Case Decision When 1 Then SM.PotentialNo END = G.Lead_ID
	JOIN MAST_Sanction_Mitigates C ON G.Condition = C.Txn_ID AND C.Flag = 'S'
	order by SM.TxnID , G.TxnID, G.Lead_ID
	--(29839 rows affected) Completion time: 2025-08-12T10:55:22.6662882+05:30
	
	Select * From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812

------------------------------------======================================================================

SELECT top 10 G.TxnID, G.Lead_ID, C.Mitigates_Names  Condition, G.Description
FROM Mast_save_Sanction_Mitigates SM
JOIN Mast_Reject_Mitigates_Grid_Data G ON Case Decision When 2 Then SM.PotentialNo END = G.Lead_ID
JOIN MAST_Sanction_Mitigates C ON G.Condition = C.Txn_ID AND C.Flag = 'R' 
order by SM.TxnID Desc, TxnID, Lead_ID


SELECT G.TxnID, G.Lead_ID, C.Condition_Name  Condition, G.Description
FROM Mast_save_Mitigates_Grid_Data G
JOIN Mast_ConditionInfo C ON G.Condition = C.Txn_ID 
order by TxnID, Lead_ID


--SELECT Max(TxnID) TxnID, Lead_ID, Max(C.Condition_Name)  Condition, Concat(Description, ',')  Description
--FROM Mast_Core_Decision_save_Mitigates_Grid_Data G
--JOIN Mast_ConditionInfo C ON G.Condition = C.Txn_ID 
--Group by Lead_ID

Select * From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812


SELECT I.[Lead ID] , I.LOAN_ACCOUNT_NO , L.leadid JYM_Lead_ID, S.ID, S.Value, Mi.ID,  Mi.Condition
FROM EELDecisionFormScreenFields_20250811$ I
JOIN LeadInfo L  ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
CROSS APPLY dbo.Udf_Split([Sanction mitigates], ',') s
LEFT JOin (Select  ROW_NUMBER() Over (Partition by Lead_ID Order by TxnID) ID , * 
			FROM EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250812 
			) mi ON L.LeadId = Mi.Lead_ID AND S.ID = Mi.ID
WHERE ltrim(rtrim(S.Value)) Collate Database_default  <> isnull(mi.Condition, '') Collate Database_default




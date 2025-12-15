
USE EFL_Live

--Select * FROM Txn_CoreDecisionForm_Hold						Order by 1 Desc ;
--Select * FROM Txn_CoreDecisionForm_reject						Order by 1 Desc ;
Select * FROM Txn_CoreDecisionForm_Details						Order by 1 Desc ;
--Select * FROM Txn_CoreDecision_Details						Order by 1 Desc ;
Select * FROM Txn_PersonalGuarantee_Details						Order by 1 Desc ;
Select * FROM Txn_CorporateGuarantee_Details					Order by 1 Desc ;
--Select * FROM Txn_AdditionGuarantee_Details					Order by 1 Desc ;
Select * FROM Txn_SanctionConditions_Details					Order by 1 Desc ;
Select * FROM Txn_SanctionLetterConditions_Details				Order by 1 Desc ;
Select * FROM Txn_DisbursementConditions_Details				Order by 1 Desc ;
--Select * FROM Txn_Collateral_Core_Decision_Info				Order by 1 Desc ;
--Select * FROM Mast_Core_Decision_save_Mitigates_Grid_Data		Order by 1 Desc ;


Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$					--12817
Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$				--16638
Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$				--1490
Select Count(*) From CoreDecisionDec24_AdditionalSanctionConditions_20250812$	--7246	
Select Count(*) From CoreDecisionDec24_SanctionLetter_20250812$					--2686
Select Count(*) From CoreDecisionDec24_ConditionDisbursment_20250812$			--1340
Select Count(*) From CoreDecisionDec24_OpportunityFor_20250812$					--Not Migrating data due Multiple Selections Records for each lead	
Select Count(*) From CoreDecisionDec24_Reject_20250812$							--Not Migrating data due to Multiple Selections For Each Reject Resions 			
Select Count(*) From CoreDecisionDec24_20250812$								--Not Migrating data due not avilable Collatral ID	

------Cross Checking previous data
	Select * INTO #Txn_CoreDecisionForm_Details			  FROM Txn_CoreDecisionForm_Details			
	Select * INTO #Txn_PersonalGuarantee_Details		  FROM Txn_PersonalGuarantee_Details			
	Select * INTO #Txn_CorporateGuarantee_Details		  FROM Txn_CorporateGuarantee_Details			
	Select * INTO #Txn_SanctionConditions_Details		  FROM Txn_SanctionConditions_Details			
	Select * INTO #Txn_SanctionLetterConditions_Details	  FROM Txn_SanctionLetterConditions_Details	
	Select * INTO #Txn_DisbursementConditions_Details	  FROM Txn_DisbursementConditions_Details		

--Back Up table 
Select * INTO Txn_CoreDecisionForm_Details_20251213			  FROM Txn_CoreDecisionForm_Details			--(33369 rows affected)
Select * INTO Txn_PersonalGuarantee_Details_20251213		  FROM Txn_PersonalGuarantee_Details		--(7652 rows affected)	
Select * INTO Txn_CorporateGuarantee_Details_20251213		  FROM Txn_CorporateGuarantee_Details		--(540 rows affected)	
Select * INTO Txn_SanctionConditions_Details_20251213		  FROM Txn_SanctionConditions_Details		--(5543 rows affected)	
Select * INTO Txn_SanctionLetterConditions_Details_20251213	  FROM Txn_SanctionLetterConditions_Details	--(9670 rows affected)
Select * INTO Txn_DisbursementConditions_Details_20251213	  FROM Txn_DisbursementConditions_Details	--(360 rows affected)	


SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId
--Out of 12817 Records only 10971 records matching with migration data (Select 12817 - 10971 = 1846 are after migration leads )

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LEAD_ID
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN MAST_LEAD_INFO L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LEAD_ID


Select 10907 + 59 + 5 --(Updated + Insert + Existing)
Select 10912 + 59 + 5 --(Updated + Insert + Existing)	

	---------Validation For Existing records

Select I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist, T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN #Txn_CoreDecisionForm_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1
	AND	Decision_Authority IS NULL


Select * From CoreDecisionDec24_BaseDetails_20250815$ WHERE JYM_LEAD_ID In (	 82147 , 78727 , 76450 , 79526 , 81826  )
Select * From #Txn_CoreDecisionForm_Details	WHERE Lead_ID in (  82147 , 78727 , 76450 , 79526 , 81826  )

Select M.* 
From Txn_CoreDecisionForm_Details	 M 
JOIN CoreDecisionDec24_BaseDetails_20250815$  I ON M.Lead_ID = I.JYM_LEAD_ID 
WHERE Lead_ID Not in (  82147 , 78727 , 76450 , 79526 , 81826  )

---===============================================

UPDATE T
SET   T.Decision_Authority =       
			CASE I.[Decision Authority / Committee]             
				WHEN 'NA'                          THEN 0 
                WHEN 'CC-1 (MD Madam)'             THEN 1                 
				WHEN 'CC-2 (Suhas Gore)'           THEN 2 
                WHEN 'CC-3'                        THEN 3                 
				WHEN 'HO (Self-Authority)'         THEN 4 
                WHEN 'CRM (Self-Authority)'        THEN 5            END
    , T.Decision_AuthName       = LTRIM(RTRIM(I.[Decision Authority (Name)]))
    , T.Decision_AuthNameOther  = LTRIM(RTRIM(I.[In Presence of (other names if any)]))
    , T.Approved_Exposure       = CASE WHEN ISNUMERIC(I.[Approved Exposure Net]) = 1  THEN I.[Approved Exposure Net] END
    , T.Sanctioned_SIDBI        = CASE I.[Sanctioned under EFL / SIDBI] WHEN 'EFL'    THEN 1  WHEN 'SIDBI' THEN 2 WHEN 'NA'  THEN 0 END
    , T.LTV                     = CASE WHEN ISNUMERIC(I.[LTV (if Property Case)]) = 1 THEN CAST(I.[LTV (if Property Case)] AS MONEY) END
    , T.Payment_Terms           = CASE I.[PaymentTermsifPropertyCase]   
										WHEN 'To Customer' THEN 1 
										WHEN 'To Property Seller (after Sale Deed)' THEN 2
                                        WHEN 'To Property Seller (during Sale Deed)' THEN 3  
										WHEN 'NA'  THEN 0		                                END
    , T.PropOwner_Proof         = CASE I.[One Property Ownership Proof to be taken before disbursement]
                                        WHEN 'Yes (Not verified during sanction)' THEN 'Y'
                                        WHEN 'No (Verified during sanction)'      THEN 'N'
                                        WHEN 'NA'                                 THEN '0'   END
    , T.PropOwner_Copies        = CASE I.[PO Copies to be taken before Disbursement]  WHEN 'NA'                         THEN 0 
                                        WHEN 'No (Taken During Sanction)' THEN 1      WHEN 'To be Taken (1 No.)'        THEN 2 
                                        WHEN 'To be Taken (2 Nos.)'       THEN 3      WHEN 'To be Taken (3 Nos.)'       THEN 4
                                        WHEN 'To be Taken (4 Nos.)'       THEN 5      WHEN 'To be Taken (5 Nos.)'       THEN 6  END
    , T.EMI_AcNo                = I.[EMI to be taken from (Bank Account Number)]
    , T.EMI_Bank_Name           = I.[EMI to be taken from (Bank Name)]
    , T.GroupTurnover_PerY      = CAST(I.[Group Turnover Per Annum] AS MONEY)
    , T.DMS_Score               = CAST(I.[DMS Score] AS MONEY)
    , T.BankingScore            = CAST(I.[Banking Score] AS MONEY)
    , T.FH_MOS_Score            = CAST(I.[FH-MOS Score (Secured)] AS MONEY)
    , T.Security_Score          = CAST(I.[Security Score] AS MONEY)
    , T.Customer_Score          = CAST(I.[Customer Score (as per Credit)] AS MONEY)
    , T.IRR                     = CAST(I.[IRR (Other Commercials as per policy)] AS MONEY)
    , T.Ele_Bill_PerM           = CAST(I.[Electricity Bill Amount Per Month (Lacs)] AS MONEY)
    , T.Create_UserId           = 1
    --, T.Create_Date             = GETDATE()
    , T.Remarks                 = CONCAT('Update FinOne Date on ', CONVERT(VARCHAR(50), CAST(GETDATE() AS DATE)))
    , T.TypeValue               = 1
--Select Count(*)
FROM Txn_CoreDecisionForm_Details AS T
INNER JOIN CoreDecisionDec24_BaseDetails_20250815$ AS I     ON T.Lead_ID = I.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID IS NOT NULL
		AND Lead_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )

---10907 Records only going to updated
--Select 10907 + 59
--(10907 rows affected) Completion time: 2025-12-13T12:36:40.8798324+05:30

SELECT * FROM #Txn_CoreDecisionForm_Details WHERE Lead_ID  in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;

INSERT INTO Txn_CoreDecisionForm_Details (
	--SELECT TOP 4 Txn_id, 
		Lead_ID, Decision_Authority
		, Decision_AuthName, Decision_AuthNameOther 
		, Approved_Exposure
		, Sanctioned_SIDBI, LTV
		, Payment_Terms, PropOwner_Proof, PropOwner_Copies
		, EMI_AcNo, EMI_Bank_Name
		, GroupTurnover_PerY
		, DMS_Score, BankingScore, FH_MOS_Score, Security_Score, Customer_Score, IRR, Ele_Bill_PerM
		, Create_UserId, Create_Date, Remarks, TypeValue
	--FROM Txn_CoreDecisionForm_Details
	)
SELECT Distinct JYM_LEAD_ID
	, Case [Decision Authority / Committee] 
			WHEN 'NA' Then 0 
			WHEN 'CC-1 (MD Madam)' Then 1 
			WHEN 'CC-2 (Suhas Gore)' Then 2 
			WHEN 'CC-3' Then 3 WHEN 'HO (Self-Authority)' Then 4 
			WHEN 'CRM (Self-Authority)' Then 5 
				END Decision_Authority
	, ltrim(Rtrim([Decision Authority (Name)])) AuthorityName
	, ltrim(Rtrim([In Presence of (other names if any)])) othernames
	, CASE WHEN ISNUMERIC([Approved Exposure Net]) = 1 Then [Approved Exposure Net] END Approved_Exposure
	, CASE [Sanctioned under EFL / SIDBI] WHEN 'EFL' Then 1 WHEN 'SIDBI' Then 2 WHEN 'NA' THEN 0 END Sanctioned_SIDBI
	, CASE WHEN ISNUMERIC([LTV (if Property Case)]) = 1 Then cast([LTV (if Property Case)] as Money) END LTV
	, CASE [PaymentTermsifPropertyCase] WHEN 'To Customer' Then 1 
			WHEN 'To Property Seller (after Sale Deed)' THEN 2 
			WHEN 'To Property Seller (during Sale Deed)' THEN 3  WHEN 'NA' THEN 0 END Payment_Terms
	,  Case [One Property Ownership Proof to be taken before disbursement] 
			When 'Yes (Not verified during sanction)' Then 'Y' 
			When 'No (Verified during sanction)' Then 'N' WHen 'NA' Then '0' END PropOwner_Proof
	,  Case [PO Copies to be taken before Disbursement] 
				When 'NA' Then 0 
				When 'No (Taken During Sanction)' Then 1 
				When 'To be Taken (1 No.)' Then 2 
				When 'To be Taken (2 Nos.)' Then 3
				When 'To be Taken (3 Nos.)' Then 4
				When 'To be Taken (4 Nos.)' Then 5
				When 'To be Taken (5 Nos.)' Then 6
			END PropOwner_Copies
	, [EMI to be taken from (Bank Account Number)], [EMI to be taken from (Bank Name)]
	, Cast([Group Turnover Per Annum] as Money) GroupTurnover_PerY
	, Cast([DMS Score] as Money) DMS_Score, Cast([Banking Score] as Money) Banking_Score
	, Cast([FH-MOS Score (Secured)] as Money) FH_MOS_Score
	, Cast([Security Score] as Money) Security_Score
	, Cast([Customer Score (as per Credit)] as Money) Customer_Score
	, Cast([IRR (Other Commercials as per policy)] as Money) IRR, Cast([Electricity Bill Amount Per Month (Lacs)] as Money) Ele_Bill_PerM
	, 1 Create_UserId, getdate() Create_Date
	, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks, 1 SantionTypeValue
--SELECT Count(*)
FROM CoreDecisionDec24_BaseDetails_20250815$ I
LEFT Join Txn_CoreDecisionForm_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
WHERE JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL

---59 Records only going to Insert

--(59 rows affected) Completion time: 2025-12-13T12:37:37.0242820+05:30

--------------Fetch Of Core Decision  Base Details

SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, Case CD.Decision_Authority When 0 THEN 'NA'  WHEN 1 THEN 'CC-1 (MD Madam)' When 2 THEN 'CC-2 (Suhas Gore)' When 3 
			THEN 'CC-3' When 4 THEN 'HO (Self-Authority)' When 5 THEN 'CRM (Self-Authority)'  END [Decision Authority / Committee]
	, CD.Decision_AuthName [Decision Authority (Name)], CD.Decision_AuthNameOther [In Presence of (other names if any)]
	, CD.Approved_Exposure [Approved Exposure (Net)]
	, CASE CD.Sanctioned_SIDBI When 0 THEN 'NA' When 1 THEN 'EFL' WHEN 2 Then 'SIDBI' END  [Sanctioned under EFL / SIDBI]
	, CD.LTV [LTV (if Property Case)]
	, CASE CD.Payment_Terms WHEN 0 THEN 'NA' WHEN 1 THen 'To Customer'  
			WHEN 2 THEN 'To Property Seller (after Sale Deed)'  
			WHEN 3 THEN 'To Property Seller (during Sale Deed)' END [PaymentTermsifPropertyCase]
	, CASE CD.PropOwner_Proof When 'Y' THEN 'Yes (Not verified during sanction)'  
			When 'N' THEN 'No (Verified during sanction)' WHEN '0' THEN 'NA' END [One Property Ownership Proof to be taken before disbursement]
	, CASE CD.PropOwner_Copies When 0 THEN 'NA'  
			When 1 THEN 'No (Taken During Sanction)' 
			When 2 THEN 'To be Taken (1 No.)'  
			When 3 THEN 'To be Taken (2 Nos.)' 
			When 4 THEN 'To be Taken (3 Nos.)' 
			When 5 THEN 'To be Taken (4 Nos.)' 
			When 6 THEN 'To be Taken (5 Nos.)' 
			END  [PO Copies to be taken before Disbursement]
	
	, CD.EMI_AcNo  [EMI to be taken from (Bank Account Number)]
	, CD.EMI_Bank_Name [EMI to be taken from (Bank Name)], CD.GroupTurnover_PerY [Group Turnover Per Annum], CD.DMS_Score [DMS Score]
	, CD.BankingScore [Banking Score], CD.FH_MOS_Score [FH-MOS Score (Secured)], CD.Security_Score [Security Score]
	, CD.Customer_Score [Customer Score (as per Credit)], CD.IRR[IRR], CD.Ele_Bill_PerM [Electricity Bill Amount Per Month (Lacs)]
	, CD.Lead_ID JYM_LEAD_ID , CD.Txn_id CDF_Txn_ID
--INTO CoreDecisionDec24_BaseDetails_20250815$_MetaData20251213$
--Select Count(*)
FROM Txn_CoreDecisionForm_Details	CD				
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
WHERE Remarks IS NOT NULL

--(10966 rows affected)

Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$

Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$_MetaData20251213$

-----===========================================================================================================================

Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$		--16638

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId

--Out of 16638 Records only 16626 records matching with migration data (Select 16638 - 16626 = 12 are not migrationg those are leads are created after migration )

--Select 16638 - 12 - 12 = 16614 are Only Goin to Migrate

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LEAD_ID
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I
JOIN MAST_LEAD_INFO  L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LEAD_ID

	
--Alter Table CoreDecisionDec24_PersonGuarantee_20250812$ ADD JYM_Exist_live INT NULL ;

	---------Validation For Existing records
Select Distinct I.JYM_LEAD_ID , M.Lead_ID , I.JYM_Exist, JYM_Exist_live , M.*
--Update I SET JYM_Exist_live = 1
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I
JOIN #Txn_PersonalGuarantee_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--JOIN #Txn_PersonalGuarantee_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1

Select * FROM CoreDecisionDec24_PersonGuarantee_20250812$ I WHERE JYM_Exist = 1
Select * FROM CoreDecisionDec24_PersonGuarantee_20250812$ I WHERE JYM_Exist_live = 1

SELECT * FROM #Txn_CoreDecisionForm_Details WHERE Lead_ID  in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;
Select * From #Txn_PersonalGuarantee_Details WHERE Lead_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;		--76450, 78727

Select * From CoreDecisionDec24_PersonGuarantee_20250812$  WHERE JYM_LEAD_ID in ( 78727 , 76450 ) ;
Select * From #Txn_PersonalGuarantee_Details  WHERE LEAD_ID in ( 78727 , 76450 ) ;

Select * From CoreDecisionDec24_PersonGuarantee_20250812$  WHERE JYM_LEAD_ID in ( 82147, 79526 , 81826 ) ;
Select * From #Txn_PersonalGuarantee_Details  WHERE LEAD_ID in ( 82147, 79526 , 81826 ) ;
		--For 5 existing leads in Main table contain (8 + 4) 12 records in PersonalGuarantee Which are not going to migrate

--Select * Into Txn_PersonalGuarantee_Details_backup20250815 From Txn_PersonalGuarantee_Details
--Select * From Txn_PersonalGuarantee_Details_backup20250815 

--Select * Into #Txn_PersonalGuarantee_Details From Txn_PersonalGuarantee_Details Where 1 = 2
Select Count(*) From Txn_PersonalGuarantee_Details		---Select 7652 + 16614		= 24266

INSERT INTO Txn_PersonalGuarantee_Details
	( CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId, Create_Date, Remarks )

SELECT DISTINCT M.Txn_ID, I.JYM_LEAD_ID, [Personal Guarantee/Co-applicant (Name)], [With 1 SPDC]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I			
LEFT JOIN Txn_PersonalGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
	--AND M.Remarks IS NOT NULL 
	AND JYM_LEAD_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )
	--AND M.Remarks = 'Migration on 2025-08-18'

--(16614 rows affected) Completion time: 2025-12-01T16:11:17.4838431+05:30

---Fetch

	SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], PersonalGuarantee [Personal Guarantee/Co-applicant (Name)], With1SPDC [With 1 SPDC]
		, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
	INTO CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20251213$
	FROM Txn_PersonalGuarantee_Details	CD			
	JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
	AND CD.Remarks = 'Migration on 2025-12-13'

Select Distinct Remarks  From #Txn_PersonalGuarantee_Details

Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20251201$

-----===========================================================================================================================
Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$		--1490

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LEAD_ID
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I
JOIN MAST_LEAD_INFO  L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LEAD_ID

	--All 1490 records matching with migration data 

Select 0 + 1490 + 0 --(Updated + Insert + Existing)
	

	---------Validation For Existing records
Select Distinct I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist --, T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I
JOIN #Txn_CorporateGuarantee_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1


SELECT * FROM #Txn_CoreDecisionForm_Details WHERE Lead_ID  in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;

Select * From CoreDecisionDec24_CorporateGuarantee_20250812$  WHERE JYM_LEAD_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;
Select * From #Txn_CorporateGuarantee_Details					 WHERE Lead_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;	


--Select * Into Txn_CorporateGuarantee_Details_backup20250815 From Txn_CorporateGuarantee_Details
--Select * From Txn_CorporateGuarantee_Details_backup20250815

--Select * Into #Txn_CorporateGuarantee_Details From Txn_CorporateGuarantee_Details Where 1 = 2
Select * From Txn_CorporateGuarantee_Details		--==>Select 540  + 1490 => 2030

Insert Into Txn_CorporateGuarantee_Details
	( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Corporate Guarantee (Name)], [With SPDC], [SPDC Number]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I			
LEFT JOIN Txn_CorporateGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
	--AND M.Remarks = 'Migration on 2025-08-18'
	--AND M.Remarks IS NOT NULL 
	AND JYM_LEAD_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )


----Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], CD.CorporateGuarantee [Corporate Guarantee (Name)]
	, CD.WithSPDC [With SPDC], CD.SPDCNumber [SPDC Number]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
--INTO CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20251213$
From Txn_CorporateGuarantee_Details CD		
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
AND CD.Remarks = 'Migration on 2025-12-13'

Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20251213$

-----===========================================================================================================================
Select Count(*) FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$	-- 7246
Select Count(*) FROM Txn_SanctionConditions_Details								-- 5011 5543

	---------Validation For Existing records
SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LEAD_ID
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I
JOIN MAST_LEAD_INFO L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LEAD_ID
	
	--Out of 7246 Records only 7243 records matching with migration data (Select 7246 - 7243 = 3 are not migrationg those are leads are created after migration )


Select 0 + 7238 + 2 + 3  --(Updated + Insert + Existing + Not In Fresh Migration)

Select Distinct I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist , T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I
JOIN #Txn_SanctionConditions_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1

	Select * From CoreDecisionDec24_AdditionalSanctionConditions_20250812$  WHERE JYM_LEAD_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;
	Select * From #Txn_SanctionConditions_Details WHERE Lead_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;		--76450, 78727

--Select * Into Txn_SanctionConditions_Details_backup20250815 From Txn_SanctionConditions_Details 
--SELECT * FROM Txn_SanctionConditions_Details_backup20250815

	--Select * Into #Txn_SanctionConditions_Details From Txn_SanctionConditions_Details Where 1 = 2
	SELECT Count(*) FROM Txn_SanctionConditions_Details	--==> Select 5543 +  7238 = 12781

--Alter table Txn_SanctionConditions_Details Alter column SanctionConditions Nvarchar(Max) NULL ;

INSERT INTO Txn_SanctionConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId, Create_Date, Remarks )

SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Additional Sanction Conditions]
	, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
--Select Count(*)
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I			
LEFT JOIN Txn_SanctionConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
	--AND M.Remarks IS NOT NULL 
	--AND M.Remarks = 'Migration on 2025-08-18'
	 AND JYM_LEAD_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )


--(7238 rows affected) Completion time: 2025-12-01T16:41:21.6457417+05:30

---Fetch
	SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], SanctionConditions [Additional Sanction Conditions]
		, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
	INTO CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20251213$
	FROM Txn_SanctionConditions_Details CD	
	JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
	AND CD.Remarks = 'Migration on 2025-12-13'

Select * From CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20251213$

-----===========================================================================================================================
Select Count(*) FROM CoreDecisionDec24_SanctionLetter_20250812$			--2686
Select Count(*) FROM #Txn_SanctionLetterConditions_Details				--9670

	---------Validation For Existing records
SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_SanctionLetter_20250812$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId

SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LEAD_ID
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_SanctionLetter_20250812$ I
JOIN MAST_LEAD_INFO  L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LEAD_ID
	
	--Out of 2686 Records only 2686 records matching with migration data (Select 2686 - 2686 = 0 are not migrationg those are leads are created after migration )

Select 0 + 2684 + 2 --(Updated + Insert + Existing)

Select Distinct I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist , T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_SanctionLetter_20250812$ I
JOIN #Txn_SanctionLetterConditions_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1

	Select * From CoreDecisionDec24_SanctionLetter_20250812$  WHERE JYM_LEAD_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;
	Select * From #Txn_SanctionLetterConditions_Details WHERE Lead_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;

Select Count(*) FROM Txn_SanctionLetterConditions_Details				-- Select 9670 + 2684 ==> 12354

--Alter table Txn_SanctionLetterConditions_Details Alter column SanctionLetterConditions Nvarchar(Max) NULL ;


Insert Into Txn_SanctionLetterConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Special Conditions to be Mentioned in Sanction Letter (if any)]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
--Select Count(*)
FROM CoreDecisionDec24_SanctionLetter_20250812$ I			
LEFT JOIN Txn_SanctionLetterConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
	--AND M.Remarks IS NOT NULL 
	--AND M.Remarks = 'Migration on 2025-08-18'
		 AND JYM_LEAD_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )

--(2684 rows affected) Completion time: 2025-12-01T16:54:24.3025448+05:30

----Fetch 
	SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
		, SanctionLetterConditions [Special Conditions to be Mentioned in Sanction Letter (if any)]
		, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
	--INTO CoreDecisionDec24_SanctionLetter_20250812$_MetaData20251213$
	FROM Txn_SanctionLetterConditions_Details	CD 
	JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
	AND CD.Remarks = 'Migration on 2025-12-13'

Select * From CoreDecisionDec24_SanctionLetter_20250812$_MetaData20251213$

-----===========================================================================================================================
Select Count(*) FROM Txn_DisbursementConditions_Details					--355
Select Count(*) FROM CoreDecisionDec24_ConditionDisbursment_20250812$	--1340

	---------Validation For Existing records
SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId
--Out of 1340 Records only 1339 records matching with migration data (Select 1340 - 1339 = 1 are not migrationg those are leads are created after migration )

Select 0 + 1338 + 1 --(Updated + Insert + Existing)

Select Distinct I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist , T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I
JOIN #Txn_DisbursementConditions_Details T ON I.JYM_LEAD_ID = T.Lead_ID
WHERE JYM_Exist = 1

	Select * From CoreDecisionDec24_ConditionDisbursment_20250812$  WHERE JYM_LEAD_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;
	Select * From #Txn_DisbursementConditions_Details WHERE Lead_ID in ( 82147 , 78727 , 76450 , 79526 , 81826 ) ;		--76450, 78727

	--Alter table Txn_DisbursementConditions_Details Alter column DisbursementConditions Nvarchar(Max) NULL ;
	Select Count(*) From Txn_DisbursementConditions_Details	--Select 360 + 1338 == 1698

INSERT INTO Txn_DisbursementConditions_Details
	( CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Any other Conditions to be Complied before Disbursement]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I			
LEFT JOIN Txn_DisbursementConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
	--AND M.Remarks IS NOT NULL 
	--AND M.Remarks = 'Migration on 2025-08-18'
		 AND JYM_LEAD_ID Not in ( 82147 , 78727 , 76450 , 79526 , 81826 )


	--(1338 rows affected) Completion time: 2025-12-01T17:00:34.1342835+05:30

---Fetch
	SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
		, DisbursementConditions [Any other Conditions to be Complied before Disbursement]
		, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
	INTO CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20251213$
	FROM Txn_DisbursementConditions_Details	CD		
	JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
	AND CD.Remarks = 'Migration on 2025-12-13'

	SELECT Count(*) FROM CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20251213$

-----===========================================================================================================================


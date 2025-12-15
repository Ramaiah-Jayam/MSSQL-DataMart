
USE Pre_Live_EFL_2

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

Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$			--12817
Select Count(*) From CoreDecisionDec24_20250812$						--Not Migrating data due not avilable Collatral ID							
Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$				
Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$				
Select Count(*) From CoreDecisionDec24_AdditionalSanctionConditions_20250812$		
Select Count(*) From CoreDecisionDec24_SanctionLetter_20250812$					
Select Count(*) From CoreDecisionDec24_ConditionDisbursment_20250812$			
Select Count(*) From CoreDecisionDec24_OpportunityFor_20250812$		--Not Migrating data due Multiple Selections Records for each lead	
Select Count(*) From CoreDecisionDec24_Reject_20250812$				--Not Migrating data due to Multiple Selections For Each Reject Resions 			

------Cross Checking previous data
--Select * INTO #Txn_CoreDecisionForm_Details		  FROM Txn_CoreDecisionForm_Details				WHERE Cast(Create_Date as Date) != '2025-08-18' ;
--Select * INTO #Txn_PersonalGuarantee_Details		  FROM Txn_PersonalGuarantee_Details			WHERE Cast(Create_Date as Date) != '2025-08-18' ;
--Select * INTO #Txn_CorporateGuarantee_Details		  FROM Txn_CorporateGuarantee_Details			WHERE Cast(Create_Date as Date) != '2025-08-18' ;
--Select * INTO #Txn_SanctionConditions_Details		  FROM Txn_SanctionConditions_Details			WHERE Cast(Create_Date as Date) != '2025-08-18' ;
--Select * INTO #Txn_SanctionLetterConditions_Details FROM Txn_SanctionLetterConditions_Details		WHERE Cast(Create_Date as Date) != '2025-08-18' ;
--Select * INTO #Txn_DisbursementConditions_Details	  FROM Txn_DisbursementConditions_Details		WHERE Cast(Create_Date as Date) != '2025-08-18' ;


SELECT [Lead ID], LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
WHERE I.JYM_LEAD_ID <> L.LeadId

---------Validation For Existing records
Select I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist, T.*
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN #Txn_CoreDecisionForm_Details T ON I.JYM_LEAD_ID = T.Lead_ID

SELECT * FROM #Txn_CoreDecisionForm_Details				WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 )
SELECT * FROM #Txn_PersonalGuarantee_Details			WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 ) --(exist for 78727, 76450 lead)
SELECT * FROM #Txn_CorporateGuarantee_Details			WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 )
SELECT * FROM #Txn_SanctionConditions_Details			WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 ) --(exist for 78727, 76450)
SELECT * FROM #Txn_SanctionLetterConditions_Details		WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 ) --(exist for 81826 , 82147, 79526)
SELECT * FROM #Txn_DisbursementConditions_Details		WHERE Lead_ID in (76450 , 78727, 79526 , 81826 , 82147 ) --(exist for 76450 )




USE Pre_live_EFL_2
--------------========Inserting Basic Datials
--Select * Into Txn_CoreDecisionForm_Details_backup20250813 From Txn_CoreDecisionForm_Details
Select * From Txn_CoreDecisionForm_Details_backup20250813

--Alter table Txn_CoreDecisionForm_Details Alter Column Decision_AuthNameOther varchar(510) NULL ;

Select * Into #Txn_CoreDecisionForm_Details From Txn_CoreDecisionForm_Details Where 1 = 2
Select * From #Txn_CoreDecisionForm_Details


Insert Into Txn_CoreDecisionForm_Details (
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
SELECT Count(*)
FROM CoreDecisionDec24_BaseDetails_20250815$ I
LEFT Join #Txn_CoreDecisionForm_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
WHERE JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL


--(10966 rows affected) Completion time: 2025-08-15T14:34:54.1412468+05:30

--LeadID 2907, 81784 are already exist in TXN table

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
--INTO CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815
FROM #Txn_CoreDecisionForm_Details	CD				
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId


--Select Distinct Approved_Exposure From Txn_CoreDecisionForm_Details
--Select Distinct [Approved Exposure (Net)] From CoreDecisionDec24_BaseDetails_20250812$ WHERE ISNUMERIC([Approved Exposure (Net)]) = 0
Select * From CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813
Select * From CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815

USE Pre_live_EFL_2
--------------------------------=========================================
--Select * Into Txn_CoreDecision_Details_backup20250813 From Txn_CoreDecision_Details
--Select * From Txn_CoreDecision_Details_backup20250813

Select * Into #Txn_CoreDecision_Details From Txn_CoreDecision_Details Where 1 = 2
Select * From #Txn_CoreDecision_Details

Insert Into #Txn_CoreDecision_Details
	(
	CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth
	, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms
	, Create_UserId, Create_Date, Remarks
	--, Modelid, Supplierid, CollTxn_id
	)
SELECT M.CDF_Txn_ID, I.JYM_LEAD_ID, [Name of Manufacturer], [Upfront Margin]
	, [Def Margin], [Def Margin (From Month No#)], [Def Margin (To Month No#)], [Net Tenure], [Payment / Disbursement Terms]
	, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
	--, [DISBURSAL_DATE], [Model Name], [Supplier Name]
FROM CoreDecisionDec24_20250812$ I								
LEFT Join Txn_CoreDecision_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL
--(12009 rows affected) Completion time: 2025-08-13T19:25:07.0738376+05:30

Select Count(*) From CoreDecisionDec24_20250812$ WHERE JYM_LEAD_ID is not Null	--Total 12020(12013 Migrated leads)
--Lead ID 81784 , 2907 are already in txn table

---------Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], CD.NameOfManufacturer [Name of Manufacturer], MD.NAME [Model Name], SS.SP_NAME [Supplier Name]
	, CD.UpFrontMargin [Upfront Margin]
	, CD.DefMargin [Def Margin], CD.DefMargin_FromMonth [Def Margin (From Month No#)], CD.DefMargin_ToMonth [Def Margin (To Month No#)], CD.NetTenure [Net Tenure]
	, CD.Payment_DisbursementTerms [Payment / Disbursement Terms], NULL [DISBURSAL_DATE]
--INTO CoreDecisionDec24_20250812$_MetaData20250815
FROM #Txn_CoreDecision_Details CD
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
LEFT JOIN Mast_Suppliers_Info(nolock) SS ON CD.Supplierid = SS.TXN_ID AND	SS.SP_Disbursement = 1
LEFT JOIN Mast_USP_Model_INFO(nolock) MD ON CD.Modelid  = MD.TXN_ID 

Select * From CoreDecisionDec24_20250812$_MetaData20250815

--LEFT JOIN Mast_Suppliers_Info(nolock) SS ON A.vpm_nameofsupplier = SS.TXN_ID AND	SS.SP_Disbursement = 1
--LEFT JOIN Mast_suppliers_info(nolock) SP ON A.VPM_Manufacturer = SP.TXN_ID AND SP.SP_Disbursement = 2
--LEFT JOIN Mast_USP_MAKE_INFO(nolock) MK ON  A.vpm_make = MK.TXN_ID AND SP.TXN_ID = MK.Manufacture
--LEFT JOIN Mast_USP_Model_INFO(nolock) MD ON vpm_model = MD.TXN_ID AND MD.Manufacturer = SP.TXN_ID AND MD.Make = MK.TXN_ID


--------------------------------=========================================
Select * Into Txn_PersonalGuarantee_Details_backup20250815 From Txn_PersonalGuarantee_Details
Select * From Txn_PersonalGuarantee_Details_backup20250815 

Select * Into #Txn_PersonalGuarantee_Details From Txn_PersonalGuarantee_Details Where 1 = 2
Select * From #Txn_PersonalGuarantee_Details

Insert Into Txn_PersonalGuarantee_Details
	(
	 CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId, Create_Date, Remarks
	)
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Personal Guarantee/Co-applicant (Name)], [With 1 SPDC]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I			
LEFT JOIN Txn_PersonalGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
AND M.Remarks = 'Migration on 2025-08-18'

--(16614 rows affected) Completion time: 2025-08-15T14:43:34.0394089+05:30 --in Pre_Live_EFL_2

Select * From Txn_CoreDecisionForm_Details

Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$ WHERE JYM_LEAD_ID is not null 	AND JYM_Exist is not null
		--16638(16625 in migration)(12 records alreday existed for 1 lead)
Select * From Txn_PersonalGuarantee_Details

---Fetch

SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], PersonalGuarantee [Personal Guarantee/Co-applicant (Name)], With1SPDC [With 1 SPDC]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20250815
FROM #Txn_PersonalGuarantee_Details	CD			
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

--------------------------------Corporate Guarantee=========================================
Select * Into Txn_CorporateGuarantee_Details_backup20250815 From Txn_CorporateGuarantee_Details
Select * From Txn_CorporateGuarantee_Details_backup20250815

Select * Into #Txn_CorporateGuarantee_Details From Txn_CorporateGuarantee_Details Where 1 = 2
Select * From #Txn_CorporateGuarantee_Details

Insert Into Txn_CorporateGuarantee_Details
	( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Corporate Guarantee (Name)], [With SPDC], [SPDC Number]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I			
LEFT JOIN Txn_CorporateGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
AND M.Remarks = 'Migration on 2025-08-18'

--(1461 rows affected) Completion time: 2025-08-14T10:51:25.7397745+05:30	--EFL_migration
--(1490 rows affected) Completion time: 2025-08-15T14:38:55.8342918+05:30	--Pre_live_EFL2

----Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], CD.CorporateGuarantee [Corporate Guarantee (Name)]
	, CD.WithSPDC [With SPDC], CD.SPDCNumber [SPDC Number]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20250815
From #Txn_CorporateGuarantee_Details CD		
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select Distinct [With SPDC] From CoreDecisionDec24_CorporateGuarantee_20250812$
Select Distinct WithSPDC From Txn_CorporateGuarantee_Details

--------------------------------=========================================
Select * Into Txn_SanctionConditions_Details_backup20250815 From Txn_SanctionConditions_Details 
SELECT * FROM Txn_SanctionConditions_Details_backup20250815


SELECT Distinct [Additional Sanction Conditions] FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$
SELECT Distinct SanctionConditions FROM Txn_SanctionConditions_Details

--Alter table Txn_SanctionConditions_Details Alter column SanctionConditions Nvarchar(Max) NULL ;

Select * Into #Txn_SanctionConditions_Details From Txn_SanctionConditions_Details Where 1 = 2
SELECT * FROM #Txn_SanctionConditions_Details

Insert Into Txn_SanctionConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Additional Sanction Conditions]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I			
LEFT JOIN Txn_SanctionConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
AND M.Remarks = 'Migration on 2025-08-18'

--(7104 rows affected) Completion time: 2025-08-14T11:01:40.5370056+05:30
--(7238 rows affected) Completion time: 2025-08-15T14:49:55.0509972+05:30

---Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], SanctionConditions [Additional Sanction Conditions]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250815
FROM #Txn_SanctionConditions_Details CD	
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select * From CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250815

--------------------------------=========================================

Select Distinct SanctionLetterConditions From Txn_SanctionLetterConditions_Details
Select Distinct [Special Conditions to be Mentioned in Sanction Letter (if any)] From CoreDecisionDec24_SanctionLetter_20250812$

Select * Into Txn_SanctionLetterConditions_Details_backup20250815 From Txn_SanctionLetterConditions_Details
Select * From Txn_SanctionLetterConditions_Details_backup20250815

--Alter table Txn_SanctionLetterConditions_Details Alter column SanctionLetterConditions Nvarchar(Max) NULL ;

Select * Into #Txn_SanctionLetterConditions_Details From Txn_SanctionLetterConditions_Details Where 1 = 2
SELECT * FROM #Txn_SanctionLetterConditions_Details

Insert Into Txn_SanctionLetterConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Special Conditions to be Mentioned in Sanction Letter (if any)]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_SanctionLetter_20250812$ I			
LEFT JOIN Txn_SanctionLetterConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
AND M.Remarks = 'Migration on 2025-08-18'

--(2634 rows affected) Completion time: 2025-08-14T11:12:46.6383002+05:30
--(2684 rows affected) Completion time: 2025-08-15T14:55:40.6680174+05:30

----Fetch 
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, SanctionLetterConditions [Special Conditions to be Mentioned in Sanction Letter (if any)]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250815
FROM #Txn_SanctionLetterConditions_Details	CD 
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select * From CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250815
--------------------------------=========================================
Select * Into Txn_DisbursementConditions_Details_backup20250815 From Txn_DisbursementConditions_Details
Select * FROM Txn_DisbursementConditions_Details_backup20250815

Select Distinct DisbursementConditions From Txn_DisbursementConditions_Details
Select Distinct [Any other Conditions to be Complied before Disbursement] From CoreDecisionDec24_ConditionDisbursment_20250812$

--Alter table Txn_DisbursementConditions_Details Alter column DisbursementConditions Nvarchar(Max) NULL ;

Select * Into #Txn_DisbursementConditions_Details From Txn_DisbursementConditions_Details Where 1 = 2
SELECT * FROM #Txn_DisbursementConditions_Details

Insert Into Txn_DisbursementConditions_Details
	( CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.Txn_ID, I.JYM_LEAD_ID, [Any other Conditions to be Complied before Disbursement]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I			
LEFT JOIN Txn_DisbursementConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
Left Join Txn_CoreDecisionForm_Details M ON I.JYM_LEAD_ID = M.Lead_ID
--LEFT JOIN CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.Txn_ID is not null
AND M.Remarks = 'Migration on 2025-08-18'

--(1311 rows affected) Completion time: 2025-08-14T11:22:01.5319868+05:30
--(1338 rows affected) Completion time: 2025-08-15T14:57:43.3701756+05:30

---Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, DisbursementConditions [Any other Conditions to be Complied before Disbursement]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250815
FROM  #Txn_DisbursementConditions_Details	CD		
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

SELECT * FROM CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250815
--------------------------------=========================================

Select top 20 * From Sys.tables order by create_date Desc ;





Dear EFL Analytic Team,

I have temporarily migrated the Core PD Decision into the Pri_live_EFL_2 database on the 59.2029 server.

Stage table in 59.2029 server:
    CoreDecisionDec24_BaseDetails_20250815$
	CoreDecisionDec24_PersonGuarantee_20250812$
	CoreDecisionDec24_CorporateGuarantee_20250812$
	CoreDecisionDec24_AdditionalSanctionConditions_20250812$
	CoreDecisionDec24_SanctionLetter_20250812$
	CoreDecisionDec24_ConditionDisbursment_20250812$
	
Pulled back data for validation:
	CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815
	CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20250815
	CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20250815
	CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250815
	CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250815
	CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250815

Will you Please validate and confirm that the data is migrated as per your provided data sheet if there are any missing fields or updates required.


--------------------------------=========================================

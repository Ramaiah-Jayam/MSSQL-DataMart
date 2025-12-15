USE EFL_Live_29052025
USE EFL_MIgration


Select top 20 * From Sys.tables order by Create_date Desc ;
Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$		--12817
Select Count(*) From CoreDecisionDec24_BaseDetails_20250812$					--10728
Select Count(*) From CoreDecisionDec24_20250812$								--12020
Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$				--16638
Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$				--1490
Select Count(*) From CoreDecisionDec24_AdditionalSanctionConditions_20250812$	--7246
Select Count(*) From CoreDecisionDec24_SanctionLetter_20250812$					--2686
Select Count(*) From CoreDecisionDec24_ConditionDisbursment_20250812$			--1340
Select Count(*) From CoreDecisionDec24_OpportunityFor_20250812$					--481
Select Count(*) From CoreDecisionDec24_Reject_20250812$							--162

---------Fallowing Data Contain Special Charactors

Select [Special Conditions to be Mentioned in Sanction Letter (if any)]  From CoreDecisionDec24_SanctionLetter_20250812$	--2686
Select [Additional Sanction Conditions] From CoreDecisionDec24_AdditionalSanctionConditions_20250812$						--7246
Select [Rejection Reasons (Others)] From CoreDecisionDec24_Reject_20250812$													--162


--Select * Into CoreDecisionDec24_BaseDetails_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_BaseDetails_20250812$
--Select * Into CoreDecisionDec24_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_20250812$	
--Select * Into CoreDecisionDec24_PersonGuarantee_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_PersonGuarantee_20250812$		
--Select * Into CoreDecisionDec24_CorporateGuarantee_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_CorporateGuarantee_20250812$	
--Select * Into CoreDecisionDec24_AdditionalSanctionConditions_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_AdditionalSanctionConditions_20250812$
--Select * Into CoreDecisionDec24_SanctionLetter_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_SanctionLetter_20250812$
--Select * Into CoreDecisionDec24_ConditionDisbursment_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_ConditionDisbursment_20250812$
--Select * Into CoreDecisionDec24_OpportunityFor_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_OpportunityFor_20250812$
--Select * Into CoreDecisionDec24_Reject_20250812$ From [192.168.1.59,2019].[EFL_Live_29052025].dbo.CoreDecisionDec24_Reject_20250812$	

ALTER TABLE CoreDecisionDec24_BaseDetails_20250815$						ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_20250812$									ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_PersonGuarantee_20250812$					ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_CorporateGuarantee_20250812$				ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_AdditionalSanctionConditions_20250812$	ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_SanctionLetter_20250812$					ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_ConditionDisbursment_20250812$			ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_OpportunityFor_20250812$					ADD JYM_Exist INT NULL ;
ALTER TABLE CoreDecisionDec24_Reject_20250812$							ADD JYM_Exist INT NULL ;

USE EFL_Migration

SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CoreDecisionDec24_BaseDetails_20250815$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan

--CoreDecisionDec24_BaseDetails_20250812$ (10712 rows affected)
--CoreDecisionDec24_20250812$ (12001 rows affected)
--CoreDecisionDec24_PersonGuarantee_20250812$ (16607 rows affected)
--CoreDecisionDec24_CorporateGuarantee_20250812$ (1490 rows affected)
--CoreDecisionDec24_AdditionalSanctionConditions_20250812$ (7235 rows affected)
--CoreDecisionDec24_SanctionLetter_20250812$ (2686 rows affected)
--CoreDecisionDec24_ConditionDisbursment_20250812$ (1339 rows affected)
--CoreDecisionDec24_OpportunityFor_20250812$ (481 rows affected)
--CoreDecisionDec24_Reject_20250812$ (162 rows affected)

Select I.JYM_LEAD_ID , T.Lead_ID , I.JYM_Exist
--Update I SET JYM_Exist = 1
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I
JOIN Txn_DisbursementConditions_Details T ON I.JYM_LEAD_ID = T.Lead_ID

------------------------------------------------------================================================================
Select * FROM Txn_CoreDecisionForm_Hold
Select * FROM Txn_CoreDecisionForm_reject

Select * FROM Txn_CoreDecisionForm_Details
			----Grid Values taken into Temp Table  
Select * FROM Txn_CoreDecision_Details
Select * FROM Txn_PersonalGuarantee_Details
Select * FROM Txn_CorporateGuarantee_Details
			----Additional Guarantee------  
Select * FROM Txn_AdditionGuarantee_Details

Select * FROM Txn_SanctionConditions_Details
Select * FROM Txn_SanctionLetterConditions_Details
Select * FROM Txn_DisbursementConditions_Details

Select * FROM Txn_Collateral_Core_Decision_Info

			---------------------Special condition Grid               
Select * FROM Mast_Core_Decision_save_Mitigates_Grid_Data


Select F.Txn_id , F.Lead_ID 
FROM Txn_CoreDecisionForm_Details	F 
JOIN Txn_CoreDecision_Details		D ON  F.Txn_id = D.CDF_Txn_ID
JOIN Txn_PersonalGuarantee_Details	PG ON F.Txn_id = PG.CDF_Txn_ID
JOIN Txn_CorporateGuarantee_Details	CG ON F.Txn_id = CG.CDF_Txn_ID

USE EFL_migration

-----------------------------------==============================================================
SELECT TOP 4 Txn_id, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure
	, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY
	, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR

	--, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina
	--, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina
	--, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina
	--, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina
	--, Sanction_Industrial_Expo, Sanction_Industrial_Fina
	--, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina
	
	--, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason
	--, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason
	--, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason
	--, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason
	--, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason
	--, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason
	--, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason
	--, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason
	, Create_UserId, Create_Date, Remarks, TypeValue, Tran_Date, First_tran_date
FROM Txn_CoreDecisionForm_Details
Order By 1 Desc

SELECT [Lead ID], [LOAN_ACCOUNT_NO], [Decision Authority / Committee], [Decision Authority (Name)], [In Presence of (other names if any)], [Approved Exposure (Net)], [Sanctioned under EFL / SIDBI], [LTV (if Property Case)], [PaymentTermsifPropertyCase], [One Property Ownership Proof to be taken before disbursement], [PO Copies to be taken before Disbursement], [EMI to be taken from (Bank Account Number)], [EMI to be taken from (Bank Name)], [Group Turnover Per Annum], [DMS Score], [Banking Score], [FH-MOS Score (Secured)], [Security Score], [Customer Score (as per Credit)], [IRR (Other Commercials as per policy)], [Electricity Bill Amount Per Month (Lacs)]
FROM CoreDecisionDec24_BaseDetails_20250812$					

USE Pre_Live_EFL_2
--------------========Inserting Basic Datials
--Select * Into Txn_CoreDecisionForm_Details_backup20250813 From Txn_CoreDecisionForm_Details
Select * From Txn_CoreDecisionForm_Details_backup20250813

Alter table Txn_CoreDecisionForm_Details Alter Column Decision_AuthNameOther varchar(510) NULL ;

Select * Into #Txn_CoreDecisionForm_Details From Txn_CoreDecisionForm_Details Where 1 = 2
Select * From #Txn_CoreDecisionForm_Details


Insert Into #Txn_CoreDecisionForm_Details (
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
SELECT JYM_LEAD_ID
	, Case [Decision Authority / Committee] WHEN 'NA' Then 0 WHEN 'CC-1 (MD Madam)' Then 1 WHEN 'CC-2 (Suhas Gore)' Then 2 
			WHEN 'CC-3' Then 3 WHEN 'HO (Self-Authority)' Then 4 WHEN 'CRM (Self-Authority)' Then 5 END Decision_Authority
	, ltrim(Rtrim([Decision Authority (Name)])) AuthorityName, ltrim(Rtrim([In Presence of (other names if any)])) othernames
	, CASE WHEN ISNUMERIC([Approved Exposure (Net)]) = 1 Then [Approved Exposure (Net)] END Approved_Exposure
	, CASE [Sanctioned under EFL / SIDBI] WHEN 'EFL' Then 1 WHEN 'SIDBI' Then 2 WHEN 'NA' THEN 0 END Sanctioned_SIDBI
	, CASE WHEN ISNUMERIC([LTV (if Property Case)]) = 1 Then cast([LTV (if Property Case)] as Money) END LTV
	, CASE [PaymentTermsifPropertyCase] WHEN 'To Customer' Then 1 
			WHEN 'To Property Seller (after Sale Deed)' THEN 2 
			WHEN 'To Property Seller (during Sale Deed)' THEN 3  WHEN 'NA' THEN 0 END Payment_Terms
	, Case [One Property Ownership Proof to be taken before disbursement] 
			When 'Yes (Not verified during sanction)' Then 'Y' 
			When 'No (Verified during sanction)' Then 'N' WHen 'NA' Then '0' END PropOwner_Proof
	, Case [PO Copies to be taken before Disbursement] 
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
FROM CoreDecisionDec24_BaseDetails_20250812$ I
LEFT Join Txn_CoreDecisionForm_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
WHERE JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL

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
INTO CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813
FROM #Txn_CoreDecisionForm_Details	CD				
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId


--Select Distinct Approved_Exposure From Txn_CoreDecisionForm_Details
--Select Distinct [Approved Exposure (Net)] From CoreDecisionDec24_BaseDetails_20250812$ WHERE ISNUMERIC([Approved Exposure (Net)]) = 0
Select * From CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813

SELECT [Lead ID], [LOAN_ACCOUNT_NO], [Opportunity for], [Exposure], [Type], [Reason / Logic], JYM_LEAD_ID
FROM CoreDecisionDec24_OpportunityFor_20250812$		
Order by [Lead ID], [LOAN_ACCOUNT_NO]


Select Distinct [Opportunity for]
FROM CoreDecisionDec24_OpportunityFor_20250812$	

--Solar Purchase
--Standard Machine Purchase
--Industrial Property Purchase
--LAP for Working Capital
--BL for Working Capital
--Debt Consolidation
--Machine Loan BT
--Property Loan BT

--Solar Purchase* 	
--Standard Machine Purchase* 	
--Industrial Property Purchase* 	
--LAP for Working Capital* 	
--BL for Working Capital* 	
--Debt Consolidation 	
--Machine Loan BT* 	
--Property Loan BT*

--------------------------------=========================================
Select * Into Txn_CoreDecision_Details_backup20250813 From Txn_CoreDecision_Details
Select * From Txn_CoreDecision_Details_backup20250813

SELECT TOP 2 Txn_ID, CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth
	, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Create_Date, Remarks, Modelid, Supplierid, CollTxn_id
FROM Txn_CoreDecision_Details

SELECT TOP 2 [Lead ID], [LOAN_ACCOUNT_NO], [Name of Manufacturer], [Model Name], [Supplier Name], [Upfront Margin]
	, [Def Margin], [Def Margin (From Month No#)], [Def Margin (To Month No#)], [Net Tenure]
	, [Payment / Disbursement Terms], [DISBURSAL_DATE]
FROM CoreDecisionDec24_20250812$								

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
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL
--(11999 rows affected) Completion time: 2025-08-13T19:25:07.0738376+05:30

Select Count(*) From CoreDecisionDec24_20250812$ WHERE JYM_LEAD_ID is not Null	--Total 12020(12001 Migrated leads)
--Lead 81784 , 2907 are already in txn table

---------Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], CD.NameOfManufacturer [Name of Manufacturer], MD.NAME [Model Name], SS.SP_NAME [Supplier Name]
	, CD.UpFrontMargin [Upfront Margin]
	, CD.DefMargin [Def Margin], CD.DefMargin_FromMonth [Def Margin (From Month No#)], CD.DefMargin_ToMonth [Def Margin (To Month No#)], CD.NetTenure [Net Tenure]
	, CD.Payment_DisbursementTerms [Payment / Disbursement Terms], NULL [DISBURSAL_DATE]
INTO CoreDecisionDec24_20250812$_MetaData20250813
FROM #Txn_CoreDecision_Details CD
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId
LEFT JOIN Mast_Suppliers_Info(nolock) SS ON CD.Supplierid = SS.TXN_ID AND	SS.SP_Disbursement = 1
LEFT JOIN Mast_USP_Model_INFO(nolock) MD ON CD.Modelid  = MD.TXN_ID 


--LEFT JOIN Mast_Suppliers_Info(nolock) SS ON A.vpm_nameofsupplier = SS.TXN_ID AND	SS.SP_Disbursement = 1
--LEFT JOIN Mast_suppliers_info(nolock) SP ON A.VPM_Manufacturer = SP.TXN_ID AND SP.SP_Disbursement = 2
--LEFT JOIN Mast_USP_MAKE_INFO(nolock) MK ON  A.vpm_make = MK.TXN_ID AND SP.TXN_ID = MK.Manufacture
--LEFT JOIN Mast_USP_Model_INFO(nolock) MD ON vpm_model = MD.TXN_ID AND MD.Manufacturer = SP.TXN_ID AND MD.Make = MK.TXN_ID

USE EFL_Migration
--------------------------------=========================================

SELECT TOP 2 Txn_ID, CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId, Create_Date, Remarks
FROM Txn_PersonalGuarantee_Details

SELECT TOP 2 [Lead ID], [LOAN_ACCOUNT_NO], [Personal Guarantee/Co-applicant (Name)], [With 1 SPDC]
FROM CoreDecisionDec24_PersonGuarantee_20250812$	

Select * Into #Txn_PersonalGuarantee_Details From Txn_PersonalGuarantee_Details Where 1 = 2
Select * From #Txn_PersonalGuarantee_Details

Insert Into #Txn_PersonalGuarantee_Details
	(
	 CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId, Create_Date, Remarks
	)
SELECT Distinct M.CDF_Txn_ID, I.JYM_LEAD_ID, [Personal Guarantee/Co-applicant (Name)], [With 1 SPDC]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_PersonGuarantee_20250812$ I			
LEFT JOIN Txn_PersonalGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.CDF_Txn_ID is not null
--(16280 rows affected) Completion time: 2025-08-14T10:44:38.8107738+05:30


Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$ WHERE JYM_LEAD_ID is not null 	
		--16638(16607 in migration)(6 records alreday existed for 1 lead)
Select * From Txn_PersonalGuarantee_Details

---Fetch

SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], PersonalGuarantee [Personal Guarantee/Co-applicant (Name)], With1SPDC [With 1 SPDC]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20250814
FROM #Txn_PersonalGuarantee_Details	CD			
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

--------------------------------=========================================


SELECT TOP 2 Txn_ID, CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId, Create_Date, Remarks
FROM Txn_CorporateGuarantee_Details

SELECT TOP 2 [Lead ID], [LOAN_ACCOUNT_NO], [Corporate Guarantee (Name)], [With SPDC], [SPDC Number]
FROM CoreDecisionDec24_CorporateGuarantee_20250812$			

Select * Into #Txn_CorporateGuarantee_Details From Txn_CorporateGuarantee_Details Where 1 = 2
Select * From #Txn_CorporateGuarantee_Details

Insert Into #Txn_CorporateGuarantee_Details
	( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.CDF_Txn_ID, I.JYM_LEAD_ID, [Corporate Guarantee (Name)], [With SPDC], [SPDC Number]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_CorporateGuarantee_20250812$ I			
LEFT JOIN Txn_CorporateGuarantee_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.CDF_Txn_ID is not null

--(1461 rows affected) Completion time: 2025-08-14T10:51:25.7397745+05:30

----Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], CD.CorporateGuarantee [Corporate Guarantee (Name)]
	, CD.WithSPDC [With SPDC], CD.SPDCNumber [SPDC Number]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20250814
From #Txn_CorporateGuarantee_Details CD		
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select Distinct [With SPDC] From CoreDecisionDec24_CorporateGuarantee_20250812$
Select Distinct WithSPDC From Txn_CorporateGuarantee_Details

--------------------------------=========================================
USE EFL_Migration
--SELECT TOP 10 Txn_ID, CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId, Create_Date, Remarks
--FROM Txn_AdditionGuarantee_Details


--------------------------------=========================================

SELECT TOP 2 Txn_ID, CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId, Create_Date, Remarks
FROM Txn_SanctionConditions_Details

SELECT TOP 2 [Lead ID], [LOAN_ACCOUNT_NO], [Additional Sanction Conditions]
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$	

SELECT Distinct [Additional Sanction Conditions] FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$
SELECT Distinct SanctionConditions FROM Txn_SanctionConditions_Details

Alter table Txn_SanctionConditions_Details Alter column SanctionConditions Nvarchar(Max) NULL ;

Select * Into #Txn_SanctionConditions_Details From Txn_SanctionConditions_Details Where 1 = 2
SELECT * FROM #Txn_SanctionConditions_Details

Insert Into #Txn_SanctionConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.CDF_Txn_ID, I.JYM_LEAD_ID, [Additional Sanction Conditions]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_AdditionalSanctionConditions_20250812$ I			
LEFT JOIN Txn_SanctionConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.CDF_Txn_ID is not null

--(7104 rows affected) Completion time: 2025-08-14T11:01:40.5370056+05:30

---Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO], SanctionConditions [Additional Sanction Conditions]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250814
FROM  #Txn_SanctionConditions_Details CD	
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select * From CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250814

--------------------------------=========================================

SELECT TOP 2 Txn_ID, CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId, Create_Date, Remarks
FROM Txn_SanctionLetterConditions_Details

SELECT top 2 [Lead ID], [LOAN_ACCOUNT_NO], [Special Conditions to be Mentioned in Sanction Letter (if any)], [F4]
FROM CoreDecisionDec24_SanctionLetter_20250812$				

Select Distinct SanctionLetterConditions From Txn_SanctionLetterConditions_Details
Select Distinct [Special Conditions to be Mentioned in Sanction Letter (if any)] From CoreDecisionDec24_SanctionLetter_20250812$

--Alter table Txn_SanctionLetterConditions_Details Alter column SanctionLetterConditions Nvarchar(Max) NULL ;

Select * Into #Txn_SanctionLetterConditions_Details From Txn_SanctionLetterConditions_Details Where 1 = 2
SELECT * FROM #Txn_SanctionLetterConditions_Details

Insert Into #Txn_SanctionLetterConditions_Details
	( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.CDF_Txn_ID, I.JYM_LEAD_ID, [Special Conditions to be Mentioned in Sanction Letter (if any)]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_SanctionLetter_20250812$ I			
LEFT JOIN Txn_SanctionLetterConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.CDF_Txn_ID is not null

--(2634 rows affected) Completion time: 2025-08-14T11:12:46.6383002+05:30

----Fetch 
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, SanctionLetterConditions [Special Conditions to be Mentioned in Sanction Letter (if any)]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250814
FROM #Txn_SanctionLetterConditions_Details	CD 
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

Select * From CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250814
--------------------------------=========================================

SELECT Txn_ID, CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId, Create_Date, Remarks
FROM Txn_DisbursementConditions_Details

SELECT top 2 [Lead ID], [LOAN_ACCOUNT_NO], [Any other Conditions to be Complied before Disbursement], [F4]
FROM  CoreDecisionDec24_ConditionDisbursment_20250812$	

Select Distinct DisbursementConditions From Txn_DisbursementConditions_Details
Select Distinct [Any other Conditions to be Complied before Disbursement] From CoreDecisionDec24_ConditionDisbursment_20250812$

--Alter table Txn_DisbursementConditions_Details Alter column DisbursementConditions Nvarchar(Max) NULL ;

Select * Into #Txn_DisbursementConditions_Details From Txn_DisbursementConditions_Details Where 1 = 2
SELECT * FROM #Txn_DisbursementConditions_Details

Insert Into #Txn_DisbursementConditions_Details
	( CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId, Create_Date, Remarks )
SELECT Distinct M.CDF_Txn_ID, I.JYM_LEAD_ID, [Any other Conditions to be Complied before Disbursement]
		, 1 Create_UserId, Getdate() Create_Date, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
FROM CoreDecisionDec24_ConditionDisbursment_20250812$ I			
LEFT JOIN Txn_DisbursementConditions_Details CD ON I.JYM_LEAD_ID = CD.Lead_ID
LEFT JOIN CoreDecisionDec24_BaseDetails_20250812$_MetaData20250813 M ON I.JYM_LEAD_ID = M.JYM_LEAD_ID
WHERE I.JYM_LEAD_ID is not Null AND CD.Lead_ID is NULL AND M.CDF_Txn_ID is not null

--(1311 rows affected) Completion time: 2025-08-14T11:22:01.5319868+05:30

---Fetch
SELECT L.OldLeadId [Lead ID], L.OldLan [LOAN_ACCOUNT_NO]
	, DisbursementConditions [Any other Conditions to be Complied before Disbursement]
	, CD.CDF_Txn_ID, CD.Lead_ID JYM_LEAD_ID
INTO CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250814
FROM  #Txn_DisbursementConditions_Details	CD		
JOIN LeadInfo L  ON CD.Lead_ID = L.LeadId

SELECT * FROM CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250814
--------------------------------=========================================

--SELECT TOP 10 TCCDI_TxnId, TCCDI_CDF_Txn_ID, TCCDI_Lead_Id, TCCDI_Security_Id
--	, TCCDI_Property_TypeId, TCCDI_LTV, TCCDI_Description, TCCDI_Property_Classification_Id
--	, TCCDI_Market_Value, TCCDI_Type_of_Mortgage, TCCDI_Net_Tenure, TCCDI_PD_Terms, TCCDI_UserId, TCCDI_Entry_Date
--FROM Txn_Collateral_Core_Decision_Info


--------------------------------=========================================


SELECT [Lead ID], [LOAN_ACCOUNT_NO], [Type of Decicion]
	, [Rejection Reasons (Basic)], [Rejection Reasons (Security Related)], [Rejection Reasons (Business Related)]
	, [Rejection Reasons (Financials / Banking Related)], [Rejection Reasons (Others)]
	, [F9], [F10], [F11], [F12], [F13], [F14], [F15], [F16], [F17], [F18], [F19], [F20], [F21], [F22], [F23], [F24], [F25]
	, [F26], [F27], [F28], [F29], [F30], [F31], [F32], [F33], [F34], [F35], [F36], [F37], [F38], [F39]
FROM CoreDecisionDec24_Reject_20250812$						

SELECT Txn_id, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related
	, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related
	, Rejection_Reasons_Others, reject_date, userid, TypeValue, Tran_Date
FROM Txn_CoreDecisionForm_reject




-----------------------------Screen Level Fetech Details ==============================================
DECLARE @Lead_ID Int = '82204' ;
----Personal Guaranter
--exec Usp_CoreDecisionForm_info		@Flag='P'	,	@Lead_ID='82204'				
				SELECT PersonalGuarantee, With1SPDC--, *
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				SELECT DISTINCT a.Name AS PersonalGuarantee
					, CASE WHEN b.SPDC = 1 THEN 'With SPDC' 
							WHEN b.SPDC = 2 THEN 'With SPDC as per special condition' 
							WHEN b.SPDC = 3 THEN 'Without SPDC' 
							WHEN b.SPDC = 4 THEN 'Half-Yearly (All)' 
							WHEN b.SPDC = 5 THEN 'Quarterly (All)' 
							WHEN b.SPDC = 6 THEN 'Quarterly for First 2 Quarters & Half-Yearly thereafter' 
							WHEN b.SPDC = 7 THEN 'Parallel for First 6 Months & Half-Yearly thereafter' 
							WHEN b.SPDC = 8 THEN 'Parallel (All)' ELSE 'Unknown' END AS With1SPDC
				FROM Mast_Account_Info(NOLOCK) A
				LEFT JOIN Mast_Management_Info(NOLOCK) B ON A.CUSTOMER_ID = B.Customer_Id
				WHERE B.PotentialID = @Lead_ID AND a.RICB_Customer_Type_Id NOT IN ('2') AND b.Relationship NOT IN ('BORROWER')

---Vehicle Plant Matchinary Grid
--exec Usp_CoreDecisionForm_info		@FLAG='V'	,	@Lead_ID='82204'
			SELECT spp.sp_name [NameOfManufacturer], isnull(A.UpFrontMargin, 0) [UpFrontMargin], isnull(A.DefMargin, 0) AS DefMargin
				, isnull(A.DefMargin_FromMonth, 0) DefMargin_FromMonth, isnull(a.DefMargin_ToMonth, 0) DefMargin_ToMonth
				, isnull(A.NetTenure, 0) NetTenure, tvpm.TXN_ID, msi.SP_NAME, j.NAME, msi.TXN_ID [suppilerid], TVPM.TXN_ID [modelid]
				, A.CollTxn_id [TXN_ID], A.Payment_DisbursementTerms AS Payment_DisbursementTerms, muz.TCCDI_PD_Terms AS P_D_Terms
				, muz.TCCDI_Net_Tenure AS Net_Tenure, muz.TCCDI_Type_of_Mortgage AS Type_of_Mortgage
				, muz.TCCDI_Market_Value AS Market_Value, muz.TCCDI_LTV AS LTV
			FROM TXN_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK) TVPM
			JOIN MASTER_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK) C ON C.VPM_CODE = TVPM.VPM_CODE
			LEFT JOIN Txn_CoreDecision_Details(NOLOCK) A ON A.Lead_ID = TVPM.lead_id AND CollTxn_id = TVPM.TXN_ID
			LEFT JOIN Txn_Collateral_Core_Decision_Info(NOLOCK) muz ON muz.TCCDI_Lead_Id = A.Lead_ID AND muz.TCCDI_Security_Id = A.Txn_ID
			LEFT JOIN (
				SELECT SUM(ISNULL(LOAN_AMOUNT, 0)) AS LOAN_AMOUNT, VPM_CODE, STATUS_FLAG
				FROM TXN_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK)
				GROUP BY VPM_CODE, STATUS_FLAG
				) DVPMD ON TVPM.VPM_CODE = DVPMD.VPM_CODE AND DVPMD.STATUS_FLAG = 'P'
			LEFT JOIN Mast_Scheme_Details(NOLOCK) sc ON sc.PotentialNo = TVPM.LEAD_ID
			LEFT JOIN Mast_loanProduct_Info(NOLOCK) mlp ON mlp.Mlp_id = sc.PRODUCT
			LEFT JOIN Mast_Suppliers_Info(NOLOCK) msi ON msi.TXN_ID = C.vpm_nameofsupplier
			LEFT JOIN Mast_USP_Model_INFO(NOLOCK) j ON j.TXN_ID = C.vpm_model
			LEFT JOIN Mast_Suppliers_Info(NOLOCK) spp ON spp.TXN_ID = c.VPM_Manufacturer AND spp.SP_Disbursement = 2
			WHERE TVPM.Lead_Id = @Lead_ID

--exec Usp_CoreDecisionForm_info_Back_up @Flag='C',	@Lead_ID='82204'
--exec Usp_CoreDecisionForm_info_Back_up @Flag='AG',	@Lead_ID='82204'

--Additional Sanction Conditions
--exec Usp_CoreDecisionForm_info		@Flag='SD'	,	@Lead_ID='82204'
DECLARE @Lead_ID Int = '82204' ;
			SELECT DISTINCT SanctionConditions
			FROM Txn_SanctionConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

--exec Usp_CoreDecisionForm_info		@Flag='Z'	,	@Lead_ID='82204'
		--IF (@Flag = 'Z') -------special condition Grid               
		--BEGIN
		DECLARE @Lead_ID Int = '82204' ;
			SELECT TxnID TXN_ID, Lead_ID
				, CASE WHEN Condition = 1 THEN 'Credit' 
				WHEN Condition = 2 THEN 'Legal' WHEN Condition = 3 THEN 'OPS' 
				WHEN Condition = 4 THEN 'OPS disbursal' 
				WHEN Condition = 5 THEN 'RCU' 
				WHEN Condition = 6 THEN 'Technical' END Condition
				, Condition TxnID, Description
			FROM Mast_Core_Decision_save_Mitigates_Grid_Data(NOLOCK)
				---Mast_save_Mitigates_Grid_Data(NOLOCK)               
			WHERE Lead_ID = @Lead_ID


------------------======================================================================
			Dear Asif ,

				Will you please clearify me if i am wrong

				I found this table Mast_Core_Decision_save_Mitigates_Grid_Data is using to fetch Core Decision special condition Grid in Usp_CoreDecisionForm_info Procedure   
				And Also Same Mast_Core_Decision_save_Mitigates_Grid_Data Table Using to Fetch EEL DEcision Sanction Mitigation Grid In Usp_Mast_SanctionMitigates Procedure

				And where do we use to strore data in Mast_Condition_Details Table ?

------------------======================================================================



------------------------------------------------------------------========================================================================

--TRUNCATE Table Txn_Pd_Details

--Insert Into Txn_Pd_Details
(
	Lead_Id,DistanceBranch,Pduser,PdDate,Percent_Value,[Nameofperson],units_customer,HistoryofPromoter
	,Nature_Business,WorkingIndustri,Projection_Expansion,Customer_increase_plans,customerdependency
	,outsourcing_present_PM,Entrepreneurship,Associate_Group,Succession_plans
	,experience,family_member,Date_Change_constitution,Workers_detail
	,Change_Ofcompanyreasons,Shifts_work,Source_Margin,Purpose_Loan,Reason_Purchasing_Asset,DPDs_Overdue
	,Loss_Year,Negative_Networth,Turnover_Decrease_Year,Decrease_Networth_Year,Continuous_Decrease_Credits
	,Continuous_Decrease_Balances,Business_Loans_Taken,Large_Variation_Debtors_Creditors_Stock
	,Irregular_Tracks,Statutory_Dues_Unpaid_6Months,Statutory_Dues_Unpaid_3Months,Frank_Opinion_CRM
	,Observation_HOCredit,Recommendation_HOCredit,Basis_decision,Decision,MajorStrength
	,[MajorWeakness],[Queries],CollateralPossibility
	,Recommendation,FinalRecommendation,CommitteeDecision,DecisionDate,DiscussionGist,DecisionBasis
	,UserId,Modify_Date
)
Select B.LeadId,[Distance from branch in Km],A.[PD Done by ],[Date of PD done],[Percent],[Name of person met]
,[How many units customer have],[History of Promoter]
,[Nature Of Business],[Working for which Industries],[Projection & Expansion plan in coming 5 years],[Customer increase plans],[Highest customer dependency]
,[Is outsourcing done at present pm(in lacs )],[Entrepreneurship skills(in general)],[Associate/Group concerns details],[Succession plans (if age > 50)]
,[His experience in business],[If any non -family member/s is/are stake holder/s, will the key ]
,[Date of Change of last constitution if any],[Workers detail (Total No and Total Salary P M given)]
,[Change in Name of company if any with reasons],[Shifts of work],[Source of Margin],[Purpose of Loan]
,[Reason for Purchasing Asset],[DPDs / Overdue / High Enquries - in CIBIL]
,[Loss in Any Year],[Negative Networth],[Turnover Decrease in Any Year / Current Year]
,[Decrease in Networth in Any Year],[Continuous Decrease in Bank Credits (BTO)]
,[Continuous Decrease in Bank Balances (ABB)],[Lot of Business Loans Taken in Last 9 Months],[Large Variation in Debtors/Creditors/Stock]
,[Irregular Track/s in Last 6 Months],[More than 6 Months Debtors],[Statutory Dues Unpaid for More than 3 Months]
,[Frank Opinion of CRM on Doability of This Case]
,[Observation of HO Credit],[Recommendation of HO Credit],[Basis of decision],[Decision],[Major Strength observed by Credit Manager at HO]
,[Major Weakness Observed by Credit Manager at HO],[Queries by Credit Manager at HO with answer],[Possibility of collateral observed by Credit Manager at HO]
,[Recommendation by Credit Manager at HO],[Final Recommendation of HCR],[Decision given by Credit committee]
,[Decision Date],[Gist of Discussion in CC],[Basis of Decision making in CC]
,1,Getdate() 
From [COREPD_CorePDScreenFields_20241227$](Nolock) A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId


--Truncate Table Txn_PD_Associate_Groupconcerns_details

--Insert Into Txn_PD_Associate_Groupconcerns_details
(
	Lead_Id,Pd_Id,Name,Vintage,Constitution,Name_promoter_stake,Business_Activity
	,Machine_Installed,Whether_Giving,GST_No,UserId,Modify_Date
)
Select B.LeadId Lead_Id,C.TxnId Pd_Id,A.Name Name,A.vintage Vintage,D.TXN_ID Constitution,A.[Name of Promoter with stake in %] Name_promoter_stake
,A.[Buisness activity] Business_Activity,A.[Machine installed] Machine_Installed,A.[Whther giving CG] Whether_Giving,A.[Gst No] GST_No
,1 UserId,Getdate() Modify_Date 
From [COREPD_AssociateGroup_D_Grid_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN (	Select Lead_Id, Min(TxnId) TxnId From Txn_Pd_Details(Nolock) Group By Lead_Id ) C On B.LeadId=C.Lead_Id
Left Join MAST_CONSTITUTIONS_INFO(Nolock) D On A.[Constitution Code]=D.API_CODE


--TRUNCATE Table Txn_CoreDecisionForm_Details

--INSERT INTO Txn_CoreDecisionForm_Details 
(  
	Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies
	, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo
	, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo
	, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo
	, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure
	, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo
	, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo
	, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
)
Select B.LeadId Lead_ID,
	( Case A.[Decision Authority / Committee] When 'CC-1 (MD Madam)' Then 1 When 'CC-2 (Suhas Gore)' Then 2 When 'CC-3' Then 3
	When 'HO (Self-Authority)' Then 4 When 'CRM (Self-Authority)' Then 5 Else 0 End) Decision_Authority,A.[Decision Authority (Name)] Decision_AuthName
,'' Decision_AuthNameOther,A.[Approved Exposure (Net)] Approved_Exposure
,(Case A.[Sanctioned under EFL / SIDBI] When 'EFL' Then 1 WHen 'SIDBI' Then 2 Else 0 End) Sanctioned_SIDBI,A.[LTV (if Property Case)] LTV
,(Case A.PaymentTermsifPropertyCase When 'To Customer' Then 1 When 'To Property Seller (after Sale Deed)' Then 2 When 'To Property Seller (during Sale Deed)' Then 3 Else 0 End) Payment_Terms
,(Case When Left(A.[One Property Ownership Proof to be taken before disbursement],3)='Yes' Then 'Y' Else 'N' End) PropOwner_Proof
,(Case A.[PO Copies to be taken before Disbursement] When 'No (Taken During Sanction)' Then 1 When 'To be Taken (1 No.)' Then 2 When 'To be Taken (2 Nos.)' Then 3
	When 'To be Taken (3 Nos.)' Then 4 When 'To be Taken (4 Nos.)' Then 5 Else 0 End) PropOwner_Copies
,A.[EMI to be taken from (Bank Name)] EMI_Bank_Name,A.[EMI to be taken from (Bank Account Number)] EMI_AcNo,A.[Group Turnover Per Annum] GroupTurnover_PerY
,A.[Banking Score] BankingScore,A.[FH-MOS Score (Secured)] FH_MOS_Score,A.[DMS Score] DMS_Score,A.[Customer Score (as per Credit)] Customer_Score
,A.[Security Score] Security_Score,A.[Electricity Bill Amount Per Month (Lacs)] Ele_Bill_PerM,A.[IRR (Other Commercials as per policy)] IRR
,Null Sanction_SolarPurch_Expo,Null Sanction_SolarPurch_Fina,Null Sanction_StandMachine_Expo,Null Sanction_StandMachine_Fina,Null Sanction_LAPCapital_Expo
,Null Sanction_LAPCapital_Fina,Null Sanction_BLCapital_Expo,Null Sanction_BLCapital_Fina,Null Sanction_Industrial_Expo,Null Sanction_Industrial_Fina
,Null Sanction_BalanceTrans_Expo,Null Sanction_BalanceTrans_Fina,Oppor_SolarPurch_Expo,Oppor_SolarPurch_Type,Oppor_SolarPurch_Reason
,Oppor_StandMachine_Expo,Oppor_StandMachine_Type,Oppor_StandMachine_Reason,Oppor_LAPCapital_Exposure
,Oppor_LAPCapital_Type,Oppor_LAPCapital_Reason,Oppor_BLCapital_Expo,Oppor_BLCapital_Type,Oppor_BLCapital_Reason,Oppor_Industrial_Expo
,Oppor_Industrial_Type,Oppor_Industrial_Reason,Oppor_DebtConsol_Expo,Oppor_DebtConsol_Type,Oppor_DebtConsol_Reason
,Oppor_MachineLoanBT_Expo,Oppor_MachineLoanBT_Type,Oppor_MachineLoanBT_Reason,Oppor_PropLoanBT_Expo,Oppor_PropLoanBT_Type
,Oppor_PropLoanBT_Reason,1 Create_UserId 

From [COREDECISION_BaseDetails_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join (
	Select [Lead ID]
		, Max(Case When [Opportunity for]='Solar Purchase' THen Exposure Else Null End) Oppor_SolarPurch_Expo
		, Max(Case When [Opportunity for]='Solar Purchase' 
					THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End) Oppor_SolarPurch_Type
		, Max(Case When [Opportunity for]='Solar Purchase' THen [Reason / Logic] Else Null End) Oppor_SolarPurch_Reason
		
		, Max(Case When [Opportunity for]='Standard Machine Purchase' THen Exposure Else Null End) Oppor_StandMachine_Expo
		, Max(Case When [Opportunity for]='Standard Machine Purchase' 
					THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End) Oppor_StandMachine_Type
		, Max(Case When [Opportunity for]='Standard Machine Purchase' THen [Reason / Logic] Else Null End)Oppor_StandMachine_Reason
		
		, Max(Case When [Opportunity for]='Industrial Property Purchase' THen Exposure Else Null End) Oppor_Industrial_Expo
		, Max(Case When [Opportunity for]='Industrial Property Purchase' 
					THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_Industrial_Type
		, Max(Case When [Opportunity for]='Industrial Property Purchase' THen [Reason / Logic] Else Null End)Oppor_Industrial_Reason
		
		, Max(Case When [Opportunity for]='LAP for Working Capital' THen Exposure Else Null End)Oppor_LAPCapital_Exposure
		, Max(Case When [Opportunity for]='LAP for Working Capital' 
					THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_LAPCapital_Type
		, Max(Case When [Opportunity for]='LAP for Working Capital' THen [Reason / Logic] Else Null End)Oppor_LAPCapital_Reason
		
		, Max(Case When [Opportunity for]='BL for Working Capital' THen Exposure Else Null End)Oppor_BLCapital_Expo
		, Max(Case When [Opportunity for]='BL for Working Capital' 
				THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_BLCapital_Type
		, Max(Case When [Opportunity for]='BL for Working Capital' THen [Reason / Logic] Else Null End)Oppor_BLCapital_Reason
		
		, Max(Case When [Opportunity for]='Debt Consolidation' THen Exposure Else Null End)Oppor_DebtConsol_Expo
		, Max(Case When [Opportunity for]='Debt Consolidation' 
				THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_DebtConsol_Type
		, Max(Case When [Opportunity for]='Debt Consolidation' THen [Reason / Logic] Else Null End)Oppor_DebtConsol_Reason
		
		, Max(Case When [Opportunity for]='Machine Loan BT' THen Exposure Else Null End)Oppor_MachineLoanBT_Expo
		, Max(Case When [Opportunity for]='Machine Loan BT' 
				THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_MachineLoanBT_Type
		, Max(Case When [Opportunity for]='Machine Loan BT' THen [Reason / Logic] Else Null End)Oppor_MachineLoanBT_Reason
		, Max(Case When [Opportunity for]='Property Loan BT' THen Exposure Else Null End)Oppor_PropLoanBT_Expo
		, Max(Case When [Opportunity for]='Property Loan BT' 
					THen (Case When Type='Opportunity' Then 'O' When Type='Blanket' Then 'B' Else 'S' End) Else Null End)Oppor_PropLoanBT_Type
		, Max(Case When [Opportunity for]='Property Loan BT' THen [Reason / Logic] Else Null End)Oppor_PropLoanBT_Reason
	From [COREDECISION_OpportunityFor_20241227$] 
	Group By [Lead ID]
)C On A.[Lead ID]=C.[Lead ID]


--TRUNCATE Table Txn_CoreDecision_Details

--Insert Into Txn_CoreDecision_Details
(
	CDF_Txn_ID,Lead_ID,NameOfManufacturer,UpFrontMargin,DefMargin,DefMargin_FromMonth,DefMargin_ToMonth
	,NetTenure,Payment_DisbursementTerms,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID,B.LeadId Lead_ID,D.TXN_ID NameOfManufacturer,A.[Upfront Margin] UpFrontMargin,A.[Def Margin] DefMargin
	, A.[Def Margin (From Month No#)] DefMargin_FromMonth,A.[Def Margin (To Month No#)] DefMargin_ToMonth
	, A.[Net Tenure] NetTenure,A.[Payment / Disbursement Terms] Payment_DisbursementTerms
	, 1 Create_UserId,Getdate() Create_Date 
From [COREDECISION_CoreDecision_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN ( Select Lead_ID,Min(Txn_id)Txn_id From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
	)C On B.LeadId=C.Lead_ID
Left Join Mast_Suppliers_Info(Nolock) D On A.[Name of Manufacturer]=D.SP_NAME


--Truncate Table Txn_CorporateGuarantee_Details

--Insert Into Txn_CorporateGuarantee_Details
(	CDF_Txn_ID,Lead_ID,CorporateGuarantee,WithSPDC,SPDCNumber,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID,B.LeadId Lead_ID,A.[Corporate Guarantee (Name)] CorporateGuarantee
	, Isnull(A.[With SPDC],'Select') WithSPDC
	, Isnull(A.[SPDC Number],'Select') SPDCNumber
	, 1 Create_UserId, Getdate() Create_Date 
From [COREDECISION_CorporateGuarantee_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN  ( Select Lead_ID,Min(Txn_id)Txn_id From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
	)C On B.LeadId=C.Lead_ID


--Truncate Table Txn_PersonalGuarantee_Details

--Insert Into Txn_PersonalGuarantee_Details
(	CDF_Txn_ID,Lead_ID,PersonalGuarantee,With1SPDC,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID,B.LeadId Lead_ID,A.[Personal Guarantee/Co-applicant (Name)] PersonalGuarantee
	, Isnull(A.[With 1 SPDC],'Select') With1SPDC
	, 1 Create_UserId, Getdate() Create_Date 
From [COREDECISION_PersonGuarantee_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN ( Select Lead_ID, Min(Txn_id)Txn_id From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
	) C On B.LeadId=C.Lead_ID


--Truncate Table Txn_SanctionConditions_Details

--Insert Into Txn_SanctionConditions_Details
(
	CDF_Txn_ID,Lead_ID,SanctionConditions,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID,B.LeadId Lead_ID,A.[Additional Sanction Conditions] SanctionConditions
	, 1 Create_UserId,Getdate() Create_Date 
From [COREDECISION_AdditionalSanctionConditions_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN (	Select Lead_ID, Min(Txn_id)Txn_id From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
	) C On B.LeadId=C.Lead_ID


--Truncate Table Txn_DisbursementConditions_Details

--Insert Into Txn_DisbursementConditions_Details
(
	CDF_Txn_ID,Lead_ID,DisbursementConditions,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID, B.LeadId Lead_ID, A.[Any other Conditions to be Complied before Disbursement] DisbursementConditions
	, 1 Create_UserId, Getdate() Create_Date 
From [COREDECISION_ConditionDisbursment_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN (	Select Lead_ID,Min(Txn_id)Txn_id 
		From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
	)C On B.LeadId=C.Lead_ID


--Truncate Table Txn_SanctionLetterConditions_Details

--Insert Into Txn_SanctionLetterConditions_Details
(
	CDF_Txn_ID,Lead_ID,SanctionLetterConditions,Create_UserId,Create_Date
)
Select C.Txn_id CDF_Txn_ID,B.LeadId Lead_ID
	, A.[Special Conditions to be Mentioned in Sanction Letter (if any)] SanctionLetterConditions, 1 Create_UserId,Getdate() Create_Date 
From [COREDECISION_SanctionLetter_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
JOIN (	Select Lead_ID,Min(Txn_id)Txn_id From Txn_CoreDecisionForm_Details(Nolock) Group By Lead_ID
		) C On B.LeadId=C.Lead_ID


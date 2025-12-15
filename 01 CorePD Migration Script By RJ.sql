USE pre_live_efl_2
USE EFL_Live

SELECT Count(*) FROM Txn_Pd_Details
SELECT Count(*) FROM Txn_PD_Associate_Groupconcerns_details
SELECT Count(*) FROM Txn_PD_Weakness_Mitigates
SELECT Count(*) FROM Txn_PD_Strength
SELECT Count(*) FROM Txn_Business_Premises_Detail
SELECT Count(*) FROM Txn_PD_Major_machine_Grid

--SELECT * INTO CorePDScreenFields_20250322$ FROM [EFL_Live_29052025].dbo.CorePDScreenFields_20250322$					--12483
--SELECT * INTO CorePDAssociateGroupD_Grid_20250322$ FROM [EFL_Live_29052025].dbo.CorePDAssociateGroupD_Grid_20250322$	--13130
--SELECT * INTO CorePDweakness_20250322$ FROM [EFL_Live_29052025].dbo.CorePDweakness_20250322$							--4618 Not Migrating These Recordsd
--SELECT * INTO CorePDStrength_20250322$ FROM [EFL_Live_29052025].dbo.CorePDStrength_20250322$							--5656	Not Migrating These Recordsd
--SELECT Count(*) FROM CorePD Applicant Adress		--No data
--SELECT Count(*) FROM CorePD Major Machine Grid	--No data

USE Pre_Live_EFL_2

SELECT Count(*) FROM CorePDScreenFields_20250322$ 			--12483
SELECT Count(*) FROM CorePDAssociateGroupD_Grid_20250322$ 	--13130
SELECT Count(*) FROM CorePDweakness_20250322$ 				--4618 Not going to Migrating These Records
SELECT Count(*) FROM CorePDStrength_20250322$ 				--5656 Not going to Migrating These Records

-------------Jym lead_ID Update AND Exist member Validation
--ALTER TABLE CorePDScreenFields_20250322$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL ;
--ALTER TABLE CorePDAssociateGroupD_Grid_20250322$  ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL ;

SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LeadId
	--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CorePDScreenFields_20250322$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
--(12483 rows affected)

SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CorePDAssociateGroupD_Grid_20250322$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
--(13130 rows affected)

--Select *
--From CorePDScreenFields_20250322$ P
--LEFT JOIN CorePDAssociateGroupD_Grid_20250322$ S On P.JYM_LEAD_ID = S.JYM_LEAD_ID
--WHERE S.JYM_LEAD_ID is NULL or P.JYM_LEAD_ID is NULL


SELECT DISTINCT I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist, T.*
--Update I SET JYM_Exist = 1
FROM CorePDScreenFields_20250322$ I
JOIN Txn_Pd_Details T ON I.JYM_LEAD_ID = T.Lead_Id 
-- 14 records alredy exist in Txn_Pd_Details table
--(63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147)

--MajorStrength

SELECT distinct I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist , T.*
--Update I SET JYM_Exist = 1
FROM CorePDAssociateGroupD_Grid_20250322$ I
--JOIN Txn_PD_Associate_Groupconcerns_details T ON I.JYM_LEAD_ID = T.Lead_Id 
JOIN Txn_Pd_Details T ON I.JYM_LEAD_ID = T.Lead_Id 
WHERE Rank = 1

--Select * From Txn_PD_Associate_Groupconcerns_details Where Lead_ID = 81021
--Select * From CorePDAssociateGroupD_Grid_20250322$ Where JYM_LEAD_ID = 81021
--Select * From Txn_Pd_Details Where Lead_ID = 81021
--Select * From CorePDScreenFields_20250322$ Where JYM_LEAD_ID = 81021

SELECT JYM_LEAD_ID, Count(JYM_LEAD_ID) Cnt
--Into Drop Table #Duplicate
FROM CorePDScreenFields_20250322$
WHERE Rank = 1
GROUP BY JYM_LEAD_ID
HAVING Count(JYM_LEAD_ID) > 1 

SELECT JYM_LEAD_ID, Count(JYM_LEAD_ID) Cnt
--Into Drop Table #Duplicate
FROM CorePDAssociateGroupD_Grid_20250322$
WHERE Rank = 1
GROUP BY  JYM_LEAD_ID
HAVING Count(JYM_LEAD_ID) > 1 

-------------------------===============================================
----------------------Inserting Script Core PD Screen Fields_20250322$
USE EFL_Live_29052025 ;
--Select * Into #Txn_Pd_Details_backup20250813 From Txn_Pd_Details
--Select * From #Txn_Pd_Details_backup20250813


---Master Validation
Select Distinct I.[Basis of decision] , MB.Name
FROM CorePDScreenFields_20250322$ I
LEFT JOIN Mast_Basisofdecision_info MB ON I.[Basis of decision] = MB.Name
WHERE I.[Basis of decision] is not null AND MB.Name is null
	--Data is not provided for this field

	SELECT Pduser , PdDate From #Txn_Pd_Details
	SELECT [PD Done by ] , [Date of PD done] From CorePDScreenFields_20250322$

--SELECT * INTO #Txn_Pd_Details FROM Txn_Pd_Details WHERE 1 = 2 ;
--SELECT * From #Txn_Pd_Details

INSERT INTO #Txn_Pd_Details (
--SELECT 
	PD.Lead_Id, PD.DistanceBranch, PD.Pduser, PD.PdDate, PD.Nameofperson
	, PD.Product_Job_Traded, PD.Percent_Value, PD.units_customer, PD.HistoryofPromoter
	, PD.Nature_Business, PD.WorkingIndustri, PD.Projection_Expansion
	, PD.customerdependency, PD.Customer_increase_plans, PD.outsourcing_present_PM
	, PD.Entrepreneurship, PD.Associate_Group, PD.Succession_plans, PD.experience
	, PD.family_member, PD.Date_Change_constitution, PD.Workers_detail, PD.Change_Ofcompanyreasons, PD.Shifts_work
	, PD.Source_Margin, PD.Purpose_Loan, PD.Reason_Purchasing_Asset, PD.DPDs_Overdue, PD.Loss_Year
	, PD.Negative_Networth, PD.Decrease_Networth_Year, PD.Turnover_Decrease_Year, PD.Continuous_Decrease_Balances, PD.Continuous_Decrease_Credits
	, PD.Business_Loans_Taken, PD.Large_Variation_Debtors_Creditors_Stock, PD.Statutory_Dues_Unpaid_3Months, PD.Irregular_Tracks
	, PD.Frank_Opinion_CRM, PD.Statutory_Dues_Unpaid_6Months, PD.Recommendation_HOCredit, PD.Observation_HOCredit
	, PD.Decision, PD.Basis_decision, PD.MajorStrength, PD.MajorWeakness, PD.Queries
	, PD.CollateralPossibility, PD.Recommendation, PD.FinalRecommendation
	, PD.CommitteeDecision, PD.DecisionDate, PD.DiscussionGist, PD.DecisionBasis
	, UserId,	Modify_Date
--, PD.Women_Enterprenuer 
--, PD.Cmr_score 
--FROM Txn_Pd_Details PD
)

SELECT I.JYM_Lead_Id [JYM Lead Id], [Distance from branch in Km], [PD Done by ], [Date of PD done], [Name of person met]
	, [Product Manufactured/Job Work/Traded], [Percent], [How many units customer have], [History of Promoter]
	, [Nature Of Business], [Working for which Industries], [Projection & Expansion plan in coming 5 years]
	, [Highest customer dependency], [Customer increase plans], [Is outsourcing done at present pm(in lacs )]
	, [Entrepreneurship skills(in general)], [Associate/Group concerns details], [Succession plans (if age > 50)], [His experience in business]
	, [If any non -family member/s is/are stake holder/s, will the key ], [Date of Change of last constitution if any]
	, [Workers detail (Total No and Total Salary P M given)], [Change in Name of company if any with reasons], [Shifts of work]
	, [Source of Margin], [Purpose of Loan], [Reason for Purchasing Asset], [DPDs / Overdue / High Enquries - in CIBIL], [Loss in Any Year]
	, [Negative Networth], [Decrease in Networth in Any Year], [Turnover Decrease in Any Year / Current Year]
	, [Continuous Decrease in Bank Balances (ABB)], [Continuous Decrease in Bank Credits (BTO)]
	, [Lot of Business Loans Taken in Last 9 Months]
	, [Large Variation in Debtors/Creditors/Stock], [Statutory Dues Unpaid for More than 3 Months], [Irregular Track/s in Last 6 Months]
	, [Frank Opinion of CRM on Doability of This Case], [More than 6 Months Debtors], [Recommendation of HO Credit], [Observation of HO Credit]
	, I.Decision, MB.TXN_ID [Basis of decision], [Major Strength observed by Credit Manager at HO]
	, [Major Weakness Observed by Credit Manager at HO]
	, [Queries by Credit Manager at HO with answer], [Possibility of collateral observed by Credit Manager at HO]
	, [Recommendation by Credit Manager at HO], [Final Recommendation of HCR]
	, [Decision given by Credit committee], [Decision Date], [Gist of Discussion in CC], [Basis of Decision making in CC]
	, 1 , GETDATE()
--, [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] /* New Field in Screen as Drop Down*/
--, [CMR Score] 
--Select Count(*)
FROM CorePDScreenFields_20250322$ I
LEFT JOIN Mast_Basisofdecision_info MB ON I.[Basis of decision] = MB.Name
--LEFT JOIN Txn_Pd_Details D ON I.JYM_Lead_Id = D.Lead_Id
--WHERE I.Rank = 1 AND D.Lead_Id is null 
WHERE I.Rank = 1 AND I.JYM_Exist is null

--(12345 rows affected) Completion time: 2025-09-06T10:41:40.2577842+05:30	--pre live
----(12345 rows affected) Completion time: 2025-07-31T18:19:23.8198935+05:30
---Out Of 12359, 14 records already have records in lead in table


SELECT DISTINCT I.[Lead Id], I.LOAN_ACCOUNT_NO
From CorePDScreenFields_20250322$ I --WHERE JYM_Exist is not null
JOIN (Select * From Txn_Pd_Details WHERE Cast(Modify_Date as Date) != '2025-07-31') M ON I.JYM_LeadId = M.Lead_Id


USE EFL_Live_29052025

-------------Meta Data Script

SELECT L.LeadId [Lead Id], L.OldLan [LOAN_ACCOUNT_NO]	
	, PD.DistanceBranch [Distance from branch in Km], PD.Pduser [PD Done by ], PD.PdDate [Date of PD done], PD.Nameofperson [Name of person met]
	, PD.Product_Job_Traded [Product Manufactured/Job Work/Traded], PD.Percent_Value [Percent], PD.units_customer [How many units customer have]
	, PD.HistoryofPromoter [History of Promoter], PD.Nature_Business [Nature Of Business], PD.WorkingIndustri [Working for which Industries]
	, PD.Projection_Expansion [Projection & Expansion plan in coming 5 years], PD.customerdependency [Highest customer dependency]
	, PD.Customer_increase_plans [Customer increase plans], PD.outsourcing_present_PM [Is outsourcing done at present pm(in lacs )]
	, PD.Entrepreneurship [Entrepreneurship skills(in general)], PD.Associate_Group [Associate/Group concerns details]
	, PD.Succession_plans [Succession plans (if age > 50)], PD.experience [Total Experience in Business/His experience in business]
	, PD.family_member [If any non -family member/s is/are stake holder/s, will the key person continue with him/them for next 4 years]
	, PD.Date_Change_constitution [Date of Change of last constitution if any]
	, PD.Workers_detail [Workers detail (Total No and Total Salary P M given)]
	, PD.Change_Ofcompanyreasons [Change in Name of company if any with reasons], PD.Shifts_work [Shifts of work]
	, PD.Women_Enterprenuer [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] 
				/* New Field in Screen as Drop Down*/
	, PD.Cmr_score [CMR Score] /* New Field in Screen  as Drop Down*/
	, PD.Source_Margin [Source of Margin], PD.Purpose_Loan [Purpose of Loan], PD.Reason_Purchasing_Asset [Reason for Purchasing Asset]
	--//Comments of CRM if Any of These Concerns are Observed 
	, PD.DPDs_Overdue [DPDs / Overdue / High Enquries - in CIBIL], PD.Loss_Year [Loss in Any Year]
	, PD.Negative_Networth [Negative Networth], PD.Decrease_Networth_Year [Decrease in Networth in Any Year]
	, PD.Turnover_Decrease_Year [Turnover Decrease in Any Year / Current Year]
	, PD.Continuous_Decrease_Balances [Continuous Decrease in Bank Balances (ABB)]
	, PD.Continuous_Decrease_Credits [Continuous Decrease in Bank Credits (BTO)]
	, PD.Business_Loans_Taken [Lot of Business Loans Taken in Last 9 Months]
	, PD.Large_Variation_Debtors_Creditors_Stock [Large Variation in Debtors/Creditors/Stock]
	, PD.Statutory_Dues_Unpaid_3Months [Statutory Dues Unpaid for More than 3 Months]
	, PD.Irregular_Tracks [Irregular Track/s in Last 6 Months], PD.Frank_Opinion_CRM [Frank Opinion of CRM on Doability of This Case]
	, PD.Statutory_Dues_Unpaid_6Months [More than 6 Months Debtors], PD.Recommendation_HOCredit [Recommendation of HO Credit]
	, PD.Observation_HOCredit [Observation of HO Credit], PD.Decision [Decision]
	, MB.Name [Basis of decision] /*Drop Down*/
	, PD.MajorStrength [Major Strength observed by Credit Manager at HO]
	, PD.MajorWeakness [Major Weakness Observed by Credit Manager at HO]
	, PD.Queries [Queries by Credit Manager at HO with answer]
	, PD.CollateralPossibility [Possibility of collateral observed by Credit Manager at HO]
	, PD.Recommendation [Recommendation by Credit Manager at HO]
	, PD.FinalRecommendation [Final Recommendation of HCR]
	, PD.CommitteeDecision [Decision given by Credit committee], PD.DecisionDate [Decision Date]
	, PD.DiscussionGist [Gist of Discussion in CC], PD.DecisionBasis [Basis of Decision making in CC]
--Into CorePDScreenFields_20250322$_Metadata20250906	--Pre_live_EFL_2
--Into  CorePDScreenFields_MetaData20250731$	--EFL_live_29052025
FROM #Txn_Pd_Details PD
JOin LeadInfo L ON PD.Lead_Id = L.LeadId
LEFT JOIN Mast_Basisofdecision_info  MB ON Case When isnumeric(PD.Basis_decision) = 1 THen PD.Basis_decision END = MB.TXN_ID
WHERE Cast(Modify_Date as Date) = '2025-09-06'

Select top 10 * From Txn_Pd_Details order by 1 Desc

Select * From CorePDScreenFields_MetaData20250731$

Select * From Txn_Pd_Details WHERE Cast(Modify_Date as Date) = '2025-07-31'



----------------------------------------------------================================================================================
USE EFL_Live_29052025 ;

SELECT distinct I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist , T.*
--Update I SET JYM_Exist = 1
FROM CorePDAssociateGroupD_Grid_20250322$ I
--JOIN Txn_PD_Associate_Groupconcerns_details T ON I.JYM_LEAD_ID = T.Lead_Id 
JOIN Txn_Pd_Details T ON I.JYM_LEAD_ID = T.Lead_Id 
WHERE Rank = 1

--exist records validation
SELECT Distinct I.JYM_Lead_Id, I.JYM_Exist
FROM CorePDAssociateGroupD_Grid_20250322$ I
JOIN Txn_PD_Associate_Groupconcerns_details AG ON I.JYM_LEAD_ID = AG.Lead_Id
WHERE Rank = 1
--(out of 14 existing leads only 81021, 82147 are only have grid data)

Select JYM_LEAD_ID , JYM_Exist
--Into #Exist_leadID
FROM CorePDScreenFields_20250322$ WHERE JYM_Exist = 1

SELECT * FROM #Exist_leadID

Select * 
From CorePDAssociateGroupD_Grid_20250322$ AG
JOIN #Exist_leadID PD ON PD.JYM_LEAD_ID = AG.JYM_LEAD_ID
WHERE Rank = 1
---14 records are not going to migrated due to these leads records alredy created

Select Lead_Id, Min(TxnId) TxnId , Count(TxnId) Cnt
From Txn_Pd_Details(Nolock) 
Group By Lead_Id
Having Count(TxnId) > 1

-----------------------Insert Data
--Select * Into Txn_PD_Associate_Groupconcerns_details_backup20250813 From Txn_PD_Associate_Groupconcerns_details
--Select * From Txn_PD_Associate_Groupconcerns_details_backup20250813

Select * Into #Txn_PD_Associate_Groupconcerns_details From Txn_PD_Associate_Groupconcerns_details WHERE 1 =2
Select * From #Txn_PD_Associate_Groupconcerns_details

INSERT INTO #Txn_PD_Associate_Groupconcerns_details (
	--SELECT 
		Lead_Id, Pd_Id , Name, Vintage, Constitution, Constitution_id, Name_promoter_stake, Business_Activity, Machine_Installed, Whether_Giving, GST_No
		, UserId ,	Modify_Date	
	--FROM Txn_PD_Associate_Groupconcerns_details
	)
SELECT PD.JYM_LEAD_ID  [JYM Lead Id], C.TxnId Pd_Id, PD.[Name] , [vintage]  , D.NAME [Constitution], D.TXN_ID
	   , [Name of Promoter with stake in %]
	   , [Buisness activity]
	   , [Machine installed]
	   , [Whther giving CG]
	   , [Gst No]
	   , 1, Getdate() 
--SELECT Count(*)
FROM CorePDAssociateGroupD_Grid_20250322$(Nolock) PD
JOIN ( Select Lead_Id, Min(TxnId) TxnId  From #Txn_Pd_Details(Nolock) Group By Lead_Id ) C On PD.JYM_Lead_Id = C.Lead_Id
LEFT JOIN MAST_CONSTITUTIONS_INFO(Nolock) D On PD.[Constitution Code] = D.API_CODE
LEFT JOIN #Exist_leadID AG ON PD.JYM_Lead_Id = AG.JYM_Lead_Id
--WHERE Ag.JYM_LeadId is null 
WHERE PD.Rank = 1 
	AND AG.JYM_Exist IS NULL
	AND PD.JYM_Lead_Id is Not null 
	AND C.TxnId is Not null

Select * From #Exist_leadID

--(12345 rows affected) Completion time: 2025-09-06T10:53:11.9652287+05:30	--pre_live_efl_2 insert except 14 existing lead data 
--Out of 13130 , only 12359 are only rank = 1 data within that 16 are existed lead ID so 
--(12345 rows affected) Completion time: 2025-07-31T19:20:17.7908358+05:30
Select * From CorePDAssociateGroupD_Grid_20250322$ WHERE Rank = 1 OR JYM_Exist = 1 or JYM_LEAD_ID is null
---4 records( 2 leadID) already in table (only we migrating records for screen filed migrated records only)

SELECT DISTINCT I.[Lead Id], I.LOAN_ACCOUNT_NO
From CorePDAssociateGroupD_Grid_20250322$ I
--JOIN (Select * From Txn_PD_Associate_Groupconcerns_details WHERE Cast(Modify_Date as Date) != '2025-09-06') M ON I.JYM_Lead_Id = M.Lead_Id
JOIN (Select * From Txn_PD_Associate_Groupconcerns_details WHERE Cast(Modify_Date as Date) = '2025-09-06') M ON I.JYM_Lead_Id = M.Lead_Id

------------MetaData

	SELECT  '' [Customer ID]
		   , l.OldLeadId [Lead Id]
		   , l.OldLan [LOAN_ACCOUNT_NO]
		   , pd.Name [Name]
		   , Vintage [vintage]
		   , D.API_CODE [Constitution Code]
		   , Name_promoter_stake [Name of Promoter with stake in %]
		   , Business_Activity [Buisness activity]
		   , Machine_Installed [Machine installed]
		   , Whether_Giving [Whther giving CG]
		   , GST_No [Gst No]
	--Into CorePDAssociateGroupD_Grid_20250322$_metadata20250906
	--Into CorePDAssociateGroupD_Grid_MetaData20250731$
	FROM #Txn_PD_Associate_Groupconcerns_details pd
	JOin LeadInfo L ON PD.Lead_Id = L.LeadId
	LEFT JOIN MAST_CONSTITUTIONS_INFO(Nolock) D On PD.Constitution_id = D.TXN_ID
	WHERE Cast(PD.Modify_Date as Date) = '2025-09-06'
	--WHERE Cast(PD.Modify_Date as Date) = '2025-07-31'
	
	Select * From CorePDAssociateGroupD_Grid_MetaData20250731$		--EFL_LIVE_29052025
	Select * From CorePDAssociateGroupD_Grid_20250322$_metadata20250906 --EFL_LIVE_29052025
	
--(12345 rows affected) Completion time: 2025-09-06T11:03:03.0115737+05:30

---------------------------------=====================================================================


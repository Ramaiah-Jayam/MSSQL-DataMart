
USE EFL_Live 

SELECT Count(*) FROM Txn_Pd_Details
SELECT Count(*) FROM Txn_PD_Associate_Groupconcerns_details
SELECT Count(*) FROM Txn_PD_Weakness_Mitigates
SELECT Count(*) FROM Txn_PD_Strength
SELECT Count(*) FROM Txn_Business_Premises_Detail
SELECT Count(*) FROM Txn_PD_Major_machine_Grid

SELECT Count(*) FROM CorePDScreenFields_20250322$ 			--12483
SELECT Count(*) FROM CorePDAssociateGroupD_Grid_20250322$ 	--13130
SELECT Count(*) FROM CorePDweakness_20250322$ 				--4618 Not going to Migrating These Records
SELECT Count(*) FROM CorePDStrength_20250322$ 				--5656 Not going to Migrating These Records

---===========================================================================================================================
	SELECT Count(*) FROM CorePDScreenFields_20250322$ 	WHERE Rank = 1		--12483 Rank= 1 => 12359
	SELECT Count(*) FROM Txn_Pd_Details							--6233
	
	SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LeadId
		--Update I SET  I.JYM_LEAD_ID = L.LeadId
	FROM CorePDScreenFields_20250322$ I
	JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	WHERE I.JYM_LEAD_ID <> L.LeadId
			--Out of 12483 Records only 12483 records matching with migration data (Select 12483 - 12483 = 0 are after migration leads )

	SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LEAD_ID
		--Update I SET  I.JYM_LEAD_ID = L.LeadId
	FROM CorePDScreenFields_20250322$ I
	JOIN MAst_LEAD_info L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	WHERE I.JYM_LEAD_ID <> L.LEAD_ID
	
	SELECT Count(*) FROM CorePDScreenFields_20250322$ 	WHERE Rank = 1		--12359
	
			Select 3 + 12340 + 16 --(Updated + Insert + Existing)
	
	SELECT DISTINCT I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist, T.*
		--Update I SET JYM_Exist = 1
	FROM CorePDScreenFields_20250322$ I
	JOIN Txn_Pd_Details T ON I.JYM_LEAD_ID = T.Lead_Id 
		-- 14 records alredy exist in Txn_Pd_Details table , In live 19 records existed
		--(63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147)
	
	Select * From CorePDScreenFields_20250322$ WHERE JYM_Exist = 1
	Select * From CorePDScreenFields_20250322$  WHERE  JYM_LEAD_ID in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147) ;
	Select * From Txn_Pd_Details  WHERE  Lead_Id in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147) ;
	
	Select * From CorePDScreenFields_20250322$  WHERE JYM_LEAD_ID in (70711 , 76783, 81600, 81482, 81919) ;
	Select * From Txn_Pd_Details  WHERE Lead_Id in (70711 , 76783, 81600 , 81482, 81919) ;

	Select * From Txn_Pd_Details  WHERE Lead_Id in (70711 , 76783, 81600) --, 81482, 81919) ;

	Select * From CorePDScreenFields_20250322$ WHERE JYM_LEAD_ID in (81919, 81482) ;
	Select * From Txn_Pd_Details WHERE Lead_Id in (81919, 81482) ;
	
	Select * From CorePDScreenFields_20250322$ Where JYM_LEAD_ID = 81021
	Select * From Txn_Pd_Details Where Lead_ID = 81021

	SELECT JYM_LEAD_ID, Count(JYM_LEAD_ID) Cnt
	--Into Drop Table #Duplicate
	FROM CorePDScreenFields_20250322$
	WHERE Rank = 1
	GROUP BY JYM_LEAD_ID
	HAVING Count(JYM_LEAD_ID) > 1 

	----------------------Inserting Script Core PD Screen Fields_20250322$
	USE EFL_Live ;
	--Select * Into Txn_Pd_Details_backup20251213 From Txn_Pd_Details		--6233 records are backup
	--Select * From Txn_Pd_Details_backup20251213
		
	---Master Validation
	Select Distinct I.[Basis of decision] , MB.Name
	FROM CorePDScreenFields_20250322$ I
	LEFT JOIN Mast_Basisofdecision_info MB ON I.[Basis of decision] = MB.Name
	WHERE I.[Basis of decision] is not null AND MB.Name is null
		--Data is not provided for this field

	SELECT Pduser , PdDate From #Txn_Pd_Details
	SELECT [PD Done by ] , [Date of PD done] From CorePDScreenFields_20250322$

	SELECT * INTO #Txn_Pd_Details FROM Txn_Pd_Details	--WHERE 1 = 2 ;
	SELECT Count(*) From Txn_Pd_Details				--Select 6233 +12340	=> 18573

	
INSERT INTO #Txn_Pd_Details (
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
FROM CorePDScreenFields_20250322$ I
LEFT JOIN Mast_Basisofdecision_info MB ON I.[Basis of decision] = MB.Name
LEFT JOIN Txn_Pd_Details D ON I.JYM_Lead_Id = D.Lead_Id
--WHERE I.Rank = 1 AND D.Lead_Id is null 
WHERE I.Rank = 1 --AND I.JYM_Exist is null
	AND I.JYM_Lead_Id NOT IN (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147, 81919, 81482, 70711 , 76783, 81600) ;

	--(12340 rows affected) Completion time: 2025-12-13T11:45:33.2948980+05:30
--	(12340 rows affected)
--Completion time: 2025-12-01T15:02:41.0624057+05:30


SELECT PD.Lead_Id, PD.DistanceBranch, PD.Pduser, PD.PdDate, PD.Nameofperson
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
FROM Txn_Pd_Details PD WHERE Lead_Id  in (70711 , 76783, 81600) Order by Lead_Id ;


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
FROM CorePDScreenFields_20250322$ I
LEFT JOIN Mast_Basisofdecision_info MB ON I.[Basis of decision] = MB.Name
LEFT JOIN Txn_Pd_Details D ON I.JYM_Lead_Id = D.Lead_Id
--WHERE I.Rank = 1 AND D.Lead_Id is null 
WHERE I.Rank = 1 --AND I.JYM_Exist is null
	AND I.JYM_Lead_Id  in (70711 , 76783, 81600) 
Order by I.JYM_Lead_Id	;



UPDATE PD
SET   PD.DistanceBranch                      = I.[Distance from branch in Km]
    , PD.Pduser                               = I.[PD Done by ]
    , PD.PdDate                               = I.[Date of PD done]
    , PD.Nameofperson                         = I.[Name of person met]
    , PD.Product_Job_Traded                   = I.[Product Manufactured/Job Work/Traded]
    , PD.Percent_Value                        = I.[Percent]
    , PD.units_customer                       = I.[How many units customer have]
    , PD.HistoryofPromoter                    = I.[History of Promoter]
    , PD.Nature_Business                      = I.[Nature Of Business]
    , PD.WorkingIndustri                      = I.[Working for which Industries]
    , PD.Projection_Expansion                 = I.[Projection & Expansion plan in coming 5 years]
    , PD.customerdependency                   = I.[Highest customer dependency]
    , PD.Customer_increase_plans              = I.[Customer increase plans]
    , PD.outsourcing_present_PM               = I.[Is outsourcing done at present pm(in lacs )]
    , PD.Entrepreneurship                     = I.[Entrepreneurship skills(in general)]
    , PD.Associate_Group                      = I.[Associate/Group concerns details]
    , PD.Succession_plans                     = I.[Succession plans (if age > 50)]
    , PD.experience                           = I.[His experience in business]
    , PD.family_member                        = I.[If any non -family member/s is/are stake holder/s, will the key ]
    , PD.Date_Change_constitution             = I.[Date of Change of last constitution if any]
    , PD.Workers_detail                       = I.[Workers detail (Total No and Total Salary P M given)]
    , PD.Change_Ofcompanyreasons              = I.[Change in Name of company if any with reasons]
    , PD.Shifts_work                          = I.[Shifts of work]
    , PD.Source_Margin                        = I.[Source of Margin]
    , PD.Purpose_Loan                         = I.[Purpose of Loan]
    , PD.Reason_Purchasing_Asset              = I.[Reason for Purchasing Asset]
    , PD.DPDs_Overdue                         = I.[DPDs / Overdue / High Enquries - in CIBIL]
    , PD.Loss_Year                            = I.[Loss in Any Year]
    , PD.Negative_Networth                    = I.[Negative Networth]
    , PD.Decrease_Networth_Year               = I.[Decrease in Networth in Any Year]
    , PD.Turnover_Decrease_Year               = I.[Turnover Decrease in Any Year / Current Year]
    , PD.Continuous_Decrease_Balances         = I.[Continuous Decrease in Bank Balances (ABB)]
    , PD.Continuous_Decrease_Credits          = I.[Continuous Decrease in Bank Credits (BTO)]
    , PD.Business_Loans_Taken                 = I.[Lot of Business Loans Taken in Last 9 Months]
    , PD.Large_Variation_Debtors_Creditors_Stock = I.[Large Variation in Debtors/Creditors/Stock]
    , PD.Statutory_Dues_Unpaid_3Months         = I.[Statutory Dues Unpaid for More than 3 Months]
    , PD.Irregular_Tracks                      = I.[Irregular Track/s in Last 6 Months]
    , PD.Frank_Opinion_CRM                     = I.[Frank Opinion of CRM on Doability of This Case]
    , PD.Statutory_Dues_Unpaid_6Months         = I.[More than 6 Months Debtors]
    , PD.Recommendation_HOCredit               = I.[Recommendation of HO Credit]
    , PD.Observation_HOCredit                  = I.[Observation of HO Credit]
    , PD.Decision                              = I.Decision
    , PD.Basis_decision                        = MB.TXN_ID
    , PD.MajorStrength                         = I.[Major Strength observed by Credit Manager at HO]
    , PD.MajorWeakness                         = I.[Major Weakness Observed by Credit Manager at HO]
    , PD.Queries                               = I.[Queries by Credit Manager at HO with answer]
    , PD.CollateralPossibility                 = I.[Possibility of collateral observed by Credit Manager at HO]
    , PD.Recommendation                        = I.[Recommendation by Credit Manager at HO]
    , PD.FinalRecommendation                   = I.[Final Recommendation of HCR]
    , PD.CommitteeDecision                     = I.[Decision given by Credit committee]
    , PD.DecisionDate                          = I.[Decision Date]
    , PD.DiscussionGist                        = I.[Gist of Discussion in CC]
    , PD.DecisionBasis                         = I.[Basis of Decision making in CC]
    , PD.UserId                                = 1
    , PD.Modify_Date                           = GETDATE()
FROM #Txn_Pd_Details PD
INNER JOIN CorePDScreenFields_20250322$ I ON PD.Lead_Id = I.JYM_Lead_Id
LEFT JOIN Mast_Basisofdecision_info MB    ON I.[Basis of decision] = MB.Name
WHERE I.Rank = 1 AND PD.Lead_Id in (70711 , 76783, 81600) --I.JYM_Exist IS NULL;

	-- 3 Records are going to update

SELECT * FROM #Txn_Pd_Details PD

---===========================================================================================================================
	USE EFL_Live ;
	SELECT Count(*) FROM CorePDAssociateGroupD_Grid_20250322$ 	--13130, Rank = 1 => 12359
	Select * From Txn_PD_Associate_Groupconcerns_details 


SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM CorePDAssociateGroupD_Grid_20250322$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
		--Out of 13130 Records only 13130 records matching with migration data (Select 13130 - 13130 = 0 are after migration leads )

		SELECT [Lead ID], LOAN_ACCOUNT_NO , I.JYM_LEAD_ID , L.LEAD_ID
		--Update I SET  I.JYM_LEAD_ID = L.LeadId
		FROM CorePDAssociateGroupD_Grid_20250322$ I
		JOIN MAST_LEAD_INFO  L ON I.[Lead ID] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
		WHERE ISNULL(I.JYM_LEAD_ID, '') <> ISNULL(L.LEAD_ID, '')


SELECT JYM_LEAD_ID, Count(JYM_LEAD_ID) Cnt
--Into Drop Table #Duplicate
FROM CorePDAssociateGroupD_Grid_20250322$
--WHERE Rank = 1
GROUP BY  JYM_LEAD_ID
HAVING Count(JYM_LEAD_ID) > 1 

--Select Count(*) FROM CorePDAssociateGroupD_Grid_20250322$ I WHERE Rank = 1	--12359 only unique records

SELECT DISTINCT I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist, T.*
	--Update I SET JYM_Exist = 1
FROM CorePDAssociateGroupD_Grid_20250322$ I
JOIN Txn_Pd_Details T ON I.JYM_LEAD_ID = T.Lead_Id 
	-- 14 records alredy exist in Txn_Pd_Details table , In live 19 records existed
	--(63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147)

	Select * From CorePDAssociateGroupD_Grid_20250322$   WHERE JYM_Exist = 1
	Select * From CorePDAssociateGroupD_Grid_20250322$   WHERE JYM_LEAD_ID in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147) ;

	Select * From Txn_PD_Associate_Groupconcerns_details WHERE Lead_Id     in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81270, 81826, 81021, 82147) ;
	Select * From Txn_PD_Associate_Groupconcerns_details WHERE Lead_Id     in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81270, 81826) ;
	Select * From CorePDAssociateGroupD_Grid_20250322$   WHERE JYM_LEAD_ID in (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81270, 81826) ;
	Select * From CorePDAssociateGroupD_Grid_20250322$   WHERE JYM_LEAD_ID in (81021, 82147) ;

	--Out Of 14 Existing leads(16 records) only for 2 leads data in grid(4 records) table , So We are not Migrating 12 leads related data (12 records)  
	-- Out of 5 New Existing leads in main table those related grid data also not present in grid table, Even thow we are not migrating those 5 records aslo
	-- total 12 + 5 + 4 = 21 - 3 = 18 records are not migration 

	Select * From CorePDAssociateGroupD_Grid_20250322$   WHERE JYM_LEAD_ID in (70711, 76783, 81600, 81919, 81482) ;
	Select * From Txn_PD_Associate_Groupconcerns_details WHERE Lead_Id in (70711, 76783, 81600, 81919, 81482) ;

	Select * From CorePDAssociateGroupD_Grid_20250322$    WHERE JYM_LEAD_ID in (81919, 81482) ;
	Select * From Txn_PD_Associate_Groupconcerns_details  WHERE Lead_Id in (81919, 81482) ;


SELECT DISTINCT I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, I.JYM_Exist, T.*
	--Update I SET JYM_Exist = 1
FROM CorePDAssociateGroupD_Grid_20250322$ I
JOIN Txn_PD_Associate_Groupconcerns_details T ON I.JYM_LEAD_ID = T.Lead_Id 
	-- 82147 , 81021 leads data only exist in live

Select * From Txn_PD_Associate_Groupconcerns_details Where Lead_ID	 = 81021 
Select * From CorePDAssociateGroupD_Grid_20250322$ Where JYM_LEAD_ID = 81021 --AND Rank = 1

Select * From Txn_PD_Associate_Groupconcerns_details Where Lead_ID    = 82147 
Select * From CorePDAssociateGroupD_Grid_20250322$ Where JYM_LEAD_ID  = 82147  --AND Rank = 1

Select * From CorePDAssociateGroupD_Grid_20250322$ 
Where JYM_LEAD_ID  IN (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147, 81919, 81482 )--, 70711 , 76783, 81600) 
		--AND Rank = 1
		-- For existing lead of 19 PDAssociateGroup date 17 is not going to migrate , 2 Records alredy existed (With Out Rank 21 Records are not going to migrate)

Select * From Txn_PD_Associate_Groupconcerns_details 
Where Lead_ID IN (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147, 81919, 81482, 70711 , 76783, 81600) 

Select * From CorePDAssociateGroupD_Grid_20250322$ 
Where JYM_LEAD_ID  IN ( 70711 , 76783, 81600) --AND Rank = 1

Select Count(*) From CorePDAssociateGroupD_Grid_20250322$		--=> Select 13130 - 18 = 13112

-----------------------Insert Data
--Select * Into Txn_PD_Associate_Groupconcerns_details_backup20251213 From Txn_PD_Associate_Groupconcerns_details	--652 records are backup
--Select * From Txn_PD_Associate_Groupconcerns_details_backup20251213

Select * Into #Txn_PD_Associate_Groupconcerns_details From Txn_PD_Associate_Groupconcerns_details --WHERE 1 =2
Select * From #Txn_PD_Associate_Groupconcerns_details		--Select 652 + 13112	=> 13764


INSERT INTO #Txn_PD_Associate_Groupconcerns_details (
	--SELECT 
		Lead_Id, Pd_Id , Name, Vintage, Constitution, Constitution_id, Name_promoter_stake, Business_Activity, Machine_Installed, Whether_Giving, GST_No
		, UserId ,	Modify_Date	
	--FROM Txn_PD_Associate_Groupconcerns_details
	)
SELECT PD.JYM_LEAD_ID  [JYM Lead Id], C.TxnId Pd_Id, PD.[Name], [vintage], D.NAME [Constitution], D.TXN_ID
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
--LEFT JOIN #Exist_leadID AG ON PD.JYM_Lead_Id = AG.JYM_Lead_Id
--WHERE Ag.JYM_LeadId is null 
WHERE --PD.Rank = 1 
	--AND AG.JYM_Exist IS NULL
	 PD.JYM_Lead_Id is Not null 
	AND C.TxnId is Not null
	AND Lead_ID NOT IN (63254 , 74864, 76448, 76450, 76815, 78727, 79110, 79526, 80066, 80096, 81021, 81270, 81826, 82147, 81919, 81482) --, 70711 , 76783, 81600) 

	--12340 are going to migrate insert
	-- 12343  are going to migrate insert if we consider updated 3 records also
	--13112 Recores are migrated after considering all records 
	
--(13112 rows affected) Completion time: 2025-12-13T11:46:50.6370278+05:30

---===========================================================================================================================




-------------Meta Data Script

	SELECT L.LeadId [Jym Lead Id]	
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
		, L.OldLan , L.OldLeadId

	--Into  CorePDScreenFields_MetaData20251213$	--EFL_live_13122025
	FROM Txn_Pd_Details PD
	JOin LeadInfo L ON PD.Lead_Id = L.LeadId
	LEFT JOIN Mast_Basisofdecision_info  MB ON Case When isnumeric(PD.Basis_decision) = 1 THen PD.Basis_decision END = MB.TXN_ID
	WHERE Cast(Modify_Date as Date) = '2025-12-13'

	Select Count(*) From CorePDScreenFields_MetaData20251213$		--12343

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
	--Into CorePDAssociateGroupD_Grid_MetaData20251213$
	FROM #Txn_PD_Associate_Groupconcerns_details pd
	JOIN LeadInfo L ON PD.Lead_Id = L.LeadId
	LEFT JOIN MAST_CONSTITUTIONS_INFO(Nolock) D On PD.Constitution_id = D.TXN_ID
	WHERE Cast(PD.Modify_Date as Date) = '2025-12-13'
	
Select Count(*) From CorePDAssociateGroupD_Grid_MetaData20251213$		--13112
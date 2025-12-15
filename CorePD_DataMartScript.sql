USE EFL_Live_29052025
---------Core PD Main Grid

SELECT
--'' [Customer ID]	/* No Field in Screen*/
--, '' [Branch]		/* NO Field in Screen*/
 PD.Lead_Id [Lead Id]
--, '' [LOAN_ACCOUNT_NO]	/* No Field in Screen*/
, PD.DistanceBranch [Distance from branch in Km]
, PD.Pduser [PD Done by ]
, PD.PdDate [Date of PD done]
, PD.Nameofperson [Name of person met]
, PD.Product_Job_Traded [Product Manufactured/Job Work/Traded]
, PD.Percent_Value [Percent]
, PD.units_customer [How many units customer have]
, PD.HistoryofPromoter [History of Promoter]
, PD.Nature_Business [Nature Of Business]
, PD.WorkingIndustri [Working for which Industries]
, PD.Projection_Expansion [Projection & Expansion plan in coming 5 years]
, PD.customerdependency [Highest customer dependency]
, PD.Customer_increase_plans [Customer increase plans]
, PD.outsourcing_present_PM [Is outsourcing done at present pm(in lacs )]
, PD.Entrepreneurship [Entrepreneurship skills(in general)]
, PD.Associate_Group [Associate/Group concerns details]
, PD.Succession_plans [Succession plans (if age > 50)]
, PD.experience [Total Experience in Business/His experience in business] 
, PD.family_member [If any non -family member/s is/are stake holder/s, will the key person continue with him/them for next 4 years]
, PD.Date_Change_constitution [Date of Change of last constitution if any]
, PD.Workers_detail [Workers detail (Total No and Total Salary P M given)]
, PD.Change_Ofcompanyreasons [Change in Name of company if any with reasons]
, PD.Shifts_work [Shifts of work]
, PD.Women_Enterprenuer [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] /* New Field in Screen as Drop Down*/
, PD.Cmr_score [CMR Score] /* New Field in Screen  as Drop Down*/

--, '' [Owned by Applicant] /*Drop Down as Owne or Rent*/
--		--IF Owne
--	, '' [Plot Area], '' [Market Value], '' [Name Of Owner]
--	, '' [Owner's relation with Prop/Partner/Director] , '' [Since when applicant is staying at given address (Years)] 
--	, '' [ 	Distance from Branch], '' [Whether property is free from any charge ] /*Drop Down Yes/No*/
--		--IF RENT
--	, '' [Lease period & Expiry date], '' [Plot Area], '' [Since when applicant is staying at given address (Years)], '' [Distance From Branch]

, PD.Source_Margin [Source of Margin]
, PD.Purpose_Loan [Purpose of Loan]
, PD.Reason_Purchasing_Asset [Reason for Purchasing Asset]
--//Comments of CRM if Any of These Concerns are Observed 
, PD.DPDs_Overdue [DPDs / Overdue / High Enquries - in CIBIL]
, PD.Loss_Year [Loss in Any Year]
, PD.Negative_Networth [Negative Networth]
, PD.Decrease_Networth_Year [Decrease in Networth in Any Year]
, PD.Turnover_Decrease_Year [Turnover Decrease in Any Year / Current Year]
, PD.Continuous_Decrease_Balances [Continuous Decrease in Bank Balances (ABB)]
, PD.Continuous_Decrease_Credits [Continuous Decrease in Bank Credits (BTO)]
, PD.Business_Loans_Taken [Lot of Business Loans Taken in Last 9 Months]
, PD.Large_Variation_Debtors_Creditors_Stock [Large Variation in Debtors/Creditors/Stock]
, PD.Statutory_Dues_Unpaid_3Months [Statutory Dues Unpaid for More than 3 Months]
, PD.Irregular_Tracks [Irregular Track/s in Last 6 Months]
, PD.Frank_Opinion_CRM [Frank Opinion of CRM on Doability of This Case]
, PD.Statutory_Dues_Unpaid_6Months [More than 6 Months Debtors]
, PD.Recommendation_HOCredit [Recommendation of HO Credit]
, PD.Observation_HOCredit [Observation of HO Credit]
, PD.Decision [Decision]
, PD.Basis_decision [Basis of decision] /*Drop Down*/
, PD.MajorStrength [Major Strength observed by Credit Manager at HO]
, PD.MajorWeakness [Major Weakness Observed by Credit Manager at HO]
, PD.Queries [Queries by Credit Manager at HO with answer]
, PD.CollateralPossibility [Possibility of collateral observed by Credit Manager at HO]
, PD.Recommendation [Recommendation by Credit Manager at HO]
, PD.FinalRecommendation [Final Recommendation of HCR]
, PD.CommitteeDecision [Decision given by Credit committee]
, PD.DecisionDate [Decision Date]
, PD.DiscussionGist [Gist of Discussion in CC]
, PD.DecisionBasis [Basis of Decision making in CC]
, '' [Rank]
FROM Txn_Pd_Details PD


--Select * from Txn_Pd_Details Order by 1 Desc ;

Select 'Owner' [Owned by Applicant], Plot_Area [Plot Area], Market_Value [Market Value], Name_of_owner [Name Of Owner]
	, Owner_relation [Owner's relation with Prop/Partner/Director] 
	, address [Since when applicant is staying at given address (Years)] 
	, Distance_Branch [Distance from Branch]
	, Property_charge [Whether property is free from any charge ] /*Drop Down Yes/No*/
FROM Txn_Business_Premises_Detail 
WHERE Owned_by_Applicant = 'O' 
		
Select 'Rent' [Owned by Applicant], Expire_date [Lease period & Expiry date]
	, Plot_Area_1 [Plot Area]
	, address_1 [Since when applicant is staying at given address (Years)]
	, Distance_Branch_1 [Distance From Branch]
FROM Txn_Business_Premises_Detail 
WHERE Owned_by_Applicant = 'R' 

USE Pre_Live_EFL_2

SELECT TXN_ID ,  Lead_id, PD_ID
	, Case Owned_by_Applicant When 'O' Then 'Owned' When 'R' Then 'Rent' END [Owned by Applicant]
	, Case Owned_by_Applicant When 'O' Then Plot_Area 
							  When 'R' Then Plot_Area_1 END [Plot Area]
	, Case Owned_by_Applicant When 'O' Then Market_Value 
							  When 'R' Then '' END [Market Value]
	, Case Owned_by_Applicant When 'O' Then Name_of_owner 
							  When 'R' Then 'Rent' END [Name Of Owner]
	, Case Owned_by_Applicant When 'O' Then Owner_relation 
							  When 'R' Then 'Rent' END [Owner's relation with Prop/Partner/Director]
	, Case Owned_by_Applicant When 'O' Then [address] 
							  When 'R' Then address_1 END [Since when applicant is staying at given address (Years)]
	, Case Owned_by_Applicant When 'O' Then Distance_Branch 
							  When 'R' Then Distance_Branch_1 END [Distance from Branch]
	, Case Owned_by_Applicant When 'O' Then Case Property_charge When 'Y' Then 'Yes' When 'N' Then 'No' End 
							  When 'R' Then '' END [Whether property is free from any charge ]
	, Case Owned_by_Applicant When 'O' Then '' 
 							  When 'R' Then Expire_date END [Lease period & Expiry date]
FROM Txn_Business_Premises_Detail 
WHERE Lead_id IS NOT NULL

Select * --Distinct Owned_by_Applicant
From Txn_Business_Premises_Detail WHERE Owned_by_Applicant = '0' --IS NULL

------Major Machine installed at applicant
Select '' [Customer ID]
	 , '' [Cif ID]
	 , Lead_Id [Lead Id]
	 , No_of_Machine [No of Machine]
	 , Applicant_Associate [Assset Description]
	 , Mfg_Name [Mfg Name]
	 , Mfg_year [Mfg Year]
	 , Value [Value]
	 , Bank_charge [Bank Charge]
FROM Txn_PD_Major_machine_Grid 

Select * From Txn_PD_Major_machine_Grid

------Associate/Group concerns details 
SELECT  '' [Customer ID]
	   , Lead_Id [Lead Id]
	   , '' [LOAN_ACCOUNT_NO]
	   , Name [Name]
	   , Vintage [vintage]
	   , Constitution [Constitution Code]
	   , Name_promoter_stake [Name of Promoter with stake in %]
	   , Business_Activity [Buisness activity]
	   , Machine_Installed [Machine installed]
	   , Whether_Giving [Whther giving CG]
	   , GST_No [Gst No]
FROM Txn_PD_Associate_Groupconcerns_details

SELECT * FROM Txn_PD_Associate_Groupconcerns_details

----Strength
	SELECT ps.Name Strength
	From Txn_PD_Strength (nolock)tps
	Join Mast_PD_Strength_info (nolock)ps on tps.Strength=ps.TXN_ID   
	where Lead_Id=@Lead_Id 

-----Weakness
	SELECT pw.Name Weakness, tpw.Mitigates 
	FROM Mast_PD_Weakness_info (nolock)pw  
	JOIN Txn_PD_Weakness_Mitigates(nolock) tpw ON tpw.Weakness=pw.TXN_ID        
	WHERE tpw.Lead_Id = @Lead_Id; 

	--Select * From Txn_PD_Weakness_Mitigates Where Isnumeric(Weakness) = 0

---------------------------------------------------------------=======================================================================
--USE EFL_Live_29052025
USE EFL_Migration ;


  Declare @Lead_Id int = 84137 --84056
  SELECT  * 
  FROM Txn_Pd_Details  PD       
  LEFT JOIN Txn_PD_Associate_Groupconcerns_details  PDA  ON PD.TxnId = PDA.PD_ID
  LEFT JOIN Txn_PD_Strength			PDS  ON PD.TxnId = PDS.PD_ID
  LEFT JOIN Txn_PD_Weakness_Mitigates   PDW       ON PD.TxnId = PDW.PD_ID
  LEFT JOIN Txn_Business_Premises_Detail PDB  ON PD.TxnId = PDB.PD_ID
  where PD.Lead_id=@Lead_Id        

    --USE EFL_Live_29052025
    Declare @Lead_Id int = 84056
  Select * from Txn_Pd_Details where Lead_Id=@Lead_Id         
  Select * from Txn_PD_Associate_Groupconcerns_details where Lead_Id=@Lead_Id         
  Select * from Txn_PD_Strength where Lead_Id=@Lead_Id         
  Select * from Txn_PD_Weakness_Mitigates where Lead_Id=@Lead_Id         
  Select * from Txn_Business_Premises_Detail where Lead_id=@Lead_Id        
   

  delete from Txn_Pd_Details where Lead_Id=@Lead_Id         
  delete from Txn_PD_Associate_Groupconcerns_details where Lead_Id=@Lead_Id         
  delete from Txn_PD_Strength where Lead_Id=@Lead_Id         
  delete from Txn_PD_Weakness_Mitigates where Lead_Id=@Lead_Id         
  delete from Txn_Business_Premises_Detail where Lead_id=@Lead_Id        
        DELETE FROM Txn_PD_Major_machine_Grid WHERE LEAD_ID=@Lead_Id   

USE EFL_Migration
---------------------------------------Procedure Fetch Scripts==========================================================================
---------Core PD Main Grid
	Declare @Lead_Id Int = 84137 --84056
	SELECT pd.DistanceBranch, pd.Pduser
		, pd.Product_Job_Traded, replace(convert(varchar(20), pd.PdDate, 106), ' ', '-')PdDate,  pd.Percent_Value, pd.Nameofperson
		, pd.units_customer, pd.HistoryofPromoter,   
        pd.Nature_Business, pd.WorkingIndustri, pd.Projection_Expansion, pd.customerdependency, pd.Customer_increase_plans
		, pd.outsourcing_present_PM,   
        pd.Entrepreneurship, pd.Associate_Group, Succession_plans, pd.experience, pd.family_member, 
		replace(convert(varchar(20), pd.Date_Change_constitution, 106), ' ', '-')Date_Change_constitution,   
        pd.Workers_detail, pd.Change_Ofcompanyreasons, pd.Shifts_work, pd.Source_Margin, pd.Purpose_Loan, pd.Reason_Purchasing_Asset
		, pd.DPDs_Overdue,   
        pd.Loss_Year, pd.Negative_Networth, pd.Decrease_Networth_Year, pd.Turnover_Decrease_Year, 
		pd.Continuous_Decrease_Balances, pd.Continuous_Decrease_Credits,   
        pd.Business_Loans_Taken, pd.Large_Variation_Debtors_Creditors_Stock, pd.Statutory_Dues_Unpaid_3Months
		, pd.Installed_applicant, pd.Irregular_Tracks, pd.Frank_Opinion_CRM,   
        pd.Statutory_Dues_Unpaid_6Months, pd.Recommendation_HOCredit, pd.Observation_HOCredit, pd.Decision
		, mb.Name+'|'+convert(varchar(max), Basis_decision)Name
		, bp.Owned_by_Applicant,   
        bp.Plot_Area, bp.Market_Value, bp.Name_of_owner, bp.Owner_relation, bp.address, bp.Distance_Branch, bp.Property_charge, 
		replace(convert(varchar(20), bp.Expire_date, 106), ' ', '-')Expire_date, bp.Plot_Area_1,   
        bp.address_1, bp.Distance_Branch_1,    
        ---new filds added on Nov=1 , 2024  
       pd.MajorStrength,  pd.MajorWeakness,  pd.Queries,  pd.CollateralPossibility,  pd.Recommendation,  pd.FinalRecommendation,   
         pd.CommitteeDecision,  pd.DecisionDate,  pd.DiscussionGist,  pd.DecisionBasis , pd.Women_Enterprenuer, pd.Cmr_score 
         ----new filds end  
  FROM Txn_Pd_Details  (nolock) pd  
  LEFT JOIN (
			select sum(Average)Average, LeadId, IFSCCODE 
			from Txn_Bank_Analysis_details(nolock)
			where LeadId =@Lead_id 
			group by LeadId, IFSCCODE
		)AA on AA.LeadId=pd.Lead_Id
  JOIN Txn_Business_Premises_Detail (nolock)bp on bp.Lead_id=pd.Lead_Id  
  LEFT JOIN Mast_Basisofdecision_info  (nolock)mb on mb.TXN_ID=pd.Basis_decision  
  WHERE pd.Lead_Id=@Lead_id  

  --Associate/Group concerns details 
  	select  Name, Vintage, Constitution, Name_promoter_stake, Business_Activity, Machine_Installed,  Whether_Giving, GST_No, Constitution_id 
	from Txn_PD_Associate_Groupconcerns_details  (nolock) 
    where Lead_Id=@Lead_Id 

	----Strength
	SELECT top(10) ps.TXN_ID,  Name 
	from Mast_PD_Strength_info  (nolock)ps  
	left join Txn_PD_Strength  (nolock)tps  on tps.Strength=ps.TXN_ID   
	where Lead_Id=@Lead_Id 

	-----Weakness
	SELECT top(10)pw.TXN_ID, pw.Name, tpw.Mitigates 
	FROM  Mast_PD_Weakness_info (nolock)pw       
	left join Txn_PD_Weakness_Mitigates (nolock) tpw   ON tpw.Weakness=pw.TXN_ID        
	WHERE tpw.Lead_Id = @Lead_Id; 

	----Major Machine installed at applicant 
	SELECT Txnid TXN_ID, No_of_Machine [No_of_Machine], Applicant_Associate [Asset_Description], 
	Mfg_Name [Mfg_Name], Mfg_year [Mfg_year], Value [Value], Bank_charge BANK_CHARGE
	FROM Txn_PD_Major_machine_Grid(NOLOCK) WHERE Lead_Id=@Lead_Id

---------------------------------------Migration Scripts==========================================================================
	USE EFL_Live_29052025 ;
	SELECT * FROM Sys.tables ORDER BY Modify_Date DESC ;

SELECT Count(*) FROM  CorePDScreenFields_20250322$
SELECT Count(*) FROM  CorePDAssociateGroupD_Grid_20250322$	--13138 (After Clear Latest Migrated Records 13130)
SELECT Count(*) FROM  CorePDweakness_20250322$ 		--4618
SELECT Count(*) FROM  CorePDStrength_20250322$		--5656

SELECT Count(*) FROM  CorePDScreenFields_20250322$ WHERE RANK = 1	--12483 (12359)

Select * From LeadInfo 

--Alter Table CorePDAssociateGroupD_Grid_20250322$ ADD JYM_LeadId Varchar(255) NULL 

-------------------validation  Screen Field
SELECT Count(*) FROM  CorePDScreenFields_20250322$ WHERE RANK = 1	--12491 (12367)
SELECT Count(*) FROM  CorePDScreenFields_20250322$ WHERE RANK = 1	--	--After Clear Latest Migrated Records (total 12483 (12359 With Rank 1))

Select IM.[Lead Id], IM.LOAN_ACCOUNT_NO, IM.JYM_LeadId, LD.LeadId
--Update IM SET IM.JYM_LeadId = LD.LeadId
FROM CorePDScreenFields_20250322$ IM
JOIN LeadInfo LD ON IM.[Lead Id] = LD.OldLeadId AND IM.LOAN_ACCOUNT_NO = LD.OldLan

Select * From CorePDScreenFields_20250322$ Where JYM_LeadId  is null

SELECT Count(JYM_LeadId) cnt, JYM_LeadId 
FROM  CorePDScreenFields_20250322$ 
WHERE RANK = 1
Group by JYM_LeadId
Having Count(JYM_LeadId)> 1

SELECT * 
FROM CorePDScreenFields_20250322$ IM 
JOIN Txn_Pd_Details PD ON IM.JYM_LeadId = PD.Lead_Id
---14 records already have records in lead

-------------------validation Associate Group D

Select IM.[Lead Id], IM.LOAN_ACCOUNT_NO, IM.JYM_LeadId, LD.LeadId
--Update IM SET IM.JYM_LeadId = LD.LeadId
FROM CorePDAssociateGroupD_Grid_20250322$ IM
JOIN LeadInfo LD ON IM.[Lead Id] = LD.OldLeadId AND IM.LOAN_ACCOUNT_NO = LD.OldLan

Select JYM_LeadId, Count(1)
From CorePDAssociateGroupD_Grid_20250322$ 
--WHERE Rank = 1 
Group by JYM_LeadId Having Count(1) > 3

Select *
From CorePDAssociateGroupD_Grid_20250322$ WHERE JYM_leadid = '81722'

SELECT * 
FROM CorePDAssociateGroupD_Grid_20250322$ IM 
JOIN Txn_PD_Associate_Groupconcerns_details PD ON IM.JYM_LeadId = PD.Lead_Id
---10 records already have records in lead

----------------------Inserting Script
USE EFL_Live_29052025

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
	, UserId ,	Modify_Date
--, PD.Women_Enterprenuer 
--, PD.Cmr_score 
FROM Txn_Pd_Details PD



SELECT PD.JYM_LeadId [JYM Lead Id], [Distance from branch in Km], [PD Done by ], [Date of PD done], [Name of person met]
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
	, [Decision], MB.TXN_ID [Basis of decision], [Major Strength observed by Credit Manager at HO], [Major Weakness Observed by Credit Manager at HO]
	, [Queries by Credit Manager at HO with answer], [Possibility of collateral observed by Credit Manager at HO]
	, [Recommendation by Credit Manager at HO], [Final Recommendation of HCR]
	, [Decision given by Credit committee], [Decision Date], [Gist of Discussion in CC], [Basis of Decision making in CC]
	, 1 , GETDATE()
--, [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] /* New Field in Screen as Drop Down*/
--, [CMR Score] 
Select Count(*)
FROM CorePDScreenFields_20250322$ PD
LEFT JOIN Mast_Basisofdecision_info  MB ON PD.[Basis of decision] = MB.Name
WHERE Rank = 1


Select * From CorePDScreenFields_20250322$ 

Select [Basis of decision], MB.TXN_ID
FROM CorePDScreenFields_20250322$ PD
LEFT JOIN Mast_Basisofdecision_info  MB ON PD.[Basis of decision] = MB.Name





------Associate/Group concerns details 
Select top 1 * FROM Txn_PD_Associate_Groupconcerns_details

SELECT Lead_Id, Pd_Id , Name, Vintage, Constitution, Name_promoter_stake, Business_Activity, Machine_Installed, Whether_Giving, GST_No
	, UserId ,	Modify_Date	, Constitution_id
FROM Txn_PD_Associate_Groupconcerns_details


SELECT   JYM_LeadId  [JYM Lead Id], C.TxnId Pd_Id, PD.[Name] , [vintage]  , D.NAME [Constitution]
	   , [Name of Promoter with stake in %]
	   , [Buisness activity]
	   , [Machine installed]
	   , [Whther giving CG]
	   , [Gst No]
	   , 1, Getdate() , D.TXN_ID
FROM CorePDAssociateGroupD_Grid_20250322$ PD
JOIN (
	Select Lead_Id,Min(TxnId)TxnId From Txn_Pd_Details(Nolock) Group By Lead_Id
	) C On PD.JYM_LeadId = C.Lead_Id
LEFT JOIN MAST_CONSTITUTIONS_INFO(Nolock) D On PD.[Constitution Code] = D.API_CODE

--Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
--JOIN (
--	Select Lead_Id,Min(TxnId)TxnId From Txn_Pd_Details(Nolock) Group By Lead_Id
--	) C On B.LeadId=C.Lead_Id
--Left Join MAST_CONSTITUTIONS_INFO(Nolock) D On A.[Constitution Code]=D.API_CODE

Select * From MAST_CONSTITUTIONS_INFO


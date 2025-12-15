--USE EFL_Live_29052025

--Declare @Lead_Id int = 84137
ALTER PROCEDURE CorePD_MetaData_Validation ( @Lead_Id int )
AS
BEGIN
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
		, PD.Women_Enterprenuer [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] /* New Field in Screen as Drop			Down*/
		, PD.Cmr_score [CMR Score] /* New Field in Screen  as Drop Down*/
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
		, case when isnumeric(pd.Basis_decision ) = 1 Then mb.Name Else pd.Basis_decision END  [Basis of decision]
		--,  Isnull(mb.Name, convert(varchar(max), PD.Basis_decision)  ) [Basis of decision] /*Drop Down*/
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
	LEFT JOIN Mast_Basisofdecision_info  (nolock)mb ON case when isnumeric(pd.Basis_decision )=1 Then pd.Basis_decision END = mb.TXN_ID
	WHERE pd.Lead_Id = @Lead_id

	--Select Basis_decision from Txn_Pd_Details Order by 1 Desc ;

	SELECT Case Owned_by_Applicant When 'O' Then 'Owned' When 'R' Then 'Rent' END [Owned by Applicant]
		 , Case Owned_by_Applicant When 'O' Then Plot_Area When 'R' Then Plot_Area_1 END [Plot Area]
		 , Case Owned_by_Applicant When 'O' Then Market_Value When 'R' Then '' END [Market Value]
		 , Case Owned_by_Applicant When 'O' Then Name_of_owner When 'R' Then 'Rent' END [Name Of Owner]
		 , Case Owned_by_Applicant When 'O' Then Owner_relation When 'R' Then 'Rent' END [Owner's relation with Prop/Partner/Director]
		 , Case Owned_by_Applicant When 'O' Then [address] When 'R' Then address_1 END [Since when applicant is staying at given address (Years)]
		 , Case Owned_by_Applicant When 'O' Then Distance_Branch When 'R' Then Distance_Branch_1 END [Distance from Branch]
		 , Case Owned_by_Applicant When 'O' Then Case Property_charge When 'Y' Then 'Yes' When 'N' Then 'No' End When 'R' Then '' END [Whether property is	free from any charge ]
		 , Case Owned_by_Applicant When 'O' Then '' When 'R' Then Expire_date END [Lease period & Expiry date]
	FROM Txn_Business_Premises_Detail 
	WHERE Lead_Id = @Lead_id

	--Select * From Txn_Business_Premises_Detail

------Major Machine installed at applicant
	SELECT '' [Customer ID]
		 , '' [Cif ID]
		 , Lead_Id [Lead Id]
		 , No_of_Machine [No of Machine]
		 , Applicant_Associate [Assset Description]
		 , Mfg_Name [Mfg Name]
		 , Mfg_year [Mfg Year]
		 , Value [Value]
		 , Bank_charge [Bank Charge]
	FROM Txn_PD_Major_machine_Grid 
	WHERE Lead_Id = @Lead_id

	--Select * From Txn_PD_Major_machine_Grid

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
	WHERE Lead_Id = @Lead_id

	--SELECT * FROM Txn_PD_Associate_Groupconcerns_details

----Strength
	Select '' [Customer ID], ''	[Lead Id], ''	[LOAN_ACCOUNT_NO], MS.Name	Strength
	From Txn_PD_Strength (nolock) PDS
	Join Mast_PD_Strength_info (nolock) MS on PDS.Strength = MS.TXN_ID   
	where Lead_Id=@Lead_Id 

	--Select * From Mast_Basisofdecision_info
	
-----Weakness
	--SELECT pw.Name Weakness, tpw.Mitigates 
	SELECT '' [Customer ID], ''	[Lead Id], '' [LOAN_ACCOUNT_NO], MW.Name weakness, PDW.Mitigates
	FROM Mast_PD_Weakness_info (nolock) MW  
	JOIN Txn_PD_Weakness_Mitigates(nolock) PDW ON PDW.Weakness = MW.TXN_ID        
	WHERE PDW.Lead_Id = @Lead_Id; 
END 





--Exec CorePD_MetaData_Validation @Lead_Id = 84137 ;



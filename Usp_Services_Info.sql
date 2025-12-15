Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE proc Usp_Services_Info
	(  
	@Flag char(9)=null ,   
	@Lead_Id int =null ,   
	@Pd_Id int =null ,   
	@Filtertext varchar(max)=null  
	)  
AS 
BEGIN  

IF(@FLAG='L')  
BEGIN  

    SELECT (convert(varchar, A.LEAD_ID)+'|'+C.Name)As Name 
	 from MAST_LEAD_INFO(nolock)A  
	 join Mast_Management_Info(nolock)B on A.LEAD_ID=B.PotentialID and Relationship='Borrower'  
	 join Mast_Account_Info(nolock)C on C.TXN_ID=B.Customer_Id   WHERE A.lead_ID = '14589'
	WHERE (A.LEAD_ID like '%'+@Filtertext+'%' or C.NAME like '%'+@Filtertext+'%')  --and A.STATUS=5  
END  
IF(@FLAG='S')  
BEGIN  
    select Name+'|'+  convert(varchar, TXN_ID)Strength from Mast_PD_Strength_info (nolock)  
	--WHERE Name like '%%wat%' 
    WHERE Name like '%'+@Filtertext+'%'   
END  
IF(@FLAG='W')  
BEGIN  
	SELECT Name+'|'+  convert(varchar, TXN_ID)Weakness from Mast_PD_Weakness_info (nolock)  
	WHERE Name like '%'+@Filtertext+'%'   
END  
IF(@FLAG='B')  
BEGIN  
   select Name+'|'+  convert(varchar, TXN_ID)Decision from Mast_Basisofdecision_info (nolock)  
   WHERE Name like '%'+@Filtertext+'%'   
END  
IF(@FLAG='F')  
BEGIN  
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
			select sum(Average)Average, LeadId, IFSCCODE from Txn_Bank_Analysis_details(nolock)
			where LeadId =@Lead_id 
			group by LeadId, IFSCCODE
		)AA on AA.LeadId=pd.Lead_Id
  JOIN Txn_Business_Premises_Detail (nolock)bp on bp.Lead_id=pd.Lead_Id  
  LEFT JOIN Mast_Basisofdecision_info  (nolock)mb on mb.TXN_ID=pd.Basis_decision  
  WHERE pd.Lead_Id=@Lead_id  
END  

IF(@FLAG='V')  
BEGIN   
  --   select  AV.Name, Vintage, AD.NAME as Constitution, Name_promoter_stake, Business_Activity, Machine_Installed,   
  --   Whether_Giving, GST_No from Txn_PD_Associate_Groupconcerns_details  (nolock)  AV

	 --join MAST_CONSTITUTIONS_INFO (nolock) AD on CONVERT(varchar, AD.TXN_ID) = AV.Constitution
  --    where Lead_Id=@Lead_Id  
	select  Name, Vintage, Constitution, Name_promoter_stake, Business_Activity, Machine_Installed,  Whether_Giving, GST_No, Constitution_id 
	from Txn_PD_Associate_Groupconcerns_details  (nolock) 
    where Lead_Id=@Lead_Id 
END  
IF(@FLAG='ST')  
BEGIN   
	SELECT ps.TXN_ID,  Name from Mast_PD_Strength_info  (nolock)ps  
	left join Txn_PD_Strength  (nolock)tps  on tps.Strength=ps.TXN_ID   
	where Lead_Id=@Lead_Id  
END  
IF(@FLAG='WK')  
BEGIN   
    SELECT top(10)pw.TXN_ID, pw.Name, tpw.Mitigates FROM  Mast_PD_Weakness_info (nolock)pw       
	left join Txn_PD_Weakness_Mitigates (nolock) tpw   ON tpw.Weakness=pw.TXN_ID        
	WHERE tpw.Lead_Id = @Lead_Id;   
END   
IF(@FLAG='M')  
BEGIN   
	SELECT Txnid TXN_ID, No_of_Machine [No_of_Machine], Applicant_Associate [Asset_Description], 
	Mfg_Name [Mfg_Name], Mfg_year [Mfg_year], Value [Value], Bank_charge BANK_CHARGE
	FROM Txn_PD_Major_machine_Grid(NOLOCK) WHERE Lead_Id=@Lead_Id

	--SELECT MVP.TXN_ID TXN_ID, vpm_discount [No_of_Machine], vpm_collateraldescription [Asset_Description], ll.SP_NAME+'|'+MVP.VPM_Manufacturer [Mfg_Name], 
	--Mfg_Year [Mfg_year], Total_value_of_Machines [Value], 
	--'YES/NO'BANK_CHARGE  
	--FROM MASTER_VEHICLE_PLANT_MACHINARY_INFO(nolock) MVP
	--join TXN_VEHICLE_PLANT_MACHINARY_INFO(nolock)A on A.VPM_CODE=mVP.VPM_CODE
	--left join Mast_Suppliers_Info (nolock) ll on ll.TXN_ID=MVP.VPM_Manufacturer  AND ll.SP_Disbursement=2
	--WHERE A.lead_id=@Lead_Id
END   
END


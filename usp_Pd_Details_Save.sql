USE EFL_Live
--Sp_helptext usp_Pd_Details_Save

------------------------------------------------------------------------------------------------
  
  
CREATE proc [dbo].[usp_Pd_Details_Save]         
(        
 @Lead_Id Int=null, @Pduser Varchar(500)=null, @PdDate Date=null, @DistanceBranch NUMERIC(10, 2)=null, @Nameofperson Varchar(100)=null        
 , @HistoryofPromoter Varchar(Max)=null, @WorkingIndustri Varchar(200)=null, @customerdependency Varchar(500)=null,         
 @Percent Varchar(500)=null, @Product_Job_Traded Varchar(500)=null, @outsourcing_present_PM Varchar(500)=null        
 , @units_customer Varchar(500)=null, @Associate_Group Varchar(500)=null, @experience Varchar(500)=null, @Date_Change_constitution Date=null        
 , @Change_Ofcompanyreasons Varchar(500)=null, @Nature_Business Varchar(1000)=null, @Projection_Expansion Varchar(500)=null        
 , @Customer_increase_plans Varchar(100)=null, @Entrepreneurship Varchar(500)=null, @Succession_plans Varchar(100)=null        
 , @family_member Varchar(100)=null, @Workers_detail Varchar(500)=null, @Shifts_work Int=null        
 , @Source_Margin Varchar(500)=null, @Purpose_Loan Varchar(500)=null, @Reason_Purchasing_Asset Varchar(500)=null        
 , @DPDs_Overdue Varchar(500)=null, @Negative_Networth Varchar(500)=null, @Loss_Year Varchar(500)=null        
 , @Turnover_Decrease_Year Varchar(500)=null, @Decrease_Networth_Year Varchar(500)=null        
 , @Continuous_Decrease_Credits Varchar(500)=null, @Continuous_Decrease_Balances Varchar(500)=null        
 , @Large_Variation_Debtors_Creditors_Stock Varchar(500)=null, @Business_Loans_Taken Varchar(500)=null        
 , @Irregular_Tracks Varchar(500)=null, @Statutory_Dues_Unpaid_3Months Varchar(500)=null        
 , @Statutory_Dues_Unpaid_6Months Varchar(500)=null, @Frank_Opinion_CRM Varchar(500)=null        
 , @Observation_HOCredit Varchar(500)=null, @Recommendation_HOCredit Varchar(500)=null, @Basis_decision Varchar(500)=null        
 , @Decision Varchar(500)=null,  @Installed_applicant varchar(max)=null, @Name Varchar(500), @Vintage Varchar(500)=null, @Constitution Varchar(500)=null        
 , @Name_promoter_stake Varchar(500)=null, @Business_Activity Varchar(500)=null, @Machine_Installed Varchar(500)=null        
 , @Whether_Giving Varchar(500)=null, @GST_No Varchar(20)=null, @Strength varchar(max)=null, @Weakness varchar(max)=null        
 , @Mitigates varchar(max)=null, @UserId int=null, @Mes varchar(500)=null output, @Owned_by_Applicant char(1)=null,         
 @Plot_Area varchar(500)=null, @Market_Value varchar(500)=null, @Name_of_owner varchar(200)=null, @Owner_relation VARCHAR(MAX)=null,         
 @address varchar(max)=null, @Distance_Branch int=null, @Property_charge char(1)=null,         
 @Expire_date date=null, @Plot_Area_1 varchar(500)=null, @address_1 varchar(max)=null, @Distance_Branch_1 int=null,         
 --new filds added on oct30, 2024        
 @MajorStrength VARCHAR(MAX)=null, @MajorWeakness VARCHAR(MAX)=null, @Queries VARCHAR(max)=null, @CollateralPossibility VARCHAR(MAX)=null        
 , @Recommendation VARCHAR(max)=null, @FinalRecommendation VARCHAR(MAX)=null, @CommitteeDecision VARCHAR(MAX)=null, @DecisionDate VARCHAR(MAX)=null,         
 --DATETIME=null,         
 @DiscussionGist VARCHAR(MAX)=null, @DecisionBasis VARCHAR(MAX)=null, @Cmr_score VARCHAR(MAX)=null, @Women_Enterprenuer VARCHAR(MAX)=null,        
 @No_of_Machine  VARCHAR(MAX)=null,@Constitution_id VARCHAR(MAX)=null,        
 @Applicant_Associate VARCHAR(MAX)=null,@Mfg_Name VARCHAR(MAX)=null,@Mfg_year VARCHAR(MAX)=null,@Value  VARCHAR(MAX)=null,@Bank_charge VARCHAR(MAX)=null        
)        
AS        
BEGIN        
 BEGIN TRY        
 IF EXISTS ( Select 'A' from txn_Sanction_Docu_info (Nolock) Where --MLSI_StageID=10 and      
 Lead_ID=@Lead_Id)        
 BEGIN        
   set @Mes='Update Not Possiable, Case Move to Operation Team'        
  RETURN        
 END        
  begin tran Pd_Details         
           
  insert into Audit_Txn_Pd_Details (Lead_Id , Pduser , PdDate , DistanceBranch , Nameofperson , HistoryofPromoter , WorkingIndustri, customerdependency ,         
  Percent_Value, Product_Job_Traded , outsourcing_present_PM , units_customer , Associate_Group, experience , Date_Change_constitution         
  , Change_Ofcompanyreasons , Nature_Business , Projection_Expansion , Customer_increase_plans , Entrepreneurship, Succession_plans        
  , family_member , Workers_detail , Shifts_work , Source_Margin , Purpose_Loan , Reason_Purchasing_Asset , DPDs_Overdue , Negative_Networth         
  , Loss_Year , Turnover_Decrease_Year , Decrease_Networth_Year, Continuous_Decrease_Credits , Continuous_Decrease_Balances          
  , Large_Variation_Debtors_Creditors_Stock , Business_Loans_Taken , Irregular_Tracks , Statutory_Dues_Unpaid_3Months ,         
  Statutory_Dues_Unpaid_6Months , Frank_Opinion_CRM , Observation_HOCredit, Recommendation_HOCredit , Basis_decision ,         
  Decision , UserId, Modify_Date, Installed_applicant, Women_Enterprenuer, Cmr_score)        
        
  select Lead_Id , Pduser , PdDate , DistanceBranch , Nameofperson , HistoryofPromoter , WorkingIndustri, customerdependency ,         
  Percent_Value, Product_Job_Traded , outsourcing_present_PM , units_customer , Associate_Group, experience , Date_Change_constitution         
  , Change_Ofcompanyreasons , Nature_Business , Projection_Expansion , Customer_increase_plans , Entrepreneurship, Succession_plans        
  , family_member , Workers_detail , Shifts_work , Source_Margin , Purpose_Loan , Reason_Purchasing_Asset , DPDs_Overdue , Negative_Networth         
  , Loss_Year , Turnover_Decrease_Year , Decrease_Networth_Year, Continuous_Decrease_Credits , Continuous_Decrease_Balances          
  , Large_Variation_Debtors_Creditors_Stock , Business_Loans_Taken , Irregular_Tracks , Statutory_Dues_Unpaid_3Months ,         
  Statutory_Dues_Unpaid_6Months , Frank_Opinion_CRM , Observation_HOCredit, Recommendation_HOCredit , Basis_decision ,         
  Decision , UserId, Modify_Date, Installed_applicant, Women_Enterprenuer, Cmr_score        
  from Txn_Pd_Details(nolock) where Lead_Id=@Lead_Id         

--Need to Alter Proc it has to insert in Audit table          
  insert into Txn_PD_Associate_Groupconcerns_details(Lead_Id , Pd_Id , Name , Vintage , Constitution , Name_promoter_stake         
  , Business_Activity , Machine_Installed, Whether_Giving , GST_No , UserId, Modify_Date)        
  select Lead_Id , Pd_Id , Name , Vintage , Constitution , Name_promoter_stake         
  , Business_Activity , Machine_Installed, Whether_Giving , GST_No , UserId, Modify_Date         
  from Txn_PD_Associate_Groupconcerns_details(nolock)        
  where Lead_Id=@Lead_Id        
        
  insert into Audit_Txn_PD_Strength(Lead_Id , Pd_Id , Strength , UserId, Modify_Date)        
  select Lead_Id , Pd_Id , Strength , UserId, Modify_Date from Txn_PD_Strength(nolock)        
  where Lead_Id=@Lead_Id        
        
  insert into audit_Txn_PD_Weakness_Mitigates(Lead_Id , Pd_Id , Weakness , Mitigates, UserId, Modify_Date )        
  select Lead_Id , Pd_Id , Weakness , Mitigates, UserId, Modify_Date from Txn_PD_Weakness_Mitigates (nolock)where Lead_Id=@Lead_Id        
        
  insert into Audit_Txn_Business_Premises_Detail(Lead_id, Pd_Id, Owned_by_Applicant, Plot_Area, Market_Value, Name_of_owner, Owner_relation,         
  address, Distance_Branch, Property_charge, Expire_date, Plot_Area_1, address_1, Distance_Branch_1, Userid, modufy_date)        
  select Lead_id, Pd_Id, Owned_by_Applicant, Plot_Area, Market_Value, Name_of_owner, Owner_relation,         
  address, Distance_Branch, Property_charge, Expire_date, Plot_Area_1, address_1, Distance_Branch_1, Userid, modufy_date        
  from Txn_Business_Premises_Detail(nolock) where Lead_id=@Lead_Id        
           
        
  delete from Txn_Pd_Details where Lead_Id=@Lead_Id         
  delete from Txn_PD_Associate_Groupconcerns_details where Lead_Id=@Lead_Id         
  delete from Txn_PD_Strength where Lead_Id=@Lead_Id         
  delete from Txn_PD_Weakness_Mitigates where Lead_Id=@Lead_Id         
  delete from Txn_Business_Premises_Detail where Lead_id=@Lead_Id        
        
        
  insert into Txn_Pd_Details(Lead_Id , Pduser , PdDate , DistanceBranch , Nameofperson , HistoryofPromoter , WorkingIndustri, customerdependency ,         
  Percent_Value, Product_Job_Traded , outsourcing_present_PM , units_customer , Associate_Group, experience , Date_Change_constitution         
  , Change_Ofcompanyreasons , Nature_Business , Projection_Expansion , Customer_increase_plans , Entrepreneurship, Succession_plans        
  , family_member , Workers_detail , Shifts_work , Source_Margin , Purpose_Loan , Reason_Purchasing_Asset , DPDs_Overdue , Negative_Networth         
  , Loss_Year , Turnover_Decrease_Year , Decrease_Networth_Year, Continuous_Decrease_Credits , Continuous_Decrease_Balances          
  , Large_Variation_Debtors_Creditors_Stock , Business_Loans_Taken , Irregular_Tracks , Statutory_Dues_Unpaid_3Months ,         
  Statutory_Dues_Unpaid_6Months , Frank_Opinion_CRM , Observation_HOCredit, Recommendation_HOCredit , Basis_decision , Decision , UserId,         
  --Installed_applicant,         
  --- new Filds added on oct30, 2024----------        
  MajorStrength, MajorWeakness, Queries, CollateralPossibility, Recommendation, FinalRecommendation        
  , CommitteeDecision, DecisionDate, DiscussionGist, DecisionBasis, Women_Enterprenuer, Cmr_score        
  )        
  values(@Lead_Id , @Pduser, @PdDate, @DistanceBranch , @Nameofperson, @HistoryofPromoter , @WorkingIndustri , @customerdependency ,         
  @Percent , @Product_Job_Traded, @outsourcing_present_PM , @units_customer, @Associate_Group , @experience, @Date_Change_constitution         
  , @Change_Ofcompanyreasons , @Nature_Business , @Projection_Expansion , @Customer_increase_plans, @Entrepreneurship , @Succession_plans        
  , @family_member, @Workers_detail , @Shifts_work, @Source_Margin , @Purpose_Loan , @Reason_Purchasing_Asset         
  , @DPDs_Overdue , @Negative_Networth , @Loss_Year , @Turnover_Decrease_Year , @Decrease_Networth_Year         
  , @Continuous_Decrease_Credits , @Continuous_Decrease_Balances , @Large_Variation_Debtors_Creditors_Stock , @Business_Loans_Taken         
  , @Irregular_Tracks , @Statutory_Dues_Unpaid_3Months  , @Statutory_Dues_Unpaid_6Months , @Frank_Opinion_CRM         
  , @Observation_HOCredit , @Recommendation_HOCredit , @Basis_decision, @Decision, @UserId,         
  --@Installed_applicant,         
  ---new Filds added on oct30, 2024        
   @MajorStrength, @MajorWeakness, @Queries, @CollateralPossibility, @Recommendation, @FinalRecommendation        
   , @CommitteeDecision, @DecisionDate, @DiscussionGist, @DecisionBasis, @Women_Enterprenuer, @Cmr_score        
   )        
           
  declare @Pd_Id int=0        
  set @Pd_Id=SCOPE_IDENTITY()        
        
  --select @Lead_Id , @Pd_Id , @Name , @Vintage , @Constitution , @Name_promoter_stake         
  --, @Business_Activity , @Machine_Installed, @Whether_Giving , @GST_No , @UserId        
        
  insert into Txn_PD_Associate_Groupconcerns_details ( Lead_Id , Pd_Id , Name , Vintage , Constitution , Name_promoter_stake         
  , Business_Activity , Machine_Installed, Whether_Giving , GST_No ,Constitution_id, UserId )        
  select @Lead_Id , @Pd_Id, A.Value, B.Value, C.Value, D.Value, E.Value, F.Value, G.Value, H.Value,I.value
	, @UserId from Udf_Split(@Name, '|')A        
  left join Udf_Split(@Vintage, '|')B on B.Id=A.Id        
  left join Udf_Split(@Constitution, '|')C on C.Id=A.Id        
  left join Udf_Split(@Name_promoter_stake, '|')D on D.Id=A.Id        
  left join Udf_Split(@Business_Activity, '|')E on E.Id=A.Id        
  left join Udf_Split(@Machine_Installed, '|')F on F.Id=A.Id        
  left join Udf_Split(@Whether_Giving, '|')G on G.Id=A.Id        
  left join Udf_Split(@GST_No, '|')H on H.Id=A.Id        
  left join Udf_Split(@Constitution_id, '|')I on I.Id=A.Id        
        
  DELETE FROM Txn_PD_Major_machine_Grid WHERE LEAD_ID=@Lead_Id        
        
  insert into Txn_PD_Major_machine_Grid
	( Lead_Id,Pd_Id,No_of_Machine,Applicant_Associate,Mfg_Name,Mfg_year,Value,Bank_charge,UserId )        
  select @Lead_Id , @Pd_Id, A.Value, B.Value, C.Value, D.Value, E.Value, F.Value, @UserId from Udf_Split(@No_of_Machine, '|')A        
  left join Udf_Split(@Applicant_Associate, '|')B on B.Id=A.Id        
  left join Udf_Split(@Mfg_Name, '|')C on C.Id=A.Id        left join Udf_Split(@Mfg_year, '|')D on D.Id=A.Id        
  left join Udf_Split(@Value, '|')E on E.Id=A.Id        
  left join Udf_Split(@Bank_charge, '|')F on F.Id=A.Id        
        
        
  insert into Txn_PD_Strength(Lead_Id , Pd_Id , Strength , UserId)        
  select @Lead_Id , @Pd_Id, Value, @UserId from Udf_Split(@Strength, ', ')        
          
        
        
  insert into Txn_PD_Weakness_Mitigates(Lead_Id , Pd_Id , Weakness , Mitigates, UserId )        
  select @Lead_Id , @Pd_Id, A.Value, B.Value, @UserId from Udf_Split(@Weakness, ', ')A        
  left join Udf_Split(@Mitigates, ', ')B on B.Id=A.Id        
          
        
        
          
  insert into Txn_Business_Premises_Detail(Lead_id, Pd_Id, Owned_by_Applicant, Plot_Area, Market_Value, Name_of_owner, Owner_relation,         
  address, Distance_Branch, Property_charge, Expire_date, Plot_Area_1, address_1, Distance_Branch_1, Userid)        
  values(@Lead_Id , @Pd_Id, @Owned_by_Applicant, @Plot_Area, @Market_Value, @Name_of_owner, @Owner_relation,         
  @address, @Distance_Branch, @Property_charge, @Expire_date, @Plot_Area_1, @address_1, @Distance_Branch_1, @UserId)        
        
        
        
        
         
          
  commit tran Pd_Details        
  set @Mes='Data Saved Successfully'        
End Try        
 Begin Catch        
   Rollback tran Pd_Details         
  Insert into Exceptions(Exception, Form, Date, Uid)        
  values(Error_Message() + 'At Line No :'+ Cast(Error_Line() as varchar), ERROR_PROCEDURE(), GetDate(), @UserId)        
 End Catch        
End 



--create table txn_dynamic_json_info(txn_id int identity(1,1),jsonReq_log varchar(max),timestamp datetime default(getdate()))
CREATE PROCEDURE [dbo].[Usp_Mast_EELPD_Save_API]  
(  
  @UserID Int ,@Flag Varchar(255) = null,  @DynamicFormName0 Varchar(Max)=null,  
  @DynamicFormName1 Varchar(Max)=null,  
  @DynamicFormName2 Varchar(Max)=null,  
  @DynamicFormName3 Varchar(Max)=null,  
  @DynamicFormName4 Varchar(Max)=null,  
  @DynamicFormName5 Varchar(Max)=null,  
    
   @jsonReq Varchar(Max)=null, 
  @LeadID int = null, @CustID int=null    
, @sdocName Varchar(Max) = NULL , @surl Varchar(Max) = NULL, @sjson_string Varchar(Max) = NULL  
--dynamicFormData0  
--CIBIL  
, @Applicant_name Varchar(Max) = NULL, @Co_applicant_name1 Varchar(Max) = NULL, @Co_applicant_name2 Varchar(Max) = NULL  
, @CIBIL_Score_Applicant Varchar(Max) = NULL, @CIBIL_Score_co_applicant1 Varchar(Max) = NULL, @CIBIL_Score_co_applicant2 Varchar(Max) = NULL  
--dynamicFormData1  
--TVR  
, @ExpectedLoanamount Varchar(Max) = NULL , @CIBILHighmark Varchar(Max) = NULL, @LTV Varchar(Max) = NULL  
, @Valuation Varchar(Max) = NULL, @BusinessProfile Varchar(Max) = NULL  
, @DistancefromtheBranch Varchar(Max) = NULL, @EndUse Varchar(Max) = NULL, @Profileofthecustomer Varchar(Max) = NULL  
, @Sunder Varchar(Max) = NULL, @location Varchar(Max) = NULL  
, @LoanAmountTenor Varchar(Max) = NULL, @Repayment_Policyaremet Varchar(Max) = NULL  
--EELCIBIL  
, @ecbs Varchar(Max) = NULL, @enwac Varchar(Max) = NULL, @eapname Varchar(Max) = NULL, @escel Varchar(Max) = NULL  
, @eunsecl Varchar(Max) = NULL, @enow12 Varchar(Max) = NULL  
, @enoen6 Varchar(Max) = NULL, @etrdl Varchar(Max) = NULL, @ecrds Varchar(Max) = NULL, @enowacc Varchar(Max) = NULL  
,@Type  Varchar(Max) = NULL  
  
 --new  
, @ecbs1 Varchar(Max) = NULL, @enwac1 Varchar(Max) = NULL, @eapname1 Varchar(Max) = NULL, @escel1 Varchar(Max) = NULL, @eunsecl2 Varchar(Max) = NULL  
, @1enow12 Varchar(Max) = NULL, @1enoen6 Varchar(Max) = NULL  
, @etrdl1 Varchar(Max) = NULL, @ecrds1 Varchar(Max) = NULL, @enowacc1 Varchar(Max) = NULL, @ecbs2 Varchar(Max) = NULL  
, @2enwac Varchar(Max) = NULL, @eapname2 Varchar(Max) = NULL  
, @2escel Varchar(Max) = NULL, @2eunsecl Varchar(Max) = NULL, @2enow12 Varchar(Max) = NULL, @2enoen6 Varchar(Max) = NULL, @etrdl2 Varchar(Max) = NULL  
, @ecrds2 Varchar(Max) = NULL, @2enowacc Varchar(Max) = NULL  
-- RePay  
, @no_of_payments Varchar(Max) = NULL, @irr Varchar(Max) = NULL  
--Occupation : "EEL PD Form"  
--BS&CS  
, @latti Varchar(Max) = NULL,@longt Varchar(Max) = NULL  
, @OccupationType Varchar(255) = NULL, @NartureOfBusi Varchar(255) = NULL, @Appli_Qualif Varchar(255) = NULL  
, @CntEmployer_VintExpe Varchar(255) = NULL, @PreEmployer_VintExpe Varchar(255) = NULL  
, @SalaryCreditDate Varchar(255) = NULL, @RetirementAge Varchar(255) = NULL  
, @EnterCompanyName Varchar(255)= NULL, @TotalExperience Varchar(255) = NULL  
, @Elect_ConsumerNo Varchar(255) = NULL, @State Varchar(255)= NULL, @Elect_Board  Varchar(255) = NULL, @Elect_BillPhoto Varchar(Max) = NULL  
, @SalarySlips Varchar(255) = NULL, @Constitution Varchar(255) = NULL  
, @Industry Varchar(255)= NULL, @subIndustry Varchar(255) = NULL  
, @AppliDesignation Varchar(255) = NULL, @AppliJobProfile Varchar(255) = NULL  
, @Emply_Strenght Varchar(255) = NULL, @SalaryMode Varchar(255) = NULL, @Emply_References Varchar(255) = NULL  
, @SalaryIncome Varchar(255) = NULL, @OtherIncome Varchar(255) = NULL,  
--06/01/2025 new   
@File  Varchar(max) = NULL,@FilePath Varchar(max) = NULL,   
@PDCommentDate   Varchar(255) = NULL,@ApplicantName Varchar(max) = NULL,@LoanType Varchar(max) = NULL,@InstitutionName Varchar(max) = NULL  
,@InstallmentAmount  Varchar(max) = NULL,@month1  Varchar(max) = NULL,@month2  Varchar(max) = NULL,@month3  Varchar(max) = NULL,  
@month4  Varchar(max) = NULL,@month5  Varchar(max) = NULL,@month6  Varchar(max) = NULL,  
--new5pm  
@Rent Varchar(255) = NULL,@Salary Varchar(255) = NULL,@Other Varchar(255) = NULL,@Travelling  Varchar(255) = NULL,  
@LeanPeriodofBusiness Varchar(255) = NULL,@OnlyBasisService Varchar(255) = NULL,@BusinessPremisesOwned_Rented  Varchar(255) = NULL,  
  
--list   
@Oth_File varchar(max)=null,@Oth_FilePath varchar(max)=null,  
@Oth_ApplicantName Varchar(255) = NULL,@Oth_LoanType Varchar(255) = NULL,@Oth_InstitutionName Varchar(255) = NULL,@Oth_InstallmentAmount  Varchar(255) = NULL  
,@Oth_month1  Varchar(255) = NULL,@Oth_month2  Varchar(255) = NULL,@Oth_month3  Varchar(255) = NULL,@Oth_month4  Varchar(255) = NULL,@Oth_month5  Varchar(255) = NULL,@Oth_month6  Varchar(255) = NULL,  
  
--list  
  
@Agr_File varchar(max)=null,@Agr_FilePath varchar(max)=null,  
@Agr_ApplicantName Varchar(255) = NULL,@Agr_LoanType Varchar(255) = NULL,@Agr_InstitutionName Varchar(255) = NULL  
,@Agr_InstallmentAmount  Varchar(255) = NULL,@Agr_month1  Varchar(255) = NULL,@Agr_month2  Varchar(255) = NULL,@Agr_month3  Varchar(255) = NULL,@Agr_month4  Varchar(255) = NULL,@Agr_month5  Varchar(255) = NULL,@Agr_month6  Varchar(255) = NULL,  
  
--BU&MA  
 @ServiHoursPerDay Varchar(255) = NULL, @PurchaseBillType Varchar(255) = NULL, @SlackPeriodOfBusiness Varchar(255) = NULL  
, @WorkConducted Varchar(255) = NULL, @GrossMargin Varchar(255) = NULL  
, @GSTUdyam_Aaddhar Varchar(255)= NULL, @ID_Verificaiton  Varchar(255) = NULL  
, @TotalBusiTurnover Varchar(255) = NULL, @BusinessPictures Varchar(MAX) = NULL  
, @BusiLandType Varchar(255) = NULL, @Busi_Experience Varchar(255) = NULL, @PreExperience Varchar(255) = NULL  
, @TotalBusiness Varchar(255) = NULL, @TotalEmployees Varchar(255) = NULL  
, @SuppRefName Varchar(255) = NULL, @SuppRefNo Varchar(255) = NULL  
, @MonthlyTurnerover Varchar(255)  = NULL, @StockValue Varchar(255) = NULL, @ClientRefName Varchar(255)  = NULL  
, @ClientRefNo Varchar(255) = NULL, @PerDayFootfall Varchar(255) = NULL  
, @Netmargin Varchar(255)  = NULL, @Receipts Varchar(255) = NULL   
, @Busi_Rent  Varchar(255) = NULL, @EmplysSalary Varchar(255)  = NULL  
--BS&CSBU&MA  
, @Deductions Varchar(255)  = NULL, @Transportation Varchar(255)  = NULL, @OtherExpenses Varchar(255)  = NULL, @NetIncome Varchar(255)  = NULL  
, @PDComment Varchar(Max) = NULL, @Population Varchar(255)  = NULL, @Lat_Lang Varchar(255) = NULL  
, @Remarks Varchar(MAX) = NULL,  
@BusiPreOwRen Varchar(MAX) = NULL,@ExpeofCurBusi Varchar(MAX) = NULL  
)  
AS  
BEGIN  
BEGIN TRY  

	insert into txn_dynamic_json_info(jsonReq_log)
	values(@jsonReq)

 --IF (@Flag = 'PDForm')  
 IF(@DynamicFormName1 = 'EEL PD Form')  
 Begin  
   
  select @State=TXN_ID from MAST_DRONGKHANG_MASTER_INFO where DRO_NAME=@State

  select @State=TXN_ID from MAST_DRONGKHANG_MASTER_INFO where DRO_NAME=@State

	SELECT  @subindustry = convert( varchar(max), kk.TXN_ID), @Industry = convert(varchar(max),ll.TXN_ID) 
	FROM MAST_SUB_INDUSTRY_INFO(NOLOCK) kk
	join MAST_INDUSTRY_INFO(nolock) ll on ll.TXN_ID = kk.INDUSTRY_ID
	WHERE kk.API_CODE = @subindustry and ll.API_CODE = @Industry

	SELECT @constitution = convert(varchar(max),TXN_ID) 
	FROM MAST_CONSTITUTIONS_INFO (NOLOCK) 
	WHERE ISNULL(API_CODE,0) = @constitution

	select @Elect_Board = convert(varchar(max),TXN_ID) 
	from Mast_Electricity_Board_Company(nolock) 
	where ElectrictyboardName=@Elect_Board


	 select @NartureOfBusi= (case when rtrim(ltrim(@NartureOfBusi))='Services' then '1'
		when rtrim(ltrim(@NartureOfBusi))='Trading' then '2'
		when rtrim(ltrim(@NartureOfBusi))='Manufacturing' then '3'  else 'S' end)


  if(@OccupationType='SA')
  begin
  if(isnull(@OtherIncome,'')='')
  set @OtherIncome=0
  
   DELETE FROM Mast_BankEEL_PDSaving WHERE PotentialNo = @LeadID  

  INSERT INTO [Mast_BankEEL_PDSaving]  
	( PotentialNo, LanNo, Narture_of_business, Applicant_qualification, Vintage_experience, Previous_employer_name  
	  , Salary_credit_date, Retirement_Age, Enter_company_name, Total_work_experience, Enter_Electricity_consumer  
	  , STATE, Electricity_board_company, UserId, LastModifiedDate, Filename, filepath, Filenameone, filepathone  
	  , constitution, Industry, sub_industry, Applicant_designation, Applicant_job_profile, Employee_strengh  
	  , Salary_mode, Employee_Staff, Salary_income, Deductions, Transportation, Other_Expenses, Net_Income  
	  , PD_Comment, Population, Latitude, screen_Flag, DATE,OtherIncome)  
    
  VALUES (@LeadID, @LeadID, @NartureOfBusi, @Appli_Qualif, @CntEmployer_VintExpe, @PreEmployer_VintExpe, @SalaryCreditDate, @RetirementAge, @EnterCompanyName  
  , @TotalExperience, @Elect_ConsumerNo, @State, @Elect_Board, @UserId, GETDATE(), @File, @filepath, @FilePath  
  , @File, @constitution, @Industry, @subindustry, @AppliDesignation, @AppliJobProfile  
  , @Emply_Strenght, @Salarymode, @Emply_References, @Salaryincome, @Deductions, @Transportation, @OtherExpenses  
  , @NetIncome, @PDComment, @Population, @Lat_Lang, @OccupationType, GETDATE(),@OtherIncome)  
  
  
   DELETE FROM [Mast_BankEEL_Upload_PDSaving] WHERE lead_id = @LeadID  
   
   INSERT INTO [Mast_BankEEL_Upload_PDSaving] 
		(lead_id, Upload_Bank_Cash_Pictures, Upload_Bank_Cash_Pictures_path, userid)  
    SELECT @LeadID, a.Value, b.Value, @UserId  
    FROM dbo.Udf_Split(@Elect_BillPhoto, '|') A  
    LEFT JOIN dbo.Udf_Split(@Elect_BillPhoto, '|') B ON A.Id = B.id  
    
  DELETE FROM [Mast_BankEEL_Addgrid_PDSaving] WHERE lead_id = @LeadID  
  
  INSERT INTO [Mast_BankEEL_Addgrid_PDSaving] 
	( lead_id, Institution_name, Installment_amount,Month1,Month2,Month3,Month4,Month5,Month6,userid,Applicant_Name,Loan_Type)  
  SELECT @LeadID, a.Value, b.Value, c.Value, d.Value,e.Value, f.Value,g.Value, h.Value,@UserId,i.value,j.value  
  FROM dbo.Udf_Split(replace(@InstitutionName,'^',''), '|') A  
  LEFT JOIN dbo.Udf_Split(replace(@InstallmentAmount,'^',''), '|') B ON A.Id = B.id  
  LEFT JOIN dbo.Udf_Split(@Month1, '|') c ON A.Id = c.id  
  LEFT JOIN dbo.Udf_Split(@Month2, '|') d ON A.Id = d.id  
  LEFT JOIN dbo.Udf_Split(@Month3, '|') e ON A.Id = e.id  
  LEFT JOIN dbo.Udf_Split(@Month4, '|') f ON A.Id = f.id  
  LEFT JOIN dbo.Udf_Split(@Month5, '|') g ON A.Id = g.id  
  LEFT JOIN dbo.Udf_Split(@Month6, '|') h ON A.Id = h.id  
  LEFT JOIN dbo.Udf_Split(replace(@ApplicantName,'^',''), '|') i ON A.Id = i.id  
  LEFT JOIN dbo.Udf_Split(replace(@LoanType,'^',''), '|') j ON A.Id = j.id  
  end

    if(@OccupationType<>'SA')
  begin
  
  DELETE FROM Mast_BankEEL_PDSavingBusiness WHERE PotentialNo = @LeadID  
  
  INSERT INTO Mast_BankEEL_PDSavingBusiness   
  ( PotentialNo, LanNo, Narture_of_business, Servide_Hours_per_day, Purchase_bills_availability  
  , Slack, work_conducted, gross_margin, Enter_company_name, Udyam_aaddhar, ID_Verificaiton  
  , tota_business_turnover, Enter_Electricity_consumer_number, STATE, Electricity_board_company  
  , UserId, LastModifiedDate, Filenametwo, filepathtwo, Filenamethree, filepaththree, constitution  
  , Industry, sub_industry, Business_premises, Experience_business, previous_experience, Total_business  
  , total_employees, Suppliers_reference_name, monthly_turnerover, current_stock_value, client_reference_name  
  , Client_reference_number, Per_day_footfall, Net_margin, receipts, Rent, Salary, Petrol_diesel  
  , Other, Net_Income, PD_Comment, Population, Latitude, screen_Flag, Commentdate,  
  Suppliers_reference_number)  
  VALUES (@LeadID, @LeadID, @NartureOfBusi, @ServiHoursPerDay, @PurchaseBillType, @SlackPeriodOfBusiness, @WorkConducted, @GrossMargin  
  , @EnterCompanyName, @GSTUdyam_Aaddhar  
  , @ID_Verificaiton, @TotalBusiTurnover, @Elect_ConsumerNo, @State, @Elect_Board, @UserId, GETDATE()  
  , @File, @filepath, @FilePath, @File, @constitution, @Industry, @subindustry  
  , @BusiPreOwRen, @Busi_Experience, @PreExperience, @TotalBusiness, @TotalEmployees, @SuppRefName, @MonthlyTurnerover, @StockValue  
  , @ClientRefName, @ClientRefNo, @PerDayFootfall, @Netmargin, @Receipts, @Busi_Rent, @EmplysSalary, @Travelling, @Other, @NetIncome  
 , @PDComment, @Population, @Lat_Lang, @OccupationType, @PDCommentDate,@SuppRefNo)  
  
  DELETE FROM [Mast_BankEEL_Upload_PDSavingBusiness] WHERE lead_id = @LeadID  
  
  INSERT INTO [Mast_BankEEL_Upload_PDSavingBusiness]   
  ( lead_id, Upload_Business_Pictures, Upload_business_pictures_path, userid )  
  SELECT @LeadID, a.Value, b.Value, @UserId  
  FROM dbo.Udf_Split(@Elect_BillPhoto, '|') A  
  LEFT JOIN dbo.Udf_Split(@Elect_BillPhoto, '|') B ON A.Id = B.id  
  
  
  DELETE FROM [Mast_BankEEL_Addgrid_PDSavingBusiness] WHERE lead_id = @LeadID 
   
  INSERT INTO [Mast_BankEEL_Addgrid_PDSavingBusiness] (lead_id, Institution_name1, Installment_amount1,Month11,Month21,Month31,Month41,Month51,Month61,userid,
  Applicant_Name1,Loan_Type1,screen_Flag)  
  SELECT @LeadID, a.Value, b.Value, c.Value, d.Value,e.Value, f.Value,g.Value, h.Value,@UserId,i.value,j.value,
  @OccupationType
  FROM dbo.Udf_Split(replace(@InstitutionName,'^',''), '|') A  
  LEFT JOIN dbo.Udf_Split(replace(@InstallmentAmount,'^',''), '|') B ON A.Id = B.id  
  LEFT JOIN dbo.Udf_Split(@month1, '|') c ON A.Id = c.id  
  LEFT JOIN dbo.Udf_Split(@month2, '|') d ON A.Id = d.id  
  LEFT JOIN dbo.Udf_Split(@month3, '|') e ON A.Id = e.id  
  LEFT JOIN dbo.Udf_Split(@month4, '|') f ON A.Id = f.id  
  LEFT JOIN dbo.Udf_Split(@month5, '|') g ON A.Id = g.id  
  LEFT JOIN dbo.Udf_Split(@month6, '|') h ON A.Id = h.id  
  LEFT JOIN dbo.Udf_Split(replace(@ApplicantName,'^',''), '|') i ON A.Id = i.id  
  LEFT JOIN dbo.Udf_Split(replace(@LoanType,'^',''), '|') j ON A.Id = j.id  
  end
  
 SELECT @OccupationType +' Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 
 IF (@OccupationType in('SA','SP','AG','OT','SE') )  
 BEGIN  
  
  SELECT @OccupationType +' Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 END  
END   
  
 IF (@DynamicFormName0 = 'Cibil Details')  
 Begin  
 insert into TXN_Cibil_Details_API  
  (Lead_id ,Applicant_name,CIBIL_Score_Applicant ,  
  Co_Applicant_Name ,CIBIL_Score_Co_Applicant ,Co_Applicant_Name2 ,IBIL_Score_Co_applicant2, Remarks )  
 select @LeadID,A.value,
  case when isnull(convert(int,(select Value from udf_split(B.value,'-') where id=2)),0)=0 then B.value else
 convert(int,(select Value from udf_split(B.value,'-') where id=2)) end,
 C.value,
  case when isnull(convert(int,(select Value from udf_split(D.value,'-') where id=2)),0)=0 then D.value else
 convert(int,(select Value from udf_split(D.value,'-') where id=2)) end
 ,E.value,
 case when isnull(convert(int,(select Value from udf_split(F.value,'-') where id=2)),0)=0 then F.value else
 convert(int,(select Value from udf_split(F.value,'-') where id=2)) end,
  @Remarks  
 from udf_split(@Applicant_name,',')A  
 left join Udf_Split(@CIBIL_Score_Applicant,',')B on B.Id=A.Id  
 left join Udf_Split(@Co_applicant_name1,',')c on c.Id=A.Id  
 left join Udf_Split(@CIBIL_Score_co_applicant1,',')d on d.Id=A.Id  
 left join Udf_Split(@Co_applicant_name2,',')e on e.Id=A.Id  
 left join Udf_Split(@CIBIL_Score_co_applicant2,',')f on f.Id=A.Id  
 --left join Udf_Split(@dynamicFormName1,',')g on g.Id=A.Id  
   
 select 'Cibil Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 END  
   
 --IF (@Flag = 'TVR')  
 IF(@dynamicFormName2 = 'TVR')  
 BEGIN  
 --Select * From TXN_TVRForm_API order by Txn_ID Desc; --Lead_ID = 277, 5454  
 --Select * From Txn_TVR_Details order by Txn_ID Desc; --Lead_ID = 63, 96  
  
 --insert into API table    
 IF Exists (Select top(1) 'A' From TXN_TVRForm_API Where Lead_id = @LeadID)  
 BEGIN  
  Insert into TXN_TVRForm_API_Audit   
   ( Lead_id, ExpectedLoanamount ,CIBILHighmark  ,LTV ,Valuation , BusinessProfile , DistancefromtheBranch  
   , Profileofthecustomer ,Sunder, location ,LoanAmountTenor ,Repayment_Policyaremet, EndUse, Remarks, Audit_Action )  
  SELECT Lead_id, ExpectedLoanamount ,CIBILHighmark  ,LTV ,Valuation , BusinessProfile , DistancefromtheBranch  
   , Profileofthecustomer ,Sunder, location ,LoanAmountTenor ,Repayment_Policyaremet, EndUse, Remarks, 'New Insert'  
  From TXN_TVRForm_API Where Lead_id = @LeadID  
  
  Delete From TXN_TVRForm_API Where Lead_id = @LeadID  
  
  INSERT INTO TXN_TVRForm_API  
   ( Lead_id, ExpectedLoanamount ,CIBILHighmark  ,LTV ,Valuation , BusinessProfile , DistancefromtheBranch  
    , Profileofthecustomer ,Sunder, location ,LoanAmountTenor ,Repayment_Policyaremet, EndUse, Remarks )  
  Values ( @LeadID, @ExpectedLoanamount, @CIBILHighmark, @LTV, @Valuation, @BusinessProfile, @DistancefromtheBranch  
   ,  @Profileofthecustomer, @Sunder, @location, @LoanAmountTenor, @Repayment_Policyaremet, @EndUse , @Remarks )  
 END  
 ELSE  
 BEGIN  
  INSERT INTO TXN_TVRForm_API  
   ( Lead_id, ExpectedLoanamount ,CIBILHighmark  ,LTV ,Valuation , BusinessProfile , DistancefromtheBranch  
    , Profileofthecustomer ,Sunder, location ,LoanAmountTenor ,Repayment_Policyaremet, EndUse, Remarks )  
  Values ( @LeadID, @ExpectedLoanamount, @CIBILHighmark, @LTV, @Valuation, @BusinessProfile, @DistancefromtheBranch  
   ,  @Profileofthecustomer, @Sunder, @location, @LoanAmountTenor, @Repayment_Policyaremet, @EndUse , @Remarks )  
    
 END  
  
 --insert into Web table    
 IF EXISTS (Select top(1) 'A' From Txn_TVR_Details Where Lead_id = @LeadID)  
 BEGIN  

-- select DistanceFromSany,dis,IndBusiness
--IndSector
--IndSubsector,UG_Industry
--UG_Sub_Industry from mast_account_info

  INSERT INTO Audit_Txn_TVR_Details  
   (lead_id, TVR_ID, Val_Data, userid)  
  SELECT lead_id, TVR_ID, Val_Data, Userid  
  FROM Txn_TVR_Details(nolock)   
  WHERE lead_id = @LeadID  
  
  DELETE FROM Txn_TVR_Details where lead_id = @LeadID  

  select @EndUse=
  (case when rtrim(ltrim(@EndUse))='Balance Transfer + Multiple end uses' then 1
		when rtrim(ltrim(@EndUse))='Business expansion/ Stock Purchase' then 2
		when rtrim(ltrim(@EndUse))='Cattle Purchase' then 3
		when rtrim(ltrim(@EndUse))='Commercial Premises Renovation' then 4
		when rtrim(ltrim(@EndUse))='Education purpose' then 5
		when rtrim(ltrim(@EndUse))='Family Medical Expenses' then 6
		when rtrim(ltrim(@EndUse))='Hand Loan Repayment' then 7
		when rtrim(ltrim(@EndUse))='House Construction/ Renovation/Improvement' then 8
		when rtrim(ltrim(@EndUse))='Loan Consilidation + Multiple end uses' then 9
		when rtrim(ltrim(@EndUse))='Machinary Purchase' then 10
		when rtrim(ltrim(@EndUse))='New Startup Business' then 11
		when rtrim(ltrim(@EndUse))='Property Purchase' then 12
		when rtrim(ltrim(@EndUse))='Self marriage/ family member marriage' then 13
		when rtrim(ltrim(@EndUse))='Social/ Family Function' then 14
		when rtrim(ltrim(@EndUse))='Vehical Purchase' then 15
		when rtrim(ltrim(@EndUse))='Personal use' then 16  else 0 end)

  
  INSERT INTO Txn_TVR_Details  
    ( lead_id, TVR_ID, Val_Data, Userid)  
  VALUES (  @LeadID, 1 , @location , 1)--Location   
    , (@LeadID, 2 , @DistancefromtheBranch, 1)--Distance from the Branch   
    , (@LeadID, 3 , @CIBILHighmark, 1)--CIBIL/Highmark   
    , (@LeadID, 4 , @Repayment_Policyaremet, 1 )--Check loans/obligations .......... if repayment norms as per Policy are met   
    , (@LeadID, 5 , @LoanAmountTenor, 1)--Loan Amount - Tenure   
    , (@LeadID, 6 , @ExpectedLoanamount, 1 )--Expected Loan amount & eligible tenor basis his age   
    , (@LeadID, 7 , @Profileofthecustomer, 1)--Profile of the customer   
    , (@LeadID, 8 , @BusinessProfile, 1)--Business Profile / Job Profile   
    , (@LeadID, 10 , @Sunder, 1)--Check details of the end use if the same falls uder defined end use list   
    , (@LeadID, 11 , @Valuation, 1)--Valuation   
    , (@LeadID, 12 , @LTV, 1)--Tentative area and valuation of the collateral accordingly have an idea about the LTV   
    , (@LeadID, 13  , @EndUse, 1)  
  END  
  ELSE  
  BEGIN  
  
  select @EndUse=
  (case when rtrim(ltrim(@EndUse))='Balance Transfer + Multiple end uses' then 1
		when rtrim(ltrim(@EndUse))='Business expansion/ Stock Purchase' then 2
		when rtrim(ltrim(@EndUse))='Cattle Purchase' then 3
		when rtrim(ltrim(@EndUse))='Commercial Premises Renovation' then 4
		when rtrim(ltrim(@EndUse))='Education purpose' then 5
		when rtrim(ltrim(@EndUse))='Family Medical Expenses' then 6
		when rtrim(ltrim(@EndUse))='Hand Loan Repayment' then 7
		when rtrim(ltrim(@EndUse))='House Construction/ Renovation/Improvement' then 8
		when rtrim(ltrim(@EndUse))='Loan Consilidation + Multiple end uses' then 9
		when rtrim(ltrim(@EndUse))='Machinary Purchase' then 10
		when rtrim(ltrim(@EndUse))='New Startup Business' then 11
		when rtrim(ltrim(@EndUse))='Property Purchase' then 12
		when rtrim(ltrim(@EndUse))='Self marriage/ family member marriage' then 13
		when rtrim(ltrim(@EndUse))='Social/ Family Function' then 14
		when rtrim(ltrim(@EndUse))='Vehical Purchase' then 15
		when rtrim(ltrim(@EndUse))='Personal use' then 16  else 0 end)

  INSERT INTO Txn_TVR_Details  
    ( lead_id, TVR_ID, Val_Data, Userid)  
  Values ( @LeadID, 1 , @location , 1)--Location   
    , (@LeadID, 2 , @DistancefromtheBranch, 1)--Distance from the Branch   
    , (@LeadID, 3 , @CIBILHighmark, 1)--CIBIL/Highmark   
    , (@LeadID, 4 , @Repayment_Policyaremet, 1 )--Check loans/obligations .......... if repayment norms as per Policy are met   
    , (@LeadID, 5 , @LoanAmountTenor, 1)--Loan Amount - Tenure   
    , (@LeadID, 6 , @ExpectedLoanamount, 1 )--Expected Loan amount & eligible tenor basis his age   
    , (@LeadID, 7 , @Profileofthecustomer, 1)--Profile of the customer   
    , (@LeadID, 8 , @BusinessProfile, 1)--Business Profile / Job Profile   
    , (@LeadID, 10 , @Sunder, 1)--Check details of the end use if the same falls uder defined end use list   
    , (@LeadID, 11 , @Valuation, 1)--Valuation   
    , (@LeadID, 12 , @LTV, 1)--Tentative area and valuation of the collateral accordingly have an idea about the LTV   
    , (@LeadID, 13 , @EndUse, 1)  
  END  
  SELECT 'TVR Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 END  
   
 --IF (@Flag = 'EELCIBIL')  
 IF(@dynamicFormName3 = 'EEL CIBIL')  
 Begin  
 insert into TXN_EELCIBIL_API  
  (Type,Lead_id,ecbs,enwac,eapname,escel,eunsecl,enow12,enoen6,etrdl,ecrds,enowacc , Remarks)  
 select A.Value, @LeadID,
 case when isnull(convert(int,(select Value from udf_split(AA.value,'-') where id=2)),0)=0 then AA.value else
 convert(int,(select Value from udf_split(AA.value,'-') where id=2)) end
 ,B.value,C.value,D.value,E.value,F.value,G.value,H.value,I.value,J.value , @Remarks  
 from udf_split(@Type,'|')A  
 left join udf_split(@ecbs,'|')AA on AA.Id=A.Id  
 left join Udf_Split(@enwac,'|')B on B.Id=A.Id  
 left join Udf_Split(@eapname,'|')c on c.Id=A.Id  
 left join Udf_Split(@escel,'|')d on d.Id=A.Id  
 left join Udf_Split(@eunsecl,'|')e on e.Id=A.Id  
 left join Udf_Split(@enow12,'|')f on f.Id=A.Id  
 left join Udf_Split(@enoen6,'|')g on g.Id=A.Id  
 left join Udf_Split(@etrdl,'|')h on h.Id=A.Id  
 left join Udf_Split(@ecrds,'|')i on i.Id=A.Id  
 left join Udf_Split(@enowacc,'|')j on j.Id=A.Id  
  
  select 'EELCIBIL Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;    
 END  
  
 --IF (@Flag = 'Repay')  
 IF(@dynamicFormName4 = 'Repayment_Details' )  
 Begin  
 insert into txn_Repayment_API(Lead_id,no_of_payments,irr , Remarks)  
 select @LeadID,A.value,B.value , @Remarks  
 from udf_split(@no_of_payments,',')A  
 left join Udf_Split(@irr,',')B on B.Id=A.Id  
   
   select 'Repayment_Details Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 END  
 IF(@dynamicFormName5 ='Remarks')  
 Begin  
 insert into Txn_Remark_API(Lead_id,Remark,dynamicFormName)  
 values(@LeadID,@Remarks,@dynamicFormName5)  
 select 'Remarks Saved Successfully' Mes ,'P' Status,'001' Code ,'' Error_Mes, getdate() Timestamp ;   
 end  
 IF(@dynamicFormName0 ='' and @dynamicFormName1=''and @dynamicFormName2=''and @dynamicFormName3=''and @dynamicFormName4='' and @dynamicFormName5='')  
 Begin  
 --insert into Txn_Remark_API(Lead_id,Remark,dynamicFormName)  
 --values(@LeadID,@Remarks,@dynamicFormName)  
 select 'Please select a dynamicFormName or screen name ' Mes ,'f' Status,'400' Code ,'' Error_Mes, getdate() Timestamp ;   
 end  
   
END TRY  
BEGIN CATCH  
      select 'Data Save Failed' Mes ,'F' Status,'500' Code ,'' Error_Mes, getdate() Timestamp ;   
    
  Insert into Exceptions(Exception,Form,Date,Uid)      
     values(Error_Message() + 'At Line No :'+ Cast(Error_Line() as varchar)+':'+convert(Varchar,''), ERROR_PROCEDURE(), GetDate(), @UserID)     
END CATCH  
END

Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE proc [dbo].[Usp_Mast_EELPD_Fetch](
@Flag char(2)=null,
@PotentialNo int=null,
@lead_id int=null,
@OccupationType varchar(10) = null)
as begin 
IF(@Flag = 'F')
    BEGIN
        --SELECT 
        --    PotentialNo,Narture_of_business,Applicant_qualification,Vintage_experience,Previous_employer_name,Salary_credit_date,
        --    Retirement_Age,Enter_company_name,Total_work_experience,Enter_Electricity_consumer,State,Electricity_board_company,
        --    Filename,filepath,Filenameone,filepathone,constitution,Industry,sub_industry,Applicant_designation,
        --    Applicant_job_profile,Employee_strengh,Salary_mode,Employee_Staff,Salary_income,Deductions,Transportation,Other_Expenses,
        --    Net_Income,PD_Comment,Population,Latitude,screen_Flag,date
        --    FROM Mast_BankEEL_PDSaving(NOLOCK) WHERE PotentialNo=@PotentialNo 
  SELECT   
   p.PotentialNo,p.Narture_of_business,p.Applicant_qualification,p.Vintage_experience,p.Previous_employer_name,p.Salary_credit_date,p.Retirement_Age,
   p.Enter_company_name,p.Total_work_experience,p.Enter_Electricity_consumer,p.State,p.Electricity_board_company,p.Filename,p.filepath,p.Filenameone,
   p.filepathone,p.constitution,p.Industry,p.sub_industry,p.Applicant_designation,p.Applicant_job_profile,p.Employee_strengh,p.Salary_mode,
   p.Employee_Staff,p.Salary_income,p.Deductions,p.Transportation,p.Other_Expenses,p.Net_Income,p.PD_Comment,p.Population,p.Latitude,
   p.screen_Flag,p.date,p.OtherIncome,a.Applicant_Name,a.Loan_Type,a.Institution_name,a.Installment_amount,a.Month1,
   a.Month2,a.Month3,a.Month4,a.Month5,a.Month6,SECs.Sector_name,SUBSs.SubSector_name 
    FROM Mast_BankEEL_PDSaving(NOLOCK) p
    LEFT JOIN  Mast_BankEEL_Addgrid_PDSaving(NOLOCK) a ON p.PotentialNo = a.lead_id
	LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=P.Industry
    LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=P.Sub_Industry
    WHERE  p.PotentialNo = @PotentialNo --AND p.screen_Flag = @OccupationType
   --select 
   --Institution_name, Installment_amount,Month1,Month2,Month3,Month4,Month5,Month6,Applicant_Name,Loan_Type
   --from Mast_BankEEL_Addgrid_PDSaving   WHERE lead_id=@PotentialNo
            ---   Note**== >   bank and cashed data  with Images   with join below quary
 --   SELECT 
 --   a.PotentialNo,a.Narture_of_business,a.Applicant_qualification,a.Vintage_experience,a.Previous_employer_name,
 --   a.Salary_credit_date,a.Retirement_Age,a.Enter_company_name,a.Total_work_experience,a.Enter_Electricity_consumer,a.State,
 --   a.Electricity_board_company,a.Filename,a.filepath,a.Filenameone,a.filepathone,a.constitution,a.Industry,
 --   a.sub_industry,a.Applicant_designation,a.Applicant_job_profile,a.Employee_strengh,a.Salary_mode,a.Employee_Staff,a.Salary_income,
 --   a.Deductions,a.Transportation,a.Other_Expenses,a.Net_Income,a.PD_Comment,a.Population,a.Latitude,a.screen_Flag,
 --b.lead_id,b.Upload_Bank_Cash_Pictures,b.Upload_Bank_Cash_Pictures_path
 --FROM Mast_BankEEL_PDSaving AS a JOIN Mast_BankEEL_Upload_PDSaving AS b ON a.PotentialNo = b.lead_id
 --WHERE a.PotentialNo = @PotentialNo AND b.lead_id = @lead_id;
   END
   IF(@Flag = 'BM')
   BEGIN
         select PotentialNo,Narture_of_business, Servide_Hours_per_day, Purchase_bills_availability, Slack, work_conducted, gross_margin,
         Enter_company_name, Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,State, Electricity_board_company,
         Filenametwo, filepathtwo, Filenamethree, filepaththree, constitution, Industry , sub_industry, Business_premises, Experience_business,
         previous_experience, Total_business,total_employees, Suppliers_reference_name, Suppliers_reference_number
		 , monthly_turnerover,current_stock_value, 
         client_reference_name , Client_reference_number, Per_day_footfall, Net_margin ,receipts,Rent, Salary, Petrol_diesel,Other, Net_Income,
         PD_Comment, Population, Latitude,screen_Flag,Commentdate,SECs.Sector_name,SUBSs.SubSector_name 
         from  Mast_BankEEL_PDSavingBusiness(NOLOCK) A
		 -- left join MAST_INDUSTRY_INFO (nolock)B on convert(varchar(max),B.TXN_ID)=A.Industry
		 -- left join MAST_SUB_INDUSTRY_INFO (nolock)C on convert(varchar(max),C.TXN_ID)=A.sub_industry
		  LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry
          LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_Industry
         WHERE screen_Flag = @OccupationType AND PotentialNo=@PotentialNo

   SELECT Applicant_Name1,Loan_Type1,Institution_name1,Installment_amount1,Month11,Month21,
		   Month31,Month41,Month51,Month61
   FROM Mast_BankEEL_Addgrid_PDSavingBusiness(NOLOCK) 
   WHERE screen_Flag = @OccupationType AND lead_id=@PotentialNo 
      --select 
   --Institution_name1, Installment_amount1,Month11,Month21,Month31,Month41,Month51,Month61,Applicant_Name1,Loan_Type1
   --from Mast_BankEEL_Addgrid_PDSavingBusiness   WHERE lead_id=@PotentialNo
          ---   Note ***== > ---business and Milk & agriculure data  with Images with join below quary
      --SELECT a.PotentialNo,a.Narture_of_business,a.Servide_Hours_per_day,a.Purchase_bills_availability,a.Slack,a.work_conducted,a.gross_margin,
      --a.Enter_company_name,a.Udyam_aaddhar,a.ID_Verificaiton,a.tota_business_turnover,a.Enter_Electricity_consumer_number,a.State,
      --a.Electricity_board_company,a.Filenametwo,a.filepathtwo,a.Filenamethree,a.filepaththree,a.constitution,a.Industry,a.sub_industry,
      --a.Business_premises,a.Experience_business,a.previous_experience,a.Total_business,a.total_employees,a.Suppliers_reference_name,
      --a.Suppliers_reference_number, a.monthly_turnerover,a.current_stock_value,a.client_reference_name,  a.Client_reference_number,
      --a.Per_day_footfall,a.Net_margin,a.receipts,a.Rent, a.Salary,a.Petrol_diesel,a.Other,a.Net_Income,a.PD_Comment,a.Population,a.Latitude,
      --a.screen_Flag,a.Commentdate,b.Upload_Business_Pictures,b.Upload_business_pictures_path FROM Mast_BankEEL_PDSavingBusiness AS a 
      --JOIN Mast_BankEEL_Upload_PDSavingBusiness AS b ON a.PotentialNo = b.lead_id WHERE a.PotentialNo = @PotentialNo;
   END
 END


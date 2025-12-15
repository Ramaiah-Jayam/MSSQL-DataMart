
CREATE PROCEDURE [dbo].[Usp_Mast_EELPD_Save] 
( @Flag CHAR(4) = NULL, @PotentialNo INT = NULL, @Lead_id INT = NULL, @UserId INT = NULL, @LanNo VARCHAR(max) = NULL 
, @Narture VARCHAR(max) = NULL, @applicant VARCHAR(max) = NULL, @vintage VARCHAR(max) = NULL, @employer VARCHAR(max) = NULL 
, @credit VARCHAR(max) = NULL, @retiremrnt VARCHAR(max) = NULL, @company VARCHAR(max) = NULL, @total VARCHAR(max) = NULL 
, @electricity VARCHAR(max) = NULL, @State VARCHAR(max) = NULL, @electrictyboard VARCHAR(max) = NULL 
, @filename VARCHAR(max) = NULL, @filepath VARCHAR(max) = NULL, @filenameone VARCHAR(max) = NULL 
, @filepathone VARCHAR(max) = NULL, @constitution VARCHAR(max) = NULL, @Industry VARCHAR(max) = NULL 
, @subindustry VARCHAR(max) = NULL, @Applicantsdesignation VARCHAR(max) = NULL 
, @Applicantsjobprofile VARCHAR(max) = NULL, @Employeestrenght VARCHAR(max) = NULL 
, @Salarymode VARCHAR(max) = NULL, @Employeestaff VARCHAR(max) = NULL, @Salaryincome VARCHAR(max) = NULL 
, @Deductions VARCHAR(max) = NULL, @Transportation VARCHAR(max) = NULL, @OtherExpenses VARCHAR(max) = NULL 
, @NetIncome VARCHAR(max) = NULL, @PDComment VARCHAR(max) = NULL, @Population VARCHAR(max) = NULL 
, @Latitude VARCHAR(max) = NULL, @MAIN_FLAG VARCHAR(max) = NULL 
, @screen_Flag VARCHAR(max) = NULL, @servider VARCHAR(max) = NULL, @Purchase VARCHAR(max) = NULL 
, @slack VARCHAR(max) = NULL, @gross VARCHAR(max) = NULL, @retiremrntone VARCHAR(max) = NULL 
, @companyName VARCHAR(max) = NULL, @Uday VARCHAR(max) = NULL, @teliverification VARCHAR(max) = NULL 
, @Businessone VARCHAR(max) = NULL, @electrictyConsumer VARCHAR(max) = NULL, @electrictyboardone VARCHAR(max) = NULL 
, @filenametwo VARCHAR(max) = NULL, @filepathtwo VARCHAR(max) = NULL, @filenamethree VARCHAR(max) = NULL 
, @filepaththree VARCHAR(max) = NULL, @organizationtype VARCHAR(max) = NULL, @Industryone VARCHAR(max) = NULL 
, @subindustryone VARCHAR(max) = NULL, @businessapplicant VARCHAR(max) = NULL, @experience VARCHAR(max) = NULL 
, @previousEmployee VARCHAR(max) = NULL, @totalone VARCHAR(max) = NULL, @employee VARCHAR(max) = NULL 
, @supplires VARCHAR(max) = NULL, @reference VARCHAR(max) = NULL, @turnovers VARCHAR(max) = NULL 
, @current VARCHAR(max) = NULL, @client VARCHAR(max) = NULL, @referencenumber VARCHAR(max) = NULL 
, @perday VARCHAR(max) = NULL, @netmargin VARCHAR(max) = NULL, @receipts VARCHAR(max) = NULL 
 , @rentone VARCHAR(max) = NULL, @salary VARCHAR(max) = NULL, @petrol VARCHAR(max) = NULL 
 , @other VARCHAR(max) = NULL, @incomeone VARCHAR(max) = NULL, @comment VARCHAR(max) = NULL 
 , @Populationone VARCHAR(max) = NULL, @Latitudeone VARCHAR(max) = NULL, @twork VARCHAR(max) = NULL 
 , @stateone VARCHAR(max) = NULL, @Business VARCHAR(max) = NULL, @Msg VARCHAR(max) = NULL OUTPUT 
 , @Upload_Business_Pictures VARCHAR(max) = NULL, @Upload_business_pictures_path VARCHAR(max) = NULL 
 , @Upload_Bank_Cash_Pictures VARCHAR(max) = NULL, @Upload_Bank_Cash_Pictures_path VARCHAR(max) = NULL 
 , @date DATE = NULL, @Bmcommentdate DATE = NULL, 
 @Institution_name VARCHAR(max) = NULL, @Installment_amount VARCHAR(max) = NULL, @Month1 VARCHAR(max) = NULL, @Month2 VARCHAR(max) = NULL, 
 @Month3 VARCHAR(max) = NULL, @Month4 VARCHAR(max) = NULL, @Month5 VARCHAR(max) = NULL, @Month6 VARCHAR(max) = NULL, 
 @Institution_name1 VARCHAR(max) = NULL, @Installment_amount1 VARCHAR(max) = NULL, @Month11 VARCHAR(max) = NULL, @Month21 VARCHAR(max) = NULL, 
 @Month31 VARCHAR(max) = NULL, @Month41 VARCHAR(max) = NULL, @Month51 VARCHAR(max) = NULL, @Month61 VARCHAR(max) = NULL, @Loan_Type VARCHAR(max) = NULL, 
 @Applicant_Name VARCHAR(max) = NULL, @Applicant_Name1 VARCHAR(max) = NULL, @Loan_Type1 VARCHAR(max) = NULL, @OtherIncome VARCHAR(max) = NULL, 
 @SalesBill varchar(max)=null, @SalesIn varchar(max)=null, @RawMaterial varchar(max)=null, @TypeMachineries varchar(max)=null, @ProdCapacity varchar(max)=null
 ) 
AS 
IF (@MAIN_FLAG = 'I') 
if exists ( Select 'A' from txn_Sanction_Docu_info (Nolock) Where Lead_ID=@PotentialNo) 
 begin 
 set @Msg='Selected Lead Moved Operation, So Update Not Possible ' 
 return 
 End 
BEGIN 
 --IF (@Flag = 'ISO') 
 --BEGIN 
 DELETE FROM Mast_BankEEL_PDSaving WHERE PotentialNo = @PotentialNo 
 INSERT INTO [Mast_BankEEL_PDSaving] 
 (PotentialNo, LanNo, Narture_of_business, Applicant_qualification, Vintage_experience, Previous_employer_name 
 , Salary_credit_date, Retirement_Age, Enter_company_name, Total_work_experience, Enter_Electricity_consumer 
 , STATE, Electricity_board_company, UserId, LastModifiedDate, Filename, filepath, Filenameone, filepathone 
 , constitution, Industry, sub_industry, Applicant_designation, Applicant_job_profile, Employee_strengh 
 , Salary_mode, Employee_Staff, Salary_income, Deductions, Transportation, Other_Expenses, Net_Income 
 , PD_Comment, Population, Latitude, screen_Flag, DATE, OtherIncome) 
 VALUES (@PotentialNo, @Lead_id, @Narture, @applicant, @vintage, @employer, @credit, @retiremrnt, @company 
 , @total, @electricity, @State, @electrictyboard, @UserId, GETDATE(), @filename, @filepath, @filenameone 
 , @filepathone, @constitution, @Industry, @subindustry, @Applicantsdesignation, @Applicantsjobprofile 
 , @Employeestrenght, @Salarymode, @Employeestaff, @Salaryincome, @Deductions, @Transportation, @OtherExpenses 
 , @NetIncome, @PDComment, @Population, @Latitude, @screen_Flag, @date, @OtherIncome) 
 
 insert into Mast_ImageUpload_S3_info(PotentialNo, Doc_Name, Doc_Path) 
 select PotentialNo, Filename, REPLACE(filepath, '../ScanDoc/Uploads', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
 from Mast_BankEEL_PDSaving (nolock) where PotentialNo=@PotentialNo 
 
 DELETE FROM [Mast_BankEEL_Upload_PDSaving] WHERE lead_id = @PotentialNo 
 
 INSERT INTO [Mast_BankEEL_Upload_PDSaving] 
	( lead_id, Upload_Bank_Cash_Pictures, Upload_Bank_Cash_Pictures_path, userid, screen_Flag ) 
 SELECT @PotentialNo, a.Value, b.Value, @UserId, @screen_Flag 
 FROM dbo.Udf_Split(@Upload_Bank_Cash_Pictures, '|') A 
 LEFT JOIN dbo.Udf_Split(@Upload_Bank_Cash_Pictures_path, '|') B ON A.Id = B.id 
 
 DELETE FROM [Mast_BankEEL_Addgrid_PDSaving] WHERE lead_id = @PotentialNo 
 
 INSERT INTO [Mast_BankEEL_Addgrid_PDSaving] 
	( lead_id, Institution_name, Installment_amount, Month1, Month2, Month3, Month4, Month5, Month6, userid, Applicant_Name, Loan_Type, screen_Flag ) 
 SELECT @PotentialNo, a.Value, b.Value, c.Value, d.Value, e.Value, f.Value, g.Value, h.Value, @UserId, i.value, j.value, K.value 
 FROM dbo.Udf_Split(@Institution_name, '|') A 
 LEFT JOIN dbo.Udf_Split(@Installment_amount, '|') B ON A.Id = B.id 
 LEFT JOIN dbo.Udf_Split(@Month1, '|') c ON A.Id = c.id 
 LEFT JOIN dbo.Udf_Split(@Month2, '|') d ON A.Id = d.id 
 LEFT JOIN dbo.Udf_Split(@Month3, '|') e ON A.Id = e.id 
 LEFT JOIN dbo.Udf_Split(@Month4, '|') f ON A.Id = f.id 
 LEFT JOIN dbo.Udf_Split(@Month5, '|') g ON A.Id = g.id 
 LEFT JOIN dbo.Udf_Split(@Month6, '|') h ON A.Id = h.id 
 LEFT JOIN dbo.Udf_Split(@Applicant_Name, '|') i ON A.Id = i.id 
 LEFT JOIN dbo.Udf_Split(@Loan_Type, '|') j ON A.Id = j.id 
 LEFT JOIN dbo.Udf_Split(@screen_Flag, '|') K ON A.Id = K.id 
 --update Mast_Category_Info set MCYI_Name=@MCYI_Name, MCYI_NameTelugu =@MCYI_NameTelugu where MCYI_ID=@MCYI_ID 
 --SET @Msg = 'saved Successfully' 
 --SELECT @Msg 
 --commit transaction 
 --END 
 --ELSE IF (@FLAG = 'IVPM') 
 --BEGIN 
 DELETE FROM Mast_BankEEL_PDSavingBusiness WHERE PotentialNo = @PotentialNo 
 INSERT INTO Mast_BankEEL_PDSavingBusiness 
 ( PotentialNo, LanNo, Narture_of_business, Servide_Hours_per_day, Purchase_bills_availability 
 , Slack, work_conducted, gross_margin, Enter_company_name, Udyam_aaddhar, ID_Verificaiton 
 , tota_business_turnover, Enter_Electricity_consumer_number, STATE, Electricity_board_company 
 , UserId, LastModifiedDate, Filenametwo, filepathtwo, Filenamethree, filepaththree, constitution 
 , Industry, sub_industry, Business_premises, Experience_business, previous_experience, Total_business 
 , total_employees, Suppliers_reference_name, monthly_turnerover, current_stock_value, client_reference_name 
 , Client_reference_number, Per_day_footfall, Net_margin, receipts, Rent, Salary, Petrol_diesel 
 , Other, Net_Income, PD_Comment, Population, Latitude, screen_Flag, Commentdate, 
 Suppliers_reference_number, SalesBill, SalesIn, RawMaterial, TypeMachineries, ProdCapacity) 
 VALUES (@PotentialNo, @LanNo, @Business, @servider, @Purchase, @slack, @twork, @gross, @companyName, @Uday 
 , @teliverification, @Businessone, @electrictyConsumer, @stateone, @electrictyboardone, @UserId, GETDATE() 
 , @filenametwo, @filepathtwo, @filenamethree, @filepaththree, @organizationtype, @Industryone, @subindustryone 
 , @businessapplicant, @experience, @previousEmployee, @totalone, @employee, @supplires, @turnovers, @current 
 , @client, @referencenumber, @perday, @netmargin, @receipts, @rentone, @salary, @petrol, @other, @incomeone 
 , @comment, @Populationone, @Latitudeone, @screen_Flag, @Bmcommentdate, @reference, @SalesBill, @SalesIn
 , @RawMaterial, @TypeMachineries, @ProdCapacity) 
 
 insert into Mast_ImageUpload_S3_info 
	( PotentialNo, Doc_Name, Doc_Path) 
 select PotentialNo, Filenametwo, REPLACE(filepathtwo, '../ScanDoc/Uploads', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
 from Mast_BankEEL_PDSavingBusiness (nolock) 
 where PotentialNo = @PotentialNo 
 
 DELETE FROM [Mast_BankEEL_Upload_PDSavingBusiness] WHERE lead_id = @PotentialNo 
 
 INSERT INTO [Mast_BankEEL_Upload_PDSavingBusiness] 
	( lead_id, Upload_Business_Pictures, Upload_business_pictures_path, userid , screen_Flag) 
 SELECT @PotentialNo, a.Value, b.Value, @UserId, @screen_Flag 
 FROM dbo.Udf_Split(@Upload_Business_Pictures, '|') A 
 LEFT JOIN dbo.Udf_Split(@Upload_business_pictures_path, '|') B ON A.Id = B.id 
 
 DELETE FROM [Mast_BankEEL_Addgrid_PDSavingBusiness] WHERE lead_id = @PotentialNo 
 
 INSERT INTO [Mast_BankEEL_Addgrid_PDSavingBusiness] 
	( lead_id, Institution_name1, Installment_amount1, Month11, Month21, 
 Month31, Month41, Month51, Month61, userid, Applicant_Name1, Loan_Type1, screen_Flag) 
 SELECT @PotentialNo, a.Value, b.Value, c.Value, d.Value, e.Value, 
 f.Value, g.Value, h.Value, @UserId, i.value, j.value, @screen_Flag 
 FROM dbo.Udf_Split(@Institution_name1, '|') A 
 LEFT JOIN dbo.Udf_Split(@Installment_amount1, '|') B ON A.Id = B.id 
 LEFT JOIN dbo.Udf_Split(@Month11, '|') c ON A.Id = c.id 
 LEFT JOIN dbo.Udf_Split(@Month21, '|') d ON A.Id = d.id 
 LEFT JOIN dbo.Udf_Split(@Month31, '|') e ON A.Id = e.id 
 LEFT JOIN dbo.Udf_Split(@Month41, '|') f ON A.Id = f.id 
 LEFT JOIN dbo.Udf_Split(@Month51, '|') g ON A.Id = g.id 
 LEFT JOIN dbo.Udf_Split(@Month61, '|') h ON A.Id = h.id 
 LEFT JOIN dbo.Udf_Split(@Applicant_Name1, '|') i ON A.Id = i.id 
 LEFT JOIN dbo.Udf_Split(@Loan_Type1, '|') j ON A.Id = j.id 
 
 insert Into Mast_ImageUpload_S3_info ( PotentialNo, Doc_Name, Doc_Path ) 
 Select lead_id, Upload_Business_Pictures
	, replace(Upload_business_pictures_path, '~/Documents', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
 From [Mast_BankEEL_Upload_PDSavingBusiness] (nolock) WHERE lead_id = @PotentialNo 
 
 insert Into Mast_ImageUpload_S3_info (PotentialNo, Doc_Name, Doc_Path) 
 Select lead_id, Upload_Bank_Cash_Pictures
	, replace(Upload_Bank_Cash_Pictures_path, '~/Documents', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
 From [Mast_BankEEL_Upload_PDSaving] (nolock) WHERE lead_id = @PotentialNo 
 SET @Msg = 'Saved Successfully!' 
 SELECT @Msg 
 --END 
END 


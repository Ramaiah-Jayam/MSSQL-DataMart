USE EFL_Live_29052025 ;

-------------=============EEL PD
---Salaried
declare @p17 varchar(100)
set @p17=NULL
exec Usp_Mast_EELPD_Save 
@UserId=196, @FLAG='ISO', @applicant=NULL, @vintage=NULL, @employer=NULL, @credit=NULL, @retiremrnt=NULL, @company=NULL, @total=NULL, @electricity=NULL, @State=NULL, @electrictyboard=NULL, @filename=NULL, @filepath=NULL, @filenameone=NULL, @filepathone=NULL, @MSG=@p17 output, @Industry=NULL, @subindustry=NULL, @Applicantsdesignation=NULL, @Applicantsjobprofile=NULL, @Employeestrenght=NULL, @Salarymode=NULL, @Employeestaff=NULL, @Salaryincome=NULL, @Transportation=NULL, @OtherExpenses=NULL, @NetIncome=NULL, @PDComment=NULL, @Population=NULL, @Latitude=NULL, @screen_Flag='SE', @MAIN_FLAG='I', @LanNo=NULL, @Purchase='Y', @slack='10', @twork='10', @retiremrntone='', @companyName='ajay', @Uday='G', @teliverification='564646464', @Businessone='2000000', @electrictyConsumer='123123', @electrictyboardone='6', @filepathtwo='', @filenamethree=NULL, @filepaththree=NULL, @organizationtype='4', @Industryone='6', @subindustryone='2154', @businessapplicant='owned', @experience='10', @previousEmployee='10', @totalone='20', @employee='500', @supplires='abcd', @reference='12321', @turnovers='200000', @current='20000', @client='200001', @referencenumber='20002', @perday='20003', @netmargin='20004', @receipts='fhfhfhf', @rentone='50000', @salary='50001', @petrol='30', @other='12', @incomeone='20000', @comment='ok', @Latitudeone='12345', @gross='20', @stateone='7', @Upload_Business_Pictures=NULL, @Upload_business_pictures_path=NULL, @Upload_Bank_Cash_Pictures=NULL, @Upload_Bank_Cash_Pictures_path=NULL, @PotentialNo='84121', @date=NULL, @Bmcommentdate='2025-07-01', @Institution_name=NULL, @Installment_amount=NULL, @Month1=NULL, @Month2=NULL, @Month3=NULL, @Month4=NULL, @Month5=NULL, @Month6=NULL, @Institution_name1='', @Installment_amount1='', @Month11='', @Month21='', @Month31='', @Month41='', @Month51='', @Month61='', @Applicant_Name=NULL, @Loan_Type=NULL, @Applicant_Name1='', @Loan_Type1='', @OtherIncome=NULL, @Populationone='300', @SalesBill='', @SalesIn='', @RawMaterial='', @TypeMachineries='', @ProdCapacity='', @Narture=NULL, @constitution=NULL, @Deductions=NULL, @servider='10', @Business='1', @filenametwo=''
select @p17


---Salaried
declare @p17 varchar(100)
set @p17='Saved Successfully!'
exec Usp_Mast_EELPD_Save 
@UserId=196, @FLAG='ISO', @applicant=NULL, @vintage=NULL, @employer=NULL, @credit=NULL, @retiremrnt=NULL, @company=NULL, @total=NULL, @electricity=NULL, @State=NULL, @electrictyboard=NULL, @filename=NULL, @filepath=NULL, @filenameone=NULL, @filepathone=NULL, @MSG=@p17 output, @Industry=NULL, @subindustry=NULL, @Applicantsdesignation=NULL, @Applicantsjobprofile=NULL, @Employeestrenght=NULL, @Salarymode=NULL, @Employeestaff=NULL, @Salaryincome=NULL, @Transportation=NULL, @OtherExpenses=NULL, @NetIncome=NULL, @PDComment=NULL, @Population=NULL, @Latitude=NULL, @screen_Flag='SE', @MAIN_FLAG='I', @LanNo=NULL, @Purchase='Y', @slack='10', @twork='10', @retiremrntone='', @companyName='ajay', @Uday='G', @teliverification='564646464', @Businessone='2000000', @electrictyConsumer='123123', @electrictyboardone='6', @filepathtwo='', @filenamethree=NULL, @filepaththree=NULL, @organizationtype='4', @Industryone='6', @subindustryone='2154', @businessapplicant='owned', @experience='10', @previousEmployee='10', @totalone='20', @employee='500', @supplires='abcd', @reference='12321', @turnovers='200000', @current='20000', @client='200001', @referencenumber='20002', @perday='20003', @netmargin='20004', @receipts='fhfhfhf', @rentone='50000', @salary='50001', @petrol='30', @other='12', @incomeone='20000', @comment='ok', @Latitudeone='12345', @gross='20', @stateone='7', @Upload_Business_Pictures=NULL, @Upload_business_pictures_path=NULL, @Upload_Bank_Cash_Pictures=NULL, @Upload_Bank_Cash_Pictures_path=NULL, @PotentialNo='84121', @date=NULL, @Bmcommentdate='2025-07-01', @Institution_name=NULL, @Installment_amount=NULL, @Month1=NULL, @Month2=NULL, @Month3=NULL, @Month4=NULL, @Month5=NULL, @Month6=NULL, @Institution_name1='', @Installment_amount1='', @Month11='', @Month21='', @Month31='', @Month41='', @Month51='', @Month61='', @Applicant_Name=NULL, @Loan_Type=NULL, @Applicant_Name1='', @Loan_Type1='', @OtherIncome=NULL, @Populationone='300', @SalesBill='', @SalesIn='', @RawMaterial='', @TypeMachineries='', @ProdCapacity='', @Narture=NULL, @constitution=NULL, @Deductions=NULL, @servider='10', @Business='1', @filenametwo=''
select @p17


Select * From Mast_BankEEL_PDSaving order by 1 Desc ;

--IF (@MAIN_FLAG = 'I') 
 ----IF (@Flag = 'ISO')
Select * From Mast_BankEEL_PDSaving Where PotentialNo = 84121
--Mast_ImageUpload_S3_info
Select * From Mast_BankEEL_Upload_PDSaving Where lead_id = 84121
--Mast_ImageUpload_S3_info 
Select * From Mast_BankEEL_Addgrid_PDSaving Where lead_id = 84121

 ----ELSE IF (@FLAG = 'IVPM')
Select * From Mast_BankEEL_PDSavingBusiness	Where PotentialNo = 84121
--Mast_ImageUpload_S3_info
Select * From Mast_BankEEL_Upload_PDSavingBusiness Where lead_id = 84121
--Mast_ImageUpload_S3_info

Select * From Mast_BankEEL_Addgrid_PDSavingBusiness Where lead_id = 84121


Select top 2 * From Mast_BankEEL_PDSaving Order By 1 Desc --Where PotentialNo = 84121
Select top 2 * From Mast_BankEEL_PDSavingBusiness Order By 1 Desc	--Where PotentialNo = 84121
Select * From Mast_ImageUpload_S3_info Where PotentialNo = 84121

USE pre_live_efl_2
exec Usp_Services_Info @Flag='GR', @Lead_Id='14589' 
exec Usp_Services_Info @Lead_Id='14589', @FLAG='F'

Select PD.*--, PDB.*
From Mast_BankEEL_PDSaving PD
JOIN Mast_BankEEL_PDSavingBusiness PDB ON PD.PotentialNo = PDB.PotentialNo

 Select Distinct P.Name
 From sys.procedures P 
 JOIN syscomments C On P.object_id = C.id
 Where C.text like '%into%Mast_BankEEL_PDSaving%'
-- Usp_Mast_EELPD_Save
--Usp_Mast_EELPD_Save_API


	insert into Mast_ImageUpload_S3_info(PotentialNo, Doc_Name, Doc_Path) 
 select PotentialNo, Filename, REPLACE(filepath, '../ScanDoc/Uploads', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
	from Mast_BankEEL_PDSaving (nolock) where PotentialNo = @PotentialNo 
 
	insert into Mast_ImageUpload_S3_info(PotentialNo, Doc_Name, Doc_Path) 
	select PotentialNo, Filenametwo, REPLACE(filepathtwo, '../ScanDoc/Uploads', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
	from Mast_BankEEL_PDSavingBusiness (nolock) where PotentialNo = @PotentialNo 

	insert Into Mast_ImageUpload_S3_info (PotentialNo, Doc_Name, Doc_Path) 
	Select lead_id, Upload_Business_Pictures
		, replace(Upload_business_pictures_path, '~/Documents', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
	From [Mast_BankEEL_Upload_PDSavingBusiness] (nolock) 
	WHERE lead_id = @PotentialNo 
 
	insert Into Mast_ImageUpload_S3_info (PotentialNo, Doc_Name, Doc_Path) 
	Select lead_id, Upload_Bank_Cash_Pictures
		, replace(Upload_Bank_Cash_Pictures_path, '~/Documents', 'E:\Applications\EFL_DEV_11102024\ScanDoc\CustomerDocuments') 
	From [Mast_BankEEL_Upload_PDSaving] (nolock) 
	WHERE lead_id = @PotentialNo 

exec USp_S3_Upload_Info @Flag=N'S'

---Self Employee Non Professional 

declare @p17 varchar(100)
set @p17='Saved Successfully!'
exec Usp_Mast_EELPD_Save 
@UserId=196, @FLAG='ISO', @applicant=NULL, @vintage=NULL, @employer=NULL, @credit=NULL, @retiremrnt=NULL, @company=NULL, @total=NULL, @electricity=NULL, @State=NULL, @electrictyboard=NULL, @filename=NULL, @filepath=NULL, @filenameone=NULL, @filepathone=NULL, @MSG=@p17 
output, @Industry=NULL, @subindustry=NULL, @Applicantsdesignation=NULL, @Applicantsjobprofile=NULL, @Employeestrenght=NULL, @Salarymode=NULL, @Employeestaff=NULL, @Salaryincome=NULL, @Transportation=NULL, @OtherExpenses=NULL, @NetIncome=NULL, @PDComment=NULL, @Population=NULL, @Latitude=NULL, @screen_Flag='SE', @MAIN_FLAG='I', @LanNo=NULL, @Purchase='N', @slack='32', @twork='service', @retiremrntone='', @companyName='company name', @Uday='G', @teliverification='1365753', @Businessone='400000', @electrictyConsumer='443254653', @electrictyboardone='1', @filepathtwo='', @filenamethree=NULL, @filepaththree=NULL, @organizationtype='4', @Industryone='6', @subindustryone='1163', @businessapplicant='owned', @experience='20', @previousEmployee='1', @totalone='2', @employee='3', @supplires='4', @reference='5', @turnovers='6', @current='7', @client='8', @referencenumber='9', @perday='10', @netmargin='11', @receipts='12', @rentone='13', @salary='14', @petrol='15', @other='16', @incomeone='17', @comment='okkk', @Latitudeone='123456', @gross='100', @stateone='7', @Upload_Business_Pictures='Current_Schedule_Report_1@28_Jul_2025_03_23_37_PM.pdf$', @Upload_business_pictures_path='~/Documents/Current_Schedule_Report_1@28_Jul_2025_03_23_37_PM.pdf$', @Upload_Bank_Cash_Pictures=NULL, @Upload_Bank_Cash_Pictures_path=NULL, @PotentialNo='84053', @date=NULL, @Bmcommentdate='2025-07-02', @Institution_name=NULL, @Installment_amount=NULL, @Month1=NULL, @Month2=NULL, @Month3=NULL, @Month4=NULL, @Month5=NULL, @Month6=NULL, @Institution_name1='name|', @Installment_amount1='121|', @Month11='323|', @Month21='35|', @Month31='5354|', @Month41='4342|', @Month51='435|', @Month61='434|', @Applicant_Name=NULL, @Loan_Type=NULL, @Applicant_Name1='applicant|', @Loan_Type1='eel|', @OtherIncome=NULL, @Populationone='100', @SalesBill='', @SalesIn='', @RawMaterial='', @TypeMachineries='', @ProdCapacity='', @Narture=NULL, @constitution=NULL, @Deductions=NULL, @servider='3', @Business='1', @filenametwo=''
select @p17

---Self Employee Professional
declare @p17 varchar(100)
set @p17='Saved Successfully!'
exec Usp_Mast_EELPD_Save 
@UserId=196, @FLAG='IVPM', @applicant=NULL, @vintage=NULL, @employer=NULL, @credit=NULL, @retiremrnt=NULL, @company=NULL, @total=NULL, @electricity=NULL, @State=NULL, @electrictyboard=NULL, @filename=NULL, @filepath=NULL, @filenameone=NULL, @filepathone=NULL, @MSG=@p17 
output, @Industry=NULL, @subindustry=NULL, @Applicantsdesignation=NULL, @Applicantsjobprofile=NULL, @Employeestrenght=NULL, @Salarymode=NULL, @Employeestaff=NULL, @Salaryincome=NULL, @Transportation=NULL, @OtherExpenses=NULL, @NetIncome=NULL, @PDComment=NULL, @Population=NULL, @Latitude=NULL, @screen_Flag='SP', @MAIN_FLAG='I', @LanNo=NULL, @Purchase='N', @slack='32', @twork='service', @retiremrntone='', @companyName='company name', @Uday='G', @teliverification='1365753', @Businessone='400000', @electrictyConsumer='443254653', @electrictyboardone='1', @filepathtwo='', @filenamethree=NULL, @filepaththree=NULL, @organizationtype='4', @Industryone='6', @subindustryone='1163', @businessapplicant='owned', @experience='20', @previousEmployee='1', @totalone='2', @employee='3', @supplires='4', @reference='5', @turnovers='6', @current='7', @client='8', @referencenumber='9', @perday='10', @netmargin='11', @receipts='12', @rentone='13', @salary='14', @petrol='15', @other='16', @incomeone='17', @comment='okkk', @Latitudeone='123456', @gross='100', @stateone='7', @Upload_Business_Pictures='Current_Schedule_Report_1@28_Jul_2025_03_28_20_PM.pdf$', @Upload_business_pictures_path='~/Documents/Current_Schedule_Report_1@28_Jul_2025_03_28_20_PM.pdf$', @Upload_Bank_Cash_Pictures=NULL, @Upload_Bank_Cash_Pictures_path=NULL, @PotentialNo='84053', @date=NULL, @Bmcommentdate='2025-07-02', @Institution_name=NULL, @Installment_amount=NULL, @Month1=NULL, @Month2=NULL, @Month3=NULL, @Month4=NULL, @Month5=NULL, @Month6=NULL, @Institution_name1='ael|', @Installment_amount1='22|', @Month11='33|', @Month21='33|', @Month31='44|', @Month41='44|', @Month51='33|', @Month61='343|', @Applicant_Name=NULL, @Loan_Type=NULL, @Applicant_Name1='ajay|', @Loan_Type1='eel|', @OtherIncome=NULL, @Populationone='100', @SalesBill='', @SalesIn='', @RawMaterial='', @TypeMachineries='', @ProdCapacity='', @Narture=NULL, @constitution=NULL, @Deductions=NULL, @servider='3', @Business='1', @filenametwo=''
select @p17

USE EFL_Live_29052025 ;

Select * From Mast_BankEEL_PDSaving Where PotentialNo = 84053
Select * From Mast_BankEEL_Upload_PDSaving Where lead_id = 84053
Select * From Mast_BankEEL_Addgrid_PDSaving Where lead_id = 84053

SELECT * FROM Mast_BankEEL_PDSavingBusiness	Where PotentialNo = 84053
Select * From Mast_BankEEL_Upload_PDSavingBusiness Where lead_id = 84053
Select * From Mast_BankEEL_Addgrid_PDSavingBusiness Where lead_id = 84053

SELECT * FROM Mast_ImageUpload_S3_info Where PotentialNo = 84053


 Mast_BankEEL_PDSaving 
 Mast_BankEEL_Upload_PDSaving 
 Mast_BankEEL_Addgrid_PDSaving 

 Mast_BankEEL_PDSavingBusiness	
 Mast_BankEEL_Upload_PDSavingBusiness 
 Mast_BankEEL_Addgrid_PDSavingBusiness 

SELECT * FROM Mast_ImageUpload_S3_info WHERE PotentialNo = 84053

Select top 100 * From Sys.tables Order By Modify_date Desc


SELECT Count(*) FROM EELPD_BSCS_20250320$
SELECT Count(*) FROM EELPD_SelfEmployedProfessional_20250320$
SELECT Count(*) FROM EELPD_Business_20250320$
SELECT Count(*) FROM EELPD_Agriculture_20250320$
SELECT Count(*) FROM EELPD_Others_20250320$

exec Sp_rename 'EELPD_Self EmployedProfessional_20250320$' , 'EELPD_SelfEmployedProfessional_20250320$' 

EELPD_SelfEmployedProfessional_20250320$
EELPD_Others_20250320$
EELPD_Business_20250320$
EELPD_BSCS_20250320$
EELPD_Agriculture_20250320$

---Agriculture


---Others
declare @p17 varchar(100)
set @p17='Saved Successfully!'
exec Usp_Mast_EELPD_Save 
@UserId=196, @FLAG='IVPM', @applicant=NULL, @vintage=NULL, @employer=NULL, @credit=NULL, @retiremrnt=NULL, @company=NULL, @total=NULL, @electricity=NULL, @State=NULL, @electrictyboard=NULL, @filename=NULL, @filepath=NULL, @filenameone=NULL, @filepathone=NULL, @MSG=@p17 
output, @Industry=NULL, @subindustry=NULL, @Applicantsdesignation=NULL, @Applicantsjobprofile=NULL, @Employeestrenght=NULL, @Salarymode=NULL, @Employeestaff=NULL, @Salaryincome=NULL, @Transportation=NULL, @OtherExpenses=NULL, @NetIncome=NULL, @PDComment=NULL, @Population=NULL, @Latitude=NULL, @screen_Flag='OT', @MAIN_FLAG='I', @LanNo=NULL, @Purchase='N', @slack='', @twork='', @retiremrntone='', @companyName='vipul', @Uday='S', @teliverification='', @Businessone='20000000', @electrictyConsumer='5347853', @electrictyboardone='3', @filepathtwo='', @filenamethree=NULL, @filepaththree=NULL, @organizationtype='4', @Industryone='6', @subindustryone='1163', @businessapplicant='owned', @experience='20', @previousEmployee='23', @totalone='12', @employee='13', @supplires='14', @reference='15', @turnovers='16', @current='17', @client='18', @referencenumber='19', @perday='20', @netmargin='21', @receipts='22', @rentone='23', @salary='24', @petrol='25', @other='26', @incomeone='27', @comment='okkk', @Latitudeone='2345678', @gross='100', @stateone='6', @Upload_Business_Pictures='Current_Schedule_Report_1@28_Jul_2025_03_46_35_PM.pdf$', @Upload_business_pictures_path='~/Documents/Current_Schedule_Report_1@28_Jul_2025_03_46_35_PM.pdf$', @Upload_Bank_Cash_Pictures=NULL, @Upload_Bank_Cash_Pictures_path=NULL, @PotentialNo='84053', @date=NULL, @Bmcommentdate='2025-07-03', @Institution_name=NULL, @Installment_amount=NULL, @Month1=NULL, @Month2=NULL, @Month3=NULL, @Month4=NULL, @Month5=NULL, @Month6=NULL, @Institution_name1='wqe|', @Installment_amount1='12|', @Month11='13|', @Month21='14|', @Month31='15|', @Month41='161|', @Month51='17|', @Month61='18|', @Applicant_Name=NULL, @Loan_Type=NULL, @Applicant_Name1='applicant|', @Loan_Type1='eel|', @OtherIncome=NULL, @Populationone='200', @SalesBill='343', @SalesIn='3234', @RawMaterial='', @TypeMachineries='', @ProdCapacity='', @Narture=NULL, @constitution=NULL, @Deductions=NULL, @servider='', @Business='2', @filenametwo=''
select @p17

USE EFL_Live_29052025
USE EFL_migration ;
USE Pre_live_EFL_2 ;

----------------------================= EEL PD Fetch
exec Usp_Back_To_LoanBooking_View_info @FlterText='%',@FLAG='C',@User_Id=3

Declare @Branch table(Id Int)  
 Insert into @Branch   
 select Value from udf_split((select MBRI_ID from Mast_User_Privileges where Txn_ID=3),',')  
    
 select top(20)convert(varchar(100),ag.LEAD_ID)+' # '+s.NAME+'#'+convert(varchar(max), s.TXN_ID) +'@'+ convert(varchar(max),isnull(ag.Deal_API_Id,''))+'('+s.NAME+')' +'|'+convert(varchar(100),ag.LEAD_ID)+'|'
 +(br.MBRI_Name+'$'+convert(varchar(10),br.MBRI_ID))+'|'+
 replace(convert(varchar(20),tt.CURRENT_TRANSACTION_DATE,106),' ','-')  Customer   
 
 Select *
 from Mast_Account_Info (nolock) s  
 join Mast_Management_Info (nolock)  mem on mem.Customer_Id=s.TXN_ID and mem.Relationship='borrower'  
 join MAST_LEAD_INFO ag(nolock) on ag.LEAD_ID = mem.PotentialID   WHERE ag.LEAD_ID = 96957

 join @Branch m on m.Id=ag.FUNDING_LOCATION  
 left join Mast_Scheme_Details(nolock) sc  on sc.PotentialNo=mem.PotentialID  
 join LATESTTRANSACTIONDATE  (nolock)tt on tt.MBRI_ID=ag.FUNDING_LOCATION  
 join mast_LoanProduct_info(nolock)mlp on mlp.mlp_id=ag.PRODUCT  
 join Mast_LoanCategory_Info(nolock)cae on cae.MCI_ID=mlp.MLP_Category  
 left join Mats_Product_Category_Info(nolock)caa on caa.Txn_Id=cae.MCI_Category  
 join mast_branch_info (nolock)br  on br.mbri_id=ag.FUNDING_LOCATION  
 left join (  
		 Select Mlai_Id From Txn_Tranch_Disbursement_Info(nolock)   
		 Group By Mlai_Id  
		) dis on dis.Mlai_Id=mem.PotentialID  
 where ag.LEAD_ID
 
 (ag.LEAD_ID like '%'+@FlterText+'%' or s.NAME like '%'+@FlterText+'%')  



------------------------------=====================================
---Self Employee Non Professional
exec Usp_Institution_Details @FLAG='MIDa', @PotentialNo='84053'
exec [USP_Get_Upload_Bank_Cash_Data] @Lead_id=84053
exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='SA'
exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='SE'

exec [Usp_Mast_EELPD_Fetch] @PotentialNo='84053', @Flag='BM', @OccupationType='SE'

exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='SE'
exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='SA'

---Salaried
		--Upload last 3/6 months salary slips
		exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='SE'
		exec [USP_Get_Upload_Bank_Cash_Data] @Lead_id=84053
			 SELECT Upload_Bank_Cash_Pictures, Upload_Bank_Cash_Pictures_path 
				FROM Mast_BankEEL_Upload_PDSaving WHERE lead_id = @Lead_id;
		
		--EMI Clearance
		exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='SE'
		exec Usp_Institution_Details @FLAG='MIDa', @PotentialNo='84053'
			SELECT * FROM Mast_BankEEL_Addgrid_PDSaving 
		
		--Fetch Screen Field
		exec [Usp_Mast_EELPD_Fetch] @PotentialNo='84053', @Flag='F'
			SELECT * FROM Mast_BankEEL_PDSaving 
			

--Self Employeed Professional
		--Upload Business Pictures 
		exec [USP_Get_Upload_Bank_Cash_Data] @Lead_id=84053
		exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='SP'
		exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='0'
		
		exec Usp_Institution_Details @FLAG='MIDa', @PotentialNo='84053'
		exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='0'
		exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='SP'
				Select * From Mast_BankEEL_Addgrid_PDSavingBusiness

		exec [Usp_Mast_EELPD_Fetch] @PotentialNo='84053', @Flag='BM', @OccupationType='SP'

----Other and Agriculture
	exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='OT'
	exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='OT'
	
	exec [Usp_Mast_EELPD_Fetch] @PotentialNo='84053', @Flag='BM', @OccupationType='AG'
	exec Usp_Institution_Details @FLAG='MIDb', @PotentialNo='84053', @screen_Flag='AG'
	exec [USP_Get_Upload_Business_and_Agri_Data] @Lead_id=84053, @Type='AG'


-----------------------------------------------======================================================================================

declare @p58 varchar(1000)
set @p58=NULL
exec usp_Pd_Details_Save @Lead_Id='84056', @DistanceBranch=20, @Pduser='ajay', @Product_Job_Traded='20', @PdDate='2025-07-01', @Percent='67', @Nameofperson='ajay 
p', @units_customer='2', @HistoryofPromoter='no histroy', @Nature_Business='nature', @WorkingIndustri='industry', @Projection_Expansion='3 
yers', @customerdependency='3', @Customer_increase_plans='20', @outsourcing_present_PM='32', @Entrepreneurship='23', @Associate_Group='0', @Succession_plans='43', @experience='10', @family_member='3', @Date_Change_constitution='2025-07-02 00:00:00', @Workers_detail='23', @Change_Ofcompanyreasons='32', @Shifts_work=2, @Name='', @Vintage='', @Constitution='', @Name_promoter_stake='', @Business_Activity='', @Machine_Installed='', @Whether_Giving='', @GST_No='', @Strength='2, ', @Weakness='2, ', @Mitigates='aaaaa, ', @Source_Margin='20000000', @Purpose_Loan='machine', @Reason_Purchasing_Asset='asset', @DPDs_Overdue='607', @Loss_Year='2015', @Negative_Networth='2000', @Decrease_Networth_Year='2016', @Turnover_Decrease_Year='2017', @Continuous_Decrease_Balances='565', @Continuous_Decrease_Credits='4443', @Business_Loans_Taken='7665', @Large_Variation_Debtors_Creditors_Stock='5453', @Statutory_Dues_Unpaid_3Months='564', @Irregular_Tracks='4354', @Frank_Opinion_CRM='qwsasa', @Statutory_Dues_Unpaid_6Months='423', @Recommendation_HOCredit='656', @Observation_HOCredit='334', @Decision='343', @Basis_decision='2', @UserId=196, @Owned_by_Applicant='R', @Mes=@p58 output, @Plot_Area='0', @Market_Value='0', @Name_of_owner='0', @Owner_relation='0', @address='0', @Distance_Branch=0, @Property_charge='0', @Expire_date='2025-07-03', @Plot_Area_1='2000', @address_1='20', @Distance_Branch_1=30, @MajorStrength='1010', @MajorWeakness='2020', @Queries='101021', @CollateralPossibility='1024', @Recommendation='2044', @FinalRecommendation='02142', @CommitteeDecision='34320', @DecisionDate='04-Jul-2025', @DiscussionGist='1033', @DecisionBasis='300223', @Women_Enterprenuer='N', @Cmr_score='5', @No_of_Machine='2|', @Applicant_Associate='asset|', @Mfg_Name='ace|', @Mfg_year='2016|', @Value='2000000|', @Bank_charge='Yes|', @Constitution_id='', @BusinessActivity='2', @Co_Borrower_Guarenter='BORROWER/CO-BORROWER/', @Sector_Id='6/15/', @Sub_Sector_Id='1163/2104/', @CoG_Busines='1/1/', @Profile_Risk='M', @CUSTOMER_ID='163247/163248/'
select @p58


declare @p58 varchar(1000)
set @p58='Data Saved Successfully'
exec usp_Pd_Details_Save @Lead_Id='84056', @DistanceBranch=20, @Pduser='ajay', @Product_Job_Traded='20', @PdDate='2025-07-01', @Percent='67', @Nameofperson='ajay 
p', @units_customer='2', @HistoryofPromoter='no histroy', @Nature_Business='nature', @WorkingIndustri='industry', @Projection_Expansion='3 
yers', @customerdependency='3', @Customer_increase_plans='20', @outsourcing_present_PM='32', @Entrepreneurship='23', @Associate_Group='0'
, @Succession_plans='43', @experience='10', @family_member='3', @Date_Change_constitution='2025-07-02 00:00:00', @Workers_detail='23', @Change_Ofcompanyreasons='32', @Shifts_work=2, @Name='', @Vintage='', @Constitution='', @Name_promoter_stake='', @Business_Activity='', @Machine_Installed='', @Whether_Giving='', @GST_No='', @Strength='2, ', @Weakness='2, ', @Mitigates='aaaaa, ', @Source_Margin='20000000', @Purpose_Loan='machine', @Reason_Purchasing_Asset='asset', @DPDs_Overdue='607', @Loss_Year='2015', @Negative_Networth='2000', @Decrease_Networth_Year='2016', @Turnover_Decrease_Year='2017', @Continuous_Decrease_Balances='565', @Continuous_Decrease_Credits='4443', @Business_Loans_Taken='7665', @Large_Variation_Debtors_Creditors_Stock='5453', @Statutory_Dues_Unpaid_3Months='564', @Irregular_Tracks='4354', @Frank_Opinion_CRM='qwsasa', @Statutory_Dues_Unpaid_6Months='423', @Recommendation_HOCredit='656', @Observation_HOCredit='334', @Decision='343', @Basis_decision='2', @UserId=196, @Owned_by_Applicant='R', @Mes=@p58 output, @Plot_Area='0', @Market_Value='0', @Name_of_owner='0', @Owner_relation='0', @address='0', @Distance_Branch=0, @Property_charge='0', @Expire_date='2025-07-03', @Plot_Area_1='2000', @address_1='20', @Distance_Branch_1=30, @MajorStrength='1010', @MajorWeakness='2020', @Queries='101021', @CollateralPossibility='1024', @Recommendation='2044', @FinalRecommendation='02142', @CommitteeDecision='34320', @DecisionDate='04-Jul-2025', @DiscussionGist='1033', @DecisionBasis='300223', @Women_Enterprenuer='N', @Cmr_score='5', @No_of_Machine='2|', @Applicant_Associate='asset|', @Mfg_Name='ace|', @Mfg_year='2016|', @Value='2000000|', @Bank_charge='Yes|', @Constitution_id='', @BusinessActivity='2', @Co_Borrower_Guarenter='BORROWER/CO-BORROWER/', @Sector_Id='6/15/', @Sub_Sector_Id='1163/2104/', @CoG_Busines='1/1/', @Profile_Risk='M', @CUSTOMER_ID='163247/163248/'
select @p58

USE EFL_Live_29052025
 Declare @Lead_Id int = 84056
 Select * from Txn_Pd_Details where Lead_Id=@Lead_Id 
 Select * from Txn_PD_Associate_Groupconcerns_details where Lead_Id=@Lead_Id 
 Select * from Txn_PD_Strength where Lead_Id=@Lead_Id 
 Select * from Txn_PD_Weakness_Mitigates where Lead_Id=@Lead_Id 
 Select * from Txn_Business_Premises_Detail where Lead_id=@Lead_Id 
 
 Mast_PD_Strength_info
 Mast_PD_Weakness_info
 Mast_Basisofdecision_info
 
 Select top 2 * from Txn_Pd_Details 
 Select top 2 * from Txn_PD_Associate_Groupconcerns_details 
 Select top 2 * from Txn_PD_Strength 
 Select top 2 * from Txn_PD_Weakness_Mitigates 
 Select top 2 * from Txn_Business_Premises_Detail 

exec Usp_Services_Info @Filtertext='%84056', @Flag='L'
exec Usp_Services_Info @Lead_Id='84056', @FLAG='F'
exec Usp_Services_Info @Flag='M', @Lead_Id='84056'
exec Usp_Services_Info @Flag='GR', @Lead_Id='84056' 
exec Usp_Services_Info @Flag='V', @Lead_Id='84056' 
exec Usp_Services_Info @Flag='ST', @Lead_Id='84056'


 Select Distinct P.Name
 From sys.procedures P 
 JOIN syscomments C On P.object_id = C.id
 Where C.text like '%into%Txn_Pd_Details%'

 -------------------------------CORE DECISSION Field Investigation Profile==================================================
 declare @p22 varchar(1000)
set @p22=NULL
exec [usp_Field_Investigation_details_Save] @UserID='3', @Lead_id=84056, @Person_Visited='Yash Kshirsagar', @Date_of_Visit='2025-01-31', @Person_Met_at_Factory='NITESH PATEL', @key_person='Y', @Cont_person_name_No='NITESH PATEL 9371160610', @Working_condition='0', @father_of_promoter='B', @Father_Name_of_company='NA', @Brother_of_promoter='B', @Brother_Name_of_company='NA', @involved_in_business='N', @Succ_Plan='Child Will Enter Business After Education', @plan_to_more_customers='NO', @plan_to_incr_customers='Discussion Going & Almost Finalized', @Collateral_Property='NA', @Name_of_city_install='NA', @Machine_instal='Y', @Overall_impression='NA', @Salary_on_time='P', @Msg=@p22 output, @Machine_already_installed='NA', @Approach_Factory_Motor='Y', @Behavior_Attitude='NA', @Address_of_Office='0', @Profile_Neg_covered='NA', @Political_police_legal_connection='NA', @Finished_stock='NA', @Was_Scrap_Seen='NA', @Litigation_against_client='NA', @Major_investment_Done='NA', @investment_next_12_months='NA', @Machine_Installation_Address='PLOT NO 23 ANAND DHARMA KATA, BEHIND KAPSI BUJURG TAH KAMPTEE, Nagpur, Maharashtra- 441104, India', @Potential_channel_partner=0, @Name='', @Contact='', @Email='', @Relation=0, @Relation_year=NULL, @Remarks='', @Place_of_Visit='NAGPUR', @owned_proof_seen='NA', @Flag='I', @Potential_Channel_Partners='|||', @Names='Hitesh patel|Prashant hanvate|Mukesh dhok|', @Contacts='9325961118|7875133631|7620325977|', @Addresss='NAGPUR|NAGPUR|NAGPUR|', @Relation_with_Customers='Friend|Friend|Friend|', @Relation_ship_which_years='|||', @Remarkss='|||'
select @p22

 declare @p22 varchar(1000)
set @p22='Saved Successfully'
exec [usp_Field_Investigation_details_Save] @UserID='3', @Lead_id=84056, @Person_Visited='Yash Kshirsagar', @Date_of_Visit='2025-01-31', @Person_Met_at_Factory='NITESH PATEL', @key_person='Y', @Cont_person_name_No='NITESH PATEL 9371160610', @Working_condition='0', @father_of_promoter='B', @Father_Name_of_company='NA', @Brother_of_promoter='B', @Brother_Name_of_company='NA', @involved_in_business='N', @Succ_Plan='Child Will Enter Business After Education', @plan_to_more_customers='NO', @plan_to_incr_customers='Discussion Going & Almost Finalized', @Collateral_Property='NA', @Name_of_city_install='NA', @Machine_instal='Y', @Overall_impression='NA', @Salary_on_time='P', @Msg=@p22 output, @Machine_already_installed='NA', @Approach_Factory_Motor='Y', @Behavior_Attitude='NA', @Address_of_Office='0', @Profile_Neg_covered='NA', @Political_police_legal_connection='NA', @Finished_stock='NA', @Was_Scrap_Seen='NA', @Litigation_against_client='NA', @Major_investment_Done='NA', @investment_next_12_months='NA', @Machine_Installation_Address='PLOT NO 23 ANAND DHARMA KATA, BEHIND KAPSI BUJURG TAH KAMPTEE, Nagpur, Maharashtra- 441104, India', @Potential_channel_partner=0, @Name='', @Contact='', @Email='', @Relation=0, @Relation_year=NULL, @Remarks='', @Place_of_Visit='NAGPUR', @owned_proof_seen='NA', @Flag='I', @Potential_Channel_Partners='|||', @Names='Hitesh patel|Prashant hanvate|Mukesh dhok|', @Contacts='9325961118|7875133631|7620325977|', @Addresss='NAGPUR|NAGPUR|NAGPUR|', @Relation_with_Customers='Friend|Friend|Friend|', @Relation_ship_which_years='|||', @Remarkss='|||'
select @p22

-------------------------------EEL DECISSION AND CORE DECISSION Profile==================================================

--Usp_CoreDecisionForm_info
Txn_CoreDecisionForm_Details


USE EFL_Live_29052025 ;

----Profile For Core Decission Insert in 59, 2019
declare @p11 varchar(1000)
set @p11=NULL
exec [Usp_CoreDecisionForm_info] @Lead_ID=90392, @Decision_Authority=3, @Decision_AuthName='Margie cobot', @Decision_AuthNameOther='Sagar', @Approved_Exposure=30.0000, @Sanctioned_SIDBI='1', @LTV=9.0000, @Payment_Terms=1, @PropOwner_Proof='N', @PropOwner_Copies=2, @MSG=@p11 
output, @Flag='I', @EMI_Bank_Name='ICICI', @EMI_AcNo='848893', @GroupTurnover_PerY=89.0000, @BankingScore=7.0000, @FH_MOS_Score=68.0000, @DMS_Score=78.0000, @Customer_Score=87.0000, @Security_Score=87.0000, @Ele_Bill_PerM=7.0000, @IRR=78.0000, @Sanction_SolarPurch_Expo=8.0000, @Sanction_SolarPurch_Fina=0.0000, @Sanction_StandMachine_Expo=8.0000, @Sanction_StandMachine_Fina=0.0000, @Sanction_LAPCapital_Expo=6.0000, @Sanction_LAPCapital_Fina=0.0000, @Sanction_BLCapital_Expo=6.0000, @Sanction_BLCapital_Fina=0.0000, @Sanction_Industrial_Expo=8.0000, @Sanction_Industrial_Fina=0.0000, @Sanction_BalanceTrans_Expo=9.0000, @Sanction_BalanceTrans_Fina=9.0000, @Oppor_SolarPurch_Expo='7', @Oppor_SolarPurch_Type='B', @Oppor_SolarPurch_Reason='6', @Oppor_StandMachine_Expo='87', @Oppor_StandMachine_Type='B', @Oppor_StandMachine_Reason='68', @Oppor_Industrial_Expo='576', @Oppor_Industrial_Type='B', @Oppor_Industrial_Reason='65', @Oppor_LAPCapital_Exposure='65', @Oppor_LAPCapital_Type='B', @Oppor_LAPCapital_Reason='4', @Oppor_BLCapital_Expo='67', @Oppor_BLCapital_Type='B', @Oppor_BLCapital_Reason='5', @Oppor_DebtConsol_Expo='87', @Oppor_DebtConsol_Type='B', @Oppor_DebtConsol_Reason='5', @Oppor_MachineLoanBT_Expo='5', @Oppor_MachineLoanBT_Type='B', @Oppor_MachineLoanBT_Reason='67', @Oppor_PropLoanBT_Expo='6', @Oppor_PropLoanBT_Type='B', @Oppor_PropLoanBT_Reason='76', @UserId=1, @NameOfManufacturer='', @UpFrontMargin='', @DefMargin='', @DefMargin_FromMonth='', @DefMargin_ToMonth='', @NetTenure='', @Payment_DisbursementTerms='', @PersonalGuarantee='Value bottle|', @With1SPDC='No|', @CorporateGuarantee='Infofit pvt ltd|', @WithSPDC='Yes|', @SPDCNumber='Half-Yearly (All)|', @SanctionConditions='', @SanctionLetterConditions='', @DisbursementConditions='Po before sanction|', @Rejection_Reasons_Basic=NULL, @Rejection_Reasons_Security_Related=NULL, @Rejection_Reasons_Financials_Banking_Related=NULL, @Rejection_Reasons_Business_Related=NULL, @Rejection_Reasons_Others=NULL, @modelid='', @suppilerid='', @TXN_IDS='', @Hold_Remarks=NULL, @Drop='1'
select @p11


declare @p11 varchar(1000)
set @p11='Case Is Approved And Moved To CAM Generation'
exec [Usp_CoreDecisionForm_info] @Lead_ID=90392, @Decision_Authority=3, @Decision_AuthName='Margie cobot', @Decision_AuthNameOther='Sagar', @Approved_Exposure=30.0000, @Sanctioned_SIDBI='1', @LTV=9.0000, @Payment_Terms=1, @PropOwner_Proof='N', @PropOwner_Copies=2, @MSG=@p11 
output, @Flag='I', @EMI_Bank_Name='ICICI', @EMI_AcNo='848893', @GroupTurnover_PerY=89.0000, @BankingScore=7.0000, @FH_MOS_Score=68.0000, @DMS_Score=78.0000, @Customer_Score=87.0000, @Security_Score=87.0000, @Ele_Bill_PerM=7.0000, @IRR=78.0000, @Sanction_SolarPurch_Expo=8.0000, @Sanction_SolarPurch_Fina=0.0000, @Sanction_StandMachine_Expo=8.0000, @Sanction_StandMachine_Fina=0.0000, @Sanction_LAPCapital_Expo=6.0000, @Sanction_LAPCapital_Fina=0.0000, @Sanction_BLCapital_Expo=6.0000, @Sanction_BLCapital_Fina=0.0000, @Sanction_Industrial_Expo=8.0000, @Sanction_Industrial_Fina=0.0000, @Sanction_BalanceTrans_Expo=9.0000, @Sanction_BalanceTrans_Fina=9.0000, @Oppor_SolarPurch_Expo='7', @Oppor_SolarPurch_Type='B', @Oppor_SolarPurch_Reason='6', @Oppor_StandMachine_Expo='87', @Oppor_StandMachine_Type='B', @Oppor_StandMachine_Reason='68', @Oppor_Industrial_Expo='576', @Oppor_Industrial_Type='B', @Oppor_Industrial_Reason='65', @Oppor_LAPCapital_Exposure='65', @Oppor_LAPCapital_Type='B', @Oppor_LAPCapital_Reason='4', @Oppor_BLCapital_Expo='67', @Oppor_BLCapital_Type='B', @Oppor_BLCapital_Reason='5', @Oppor_DebtConsol_Expo='87', @Oppor_DebtConsol_Type='B', @Oppor_DebtConsol_Reason='5', @Oppor_MachineLoanBT_Expo='5', @Oppor_MachineLoanBT_Type='B', @Oppor_MachineLoanBT_Reason='67', @Oppor_PropLoanBT_Expo='6', @Oppor_PropLoanBT_Type='B', @Oppor_PropLoanBT_Reason='76', @UserId=1, @NameOfManufacturer='', @UpFrontMargin='', @DefMargin='', @DefMargin_FromMonth='', @DefMargin_ToMonth='', @NetTenure='', @Payment_DisbursementTerms='', @PersonalGuarantee='Value bottle|', @With1SPDC='No|', @CorporateGuarantee='Infofit pvt ltd|', @WithSPDC='Yes|', @SPDCNumber='Half-Yearly (All)|', @SanctionConditions='', @SanctionLetterConditions='', @DisbursementConditions='Po before sanction|', @Rejection_Reasons_Basic=NULL, @Rejection_Reasons_Security_Related=NULL, @Rejection_Reasons_Financials_Banking_Related=NULL, @Rejection_Reasons_Business_Related=NULL, @Rejection_Reasons_Others=NULL, @modelid='', @suppilerid='', @TXN_IDS='', @Hold_Remarks=NULL, @Drop='1'
select @p11


Select Create_Date, *	From Txn_CoreDecisionForm_Details Where lead_id = 90392 --Default (getdate())
Select Create_UserId, Create_Date, * From Txn_CoreDecision_Details Where lead_id = 90392 --Default (getdate())


Select top 1 Create_Date, * From Txn_PersonalGuarantee_Details	 Where lead_id = 90392 --Default (getdate())
Select top 1 Create_Date, * From Txn_CorporateGuarantee_Details Where lead_id = 90392 --Default (getdate())
Select top 1 Create_Date, * From Txn_SanctionConditions_Details Where lead_id = 90392 --Default (getdate())
Select top 1 Create_Date, * From Txn_SanctionLetterConditions_Details Where lead_id = 90392 --Default (getdate())
Select top 1 Create_Date, * From Txn_DisbursementConditions_Details Where lead_id = 90392 --Default (getdate())

Select top 1 Hold_Date, * From Txn_CoreDecisionForm_Hold --in query getdate()
--Select top 1 * From MAST_LEAD_STAGES_INFO	--in query getdate()


----Profile For Core Decission Fetch (LeadID = 90392)
exec Usp_CoreDecisionForm_info @Filtertext='90392', @Flag='L'

USE EFL_LIVE

exec Usp_CoreDecisionForm_info		@Filtertext='%96905', @Flag='L'
exec Usp_CoreDecisionForm_info		@Flag='P'	, 	@Lead_ID='82204'	--Person Guarantee 
exec Usp_CoreDecisionForm_info		@FLAG='V'	, 	@Lead_ID='89489'	--Vehicle Plant Matchinary Grid
exec Usp_CoreDecisionForm_info_Back_up @Flag='C', 	@Lead_ID='82204'	--Corporate Guarantee 
exec Usp_CoreDecisionForm_info_Back_up @Flag='AG', 	@Lead_ID='82204'	--Additional Guarantee 
exec Usp_CoreDecisionForm_info		@Flag='SD'	, 	@Lead_ID='82204'	--Additional Sanction Conditions
exec Usp_CoreDecisionForm_info		@Flag='Z'	, 	@Lead_ID='82204'	--Special Condition
exec Usp_CoreDecisionForm_info		@Flag='DI'	, 	@Lead_ID='82204'	--Condition Disbursment
exec Usp_CoreDecisionForm_info		@Flag='SL'	, 	@Lead_ID='82204'	--Sanction Letter
exec Usp_CoreDecisionForm_info		@FLAG='F'	, 	@Lead_ID='82204'	--Full Grid Data Opportunity
exec Usp_CoreDecisionForm_info		@FLAG='M'	, 	@Lead_ID='82204'	--
exec Usp_CoreDecisionForm_info		@FLAG='HH'	, 	@Lead_ID='82204'	--
exec Usp_CoreDecisionForm_info		@Flag='CD'	, 	@Lead_ID='82204'	--Land & Building


USE Pre_Live_EFL_2


exec Usp_CoreDecisionForm_info		@FLAG='V'	, 	@Lead_ID='89489'	--Vehicle Plant Matchinary Grid

exec Usp_CoreDecisionForm_info @Flag='CD',@Lead_ID='68297'

exec Usp_CoreDecisionForm_info @FLAG='V',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Flag='P',@Lead_ID='68297'

exec Usp_CoreDecisionForm_info @Flag='C',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info_Back_up @Flag='AG',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Flag='SD',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Flag='SL',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Flag='DI',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Flag='Z',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Lead_ID='68297',@FLAG='F'
exec Usp_CoreDecisionForm_info @Flag='SL',@Lead_ID='68297'
exec Usp_CoreDecisionForm_info @Lead_ID='68297',@FLAG='HH'
exec Usp_CoreDecisionForm_info @Lead_ID='92064',@FLAG='M'


exec Usp_CoreDecisionForm_info @Flag='CD',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @FLAG='V',@Lead_ID='92064'

exec Usp_CoreDecisionForm_info @Flag='P',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Flag='C',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info_Back_up @Flag='AG',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Flag='SD',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Flag='SL',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Flag='DI',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Flag='Z',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Lead_ID='68297',@FLAG='F'
exec Usp_CoreDecisionForm_info @Flag='SL',@Lead_ID='92064'
exec Usp_CoreDecisionForm_info @Lead_ID='92064',@FLAG='HH'
exec Usp_CoreDecisionForm_info @Lead_ID='92064',@FLAG='M'

USE EFL_Live

exec Usp_CoreDecisionForm_info_Back_up @Flag='AG',@Lead_ID='96434'
SELECT * FROM Txn_AdditionGuarantee_Details(Nolock) 


--------------------------------=====================================================================

--EEL Deccission

declare @p3 varchar(max)
set @p3=NULL
exec [Usp_Mast_SanctionMitigates] @UserId=196, @LanNo='90393 ', @Msg=@p3 output, @Flag='I', @Queryraised='1', @Lead_id=90393, @filename='~_Images_Nophoto_img(1)__01-08-2025_16-11-48_0.jpg', @filepath='../ScanDoc/Uploads/~_Images_Nophoto_img(1)__01-08-2025_16-11-48_0.jpg', @Amount='500000', @Eligibleamount='87666', @Roi='24', @tenure='60', @Foir='45', @Ltv='32', @decision='1', @Emi='5678', @scanction='ok', @decisionone='3', @mitigates='0', @Reject='', @Remarks='okkk', @Condition='3|', @Description='ok|', @Txn_ID='|', @Applied_amount='786687'
select @p3


declare @p3 varchar(max)
set @p3='Case Approved And Moved To CAM Generation'
exec [Usp_Mast_SanctionMitigates] @UserId=196, @LanNo='90393 ', @Msg=@p3 output, @Flag='I', @Queryraised='1', @Lead_id=90393, @filename='~_Images_Nophoto_img(1)__01-08-2025_16-11-48_0.jpg', @filepath='../ScanDoc/Uploads/~_Images_Nophoto_img(1)__01-08-2025_16-11-48_0.jpg', @Amount='500000', @Eligibleamount='87666', @Roi='24', @tenure='60', @Foir='45', @Ltv='32', @decision='1', @Emi='5678', @scanction='ok', @decisionone='3', @mitigates='0', @Reject='', @Remarks='okkk', @Condition='3|', @Description='ok|', @Txn_ID='|', @Applied_amount='786687'
select @p3


exec Usp_Mast_SanctionMitigates @Flag='S'
exec Usp_Mast_SanctionMitigates @Flag='R'
exec Usp_Mast_SanctionMitigates @Lead_Id='90393', @Flag='A'
exec [Usp_Mast_SanctionMitigates] @Lead_Id=90393, @flag='J'
exec Usp_Mast_SanctionMitigates @Flag='Z', @Lead_ID='90393 '



Select LastModifiedDate, * From Mast_save_Sanction_Mitigates WHERE PotentialNo = 90393 --Getdate() in query
Select Timestamp, * From Mast_ImageUpload_S3_info WHERE PotentialNo = 90393
Select * From Mast_Condition_Details WHERE PotentialNo = 90393
Select * From Mast_save_Mitigates_Grid_Data WHERE Lead_ID = 90393


-------------------==========
SELECT GETDATE() AS ServerLocalDateTime, 
 SYSDATETIME() AS ServerLocalDateTime_HighPrecision, 
 GETUTCDATE() AS ServerUTCDateTime, 
 SYSUTCDATETIME() AS ServerUTCDateTime_HighPrecision;

SELECT CURRENT_TIMEZONE() AS ServerTimeZoneName;

-------------------==========
DECLARE @offset INT;
DECLARE @offsetHours INT, @offsetMinutes INT;

-- Get difference between server local time and UTC
SET @offset = DATEDIFF(MINUTE, GETUTCDATE(), GETDATE());
SET @offsetHours = @offset / 60;
SET @offsetMinutes = @offset % 60;

SELECT @offset AS OffsetInMinutes, FORMATMESSAGE('UTC %+02d:%02d', @offsetHours, ABS(@offsetMinutes)) AS UTC_Offset;



----------------------------EEL INCOME AND EXPENSES====================================================


----------------------Salaried
declare @p119 varchar(max)
set @p119='Saved Successfully!'
exec [usp_EEL_income_expenses_save_info] 
@Lan_no='21365', @Customer_id=63387, @Flag='ISO', @User_Id=612, @GridName='1', @Occupation_Code='1', @Employer_name='name', @Nature_of_business=1, @Industry='1', @sub_Industry='1610', @Company_type='1', @Department_name='department', @Designation='senior 
manager', @Employment_status='2', @Years_in_job=2, @Years_in_month=1, @TWY_in_years=1, @TWY_in_months=2, @Remarks='ok', @Salary_income='200000', @Industry2=NULL, @Deductions='20000', @transportation='4000', @Other_expenses='12000', @outcome='40000', @net_income='45000000', @Occupation_Code2=NULL, @Constitution2=NULL, @nature_of_business2=0, @Sub_industry2=NULL, @Years_in_job2=0, @Years_in_month2=0, @TWE_years2=0, @TWE_months2=0, @remarks2=NULL, @Monthly_turnover2=NULL, @Current_stock_value2=NULL, @Clients_ref_name2=NULL, @clients_ref_number2=NULL, @Per_day_footfall2=NULL, @Net_margin2=NULL, @reciepts2=NULL, @deductions2=NULL, @rent2=NULL, @Salary2=NULL, @PDTL2=NULL, @other2=NULL, @outcome2=NULL, @net_income2=NULL, @Occupation_Code3=NULL, @Organization_name3=NULL, @nature_of_profession3=0, @Other_employeer_name=NULL, @Industry3=NULL, @Sub_industry3=NULL, @Years_in_corporation3=NULL, @Years_in_profession3=0, @Years_in_job3=0, @Years_in_months3=0, @TWE_in_years3=0, @TWE_in_months3=0, @Remarks3=NULL, @Monthly_turnover3=NULL, @Current_stock_value3=NULL, @Clients_ref_name3=NULL, @clients_ref_number3=NULL, @Per_day_footfall3=NULL, @Net_margin3=NULL, @reciepts3=NULL, @deductions3=NULL, @rent3=NULL, @Salary3=NULL, @PDTL3=NULL, @other3=NULL, @outcome3=NULL, @net_income3=NULL, @Occupation_Code4=NULL, @Organization_name4=0, @employment_location4=NULL, @gross_yearly_income4=0, @twe_years4=0, @twe_months4=0, @remarks4=NULL, @Monthly_turnover4=NULL, @Current_stock_value4=NULL, @Client_reference_name4=NULL, @Per_day_footfall4=NULL, @Net_margin4=NULL, @txtreceipts4=NULL, @txtdeductions4=NULL, @txtrent4=NULL, @txtsalary4=NULL, @txtPDTL4=NULL, @txtother4=NULL, @txtoutcome4=NULL, @nature_of_occupation5=0, @txtnetincome4=NULL, @Occupation_Code5=NULL, @type_of_farmer5=0, @season5=NULL, @years_in_occupation5=NULL, @twe_years5=0, @twe_months5=0, @remarks5=NULL, @Monthly_turnover5=NULL, @Current_stock_value5=NULL, @Clients_ref_name5=NULL, @clients_ref_number5=NULL, @Per_day_footfall5=NULL, @Net_margin5=NULL, @reciepts5=NULL, @deductions5=NULL, @rent5=NULL, @Salary5=NULL, @PDTL5=NULL, @other5=NULL, @outcome5=NULL, @net_income5=NULL, @Msg=@p119 output, @Client_reference_number4=NULL, @Organization_name2=NULL, @Txn_Id=0, @Txn_Id1=0, @Txn_Id3=0, @Txn_Id4=0, @Txn_Id5=0, @Other_income='2000'
select @p119

--Self Professional 
declare @p119 varchar(max)
set @p119='Please view data and update'
exec [usp_EEL_income_expenses_save_info] 
@Lan_no='21364', @Customer_id=63386, @Flag='SEP', @User_Id=612, @GridName='3', @Occupation_Code=NULL, @Employer_name=NULL, @Nature_of_business=0, @Industry=NULL, @sub_Industry=NULL, @Company_type=NULL, @Department_name=NULL, @Designation=NULL, @Employment_status=NULL, @Years_in_job=0, @Years_in_month=0, @TWY_in_years=0, @TWY_in_months=0, @Remarks=NULL, @Salary_income='0', @Industry2=NULL, @Deductions='0', @transportation='0', @Other_expenses='0', @outcome='0', @net_income=NULL, @Occupation_Code2=NULL, @Constitution2=NULL, @nature_of_business2=0, @Sub_industry2=NULL, @Years_in_job2=0, @Years_in_month2=0, @TWE_years2=0, @TWE_months2=0, @remarks2=NULL, @Monthly_turnover2=NULL, @Current_stock_value2=NULL, @Clients_ref_name2=NULL, @clients_ref_number2=NULL, @Per_day_footfall2=NULL, @Net_margin2=NULL, @reciepts2=NULL, @deductions2=NULL, @rent2=NULL, @Salary2=NULL, @PDTL2=NULL, @other2=NULL, @outcome2=NULL, @net_income2=NULL, @Occupation_Code3='1', @Organization_name3='name', @nature_of_profession3=3, @Other_employeer_name='aman', @Industry3='6', @Sub_industry3='1180', @Years_in_corporation3='1-Aug-2025', @Years_in_profession3=12, @Years_in_job3=2, @Years_in_months3=1, @TWE_in_years3=10, @TWE_in_months3=0, @Remarks3='okk', @Monthly_turnover3='300000', @Current_stock_value3='20000', @Clients_ref_name3='name 
1', @clients_ref_number3='34567834', @Per_day_footfall3='200', @Net_margin3='40000', @reciepts3='3400', @deductions3='3240', @rent3='34643', @Salary3='435667', @PDTL3='3400', @other3='5000', @outcome3='2000', @net_income3='50000', @Occupation_Code4=NULL, @Organization_name4=0, @employment_location4=NULL, @gross_yearly_income4=0, @twe_years4=0, @twe_months4=0, @remarks4=NULL, @Monthly_turnover4=NULL, @Current_stock_value4=NULL, @Client_reference_name4=NULL, @Per_day_footfall4=NULL, @Net_margin4=NULL, @txtreceipts4=NULL, @txtdeductions4=NULL, @txtrent4=NULL, @txtsalary4=NULL, @txtPDTL4=NULL, @txtother4=NULL, @txtoutcome4=NULL, @nature_of_occupation5=0, @txtnetincome4=NULL, @Occupation_Code5=NULL, @type_of_farmer5=0, @season5=NULL, @years_in_occupation5=NULL, @twe_years5=0, @twe_months5=0, @remarks5=NULL, @Monthly_turnover5=NULL, @Current_stock_value5=NULL, @Clients_ref_name5=NULL, @clients_ref_number5=NULL, @Per_day_footfall5=NULL, @Net_margin5=NULL, @reciepts5=NULL, @deductions5=NULL, @rent5=NULL, @Salary5=NULL, @PDTL5=NULL, @other5=NULL, @outcome5=NULL, @net_income5=NULL, @Msg=@p119 output, @Client_reference_number4=NULL, @Organization_name2=NULL, @Txn_Id=0, @Txn_Id1=0, @Txn_Id3=0, @Txn_Id4=0, @Txn_Id5=0, @Other_income='0'
select @p119


declare @p119 varchar(max)
set @p119='saved Successfully'
exec [usp_EEL_income_expenses_save_info] 
@Lan_no='21364', @Customer_id=63386, @Flag='OTH', @User_Id=612, @GridName='4', @Occupation_Code=NULL, @Employer_name=NULL, @Nature_of_business=0, @Industry=NULL, @sub_Industry=NULL, @Company_type=NULL, @Department_name=NULL, @Designation=NULL, @Employment_status=NULL, @Years_in_job=0, @Years_in_month=0, @TWY_in_years=0, @TWY_in_months=0, @Remarks=NULL, @Salary_income='0', @Industry2=NULL, @Deductions='0', @transportation='0', @Other_expenses='0', @outcome='0', @net_income=NULL, @Occupation_Code2=NULL, @Constitution2=NULL, @nature_of_business2=0, @Sub_industry2=NULL, @Years_in_job2=0, @Years_in_month2=0, @TWE_years2=0, @TWE_months2=0, @remarks2=NULL, @Monthly_turnover2=NULL, @Current_stock_value2=NULL, @Clients_ref_name2=NULL, @clients_ref_number2=NULL, @Per_day_footfall2=NULL, @Net_margin2=NULL, @reciepts2=NULL, @deductions2=NULL, @rent2=NULL, @Salary2=NULL, @PDTL2=NULL, @other2=NULL, @outcome2=NULL, @net_income2=NULL, @Occupation_Code3=NULL, @Organization_name3=NULL, @nature_of_profession3=0, @Other_employeer_name=NULL, @Industry3=NULL, @Sub_industry3=NULL, @Years_in_corporation3=NULL, @Years_in_profession3=0, @Years_in_job3=0, @Years_in_months3=0, @TWE_in_years3=0, @TWE_in_months3=0, @Remarks3=NULL, @Monthly_turnover3=NULL, @Current_stock_value3=NULL, @Clients_ref_name3=NULL, @clients_ref_number3=NULL, @Per_day_footfall3=NULL, @Net_margin3=NULL, @reciepts3=NULL, @deductions3=NULL, @rent3=NULL, @Salary3=NULL, @PDTL3=NULL, @other3=NULL, @outcome3=NULL, @net_income3=NULL, @Occupation_Code4='1', @Organization_name4=3, @employment_location4='pune', @gross_yearly_income4=20000, @twe_years4=2, @twe_months4=3, @remarks4='okk', @Monthly_turnover4='200000', @Current_stock_value4='2000', @Client_reference_name4='aman', @Per_day_footfall4='200', @Net_margin4='40000', @txtreceipts4='3000', @txtdeductions4='5000', @txtrent4='35000', @txtsalary4='40000', @txtPDTL4='2000', @txtother4='2400', @txtoutcome4='2100', @nature_of_occupation5=0, @txtnetincome4='3400', @Occupation_Code5=NULL, @type_of_farmer5=0, @season5=NULL, @years_in_occupation5=NULL, @twe_years5=0, @twe_months5=0, @remarks5=NULL, @Monthly_turnover5=NULL, @Current_stock_value5=NULL, @Clients_ref_name5=NULL, @clients_ref_number5=NULL, @Per_day_footfall5=NULL, @Net_margin5=NULL, @reciepts5=NULL, @deductions5=NULL, @rent5=NULL, @Salary5=NULL, @PDTL5=NULL, @other5=NULL, @outcome5=NULL, @net_income5=NULL, @Msg=@p119 output, @Client_reference_number4='56754645', @Organization_name2=NULL, @Txn_Id=0, @Txn_Id1=0, @Txn_Id3=0, @Txn_Id4=0, @Txn_Id5=0, @Other_income='0'
select @p119


USE Pre_Live_EFL_2
USE EFL_Live_29052025
SELECT * FROM Txn_EEL_income_salaried WHERE Lead_id = 21364 --AND Customer_id = 63387
SELECT * FROM Txn_EEL_income_self_employed_non_professional WHERE Lan_no = 21364 --AND Customer_id = 63387
SELECT * FROM Txn_EEL_income_self_employed_professional WHERE Lan_no = 21364 --AND Customer_id = 63387
SELECT * FROM Txn_EEL_income_other_info WHERE Lan_no = 21364 --AND Customer_id = 63387
SELECT * From Txn_EEL_income_agriculture_info WHERE Lan_no = 21364 --AND Customer_id = 63387


Select Distinct * 
From sys.procedures p
JOIN syscomments C ON P.Object_ID = C.id
Where C.text Like '%FROM Txn_EEL_income_salaried%'
Order by P.Modify_date Desc



----------====================================================
-----========= Details of Borrowing
----------====================================================
USE Pre_live_EFL_2


exec usp_Margin_Money_filter_info @FlterText='%',@Flag='E',@UserID='3' ;

exec usp_Margin_Money_filter_info @FlterText='%',@Flag='E',@UserID='612'
exec Usp_Mast_Product_Info @Prefix='%',@Flag='LTYS ',@Lead_id=10086
exec [Usp_Borrowing_details_Grid] @FLAG='S',@lead_id='10086',@Customer_id='34881' ;

exec usp_Mast_IFSCCode_Info @prefix='%',@Flag='M'

declare @p3 varchar(max)
set @p3='Updated Successfully'
exec Usp_Borrowing_details_Save @Flag='I',@MDTI_USERID=612,@Msg=@p3 output,@lead_id=10086,@SourceSystem=1,@LiabilityType='Loans',@loantype_new=2,@InstitutionName='3|MKF FINANCE LTD (FORMERLY KNOWN AS KESAVAYA FINANCE LTD)',@PrincipalOutstanding=1000.0000,@JointLiability='N',@JointLiabilityPercentage=0.0000,@AccountNumber='234567',@SanctionAmount=30000.0000,@EMIStartDate='2025-10-20 00:00:00',@MOB='0',@Maturity='2025-10-07 00:00:00',@InstallmentFrequency=7,@Amount=20000.0000,@ROIPercentage=8.0000,@NoofDefaultsint=1,@Considerforobligation='N',@IsBalanceTransfer='N',@ClosureAmount=4545455.0000,@EndUseofLoan='57674564',@Description='ok',@SecurityGiven='qno',@ClosureDate='2025-12-26 00:00:00',@Comments='ok',@Month='66565',@Year='2030',@EMIClearanceDateStatus='ok',@NoofBouncings='ok',@CIBIL=1,@dl6Months=2,@BankName='ok',@Customer_id=34881,@NewInternal=1,@txn_id=NULL
select @p3


USE EFL_Live_29052025


Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE proc [dbo].[Usp_Institution_Details]
(
 @TXN_ID INT=NULL, @LEAD_ID varchar(50) = null, @CUS_ID varchar(50)=NULL, @CONSTITUTION_TXN_ID int  = null,      
 @ACCOUNT_TYPE varchar(20) = null, @CIN varchar(50) = null, @DATE_OF_INCORPORATION date = null, @GROUP_NAME varchar(100) = null,      
 @GROUP_CODE varchar(100) = null, @AADHAR varchar(20) = null, @NAME varchar(100) = null, @DOB date = null, @FATHER_NAME varchar(100) = null,      
 @SPOUSE_NAME varchar(100) = null, @MOBILE_NUMBER varchar(20) = null, @ALTERNATE_NUMBER varchar(20) = null, @LAND_LINE_NUMBER varchar(20) = null,      
 @EMAIL_ID varchar(200) = null, @NATIONALTY varchar(50) = null, @TAN varchar(50) = null, @SERVICE_TAX varchar(50) = null, @REGISTRATION_NO varchar(50) = null,      
 @VAT varchar(50) = null, @SSI_NUMBER varchar(50) = null, @SSI_REASON varchar(100) = null, @CONTACT_PERSON varchar(100) = null,     
 @KEY_PERSON_NUMBER VARCHAR(20) = NULL, @DESIGNATION varchar(100) = null, @COMMUNICATION_ADDRESS varchar(20) = null,     
 @FAX VARCHAR(30) = NULL, @MIIM_AccountID varchar(50) =null, @MIIM_Branch int =null, @MIIM_Constitution int=null,     
 @MIIM_PAN varchar(50)=null, @MIIM_Company varchar(100)=null, @MIIM_SSI varchar(50)=null, @MIIM_Flagshipping varchar(50) =null,     
 @MIIM_SSI_Region varchar(50)=null, @MIIM_DateOfJoining datetime=null, @MIIM_Shop_Act varchar(50)=null, @MIIM_Inexistence varchar(50)=null,     
 @MIIM_IEC_No varchar(50)=null, @MIIM_Industry int=null, @MIIM_VatgenNo varchar(50)=null, @MIIM_SubIndType int=null, @MIIM_Service_Tax varchar(50)=null,     
 @MIIM_ClientCode varchar(50)=null, @MIIM_PartnerDate datetime =null, @MIIM_MOA datetime =null, @MIIM_AOA datetime =null, @MIIM_Website varchar(50)=null,     
 @MIIM_ClientGroupCompany varchar(50)=null, @MIIM_EmailID varchar(50)=null, @USERID int=null, @flag VARCHAR(10)=null, @MICM_AddType varchar(Max)=null,     
 @MICM_DrNo varchar(Max)=null, @MICM_BuildName varchar(Max)=null, @MICM_AreaName varchar(Max)=null, @MICM_City varchar(Max)=null, @MICM_PostalCode varchar(Max)=null,     
 @MICM_State varchar(Max)=null, @MICM_StdCode varchar(Max)=null, @MICM_LandLine varchar(Max)=null, @MICM_MobNo varchar(Max)=null,  @MIIM_Keypersion varchar(Max)=null,                  
 @MSI_Id varchar(max)=null, @MDI_Id varchar(max)=null, @PROOF_DOCUMENTS_LIST VARCHAR(8000) = NULL, @PROOF_NUMBER_LIST VARCHAR(8000) = NULL,     
 @DISTRICT_LIST VARCHAR(8000) = NULL, @UPLOAD_FILE_NAMES VARCHAR(8000) = NULL, @UPLOAD_FILE_PATHS VARCHAR(8000) = NULL, @KEY_WORD VARCHAR(100) = NULL,                  
 @KYC_Remarks varchar(max)=null, @KYC_STATUS VARCHAR(10) = NULL, @MSG VARCHAR(max) = NULL OUTPUT,                  
 @NCML_Ref_Code varchar(max)=null, @KYC_Lead varchar(max)=null, @AADHAR_AUTHENTICATED_FROM VARCHAR(10) = NULL , @MAI_GENDER VARCHAR(1) = NULL,                
 @KYC_CUST_PATH varchar(max)=null, @KYC_PROFESSION varchar(max) = NULL, @VOTER_ID varchar(max)=null, @PASSPORT_NO varchar(max)=null,                
 @PASSPORT_ISSUE_DATE varchar(max)=null, @PASSPORT_EXPIRE_DATE varchar(max)=null, @DRIVING_LIC_NO varchar(max)=null,                
 @DRIVING_LIC_VALID_DATE varchar(max)=null,@DOCUMENT_TYPE_ID  varchar(max)=null,  
 @RATION_CARD_NO varchar(max)=null,                
 @KYC_MARITAL_STATUS varchar(max)=null,                 
 @KYC_EDUCATION varchar(max)=null,                
 @KYC_pathbytes varbinary(max)=null,                
 @PROOF_ID VARCHAR(8000) = NULL, @ID_ProofNum varchar(8000)=null,@CUSTOMER_ID INT = NULL,@CIT_BIT_NO VARCHAR(MAX)=NULL,@NAME_CHECK VARCHAR(MAX)=NULL,  
 @MAI_No_Of_Years varchar(max)=null, @CHECK_NATIONAL_ID VARCHAR(MAX)=NULL,  
 @FI_RESIDENCIAL_STATUS varchar(max)=null,               
 @FI_RESIDENCIAL_STATUS_ID varchar(max)=null,                
 @Preferred_Lang_Communication varchar(max)=null,                
 @USERNAME VARCHAR(100)=NULL,                
 @ID_GRID_FILENAME VARCHAR(MAX)=NULL,                
 @ID_GRID_FILE_PATH VARCHAR(MAX)=NULL,  
@Member_Profile varchar(max)=null,                
 @First_Name varchar(max)= null,                
 @Middle_Name varchar(max)= null,                
 @Last_Name varchar(max)= null,                
 @USER_NAME VARCHAR(1000)= null,@MAIL_ID VARCHAR(100)= null,@EMPLOYEE_NAME VARCHAR(1000)= null,                
 @CUSTOMER_SEARCH_ID VARCHAR(100) = NULL ,                
 @AADHAAR_ID VARCHAR(20)= NULL,@PAN_ID VARCHAR(20)= NULL,                
 @ID_TYPE VARCHAR(MAX)=null,@ID_EXP_DATE VARCHAR(MAX)=NULL                
 ,@SCREEN varchar(max)='DELR_AUDT',@LOCATION_ID varchar(max)=null,@MOBILENO varchar(max)=null                
 ,@RBLLoanAmount varchar(max)=null,@lan varchar(max)=null,@ACCESIBLE_BRANCHES varchar(1000)=null,                
 @Bank_ID varchar(max)=null,                
 @Branch varchar(max)=null,                
 @AccountNumber varchar(max)=null,                
 @AccountType varchar(max)=null,     
 @LGBB_TXNIDST VARCHAR(MAX) =NULL,     
 @Required_Bankemp VARCHAR(MAX)=NULL,             
 @IFSCCode varchar(max)=null,                
 @Bank_Name varchar(max)=null,              
 @CP_Name  varchar(max)=null,@EMAIL_CHECK VARCHAR(MAX)=NULL,@NAME_OF_BUSINESS VARCHAR(MAX)=NULL,  
 @CP_Designation  varchar(30)=null,              
 @CP_Phone  varchar(20)=null,              
 @CP_LandLine  varchar(20)=null,              
 @WEBSITE_URL varchar(max)=null,              
 @CARD_SALES  varchar(20)=null,              
 @CASH_SALES  varchar(20)=null,              
 @GST_REGISTRATION_NO  varchar(50)=null,              
 @CALL varchar(5)=null,            
 @SMS varchar(5)=null,            
 @ModeofCommunicationEMAIL varchar(5)=null,            
 @LETTER varchar(5)=null,            
 @MODEOFCOMMUNICATION_ALL varchar(5)=null,            
 @TYPE varchar(max)=null,            
 @OCCUPIED_SINCE varchar(max)=null,            
 @AVG_MONTHLY_TURNOVER int = null,            
 @OCCUPIED_SINCE_BNK varchar(max)=null,            
 @Id INT=NULL,            
 @MCIR_Code varchar(1000)=null,            
 @Prefix varchar(max)=null,            
 @AccountHolderName varchar(max)=null ,          
 @OPENED_SINCE_BANK varchar(max)=null,          
 @ACCOUNT_HOLDER_NAME varchar(max)=null,      
 @Loan_Amt varchar(max)=null,      
 @ROI varchar(max)=null,      
 @Tenure varchar(max)=null,    
 @Install_type varchar(max)=null,          
 @Pay_mode varchar(max)=null,          
 @Int_mode varchar(max)=null ,    
 @DocName varchar(max)=null,    
 @DocUrl varchar(max)=null, @LEAD_DOCUMENTS_TXN_IDS VARCHAR(MAX) = NULL, @ASSIGNED_STATUS VARCHAR(MAX) = NULL    
 , @TCKD_TXNID varchar(max) = NULL, @TCKD_DOCUMENT_ID varchar(max) = null, @TCKD_FILEPATH varchar(4000) = null, @TCKD_SERVER_FILENAME varchar(1000) = null, @TCKD_ACTUAL_FILENAME varchar(1000) = null    
 ,@DAE_OF_BIRTH varchar(max)=null,    
 @TCKD_DESCRIPTION VARCHAR(MAX) = NULL,@PAN_CARD_NO varchar(max)=null,@CUSTOMER_NAME varchar(max)=null,@MOBILE varchar(max)=null    
 ,@COMM_ADDRESS varchar(max)=null,@DRIVING_LICENSE_NO varchar(max)=null,@OFFICE_ADDRESS varchar(max)=null    
 ,@PARTIAL_FLAG varchar(max)=null,@TYPE_ID int=null, @TENURE_IN_MONTHS INT = NULL       
 ,@FEMALE_LED varchar(max)=null,@DOCUMENT_NAME varchar(max)=null,@ADDRESS_TYPE varchar(max)=null,@KEY_PERSON_TYPY_ID varchar(max)=null    
 ,@KYC_SECTOR varchar(max)=null,@DOCUMENT_DESCRIPTION varchar(max)=null,@MAI_Address varchar(max)=null,@KEY_PERSON_NAME varchar(max)=null    
 ,@KYC_SUB_SECTOR varchar(max)=null,@Filenames varchar(max)=null,@STATE varchar(max)=null,@KEY_PERSON_EMAIL varchar(max)=null    
 ,@REGULATED varchar(max)=null,@FilePaths varchar(max)=null,@CITY varchar(max)=null,@REGULATION_TYPE varchar(max)=null    
 ,@DOCUMENT_RELATIONSHIP varchar(max)=null,@PINCODE varchar(max)=null,@KEY_PERSON_PHONE varchar(max)=null,@REGULATED_NUMBER varchar(max)=null    
 ,@NO_OF_DEPENDENTS varchar(max)=null,@CURRENT_RESI_DETAILS varchar(max)=null,@KEY_PERSON_PAN_NO varchar(max)=null,@CUS_FILE_UPLOAD varchar(max)=null    
 ,@CUS_FILE_PATH varchar(max)=null,@IS_PRIMARY varchar(max)=null  
 ,@KEY_PERSON_SMS_ALERT varchar(max)=null,@FileName varchar(max)=null    ,@IMAGEPATH varchar(max)=null,@KEY_PERSON_EMAIL_ALERT varchar(max)=null,@KEY_PERSON_REPAYMENT_REMAINDER varchar(max)=null,@ZONE varchar(max)=null    
 ,@KEY_PERSON_DELIVERY_RECEIPT varchar(max)=null,@MAI_TXNID varchar(max)=null,@MDCI_DOC_CONFIG_TXNID varchar(max)=null,@MAI_STATE varchar(max)=null    
 ,@val_Status varchar(max)=null,@CONTACT_NAME_CONTACT VARCHAR(MAX)=NULL,@CONTACT_DESIGNATION_CONTACT VARCHAR(MAX)=NULL    
 ,@CONTACT_NUMBER_CONTACT VARCHAR(MAX)=NULL,@CONTACT_EMAIL_ID_CONTACT VARCHAR(MAX)=NULL,@LGCD_TXNID VARCHAR(MAX)=NULL    
 ,@REQUIRED_CONTACT varchar(1000) = null,@CONTACT_CUSTOMER_ID int=null    
 ,@KMD_NAME VARCHAR(MAX)=NULL    
 ,@KMD_DESIGNATION VARCHAR(MAX)=NULL    
 ,@KMD_CONTACT_NUMBER VARCHAR(MAX)=NULL    
 ,@KMD_EMAIL_ID VARCHAR(MAX)=NULL    
 ,@KMD_PERSONAL_GAURANTOR VARCHAR(MAX)=NULL    
 ,@KMD_PAN VARCHAR (MAX)=NULL    
 ,@KMD_ADDRESS VARCHAR(MAX)=NULL    
 ,@KMD_DOB VARCHAR(MAX)=NULL    
 ,@KMD_AGE_CALUCULATION VARCHAR(MAX)=NULL    
 ,@LGCC_TXNID VARCHAR(MAX)=NULL    
 ,@REQUIRED_KEY_PERSON VARCHAR(MAX)=NULL    
 --,@DOCUMENT_FILE_NAME VARCHAR(MAX)=NULL    
 ,@MLUF_TXNIDTS VARCHAR(MAX)=NULL    
 ,@Required_Documents VARCHAR(MAX)=NULL    
 ,@LGAD_TXNID VARCHAR(MAX)=NULL    
 ,@REQUIRED_ADDRESS VARCHAR(MAX)=NULL    
 ,@Document_idKYC VARCHAR(MAX)=NULL    
 ,@AllDocid VARCHAR(MAX)=NULL    
 ,@Docid VARCHAR(MAX)=NULL    
 ,@CONTACT_Primary_email VARCHAR(MAX)=NULL    
 ,@KMD_PRIMARY_EMAIL VARCHAR(MAX)=NULL    
    ,@LB_LENDERNAME VARCHAR(MAX)=NULL,@LB_FACILITYTYPE VARCHAR(MAX)=NULL    
    ,@LB_SANCTIONED_DATE VARCHAR(MAX)=NULL,@LB_SANCTIONED_AMOUNT VARCHAR(MAX)=NULL    
    ,@LB_AVAILAMOUNT VARCHAR(MAX)=NULL,@LB_OUTSTANDINGAMOUNT VARCHAR(MAX)=NULL    
 ,@LB_ROI VARCHAR(MAX)=NULL,@LB_PF VARCHAR(MAX)=NULL    
 ,@LB_TENURE VARCHAR(MAX)=NULL,@LB_SECURITY VARCHAR(MAX)=NULL    
 ,@LB_EMI_AMOUNT VARCHAR(MAX)=NULL,@LB_TYPE_OF_LENDER VARCHAR(MAX)=NULL    
 ,@LEND_TXNID VARCHAR(MAX)=NULL,@REQUIRED_LENDER VARCHAR(MAX)=NULL    
 ,@SH_SHARE_HOLDER_NAME VARCHAR(MAX)=NULL    
    ,@SH_AGE_OF_HOLDING VARCHAR(MAX)=NULL,@SH_NUMBER_OF_SHARES VARCHAR(MAX)=NULL    
    ,@SH_AMOUNT_INVESTED VARCHAR(MAX)=NULL,@SH_TYPE_OF_SHARES VARCHAR(MAX)=NULL,@SH_PROFILE_OF_SHARE VARCHAR(MAX)=NULL    
    ,@LESH_TXNID  VARCHAR(MAX)=NULL,@REQUIRED_SHARE VARCHAR(MAX)=NULL    
    ,@KMD_Profile_dec VARCHAR(MAX)=NULL,@KMD_CLINET_docName VARCHAR(MAX)=NULL,@KMD_CLIENT_docUrl VARCHAR(MAX)=NULL    
     ,@KMD_CONTACT_NAME_MS VARCHAR(MAX)=NULL,@KMD_CONTACT_DESIGNATION_MS VARCHAR(MAX)=NULL,@KMD_CONTACT_NUMBER_MS VARCHAR(MAX)=NULL    
    ,@KMD_CONTACT_EMAIL_ID_MS VARCHAR(MAX)=NULL,@KMD_GUARANTOR_MS VARCHAR(MAX)=NULL,@KMD_PAN_MS VARCHAR(MAX)=NULL,@KMD_ADDRESS_MS VARCHAR(MAX)=NULL    
    ,@KMD_DOB_MS VARCHAR(MAX)=NULL,@KMD_AGE_CALUCULATION_MS VARCHAR(MAX)=NULL,@KMD_PRIMARY_EMAIL_MS VARCHAR(MAX)=NULL    
    ,@KMD_Profile_dec_MS VARCHAR(MAX)=NULL,@KMD_docName_ma VARCHAR(MAX)=NULL,@KMD_docUrl_ma VARCHAR(MAX)=NULL    
    ,@LMMM_TXNID VARCHAR(MAX)=NULL,@REQUIRED_KEY_MANAGERE VARCHAR(MAX)=NULL,@NACH_BANK VARCHAR(MAX)=NULL,@isPrimary_BANK VARCHAR(MAX)=NULL,@BRANCH_ADDRES VARCHAR(MAX)=NULL    
    ,@docName_bank VARCHAR(MAX)=NULL,@docUrl_bank VARCHAR(MAX)=NULL,@SH_DOC_NAME VARCHAR(MAX)=NULL,@SH_DOC_URL VARCHAR(MAX)=NULL    
    ,@LB_DOC_NAME VARCHAR(MAX)=NULL,@LB_DOC_URL VARCHAR(MAX)=NULL   
    --RICB_Fields  
    ,@Branch_Office_Id int=null  
    ,@RICB_Date varchar(20)=null  
    ,@Customer_Type_Id int=null  
    ,@Con_Name VARCHAR(200)=NULL  
    ,@Con_Date_of_Birth VARCHAR(20)=NULL  
    ,@Con_Occupation VARCHAR(200)=NULL  
    ,@Con_Sex VARCHAR(20)=NULL  
    ,@Con_Mobile_No VARCHAR(20)=NULL  
    ,@Con_Telephone_No VARCHAR(20)=NULL  
    ,@Con_Fax_No VARCHAR(50)=NULL  
    ,@Con_Email_Address VARCHAR(50)=NULL  
,@Con_Nationality_Id INT=null  
    ,@Con_Nationality_By_Id VARCHAR(200)=NULL  
    ,@Com_Name_of_the_Business VARCHAR(200)=NULL  
 ,@RICB_Adhar_No VARCHAR(200)=NULL  
    ,@Com_CIT_BIT_No VARCHAR(200)=NULL  
 ,@Required_pan VARCHAR(200)=NULL
 ,@rq_pan varchar(100)=null
    ,@Com_Licence_No VARCHAR(200)=NULL  
    ,@Com_Date_of_Incorporation VARCHAR(20)=NULL  
    ,@Com_validity VARCHAR(200)=NULL  
    ,@Com_Nature_of_Business VARCHAR(200)=NULL  
    ,@Com_Location VARCHAR(200)=NULL  
    ,@Com_Type_of_Business_Id int=null  
    ,@Doc_Name varchar(200)=null  
    ,@Doc_Url varchar(200)=null  
    ,@Family_Name varchar(max)=null  
    ,@Family_Relationship varchar(max)=null  
    ,@Family_Idcardno varchar(max)=null  
    ,@Family_Contactno varchar(max)=null  
    ,@Address_type_Name VARCHAR(max)=NULL  
 ,@Address_type_Id VARCHAR(max)=NULL  
 ,@Address_Mailing   VARCHAR(max)=NULL  
 ,@Address_Village_Id  VARCHAR(max)=NULL  
 ,@Address_Gewog_Id VARCHAR(max)=NULL  
 ,@Address_Dzongkhag_Id VARCHAR(max)=NULL  
 ,@Address_Drungkhag_Id VARCHAR(max)=NULL  
 ,@Address_Ownership_Type_Name  VARCHAR(max)=NULL  
 ,@Address_Ownership_Type_Id VARCHAR(max)=NULL  
 ,@Address_Country_Id VARCHAR(MAX)=NULL  
 ,@Document_Id VARCHAR(max)=null  
 ,@Document_Remarks  VARCHAR(max)=null  
 ,@Document_file_name  VARCHAR(max)=null  
 ,@Document_file_path VARCHAR(max)=null  
 ,@LOAN_TYPE INT=NULL  
 ,@PRODUCT_ID INT=NULL  
 --new  
 ,@Name_Of_Partner varchar(max)=null  
 ,@Sh_Nationality_Id VARCHAR(MAX)=NULL
 ,@CID_NO varchar(max)=null  
 ,@Share_holding_Percentage  varchar(max)=null  
 --,@Document_Name varchar(max)=null  
 ,@Document_Url varchar(max)=null  
 ,@Document_Signature_Name varchar(max)=null,  
 @Document_Signature_Url varchar(max)=null,  
 @Document_Biometric_Name varchar(max)=null  
 ,@Document_Biometric_url varchar(max)=null  
 ,@P_FEE_ID VARCHAR(MAX)=NULL,@P_FEE_DISCRIPTION VARCHAR(MAX)=NULL,@P_FEE_AMOUNT VARCHAR(MAX)=NULL,@P_FEE_PARCENTAGE VARCHAR(MAX)=NULL  
 ,@P_TIME_OF_COLLECTION_ID VARCHAR(MAX)=NULL,@P_BASED_ON_ID VARCHAR(MAX)=NULL  
 ,@RICB_Com_Organization_Type varchar(100)=null,@Family_Nationality VARCHAR(MAX)=NULL  
 ,@Employee varchar(50)=NULL  
 ,@Board_of_Directors varchar(50)=NULL  
 ,@User_Id int=null
 ,@RICB_CON_Salutation varchar(max)=null 
 ,@RICB_COM_Salutation varchar(max)=null 
 ,@CUSTOMER_ID_EXP VARCHAR(MAX)=NULL
 ,@Con_FirstName varchar(500)=null
 ,@Con_LastName varchar(500)=null
 ,@Con_MiddleName varchar(500)=null
 ,@Con_GroupId varchar(500)=null
 ,@Con_FirmName varchar(500)=null
 ,@Con_ClientPolitiallyExposed varchar(500)=null
 ,@Con_DistanceFromSany varchar(500)=null
 ,@Family_Email varchar(max)=null
 ,@Family_RelationId varchar(max)=null
 ,@Address_Pincode varchar(max)=null
 ,@Address_DistanceFromSany  varchar(max)=null
 ,@Address_Pan Varchar(max)=null
 ,@Sh_Email varchar(max)=null
 ,@Sh_Mobile varchar(max)=null
 ,@pan  varchar(50)=null
 -----------------customer new fields--------------------
,@UG_Applicant_Type int=null
,@UG_RelationShip Varchar(500)=null
,@UG_Constitution int=null
,@UG_Category int=null
,@UG_Customer_Segment int=null
,@UG_Nationality Int=null
,@UG_TAN Varchar(30)=null
,@UG_CIN varchar(100)=null
,@UG_Passport_No Varchar(30)=null
,@UG_Passport_Expiry_Date DATE=null
,@UG_Dr_Licence_No Varchar(100)=null
,@UG_Dr_Loecence_Expiry_Date DATE=null
,@UG_MotherMaidenName Varchar(500)=null
,@UG_Qualification int=null
,@UG_Marital_Status Varchar(20)=null
,@UG_Date_Of_Comencement DATE=null
,@UG_Type_of_Enterprices   INT=null
,@UG_Region INT=null
,@UG_Industry INT=null
,@UG_Sub_Industry INT=null
,@UG_CSC_Type INT=null
,@UG_LOB VARCHAR(500)=null
,@UG_Udyam_Received VARCHAR(10)=null
,@UG_Udyam_Regi_No varchar(500)=null
,@UG_Udyam_Date Date=null
,@UG_relationship_WithInst  varchar(500)=null
,@UG_typeof_relationship int=null
,@UG_yearsinbusiness varchar(500)=null
,@UG_monthsinbusiness varchar(500)=null
,@UG_Turnover varchar(500) =null
,@UG_TotalYearlyPurchaseValue varchar(500)=null
,@UG_MgmtExpInYears varchar(500)=null
,@UG_MgmtExpInMonths varchar(500)=null
,@UG_Scm_ApplicantType  varchar(500)=null
,@UG_AnchorDealID varchar(500)=null
,@Misc_Type Varchar(max)=null
,@Misc_Value Varchar(max)=null
,@Family_Relationship_New varchar(max)=null
,@Family_RelationshipWithInst varchar(max)=null
,@Address_Mailing_2 varchar(max)=null
,@Address_IsMailingAddress varchar(max)=null
,@Address_Phoneno varchar(max)=null
,@Address_MobileNo varchar(max)=null
,@Address_LandMakr varchar(max)=null
,@Address_EmailAddress varchar(max)=null
,@Applicable_sanction varchar(max)=null
,@Bank_MinimumBal VARCHAR(MAX)=NULL
,@Bank_MaximumBal VARCHAR(MAX)=NULL 
,@Bank_AverageBal VARCHAR(MAX)=NULL 
,@Bank_NoOfYearsHeld VARCHAR(MAX)=NULL  
,@Bank_ChequeReturns VARCHAR(MAX)=NULL  
,@Bank_Remarks VARCHAR(MAX)=NULL
,@Address_gst_reg varchar(max)=null
,@ProfilerRisk Varchar(20)=Null,@CKYC_NO Varchar(20)=Null,@CKYC_DATE date=Null
,@Insurance int =null,@Customer_Branch_id int =null,@Cifno varchar(500)=null ,
@MSMEClassification char(2)=null ,@RICB_Corporate char(1)=null,
@Ind_hdnbusiness int =null,@Ind_hdnsector int =null,@Ind_hdnsubsector int =null,@New_LEi varchar(100)=null,@Full_Path varchar(max)=null,@PotentialNo varchar(max)=null,
@Com_CompanyVoterid varchar(200) =null, @screen_Flag varchar(50) = null,@GstNo  varchar(200) =null,@GstApp varchar(200) =null,@TXTDIN_No  varchar(200) =null,@Account_Limit varchar(max)=null
,@API_ID varchar(max)=null,@MAI_ID_TXN_ID varchar(max)=null
)
as
begin
DECLARE @FullName VARCHAR(MAX)=''
IF(@FLAG='FD')   
 BEGIN  
  SELECT name as Family_Name,RELATIONSHIP AS Family_Relationship ,ID_CARD_NO as Family_Idcardno
  ,CONTACT_NUMBER as Family_Contactno,NATIONALITY AS Family_Nationality,EMAIL,RELATIONSHIP_ID 
  ,RELATION_SHIP_2_NAME,RelationshipWithInst ,CUSTOMER_ID
  FROM TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO(NOLOCK) WHERE CUSTOMER_ID=@CUSTOMER_ID  
 END  
  ELSE IF(@FLAG='BAD')   
 BEGIN  
  declare @Average int
  select @Average=count(Average) from Txn_Bank_Analysis_details(nolock)
  where Customer_id=@CUSTOMER_ID and Average>0
  group by Customer_id
       SELECT Bank_ID,s.IFSCCode,Bank_Name,Branch,AccountNumber,AccountType,IS_PRIMARY,BRANCH_ADDRESS 
       ,convert(decimal(18,0),MinimumBal)MinimumBal,convert(decimal(18,0),MaximumBal)MaximumBal,convert(decimal(18,4),AA.Average)AverageBal,
    NoOfYearsHeld,ChequeReturns,Remarks ,Account_Limit
        FROM Customer_Bank_Details(NOLOCK)S
  left join 
  (
   select A.Customer_id,sum(Average)/IDS Average,A.IFSCCODE from Txn_Bank_Analysis_details(nolock)A
   left join 
   (
     select Customer_id,IFSCCODE,COUNT(*)IDS from Txn_Bank_Analysis_details(nolock)
     where Customer_id=@Customer_id and Average>0
     group by Customer_id,IFSCCODE
   )B on B.Customer_id=A.Customer_id and A.IFSCCODE=B.IFSCCODE
   where A.Customer_id=@CUSTOMER_ID
   group by A.Customer_id,IDS,A.IFSCCODE
  )AA on AA.Customer_id=S.Customer_ID  and s.IFSCCode=AA.IFSCCODE 
  WHERE s.Customer_ID=@CUSTOMER_ID 
 END  
 ----------------------------GET THE BRANCH-----------------  
  ELSE IF(@FLAG='GB')  
  BEGIN  
   SELECT MBI.MBRI_Name AS GET_BRANCH_NAME,MBI.MBRI_ID AS GET_BRANCH_ID  
       ,REPLACE(CONVERT(VARCHAR(50),dbo.Get_TransactionDt(MBI.MBRI_ID),106),' ','-')AS GET_BRANCH_DATE ,MBI.MBRI_ID, MUP.UserName  UserName
    FROM Mast_User_Privileges(NOLOCK)MUP  
  INNER JOIN EMPLOYEE_INDUCTION_DETAILS (NOLOCK)EID ON EID.EII_EMP_ID=MUP.EII_EMP_ID 
    INNER JOIN Mast_Branch_Info(NOLOCK)MBI ON MBI.MBRI_ID=EID.MBRI_ID  
INNER JOIN (SELECT MBRI_ID FROM DAY_CLOSE_DETAILS(NOLOCK) WHERE DCD_FLAG='B')DCD ON DCD.MBRI_ID=MBI.MBRI_ID  
    WHERE MUP.Txn_ID=@USERID  
  END 
ELSE
IF (@FLAG = 'ST') -- state auto fill 
  Begin
   SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + DRO_NAME+'/'+CAST(DRO_CODE AS VARCHAR(30)) AS [STATE]  
   FROM MAST_DRONGKHANG_MASTER_INFO(NOLOCK) 
   WHERE (TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR DRO_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%') 
  End 
 ELSE
   IF @FLAG = 'DT' -- district auto fill  
  Begin
   SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + GEW_NAME AS [DISTRICT]  
   FROM MAST_GEWOG_MASTER_INFO(NOLOCK)   
   WHERE ((TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR GEW_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%'))  
    AND DRO_ID = @MSI_Id   
  End
  ELSE IF @FLAG = 'VL'  -- village auto fill
  Begin
   SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + VILLAGE_NAME AS  [VILLAGE]
    FROM mast_village_info(NOLOCK)   
    WHERE ((TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR VILLAGE_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%'))  
    AND GEWOG_ID = @MDI_Id 
  End     
     ELSE IF(@FLAG='TRN')
  BEGIN
   select  ''TXN_ID,''TRANCH_VALID_DATE,''TRANCH_AMOUNT,''TRANCH_REMARKS,''TRANCH_PROCESSING_FEE,''TRANCH_XIRR_VALUE,''TRANCH_FEE_PERCENTAGE
  END
   ELSE IF(@FLAG='GAT')
  BEGIN
        DECLARE @TXN_ID_ALL VARCHAR(MAX)=NULL
        SELECT @TXN_ID_ALL = COALESCE(@TXN_ID_ALL,'')+case ISNULL(@TXN_ID_ALL,'') WHEN '' THEN '' ELSE ',' END+ cast(TXN_ID as VARCHAR(MAX))   FROM MAST_ADDRESS_TYPE_MASTR_INFO(NOLOCK) WHERE ISNULL(MANDATORY,'N') ='Y' ORDER BY TXN_ID DESC
        SELECT @TXN_ID_ALL as Get_Address_Type_Idss
  END
 ELSE IF @FLAG = 'IF'             
 BEGIN                
 SELECT TOP 100 cast(IFSC.MBI_Name AS VARCHAR(30))+'/'+IFSC.IFSCCode+'/'+BM.Bank_Name+'/'+replace(IFSC.MBI_Address,',',' ')+'/'+
 cast(IFSC.MBI_Name AS VARCHAR(30))+'/'+replace(IFSC.MBI_Address,',',' ')+'/'+convert(varchar(max),IFSC.TxnID)+'/'+convert(varchar(max),IFSC.MBI_Name) AS IFSC_CODE     
 FROM Mast_IfscBank_Info(NOLOCK) IFSC JOIN Mast_Bank_MasternewInfo(NOLOCK) BM ON BM.Txn_ID=IFSC.MBI_Name     
 WHERE IFSC.IFSCCode LIKE'%'+@Prefix+'%'     
 --UNION    
 --SELECT  '0/NA' as IFSC_CODE           
 END 
 ELSE IF @FLAG = 'VD'  -- view button click in kyc entry screen     
BEGIN 
 declare @date datetime
 select @date=CURRENT_TRANSACTION_DATE from LATESTTRANSACTIONDATE where mbri_id=1
 SELECT a.TXN_ID,a.TXN_ID CUSTOMER_ID,RICB_Branch_Office,REPLACE(CONVERT(VARCHAR(50),RICB_Date,106),'_','')AS RICB_Date,RICB_Customer_Type_Id  
  ,A.RICB_CON_Name as RICB_CON_Name,REPLACE(CONVERT(VARCHAR(50),RICB_CON_Date_of_Birth,106),'_','') AS RICB_CON_Date_of_Birth,RICB_CON_Occupation  
  ,RICB_CON_Sex,RICB_CON_Mobile_No,RICB_CON_Telephone_No,RICB_CON_Fax_No,RICB_CON_Email_Address,RICB_CON_Nationality,RICB_CON_Base_On_Nationality  
  ,RICB_CON_Location,RICB_COM_Name_of_the_Business,RICB_Adhar_No,RICB_COM_CIT_BIT_No,Required_pan,rq_pan,RICB_COM_Licence_No,REPLACE(CONVERT(VARCHAR(50),RICB_COM_Date_of_Incorporation,106),'_','')AS RICB_COM_Date_of_Incorporation,RICB_COM_Validity  
  ,RICB_COM_Nature_of_Business,BUS.NOB_NAME RICB_COM_Nature_of_Business_Name,RICB_COM_Type_of_Business_Id,BOI.MBRI_Name AS Branch_Office_Name,A.KYC_CUST_PATH as Doc_Url,A.KYC_CUST_Name AS Doc_Name,  
  Document_Signature_Name,Document_Signature_Url,Document_Biometric_Name,Document_Biometric_url,RICB_Com_Organization_Type,Employee,Board_of_Directors
  ,A.RICB_CON_Salutation,A.RICB_COM_Salutation,'' MIGRATE_CUSTOMER_ID
   ,First_Name,Last_Name,Middle_Name,FirmName,GROUP_CODE,ClientPolitiallyExposed,DistanceFromSany
   ,MSG.GROUP_NAME 
   ----------new fields
 ,UG_Applicant_Type,UG_RelationShip,UG_Constitution,UG_Category,UG_Customer_Segment,UG_Nationality,UG_TAN,UG_CIN,UG_Passport_No
 ,REPLACE(CONVERT(VARCHAR(50),UG_Passport_Expiry_Date,106),' ','-') AS UG_Passport_Expiry_Date,UG_Dr_Licence_No,REPLACE(CONVERT(VARCHAR(50),UG_Dr_Loecence_Expiry_Date,106),' ','-') AS UG_Dr_Loecence_Expiry_Date,UG_MotherMaidenName 
 ,UG_Qualification,UG_Marital_Status
 ,REPLACE(CONVERT(VARCHAR(50),UG_Date_Of_Comencement,106),' ','-') AS UG_Date_Of_Comencement,UG_Type_of_Enterprices,UG_Region,UG_Industry,SEC.Sector_name UG_Industry_Name,UG_Sub_Industry,SUBS.SubSector_name  UG_Sub_Industry_Name,UG_CSC_Type,UG_LOB
 ,UG_Udyam_Received,UG_Udyam_Regi_No,REPLACE(CONVERT(VARCHAR(50),UG_Udyam_Date,106),' ','-') AS UG_Udyam_Date,UG_relationship_WithInst,UG_typeof_relationship,UG_yearsinbusiness
 ,UG_monthsinbusiness,UG_Turnover,UG_TotalYearlyPurchaseValue,UG_MgmtExpInYears,UG_MgmtExpInMonths,UG_Scm_ApplicantType
 ,UG_AnchorDealID,AADHAR
 ,ProfileRisk,CKYC_No,Replace(Convert(Varchar(50),CKYC_Date,106),' ','-') as CKYC_Date,A.Customer_Branch_Id,CB.MBRI_Name as Customer_Branch,Cif,
 MSMEClassification,RICB_Corporate
 ,REPLACE(CONVERT(VARCHAR(50),@date,106),' ','-')Trans_date
 ,A.IndBusiness,A.IndSector,A.IndSubsector,A.VoterID,SECs.Sector_name,SUBSs.SubSector_name,BUSs.NOB_NAME,A.New_LEi,''Address_gst_reg
 ,CompanyVoterID,A.GstNo,A.GstApp,A.TXTDIN_No
   FROM Mast_Account_Info(NOLOCK) A   
   LEFT JOIN Mast_Branch_Info(NOLOCK)BOI ON A.RICB_Branch_Office=BOI.MBRI_ID   
   LEFT JOIN MAST_SANY_GROUP_INFO(nolock) MSG ON MSG.TXN_ID=A.GROUP_CODE
    LEFT JOIN MAST_NATURE_OF_BUSINESS_INFO(nolock) BUS ON BUS.TXN_ID=A.RICB_COM_Nature_of_Business
  LEFT JOIN Mast_Sector_info(nolock) SEC ON SEC.txn_id=A.UG_Industry
  LEFT JOIN Mast_SubSector_info(nolock) SUBS ON SUBS.txn_id=A.UG_Sub_Industry
   LEFT JOIN MAST_NATURE_OF_BUSINESS_INFO(nolock) BUSs ON BUSs.TXN_ID=A.IndBusiness
  LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.IndSector
  LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.IndSubsector
  LEFT JOIN Mast_Branch_Info(NOLOCK)CB ON A.Customer_Branch_Id=CB .MBRI_ID   
  WHERE A.txn_id =@CUSTOMER_ID OR A.RICB_Branch_Office =@USERID  OR A.RICB_COM_CIT_BIT_No =@PAN_CARD_NO--AND A.RICB_Branch_Office IN(Select Value FROM dbo.Udf_Split(@ACCESIBLE_BRANCHES,','))  
  order by a.TXN_ID desc  --AND ISNULL(KYC_STATUS ,'N') in ('S','N')  
 --END  
 END   
 ELSE IF @FLAG = 'CU' -- Customer info   
BEGIN  
 --IF ISNULL(@USERID , '') != ''    
 -- SELECT @ACCESIBLE_BRANCHES = MBRI_ID FROM  MAST_USER_PRIVILEGES (NOLOCK) WHERE TXN_ID = @USERID    
 --ELSE    
 -- SELECT @ACCESIBLE_BRANCHES = CAST(MBRI_ID AS VARCHAR(10)) + ','+ @ACCESIBLE_BRANCHES FROM MAST_BRANCH_INFO (NOLOCK)  
 select DISTINCT top(50)RIGHT(CAST(TXN_ID AS VARCHAR(500)),500) + '/' + ISNULL( CASE WHEN a.NAME='' THEN a.First_Name ELSE a.NAME END,'') +      
  '/' +convert(varchar(max),isnull(a.AADHAR,''))+ '/' +ISNULL(MCI_INDIVIDUALPAN,'')+ '/' +isnull(ISNULL(A.RICB_CON_Mobile_No,a.MOBILE_NUMBER),'') +'/'+
  ISNULL(CONVERT(VARCHAR,a.RICB_CON_Email_Address),'')+'/'+  
  CONVERT(VARCHAR,ISNULL(a.RICB_Customer_Type_Id,''))+ '/'+convert( VARCHAR(max),isnull(A.CUSTOMER_ID,'0')) +'/'+isnull(ISNULL(A.RICB_CON_Fax_No,a.RICB_COM_CIT_BIT_No) ,'')
  +'/'+ CONVERT(VARCHAR,ISNULL('0',''))  + '/' + ISNULL(a.Key_person, '')
  AS [CUSTOMERINFO]    
 FROM Mast_Account_Info(nolock) a 
 WHERE (convert(varchar(max),TXN_ID) LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%') 
--join 
--(
--  SELECT Value FROM dbo.Udf_Split(@ACCESIBLE_BRANCHES,',')
--) AA on AA.Value=A.RICB_Branch_Office
-- --LEFT LOOP  JOIN customer_info_view b on a.TXN_ID = b.Customer_Id               
-- ----left outer join Mast_Management_Info b on a.TXN_ID = b.Customer_Id                
-- where /*b.Customer_Id is null and */ a.KYC_STATUS = 'A' 
--and ((TXN_ID LIKE '' + ISNULL(@KEY_WORD, '') + '%' OR a.NAME LIKE '' + ISNULL(@KEY_WORD, '') + '%' OR RICB_COM_Licence_No LIKE '' + ISNULL(@KEY_WORD, '') + '%'
--  OR RICB_COM_CIT_BIT_No LIKE '' + ISNULL(@KEY_WORD, '') + '%'))    
-- AND a.CUSTOMER_ID IS NOT NULL --AND a.RICB_Branch_Office IN()  
END      
  ELSE if(@flag='SD')  --customer insert  
 BEGIN  
if( @Customer_Type_Id=2)
begin
if  ( /*isnull(@rq_pan,'')=''*/isnull(@Com_CIT_BIT_No,'')='' and @Required_pan='Y')
BEGIN
  set @MSG='Please Enter pan number' 
   SELECT @MSG
  RETURN
  end
  end
--if  (@Cifno='')
--BEGIN
--  set @MSG='Please Enter Cif number' 
--   SELECT @MSG
--  RETURN
--  end 
--Commented By Nanajee on 03012025
--if exists (
--select 'A'  from Mast_Account_Info(nolock) 
--where isnull(PanNo,RICB_COM_CIT_BIT_No)=CASE WHEN isnull(@pan,@Com_CIT_BIT_No)=''THEN '...1' ELSE isnull(@pan,@Com_CIT_BIT_No) END and CIF<>@Cifno)
--BEGIN
--DECLARE @AN VARCHAR(500)
-- SELECT @AN='Enter correct CIF Number ' +CONVERT(VARCHAR(MAX),CIF)+' for this PAN Number' 
--from Mast_Account_Info(nolock) WHERE  isnull(PanNo,RICB_COM_CIT_BIT_No)=isnull(@pan,@Com_CIT_BIT_No)
--  set @MSG=  @AN
--   SELECT @MSG
--  RETURN
-- END
--Commented By Nanajee on 03012025
 --Commented By Nanajee on 02012025
--if exists (
--select 'A'  from Mast_Account_Info(nolock) 
--where isnull(PanNo,RICB_COM_CIT_BIT_No)<>@pan  and CIF=@Cifno)
--BEGIN
--DECLARE @AND VARCHAR(500)
--SELECT @AND ='Enter correct PAN Number ' +CONVERT(VARCHAR(MAX), isnull(PanNo,RICB_COM_CIT_BIT_No))+' for this CIF Number' from Mast_Account_Info(nolock) WHERE CIF =@Cifno
--  set @MSG=  @AND
--  --set @MSG='Please enter correct PAN Number '+@Cifno +' for this CIF Number'
--   SELECT @MSG
--  RETURN
-- END
--Commented By Nanajee on 02012025
    --set @Branch_Office_Id=(select max(mbri_id) from Mast_Branch_Info(nolock));
    set @FullName = @Con_FirstName+' '+@Con_MiddleName+' '+@Con_LastName;
     INSERT INTO Mast_Account_Info(NAME,LEAD_ID,MOBILE_NUMBER,RICB_Branch_Office,RICB_Date,RICB_Customer_Type_Id,RICB_CON_Name,RICB_CON_Date_of_Birth
  ,RICB_CON_Occupation,RICB_CON_Sex  
   ,RICB_CON_Mobile_No,RICB_CON_Telephone_No,RICB_CON_Fax_No,RICB_CON_Email_Address,RICB_CON_Nationality,RICB_CON_Base_On_Nationality  
    ,RICB_COM_Name_of_the_Business,RICB_Adhar_No,RICB_COM_CIT_BIT_No,Required_pan,rq_pan,RICB_COM_Licence_No,RICB_COM_Date_of_Incorporation,RICB_COM_Validity,RICB_COM_Nature_of_Business,RICB_CON_Location,RICB_COM_Type_of_Business_Id  
    ,KYC_CUST_PATH,KYC_CUST_Name,KYC_STATUS,Document_Signature_Name,Document_Signature_Url,Document_Biometric_Name,Document_Biometric_url  
    ,RICB_Com_Organization_Type,Employee,Board_of_Directors,UserId,RICB_CON_Salutation,RICB_COM_Salutation
    ,First_Name,Last_Name,Middle_Name,FirmName,GROUP_CODE,ClientPolitiallyExposed,DistanceFromSany,AADHAR ,MCI_Owner,MCI_Branch,MCI_Zone,LastModifiedUserId,PanNo  
 ,UG_Applicant_Type,UG_RelationShip,UG_Constitution,UG_Category,UG_Customer_Segment,UG_Nationality,UG_TAN,UG_CIN,UG_Passport_No
 ,UG_Passport_Expiry_Date,UG_Dr_Licence_No,UG_Dr_Loecence_Expiry_Date,UG_MotherMaidenName,UG_Qualification,UG_Marital_Status
 ,UG_Date_Of_Comencement,UG_Type_of_Enterprices,UG_Region,UG_Industry,UG_Sub_Industry,UG_CSC_Type,UG_LOB
 ,UG_Udyam_Received,UG_Udyam_Regi_No,UG_Udyam_Date,UG_relationship_WithInst,UG_typeof_relationship,UG_yearsinbusiness
 ,UG_monthsinbusiness,UG_Turnover,UG_TotalYearlyPurchaseValue,UG_MgmtExpInYears,UG_MgmtExpInMonths,UG_Scm_ApplicantType
 ,UG_AnchorDealID,ProfileRisk,CKYC_No,CKYC_Date,Customer_Branch_Id,CIF,MSMEClassification,RICB_Corporate,IndBusiness,IndSector,IndSubsector,VoterID,New_LEi,
 CompanyVoterID,GstNo,GstApp,TXTDIN_No)
    VALUES(CASE WHEN @Customer_Type_Id=1 THEN @FullName WHEN @Customer_Type_Id=2 THEN @Com_Name_of_the_Business ELSE '' END,
 0,0,@Branch_Office_Id,/*@RICB_Date*/getdate(),@Customer_Type_Id,@FullName,@Con_Date_of_Birth,@Con_Occupation,@Con_Sex  
          ,@Con_Mobile_No,@Con_Telephone_No,/*@Con_Fax_No*/@pan,@Con_Email_Address,@Con_Nationality_Id,@Con_Nationality_By_Id  
          ,@Com_Name_of_the_Business,@RICB_Adhar_No,@Com_CIT_BIT_No,@Required_pan,@rq_pan,@Com_Licence_No,@Com_Date_of_Incorporation,@Com_validity,@Com_Nature_of_Business,@Com_Location,@Com_Type_of_Business_Id  
          ,@Doc_Url,@Doc_Name,'A',@Document_Signature_Name,@Document_Signature_Url,@Document_Biometric_Name,@Document_Biometric_url  
          ,@RICB_Com_Organization_Type,@Employee,@Board_of_Directors,@User_Id,@RICB_CON_Salutation,@RICB_COM_Salutation
          ,@Con_FirstName,@Con_LastName,@Con_MiddleName,@Con_FirmName,@Con_GroupId,@Con_ClientPolitiallyExposed,@Con_DistanceFromSany,@Con_Fax_No,1,@Branch_Office_Id,0,@User_Id,@pan  
  ,@UG_Applicant_Type,@UG_RelationShip,@UG_Constitution,@UG_Category,@UG_Customer_Segment,@UG_Nationality,@UG_TAN,@UG_CIN,@UG_Passport_No
  ,@UG_Passport_Expiry_Date,@UG_Dr_Licence_No,@UG_Dr_Loecence_Expiry_Date,@UG_MotherMaidenName,@UG_Qualification,@UG_Marital_Status
  ,@UG_Date_Of_Comencement,@UG_Type_of_Enterprices,@UG_Region,@UG_Industry,@UG_Sub_Industry,@UG_CSC_Type,@UG_LOB
  ,@UG_Udyam_Received,@UG_Udyam_Regi_No,@UG_Udyam_Date,@UG_relationship_WithInst,@UG_typeof_relationship,@UG_yearsinbusiness
  ,@UG_monthsinbusiness,@UG_Turnover,@UG_TotalYearlyPurchaseValue,@UG_MgmtExpInYears,@UG_MgmtExpInMonths,@UG_Scm_ApplicantType
  ,@UG_AnchorDealID,@ProfilerRisk,@CKYC_NO,@CKYC_DATE,@Customer_Branch_id,@Cifno,@MSMEClassification,@RICB_Corporate,@Ind_hdnbusiness,@Ind_hdnsector
  ,@Ind_hdnsubsector,@Voter_id,@New_LEi,@Com_CompanyVoterid,@GstNo,@GstApp,@TXTDIN_No)
        SET @CUSTOMER_ID = SCOPE_IDENTITY()  
   declare @IncreID int=0
   select @IncreID=Isnull(max(txn_id),0) from Mast_Api_Cif_Generation(nolock) 
  insert into Mast_Api_Cif_Generation(Txn_LogId,CifNo,Type)
   Select Txn_id,'EFL'+convert(varchar,GETDATE(),112)+dbo.Get_Zero(11-Len(Sno))+Convert(Varchar,Sno),'F'
   From
   (
   Select Txn_id,ROW_NUMBER()Over(Order By Txn_id)+@IncreID Sno From Mast_Account_Info(Nolock)  
   where txn_id=@CUSTOMER_ID and  len(CIF)=0
   ) A Order By Txn_id
  Select @Cifno='EFL'+convert(varchar,GETDATE(),112)+dbo.Get_Zero(11-Len(Sno))+Convert(Varchar,Sno)
  From
  (
   Select Txn_id,ROW_NUMBER()Over(Order By Txn_id)+@IncreID Sno From Mast_Account_Info(Nolock)  
   where txn_id=@CUSTOMER_ID and len(CIF)=0
  ) A Order By Txn_id
 update mast_account_info set CIF=@Cifno where txn_id=@CUSTOMER_ID
    UPDATE MAI  
SET  MAI.CUSTOMER_ID = MAI.TXN_ID  
    FROM Mast_Account_Info MAI   
    WHERE MAI.TXN_ID = @CUSTOMER_ID 
   --alter table TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO add  VARCHAR(MAX),RelationshipWithInst VARCHAR(MAX)
--Details of family members  
    INSERT INTO TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO(customer_Id,NAME,RELATIONSHIP,ID_CARD_NO,CONTACT_NUMBER
    ,NATIONALITY,CREATED_BY,CREATED_ON,Email,Relationship_Id,RELATION_SHIP_2_NAME,RelationshipWithInst)  
    SELECT @CUSTOMER_ID,a.Value,b.Value,c.Value,d.Value,E.Value,@User_Id,GETDATE(),f.Value,g.value,H.Value,I.Value
     FROM dbo.Udf_Split(@Family_Name,'|')A  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Relationship,'|')B ON a.Id=b.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Idcardno,'|')C ON a.Id=c.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@family_Contactno,'|')D ON a.Id=d.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Nationality,'|')E ON a.Id=e.Id   
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Email,'|')F ON a.Id=F.Id 
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_RelationId,'|')G ON a.Id=G.Id    
  LEFT LOOP  JOIN dbo.Udf_Split(@Family_Relationship_New,'|')H ON a.Id=H.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_RelationshipWithInst,'|')I ON a.Id=I.Id   
    --address data  
    INSERT INTO Mast_Address_Info(CUSTOMER_ID
    ,Address_Type_Name,Address_Type_Id,Mailing_Address,Village_Id,Gewog_Id,Dzongkhag_Id  
    ,Drungkhag_Id,Ownership_Type_Name,Ownership_Type_Id,Country_Id,UserId,ModifiedDate,LastModifiedUserId,LastModifiedDate,Pincode,DistanceFromSany,GST_NUMBER,pan
    ,Mailing_2,IsMailingAddress,Phoneno,MobileNo,LandMakr,EmailAddress,Applicable_sanction,Address_gst_reg)  
    SELECT @CUSTOMER_ID,a.Value,b.Value,c.Value,F.Value,e.Value,f.Value,g.Value,h.Value,i.Value,j.Value,@User_Id,GETDATE(),@User_Id ,getdate(),k.Value,l.Value,d.Value,m.Value 
     ,N.Value,O.Value,P.Value,Q.Value,R.Value,S.Value,T.value,u.value
     FROM dbo.Udf_Split(@Address_type_Name,'|')A  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_type_Id,'|')B ON a.Id=b.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Mailing,'|')C ON a.Id=c.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Village_Id,'|')D ON a.Id=d.Id   
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Gewog_Id,'|')e ON a.Id=e.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Dzongkhag_Id,'|')f ON a.Id=f.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Drungkhag_Id,'|')g ON a.Id=g.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Ownership_Type_Name,'|')h ON a.Id=h.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Ownership_Type_Id,'|')i ON a.Id=i.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Country_Id,'|')J ON a.Id=J.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Pincode,'|')K ON a.Id=K.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_DistanceFromSany,'|')L ON a.Id=L.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Pan,'|')M ON a.Id=M.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Mailing_2,'|')N ON a.Id=N.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_IsMailingAddress,'|')O ON a.Id=O.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Phoneno,'|')P ON a.Id=P.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_MobileNo,'|')Q ON a.Id=Q.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_LandMakr,'|')R ON a.Id=R.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_EmailAddress,'|')S ON a.Id=S.Id 
	LEFT LOOP  JOIN dbo.Udf_Split(@Applicable_sanction,'|')T ON a.Id=T.Id 
	LEFT LOOP  JOIN dbo.Udf_Split(@Address_gst_reg,'|')u ON a.Id=u.Id 
    --document data 
    DELETE FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO WHERE  CUSTOMER_ID= @CUSTOMER_ID 
    INSERT INTO TXN_CUSTOMER_KYC_DOCUMENTS_INFO(CUSTOMER_ID,TCKD_DOCUMENT_ID,TCKD_DESCRIPTION,TCKD_FILEPATH,TCKD_SERVER_FILENAME,TCKD_ACTUAL_FILENAME,Document_type,USERID,MODIFIEDDATE,S3_path)  
    SELECT @CUSTOMER_ID,a.Value,b.Value,d.Value,c.Value,c.Value,E.Value,@User_Id,GETDATE(),f.Value  
      FROM dbo.Udf_Split(@Document_Id,'|')A  
    LEFT LOOP  JOIN dbo.Udf_Split(@Document_Remarks,'|')B ON a.Id=b.Id  
     LEFT LOOP  JOIN dbo.Udf_Split(@Document_file_name,'|')C ON a.Id=c.Id  
     LEFT LOOP  JOIN dbo.Udf_Split(@Document_file_path,'|')D ON a.Id=d.Id  
     LEFT LOOP  JOIN dbo.Udf_Split(@DOCUMENT_TYPE_ID,'|')E ON a.Id=E.Id   
  LEFT LOOP  JOIN dbo.Udf_Split(@Full_Path,'|')F ON a.Id=F.Id  
	--insert Into  Mast_ImageUpload_S3_info (Cust_ID,Doc_Name,Doc_Path,Cust_Doc_ID)
	--select  distinct CUSTOMER_ID,DOC_NAME,S3_path,a.TXN_ID   FROM  TXN_CUSTOMER_KYC_DOCUMENTS_INFO (nolock) a
	--left Join  MAST_DOCUMENTS_MASTR_INFO (nolock)  b on b.TXN_ID=a.TCKD_DOCUMENT_ID
	--where CUSTOMER_ID=@CUSTOMER_ID and  isnull(S3_path,'')<>''

	--insert  Into  Mast_ImageUpload_S3_info (Cust_ID,Doc_Name,Doc_Path)
	--Select TXN_ID,Document_Biometric_Name,replace(Document_Biometric_url,'../','E:\Applications\EFL_DEV_11102024\')  
	--From  Mast_Account_Info (nolock) where TXN_ID=@CUSTOMER_ID and  isnull(Document_Biometric_url,'')<>''
        --bank ac data  
    INSERT INTO Customer_Bank_Details(Customer_ID, Bank_ID, Bank_Name, Branch, AccountNumber, IFSCCode  
    , AccountType,Creadted_BY,Created_ON,IS_PRIMARY,BRANCH_ADDRESS
    ,MinimumBal,MaximumBal,AverageBal,NoOfYearsHeld,ChequeReturns,Remarks,Account_Limit)    
     SELECT @CUSTOMER_ID,A.Value,B.Value,C.Value,D.Value,E.Value,F.Value  
    ,@User_Id,GETDATE(),G.Value,H.Value 
     ,I.Value,J.Value,K.Value,L.Value,M.Value,N.Value,O.Value
      FROM dbo.Udf_Split(@Bank_ID,'|')A    
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_Name,'|')B ON A.Id=B.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@Branch,'|')C ON A.Id=C.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@AccountNumber,'|')D ON A.Id=D.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@IFSCCode,'|')E ON A.Id=E.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@AccountType,'|')F ON A.Id=F.Id     
     LEFT LOOP  JOIN dbo.Udf_Split(@isPrimary_BANK,'|')G ON A.Id=G.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@BRANCH_ADDRES,'|')H ON A.Id=H.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_MinimumBal,'|')I ON A.Id=I.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_MaximumBal,'|')J ON A.Id=J.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_AverageBal,'|')K ON A.Id=K.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_NoOfYearsHeld,'|')L ON A.Id=L.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_ChequeReturns,'|')M ON A.Id=M.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_Remarks,'|')N ON A.Id=N.Id 
	 LEFT LOOP  JOIN dbo.Udf_Split(@Account_Limit,'|')O ON A.Id=O.Id 
       --Details of share holder grid  
     --DELETE from TXN_Shareholder_Pattern_Details where CID_NO=@CID_NO  
 INSERT INTO TXN_Shareholder_Pattern_Details(Name_Of_Partner,CID_NO,Share_holding_Percentage  
 ,Document_Name,Document_Url,Created_By,Created_ON,CUSTOMER_ID,NATIONAL_ID,Mobile_No,Email)  
 SELECT B.Value,A.value,C.Value,D.Value,E.Value,@User_Id,GETDATE(),@CUSTOMER_ID,F.Value,g.Value,h.Value
 from dbo.Udf_Split(@CID_NO,'|')A  
 LEFT LOOP  JOIN dbo.Udf_Split(@Name_Of_Partner,'|')B ON A.Id=B.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Share_holding_Percentage,'|')C ON A.Id=C.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Document_Name,'|')D ON A.Id=D.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Document_Url,'|')E ON A.Id=E.Id   
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Nationality_Id,'|')F ON A.Id=F.Id   
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Email,'|')G ON A.Id=G.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Mobile,'|')H ON A.Id=H.Id  
 INSERT INTO Mast_Scheme_FeeChargers_Info(SchemeID,FeeID,UserID,ModifiedDate,Fee_Amount,FEE_PERCENT,FEE_COLLECTED_AT,BASED_ON,FEE_DESCRIPTION)  
 SELECT '1',A.Value, @User_Id,GETDATE(),B.Value,C.Value,D.Value,E.Value,F.Value  
 FROM dbo.Udf_Split(@P_FEE_ID,'|') A  
 LEFT LOOP  JOIN dbo.Udf_Split(@P_FEE_AMOUNT,'|') B ON A.Id=B.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@P_FEE_PARCENTAGE,'|') C ON A.Id=C.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@P_TIME_OF_COLLECTION_ID,'|') D ON A.Id=D.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@P_BASED_ON_ID,'|') E ON A.Id=E.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@P_FEE_DISCRIPTION,'|') F ON A.Id=F.Id  
 INSERT INTO AUDIT_TXN_CUSTOMER_MISC_DETAILS(AUDIT_TXN_ID,CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON,MODIFIED_BY,MODIFIED_ON
 ,AUDIT_USER,AUDIT_TYPE,AUDIT_DATE)
 SELECT TXN_ID,CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON,MODIFIED_BY,MODIFIED_ON
 ,@USER_ID,'DELETE',GETDATE() 
 FROM TXN_CUSTOMER_MISC_DETAILS WHERE CUSTOMER_ID=@CUSTOMER_ID
    DELETE FROM TXN_CUSTOMER_MISC_DETAILS WHERE CUSTOMER_ID=@CUSTOMER_ID;
 INSERT INTO TXN_CUSTOMER_MISC_DETAILS(CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON)
 SELECT @CUSTOMER_ID,A.Value,B.Value,@User_Id,GETDATE()
 FROM DBO.Udf_Split(@MISC_TYPE,'|')A
 LEFT JOIN DBO.Udf_Split(@MISC_Value,'|')B ON A.Id=B.Id
    SET @MSG = 'Customer Id '+cast(@CUSTOMER_ID As VARCHAR(50))+' Generated Suceessfully:'                  
      END   
  ELSE if(@flag='SU')  --customer update  
  BEGIN  
 BEGIN TRANSACTION InstInsert 

        --EXEC USP_AUDIT_CUSTOMER_DATE @CUSTOMER_ID=@MIIM_AccountID,@AUDIT_TYPE='U',@USER_ID=@User_Id
  set @FullName = @Con_FirstName+' '+@Con_MiddleName+' '+@Con_LastName;
         UPDATE Mast_Account_Info 
           SET RICB_Branch_Office=@Branch_Office_Id  
                ,RICB_Date=@RICB_Date  
                ,RICB_Customer_Type_Id=@Customer_Type_Id  
                ,RICB_CON_Name=@FullName  
                ,RICB_CON_Date_of_Birth=@Con_Date_of_Birth  
				,TXTDIN_No=@TXTDIN_No
                ,RICB_CON_Occupation=@Con_Occupation  
                ,RICB_CON_Sex=@Con_Sex  
    ,RICB_CON_Mobile_No=@Con_Mobile_No 
    ,RICB_CON_Telephone_No=@Con_Telephone_No  
    ,RICB_CON_Fax_No=@pan/*@Con_Fax_No*/
    ,RICB_CON_Email_Address=@Con_Email_Address  
    ,RICB_CON_Nationality=@Con_Nationality_Id  
    ,RICB_CON_Base_On_Nationality=@Con_Nationality_By_Id  
    ,RICB_COM_Name_of_the_Business=@Com_Name_of_the_Business 
    ,RICB_Adhar_No=@RICB_Adhar_No 
    ,RICB_COM_CIT_BIT_No=@Com_CIT_BIT_No 
    ,Required_pan=@Required_pan
    ,rq_pan=@rq_pan
    ,RICB_COM_Licence_No=@Com_Licence_No  
    ,RICB_COM_Date_of_Incorporation=@Com_Date_of_Incorporation  
 ,RICB_COM_Validity=@Com_validity  
    ,RICB_COM_Nature_of_Business=@Com_Nature_of_Business  
    ,RICB_CON_Location=@Com_Location  
    ,RICB_COM_Type_of_Business_Id=@Com_Type_of_Business_Id  
    ,KYC_CUST_PATH=@Doc_Url  
    ,KYC_CUST_Name=@Doc_Name  
    ,NAME=case WHEN @Customer_Type_Id=1 THEN @FullName WHEN @Customer_Type_Id=2 THEN @Com_Name_of_the_Business ELSE '' END  
    ,Document_Signature_Name=@Document_Signature_Name  
    ,Document_Signature_Url=@Document_Signature_Url 
   ,Document_Biometric_Name=@Document_Biometric_Name  
    ,Document_Biometric_url=@Document_Biometric_url  
    ,RICB_Com_Organization_Type=@RICB_Com_Organization_Type  
    ,Employee=@Employee,Board_of_Directors=@Board_of_Directors 
    ,LastModifiedUserId=@User_Id 
    ,LastModifiedDate=GETDATE()
    ,RICB_CON_Salutation=@RICB_CON_Salutation,RICB_COM_Salutation=@RICB_COM_Salutation
    ,First_Name=@Con_FirstName
    ,Last_Name=@Con_LastName
    ,Middle_Name=@Con_MiddleName
    ,FirmName=@Con_FirmName
    ,GROUP_CODE=@Con_GroupId
    ,ClientPolitiallyExposed=@Con_ClientPolitiallyExposed
    ,DistanceFromSany=@Con_DistanceFromSany
    ,AADHAR=@Con_Fax_No
    ,PanNo=@pan
    --,RICB_CON_Salutation=@RICB_CON_Salutation
    --,RICB_COM_Salutation=@RICB_COM_Salutation
    ,UG_Applicant_Type=@UG_Applicant_Type
    ,UG_RelationShip=@UG_RelationShip
    ,UG_Constitution=@UG_Constitution
    ,UG_Category=@UG_Category
    ,UG_Customer_Segment=@UG_Customer_Segment
    ,UG_Nationality=@UG_Nationality
    ,UG_TAN=@UG_TAN
    ,UG_CIN=@UG_CIN
    ,UG_Passport_No=@UG_Passport_No
    ,UG_Passport_Expiry_Date=@UG_Passport_Expiry_Date
    ,UG_Dr_Licence_No=@UG_Dr_Licence_No
    ,UG_Dr_Loecence_Expiry_Date=@UG_Dr_Loecence_Expiry_Date
    ,UG_MotherMaidenName=@UG_MotherMaidenName
    ,UG_Qualification=@UG_Qualification
    ,UG_Marital_Status=@UG_Marital_Status
    ,UG_Date_Of_Comencement=@UG_Date_Of_Comencement
    ,UG_Type_of_Enterprices=@UG_Type_of_Enterprices
    ,UG_Region=@UG_Region
    ,UG_Industry=@UG_Industry
    ,UG_Sub_Industry=@UG_Sub_Industry
    ,UG_CSC_Type=@UG_CSC_Type
    ,UG_LOB=@UG_LOB
    ,UG_Udyam_Received=@UG_Udyam_Received
    ,UG_Udyam_Regi_No=@UG_Udyam_Regi_No
    ,UG_Udyam_Date=@UG_Udyam_Date
    ,UG_relationship_WithInst=@UG_relationship_WithInst
    ,UG_typeof_relationship=@UG_typeof_relationship
    ,UG_yearsinbusiness=@UG_yearsinbusiness
    ,UG_monthsinbusiness=@UG_monthsinbusiness
    ,UG_Turnover=@UG_Turnover
    ,UG_TotalYearlyPurchaseValue=@UG_TotalYearlyPurchaseValue
    ,UG_MgmtExpInYears=@UG_MgmtExpInYears
    ,UG_MgmtExpInMonths=@UG_MgmtExpInMonths
    ,UG_Scm_ApplicantType=@UG_Scm_ApplicantType
    ,UG_AnchorDealID=@UG_AnchorDealID
    ,ProfileRisk=@ProfilerRisk
    ,CKYC_No=@CKYC_NO
    ,CKYC_Date=@CKYC_DATE
    ,Customer_Branch_Id=@Customer_Branch_id,
   -- CIF=@Cifno,
    MSMEClassification=@MSMEClassification,RICB_Corporate=@RICB_Corporate,
    IndBusiness=@Ind_hdnbusiness,IndSector=@Ind_hdnsector,IndSubsector=@Ind_hdnsubsector,VoterID=@Voter_id,New_LEi=@New_LEi,
	GstNo=@GstNo,GstApp=@GstApp
      WHERE txn_id=@MIIM_AccountID  

     DELETE FROM TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO WHERE CUSTOMER_ID=@MIIM_AccountID                   
     --Details of family members  
    INSERT INTO TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO(customer_Id,NAME,RELATIONSHIP,ID_CARD_NO,CONTACT_NUMBER
    ,NATIONALITY,CREATED_BY,CREATED_ON,Email,Relationship_Id,RELATION_SHIP_2_NAME,RelationshipWithInst)  
    SELECT @MIIM_AccountID,a.Value,b.Value,c.Value,d.Value,E.Value,@User_Id,getdate() ,f.Value,g.value ,H.Value,I.Value
     FROM dbo.Udf_Split(@Family_Name,'|')A  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Relationship,'|')B ON a.Id=b.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Idcardno,'|')C ON a.Id=c.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@family_Contactno,'|')D ON a.Id=d.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Nationality,'|')E ON a.Id=e.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Email,'|')F ON a.Id=F.Id 
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_RelationId,'|')G ON a.Id=G.Id   
    LEFT LOOP  JOIN dbo.Udf_Split(@Family_Relationship_New,'|')H ON a.Id=H.Id  
LEFT LOOP  JOIN dbo.Udf_Split(@Family_RelationshipWithInst,'|')I ON a.Id=I.Id   
--address grid  
    PRINT 'address'  
    PRINT @MIIM_AccountID  
INSERT into Mast_Audit_Address_Info (CUSTOMER_ID,Address_Type_Name,Address_Type_Id,Malling_address,village_id,Gewog_id,Dzongkhag_id,Drungkhag_Id,Ownership_Type_Name,
Ownership_Type_Id,CITY,Country_Id,Pincode,DistanceFromSany,Pan,Mailing_2,IsMailingAddress,Phoneno,LandMakr,EmailAddress,Applicable_sanction,MobileNo,Old_user_id,New_User_id,Address_gst_reg)
Select CUSTOMER_ID,Address_Type_Name,Address_Type_Id,Mailing_Address,village_id,Gewog_id,Dzongkhag_id,Drungkhag_Id,Ownership_Type_Name,
Ownership_Type_Id,CITY,Country_Id,Pincode,DistanceFromSany,Pan,Mailing_2,IsMailingAddress,Phoneno,LandMakr,EmailAddress,Applicable_sanction,MobileNo, UserId,@User_Id,Address_gst_reg
FROM Mast_Address_Info WHERE CUSTOMER_ID=@MIIM_AccountID
 DELETE FROM Mast_Address_Info WHERE CUSTOMER_ID=@MIIM_AccountID   
    INSERT INTO Mast_Address_Info(CUSTOMER_ID,LastModifiedUserId,ModifiedDate,LastModifiedDate  
 ,Address_Type_Name,Address_Type_Id,Mailing_Address,Village_Id,Gewog_Id,Dzongkhag_Id  
 ,Drungkhag_Id,Ownership_Type_Name,Ownership_Type_Id,Country_Id,Pincode,DistanceFromSany,GST_NUMBER,pan
 ,Mailing_2,IsMailingAddress,Phoneno,MobileNo,LandMakr,EmailAddress,Applicable_sanction,Address_gst_reg)  
    SELECT @MIIM_AccountID,@User_Id,getdate(),GETDATE(),a.Value,b.Value,c.Value,F.Value,e.Value,f.Value,g.Value,h.Value,i.Value,j.Value,k.Value,l.Value,D.Value,m.Value
      ,N.Value,O.Value,P.Value,Q.Value,R.Value,S.Value,T.Value,U.value
     FROM dbo.Udf_Split(@Address_type_Name,'|')A  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_type_Id,'|')B ON a.Id=b.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@Address_Mailing,'|')C ON a.Id=c.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Village_Id,'|')D ON a.Id=d.Id   
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Gewog_Id,'|')e ON a.Id=e.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Dzongkhag_Id,'|')f ON a.Id=f.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Drungkhag_Id,'|')g ON a.Id=g.Id  
LEFT LOOP  JOIN dbo.Udf_Split(@Address_Ownership_Type_Name,'|')h ON a.Id=h.Id  
  LEFT LOOP  JOIN dbo.Udf_Split(@Address_Ownership_Type_Id,'|')i ON a.Id=i.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Country_Id,'|')J ON a.Id=J.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Pincode,'|')K ON a.Id=K.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_DistanceFromSany,'|')L ON a.Id=L.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Pan,'|')M ON a.Id=M.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_Mailing_2,'|')N ON a.Id=N.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_IsMailingAddress,'|')O ON a.Id=O.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@Address_Phoneno,'|')P ON a.Id=P.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_MobileNo,'|')Q ON a.Id=Q.Id  
LEFT LOOP  JOIN dbo.Udf_Split(@Address_LandMakr,'|')R ON a.Id=R.Id  
    LEFT LOOP  JOIN dbo.Udf_Split(@Address_EmailAddress,'|')S ON a.Id=S.Id  
  LEFT LOOP  JOIN dbo.Udf_Split(@Applicable_sanction,'|')T ON a.Id=T.Id  
       LEFT LOOP  JOIN dbo.Udf_Split(@Address_gst_reg,'|')U ON a.Id=U.Id 
    --document upload Iddd  

	--if not exists (select 'X' from TXN_CUSTOMER_KYC_DOCUMENTS_INFO(nolock) A
	--join Txn_Cust_Doc_API(nolock)B on A.API_DoCID=B.TXN_ID
	--where CUSTOMER_ID=@MIIM_AccountID)
	--begin

	insert into audit_TXN_CUSTOMER_KYC_DOCUMENTS_INFO(TXN_ID,CUSTOMER_ID,TCKD_DOCUMENT_ID,TCKD_DESCRIPTION,TCKD_FILEPATH,TCKD_SERVER_FILENAME,TCKD_ACTUAL_FILENAME,
	USERID,LASTMODIFIEDUSERID,MODIFIEDDATE,LASTMODIFIEDDATE,MLUF_TXNID,RELATIONSHIP,TCKD_KYC_DOCUMENT_ID,ALL_DOCUMENT_IDS,
	Document_type,LEAD_ID)
	select a.TXN_ID,a.CUSTOMER_ID,a.TCKD_DOCUMENT_ID,a.TCKD_DESCRIPTION,a.TCKD_FILEPATH,a.TCKD_SERVER_FILENAME,a.TCKD_ACTUAL_FILENAME,
	a.USERID,a.LASTMODIFIEDUSERID,a.MODIFIEDDATE,a.LASTMODIFIEDDATE,a.MLUF_TXNID,a.RELATIONSHIP,a.TCKD_KYC_DOCUMENT_ID,a.ALL_DOCUMENT_IDS,
	a.Document_type,a.LEAD_ID from TXN_CUSTOMER_KYC_DOCUMENTS_INFO(nolock)a
	LEFT JOIN audit_TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)b ON b.TXN_ID=a.TXN_ID AND b.CUSTOMER_ID=@MIIM_AccountID and  b.LEAD_ID is null
	WHERE a.CUSTOMER_ID=@MIIM_AccountID and  a.LEAD_ID is null
	and isnull(a.API_DoCID,0)=0 AND b.TXN_ID IS NULL


	CREATE TABLE #DELETEDOC(TXN_ID INT,LEAD_ID INT)

	INSERT INTO #DELETEDOC
	SELECT TXN_ID,LEAD_ID  FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK) a
	JOIN Udf_Split(@MAI_ID_TXN_ID,'|') b ON B.Value=A.TXN_ID 
	WHERE A.CUSTOMER_ID=@MIIM_AccountID and  LEAD_ID is null and isnull(API_DoCID,0)=0

	SELECT * INTO #MAINdTETE FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO (NOLOCK)
	WHERE CUSTOMER_ID=@MIIM_AccountID and  LEAD_ID is null and isnull(API_DoCID,0)=0

	SELECT A.TXN_ID INTO #FINALDELETE  FROM  #MAINdTETE (NOLOCK) a
	LEFT JOIN #DELETEDOC(NOLOCK)c ON c.TXN_ID=a.TXN_ID 
	WHERE  c.TXN_ID IS NULL

	DELETE a FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO a
	JOIN #FINALDELETE b ON B.TXN_ID=a.TXN_ID 
		
	INSERT INTO TXN_CUSTOMER_KYC_DOCUMENTS_INFO(CUSTOMER_ID,TCKD_DOCUMENT_ID,TCKD_DESCRIPTION,TCKD_FILEPATH,TCKD_SERVER_FILENAME,TCKD_ACTUAL_FILENAME,USERID,MODIFIEDDATE)  
	SELECT @MIIM_AccountID,a.Value,b.Value,d.Value,c.Value,c.Value,@user_Id ,getdate() 
	FROM dbo.Udf_Split(@Document_Id,'|')A  
	LEFT LOOP  JOIN dbo.Udf_Split(@Document_Remarks,'|')B ON a.Id=b.Id  
	LEFT LOOP  JOIN dbo.Udf_Split(@Document_file_name,'|')C ON a.Id=c.Id  
	LEFT LOOP  JOIN dbo.Udf_Split(@Document_file_path,'|')D ON a.Id=d.Id  
	left Loop  join dbo.Udf_Split(@API_ID,'|')E on E.Id=A.Id
	left loop  join dbo.Udf_Split(@MAI_ID_TXN_ID,'|')F on F.Id=A.Id
	where (CASE WHEN ISNULL(F.VALUE,'')='' THEN '0'  ELSE F.VALUE END) ='0'
		
    --end
	--insert Into  Mast_ImageUpload_S3_info (Cust_ID,Doc_Name,Doc_Path,Cust_Doc_ID)
	--select  distinct CUSTOMER_ID,DOC_NAME,S3_path,a.TXN_ID   FROM  TXN_CUSTOMER_KYC_DOCUMENTS_INFO (nolock) a
	--left Join  MAST_DOCUMENTS_MASTR_INFO (nolock)  b on b.TXN_ID=a.TCKD_DOCUMENT_ID
	--where CUSTOMER_ID=@MIIM_AccountID and  isnull(TCKD_FILEPATH,'')<>''


    --bank ac data 
    DELETE FROM Customer_Bank_Details WHERE Customer_ID=@MIIM_AccountID  
    INSERT INTO Customer_Bank_Details(Customer_ID, Bank_ID, Bank_Name, Branch, AccountNumber, IFSCCode  
    , AccountType,Creadted_BY,Created_ON,IS_PRIMARY,BRANCH_ADDRESS
    ,MinimumBal,MaximumBal,AverageBal,NoOfYearsHeld,ChequeReturns,Remarks,Account_Limit)    
   SELECT @MIIM_AccountID,A.Value,B.Value,C.Value,D.Value,E.Value,F.Value  
    ,@User_Id,GETDATE(),G.Value,H.Value   
    ,I.Value,J.Value,K.Value,L.Value,M.Value,N.Value,O.Value
    FROM dbo.Udf_Split(@Bank_ID,'|')A  
  LEFT LOOP  JOIN dbo.Udf_Split(@Bank_Name,'|')B ON A.Id=B.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@Branch,'|')C ON A.Id=C.Id 
     LEFT LOOP  JOIN dbo.Udf_Split(@AccountNumber,'|')D ON A.Id=D.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@IFSCCode,'|')E ON A.Id=E.Id    
     LEFT LOOP  JOIN dbo.Udf_Split(@AccountType,'|')F ON A.Id=F.Id 
     LEFT LOOP  JOIN dbo.Udf_Split(@isPrimary_BANK,'|')G ON A.Id=G.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@BRANCH_ADDRES,'|')H ON A.Id=H.Id  
   LEFT LOOP  JOIN dbo.Udf_Split(@Bank_MinimumBal,'|')I ON A.Id=I.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_MaximumBal,'|')J ON A.Id=J.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_AverageBal,'|')K ON A.Id=K.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_NoOfYearsHeld,'|')L ON A.Id=L.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_ChequeReturns,'|')M ON A.Id=M.Id   
     LEFT LOOP  JOIN dbo.Udf_Split(@Bank_Remarks,'|')N ON A.Id=N.Id   
	 LEFT LOOP  JOIN dbo.Udf_Split(@Account_Limit,'|')O ON A.Id=O.Id 
      --Details of share holder grid  
 DELETE from TXN_Shareholder_Pattern_Details where CUSTOMER_ID=@MIIM_AccountID  
 INSERT INTO TXN_Shareholder_Pattern_Details(Name_Of_Partner,CID_NO,Share_holding_Percentage  
 ,Document_Name,Document_Url,Created_By,Created_ON,Modified_By,Modified_ON,CUSTOMER_ID,NATIONAL_ID,Mobile_No,Email)  
 SELECT B.Value,A.value,C.Value,D.Value,E.Value,@User_Id,GETDATE(),@User_Id,GETDATE(),@MIIM_AccountID,F.Value,g.value,h.Value
 from dbo.Udf_Split(@CID_NO,'|')A  
 LEFT LOOP  JOIN dbo.Udf_Split(@Name_Of_Partner,'|')B ON A.Id=B.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Share_holding_Percentage,'|')C ON A.Id=C.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Document_Name,'|')D ON A.Id=D.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Document_Url,'|')E ON A.Id=E.Id    
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Nationality_Id,'|')F ON A.Id=F.Id 
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Email,'|')G ON A.Id=G.Id  
 LEFT LOOP  JOIN dbo.Udf_Split(@Sh_Mobile,'|')H ON A.Id=H.Id  
 INSERT INTO AUDIT_TXN_CUSTOMER_MISC_DETAILS(AUDIT_TXN_ID,CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON,MODIFIED_BY,MODIFIED_ON
 ,AUDIT_USER,AUDIT_TYPE,AUDIT_DATE)
 SELECT TXN_ID,CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON,MODIFIED_BY,MODIFIED_ON
 ,@USER_ID,'DELETE',GETDATE() 
 FROM TXN_CUSTOMER_MISC_DETAILS WHERE CUSTOMER_ID=@MIIM_AccountID
    DELETE FROM TXN_CUSTOMER_MISC_DETAILS WHERE CUSTOMER_ID=@MIIM_AccountID;
 INSERT INTO TXN_CUSTOMER_MISC_DETAILS(CUSTOMER_ID,MISC_TYPE,MISC_VALUE,CREATED_BY,CREATED_ON)
 SELECT @MIIM_AccountID,A.Value,B.Value,@User_Id,GETDATE()
 FROM DBO.Udf_Split(@MISC_TYPE,'|')A
 LEFT JOIN DBO.Udf_Split(@MISC_Value,'|')B ON A.Id=B.Id     
    SET @MSG = 'Customer Id '+cast(@MIIM_AccountID As VARCHAR(50))+' Updated successfully:'   
    COMMIT TRANSACTION InstInsert                  
    END   
 IF(@FLAG='GNI')   
 BEGIN  
    --SELECT RICB_CON_Base_On_Nationality,RICB_Customer_Type_Id  FROM Mast_Account_Info(NOLOCK) WHERE CUSTOMER_ID=@MIIM_AccountID  
    SELECT isnull(RICB_COM_CIT_BIT_No,'')+'@'+isnull(AADHAR,'') RICB_COM_CIT_BIT_No,RICB_Customer_Type_Id    
    FROM Mast_Account_Info(NOLOCK) WHERE CUSTOMER_ID=@MIIM_AccountID  
 END  
 IF(@FLAG='MID')   
 BEGIN  
 SELECT MISC_TYPE,MISC_VALUE FROM TXN_CUSTOMER_MISC_DETAILS(NOLOCK) 
 WHERE CUSTOMER_ID=@CUSTOMER_ID
 END  
 IF(@FLAG='MIDa')   
 BEGIN  
 SELECT Applicant_Name,Loan_Type,Institution_name,Installment_amount,Month1,Month2,Month3,Month4,Month5,Month6 
 FROM Mast_BankEEL_Addgrid_PDSaving(NOLOCK) WHERE lead_id=@PotentialNo
 END 
 IF(@FLAG='MIDb')   
 BEGIN  
 SELECT Applicant_Name1,Loan_Type1,Institution_name1,Installment_amount1,Month11,Month21,
 Month31,Month41,Month51,Month61 FROM Mast_BankEEL_Addgrid_PDSavingBusiness(NOLOCK)
 WHERE lead_id=@PotentialNo AND screen_Flag = @screen_Flag
 END
 ---------------------------------------------------Get the existing Borrower Data--------------------------------------  
  IF(@FLAG='GEB')  
   BEGIN  
  SELECT TOP 1  MMI.PotentialID Lead_Id,MMI.Customer_Id,REPLACE(convert(varchar(50),MSD.LOAN_APPLICATION_DATE,106),'','_') as LOAN_APPLICATION_DATE,MSD.Loan_Type,MSD.PRODUCT,MSD.PURPOSE  
  ,MSD.SECTOR,MSD.SubSECTOR,MSD.REPAYMENT_SCHEME,MSD.Interest_repay_type,MSD.LOAN_AMOUNT,MSD.ROI_Par_Year ROI,MSD.TENOR  
  FROM Mast_Management_Info(NOLOCK)MMI  
  JOIN Mast_Scheme_Details(NOLOCK)MSD ON MMI.PotentialID=MSD.PotentialNo  
  WHERE MMI.Customer_Id=@CUSTOMER_ID AND MMI.Relationship='BORROWER'  
  ORDER BY TxnID DESC  
   END  
 ELSE IF(@FLAG='CEB')  
  BEGIN  
      CREATE TABLE #TEMP_EXISTING_LEADIDS (LEAD_ID BIGINT)
      INSERT #TEMP_EXISTING_LEADIDS
 SELECT PotentialID FROM Mast_Management_Info(NOLOCK) WHERE Customer_Id IN (SELECT Value FROM dbo.Udf_Split(@CUSTOMER_ID_EXP,',')) AND Relationship='BORROWER'
            IF EXISTS(SELECT * FROM Mast_Agreement_Info(NOLOCK) WHERE PotentialID IN(SELECT LEAD_ID FROM #TEMP_EXISTING_LEADIDS(NOLOCK)))
            BEGIN
              --  SELECT @MSG='YES'
                SELECT @MSG='NO'
            END
     ELSE
     BEGIN
  SELECT @MSG='NO'
            END
  END  
 -------------------------------------------AMENDMENT AUDIT DATA------------------------------
  ELSE IF @FLAG = 'GD'        
 BEGIN    
 if not exists(select 'X' from Txn_TermsandConditions_Info(nolock) where Lead_Id=@LOAN_TYPE)
	 begin
		declare @TENOR int,@Facility_LOG_TXNID int=0
	   select @TENOR=TENOR,@Facility_LOG_TXNID=Facility_LOG_TXNID from mast_scheme_details (nolock)sc
	   join mast_lead_info (nolock)le on le.lead_id=sc.PotentialNo
	   where PotentialNo=@LOAN_TYPE
		 SELECT CAST(Mlp_Amt_MIn AS NUMERIC(18,0)) AS LOAN_MIN_AMOUNT,CAST(Mlp_Amt_Max AS NUMERIC(18,0)) AS LOAN_MAX_AMOUNT  
		  ,Mlp_ROI_Min MIN_ROI,Mlp_ROI_Max MAX_ROI,Mlp_Default_ROI Default_ROI,
		  -- case when Mlp_Prin_Mode=30 then 'M' when Mlp_Prin_Mode=90 then 'Q' when Mlp_Prin_Mode=180 then 'H' when Mlp_Prin_Mode=360 then 'M' else '0' end
		   Mlp_Prin_Mode MODE_OF_PAYMENT_PRINCIPLE,
		  -- case when Mlp_Inter_Mode=30 then 'M' when Mlp_Inter_Mode=90 then 'Q' when Mlp_Inter_Mode=180 then 'H' when Mlp_Inter_Mode=360 then 'M' else '0' end
		   Mlp_Inter_Mode MODE_OF_PAYMENT_INTEREST
		  --Mlp_Prin_Mode MODE_OF_PAYMENT_PRINCIPLE,Mlp_Inter_Mode MODE_OF_PAYMENT_INTEREST
		  ,Mlp_Tenure_Min  AS MIN_TENURE  
		  ,Mlp_Tenure_Max  AS MAX_TENURE,
		  (case when isnull(@Facility_LOG_TXNID,0)>0 then  @TENOR else Mlp_Tenure_Default end)  Default_TENURE,MCI_Name CATEGORY_TYPE 
		  ,p.Mlp_Default_Amt as DefaultAmount,rtrim(Mlp_Inter_Method)Mlp_Inter_Method
		 FROM mast_loanproduct_info(NOLOCK) p  
		left JOIN mast_loancategory_info (nolock) cc on cc.MCI_ID=MLP_Category
		 WHERE  Mlp_id=@PRODUCT_ID  --MSI_LOAN_TYPE=@LOAN_TYPE AND
	end
else
	begin
		  SELECT CAST(Mlp_Amt_MIn AS NUMERIC(18,0)) AS LOAN_MIN_AMOUNT,CAST(Mlp_Amt_Max AS NUMERIC(18,0)) AS LOAN_MAX_AMOUNT  
		  ,case when isnull(B.ROI,0)>0 then B.ROI else Mlp_ROI_Min end  MIN_ROI,
		  case when isnull(B.ROI,0)>0 then B.ROI else Mlp_ROI_Max end MAX_ROI,
		  case when isnull(B.ROI,0)>0 then B.ROI else  Mlp_Default_ROI end Default_ROI,
		  -- case when Mlp_Prin_Mode=30 then 'M' when Mlp_Prin_Mode=90 then 'Q' when Mlp_Prin_Mode=180 then 'H' when Mlp_Prin_Mode=360 then 'M' else '0' end
		   Mlp_Prin_Mode MODE_OF_PAYMENT_PRINCIPLE,
		  -- case when Mlp_Inter_Mode=30 then 'M' when Mlp_Inter_Mode=90 then 'Q' when Mlp_Inter_Mode=180 then 'H' when Mlp_Inter_Mode=360 then 'M' else '0' end
		   Mlp_Inter_Mode MODE_OF_PAYMENT_INTEREST
		  --Mlp_Prin_Mode MODE_OF_PAYMENT_PRINCIPLE,Mlp_Inter_Mode MODE_OF_PAYMENT_INTEREST
		  ,case when isnull(B.Tennar,0)>0 then B.Tennar else Mlp_Tenure_Min end AS MIN_TENURE  
		  ,case when isnull(B.Tennar,0)>0 then B.Tennar else  Mlp_Tenure_Max end AS MAX_TENURE,
		   case when isnull(B.Tennar,0)>0 then B.Tennar else   Mlp_Tenure_Default end as Default_TENURE,MCI_Name CATEGORY_TYPE 
		  ,p.Mlp_Default_Amt as DefaultAmount,rtrim(Mlp_Inter_Method)Mlp_Inter_Method
		 FROM mast_loanproduct_info(NOLOCK) p  
		 join Txn_TermsandConditions_Info(nolock)B on B.Produt_Id=p.Mlp_id
		left JOIN mast_loancategory_info (nolock) cc on cc.MCI_ID=MLP_Category
		 WHERE  Mlp_id=@PRODUCT_ID and Lead_Id=@LOAN_TYPE
	end
 END
 ELSE IF(@FLAG='MAI')   
 BEGIN  
  SELECT DISTINCT MAI.CUSTOMER_ID, Address_Type_Name AS Address_type ,Address_type_Id ,Mailing_Address AS Address_Mailing  ,MAI.GST_NUMBER AS Address_Village_Id  
  ,MAI.GST_NUMBER AS Address_Village ,MAI.Gewog_Id AS Address_Gewog_Id,GEW.GEW_NAME AS Address_Gewog ,Dzongkhag_Id AS Address_Dzongkhag_Id  
  ,MVI.VILLAGE_NAME AS Address_Dzongkhag,Drungkhag_Id AS Address_Drungkhag_Id,DRO.DRO_NAME as Address_Drungkhag   
  ,Ownership_Type_Name AS Address_Ownership_Type ,Ownership_Type_Id as Address_Ownership_Type_Id  
  ,mai.Country_Id ,MCGHI.CGH_NAME AS Country_Name,Pincode,DistanceFromSany,MAI.Pan
  ,Mailing_2,IsMailingAddress,Phoneno,MobileNo,LandMakr,EmailAddress,Applicable_sanction,MAI.Address_gst_reg
   FROM Mast_Address_Info(NOLOCK)MAI 
   left JOIN Mast_Management_Info(NOLOCK)B ON B.Customer_Id=MAI.CUSTOMER_ID AND B.Relationship='Borrower'
           LEFT OUTER JOIN MAST_DRONGKHANG_MASTER_INFO(NOLOCK)DRO ON DRO.TXN_ID=MAI.Drungkhag_Id  
           LEFT OUTER JOIN MAST_DZUNGKHANG_MASTER_INFO(NOLOCK)DZU ON DZU.TXN_ID=MAI.Dzongkhag_Id  
    LEFT OUTER JOIN MAST_GEWOG_MASTER_INFO(NOLOCK)GEW ON GEW.TXN_ID=MAI.Gewog_Id  
           LEFT OUTER JOIN Mast_Village_Info(NOLOCK)MVI ON MVI.TXN_ID=MAI.Dzongkhag_Id  
           LEFT OUTER JOIN MAST_CGH_MASTR_INFO(NOLOCK)MCGHI ON MAI.Country_Id=MCGHI.TXN_ID  
           WHERE MAI.CUSTOMER_ID=@CUSTOMER_ID  
 END 
 ELSE IF @flag = 'BFED'    
 BEGIN
   select LEAD_ID,AAA.TXN_ID,  FEE_NAME, FEE_DISCRIPTION
   , GST,  GSTPer,  GSTAmount, TDS , TDSPer, TDS_Amount, FEE_TYPE,  
    FEE_TIME_OF_COLLECTION_ID,  FEE_TIME_OF_COLLECTION,
    FEE_BASED_ON,  FEE_BASED_ON_ID,  IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, ML_Name,  TENOR, STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
   TENURE,
   (Case When GST='Y' Then 
   case when  Deal_API_Id is not null then
   CONVERT(NUMERIC(18,2),isnull(TAmount,0)) else
   CONVERT(NUMERIC(18,2),isnull(FEE_AMOUNT,0)) end
   Else 
   case when  Deal_API_Id is not null then CONVERT(NUMERIC(18,2),isnull(TAmount,0)) Else CONVERT(NUMERIC(18,2),isnull(FEE_AMOUNT,0)) End End)
   FEE_AMOUNT, FEE_PERCENTAGE,  GstTxnId,  TdsTxnId,
    IRR_Applicable,MFTT_Code,  
    (Case When GST='Y' Then 
    CONVERT(NUMERIC(18,2),isnull(CGST_PAYABLE_AMOUNT,0)+isnull(SGST_PAYABLE_AMOUNT,0)+isnull(IGST_PAYABLE_AMOUNT,0)+isnull(UTGST_PAYABLE_AMOUNT,0))
    Else 0 End
    )GAMount  ,   
   CONVERT(NUMERIC(18,2),case when Deal_API_Id is not null then isnull(TAmount,0) else  isnull(FEE_AMOUNT,0)  end)+ (Case When GST='Y' Then 
    CONVERT(NUMERIC(18,2),isnull(CGST_PAYABLE_AMOUNT,0)+isnull(SGST_PAYABLE_AMOUNT,0)+isnull(IGST_PAYABLE_AMOUNT,0)+isnull(UTGST_PAYABLE_AMOUNT,0))
    Else 0 End
    ) TAmount,
    EFL_Flag
  from (
 select  LEAD_ID,AA.TXN_ID,  FEE_NAME, FEE_DISCRIPTION, GST,  GSTPer,  GSTAmount, TDS , TDSPer, TDS_Amount, FEE_TYPE,  
       FEE_TIME_OF_COLLECTION_ID,  FEE_TIME_OF_COLLECTION,
       FEE_BASED_ON,  FEE_BASED_ON_ID,  IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, ML_Name,  TENOR, STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
       TENURE,FEE_AMOUNT, FEE_PERCENTAGE,  GstTxnId,  TdsTxnId,
       IRR_Applicable,MFTT_Code,  GAMount  ,   TAmount
       ,FUNDING_LOCATION,Br2.Drongk_Id StateId,AA.Drungkhag_Id CustStateId,CURRENT_TRANSACTION_DATE,Deal_API_Id,
       EFL_Flag
       from (
       select f.LEAD_ID, f.TXN_ID, MFTT_Name FEE_NAME, FEE_DISCRIPTION, GST, 0 GSTPer, 0 GSTAmount, TDS ,0 TDSPer, TDS_Amount, FEE_TYPE,  
       TIME_OF_COLLECTION FEE_TIME_OF_COLLECTION_ID, case WHEN TIME_OF_COLLECTION='BD' THEN 'Before Disbursement'
       WHEN TIME_OF_COLLECTION='DD' THEN 'During Disbursement' else  'During Collections' end
       FEE_TIME_OF_COLLECTION,
       0 FEE_BASED_ON, 0 FEE_BASED_ON_ID, 0 IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, Amortization_Tenure ML_Name, 0 TENOR, f.STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
       TENURE, Convert(Numeric(18,0),(Case When Isnull(FEE_AMOUNT,0)>0 Then Isnull(FEE_AMOUNT,0) 
       Else Isnull(Le.LOAN_AMOUNT_REQUESTED,0)*(Isnull(FEE_PERCENTAGE,0)/100.00) End))
       FEE_AMOUNT, FEE_PERCENTAGE, 0 GstTxnId, 0 TdsTxnId,
       CASE when IRR_Applicable='Y' THEN 'Yes'  when IRR_Applicable='N' then 'No' END IRR_Applicable,MFTT_Code,
       GAMount  ,TAmount,FUNDING_LOCATION,acc.Drungkhag_Id,ll.CURRENT_TRANSACTION_DATE,Deal_API_Id,
       EFL_Flag
       from LOAN_APLLICATION_FEE_DETAILS(nolock)f
       Join Mast_Management_Info(Nolock) Ma On f.LEAD_ID=Ma.PotentialId And Relationship='Borrower'
       Join
        (
         select top(1)PotentialID,Drungkhag_Id from Customer_Adress_Details(Nolock) 
         where PotentialID=@TXN_ID
        )Acc On f.LEAD_ID=Acc.PotentialID 
       join Mast_Financial_Transaction_Types(nolock)t on t.Txn_Id=f.FEE_TYPE
       join MAST_LEAD_INFO le (nolock) on le.LEAD_ID=f.LEAD_ID 
       join LATESTTRANSACTIONDATE ll on ll.MBRI_ID=le.FUNDING_LOCATION
       where f.LEAD_ID=@TXN_ID
    )AA
  Join Mast_Branch_Info(Nolock) Br2 On  AA.FUNDING_LOCATION=Br2.MBRI_ID
  )AAA
  outer AppLy Dbo. UFN_GET_EXcluedGST( StateId,CustStateId,CURRENT_TRANSACTION_DATE,Case When GST='Y' Then (case when  Deal_API_Id is not null then TAmount else FEE_AMOUNT end) Else 0 End )BB
 end
ELSE IF @flag = 'FED'    
 BEGIN   
if EXISTS (select 'X' from MAST_LEAD_INFO(nolock) where LEAD_ID=@TXN_ID AND STATUS=4 and @Insurance=0)
  BEGIN 
   Select  FEE_TYPE, AA.FEE_NAME,
  FEE_DISCRIPTION FEE_AMOUNT, CONVERT(INT,FEE_PERCENTAGE) FEE_PERCENTAGE
  ,FEE_TIME_OF_COLLECTION_ID, 0 FEE_BASED_ON_ID, 0 FEE_DISCRIPTION,
  case when  FEE_TIME_OF_COLLECTION_ID ='DD' then 'Deductable' ELSE '' end FEE_TIME_OF_COLLECTION,
  0 FEE_BASED_ON,AMORTIZATION,TENURE,
  0GST, 0 GstTxnId
   ,CONVERT(INT,CONVERT(Numeric(18,2),(Case When FeeGivenAmt>0 Then 0 Else 
   (Case When GstApply='N' Then GstPer Else
  (Isnull(BB.CGST_PERCENT,0)+Isnull(BB.SGST_PERCENT,0)+Isnull(BB.IGST_PERCENT,0)+Isnull(BB.UTGST_PERCENT,0)) End ) End)))GSTPer,
  CONVERT(Numeric(18,0),(Case When FeeGivenAmt>0 Then 0 Else
  (Case  When GstApply='N' Then( FEE_DISCRIPTION*(GstPer/100.00)) Else
  (Isnull(BB.CGST_PAYABLE_AMOUNT,0)+Isnull(BB.SGST_PAYABLE_AMOUNT,0)+Isnull(BB.IGST_PAYABLE_AMOUNT,0)+
  Isnull(BB.UTGST_PAYABLE_AMOUNT,0)) End )End))GSTAmount ,
  TDS,CONVERT(Numeric(18,0),(Case When FeeGivenAmt>0 Then 0 Else  
  (Case When TDSApply='N' Then TDSPer Else isnull(CC.TDSPer1,0) End) End)) TDSPer,
  CONVERT(Numeric(18,0),(Case When FeeGivenAmt>0 Then 0 Else  
  (Case When TDSApply='N' Then ( FEE_DISCRIPTION*(TDSPer/100.00)) Else Isnull(CC.TDSAmt1,0) End) End))TDS_Amount
  ,TdsTxnId,IRR_Applicable,MFTT_Code,0 GAMount,0 TAmount
  From
  (
  Select TXN_ID,FEE_NAME,FEE_DISCRIPTION,GST,
  (Case When GstApply='Y'  Then GST_Amount Else 0 End)GST_Amount,
  TDS,(Case When TDSApply='Y'  Then TDS_Amount Else 0 End) TDS_Amount,FEE_TYPE,FEE_TIME_OF_COLLECTION_ID,
  IS_AMORTIZATION,AMORTIZATION_LEDGER_ID,Amortization_Tenure,TENOR,AMORTIZATION,TENURE,
  Br2.Drongk_Id StateId,AA.Drungkhag_Id CustStateId,TransDate,FEE_PERCENTAGE,FeeGivenAmt,
  GstApply,GstPer,TDSApply,TDSPer,IRR_Applicable,MFTT_Code,Deal_API_Id,TAmount
  From 
  (
    SELECT DISTINCT a.TXN_ID,B.MFTT_Name  FEE_NAME,Convert(Numeric(18,0),(Case When Isnull(A.FEE_AMOUNT,0)>0 Then Isnull(A.FEE_AMOUNT,0) 
    Else Isnull(Le.LOAN_AMOUNT_REQUESTED,0)*(Isnull(A.FEE_PERCENTAGE,0)/100.00) End)) FEE_DISCRIPTION,
    A.GST,A.GST_Amount,A.TDS,A.TDS_Amount,A.FEE_AMOUNT FeeGivenAmt,B.Txn_Id FEE_TYPE,a.TIME_OF_COLLECTION as FEE_TIME_OF_COLLECTION_ID    
    ,a.IS_AMORTIZATION,a.AMORTIZATION_LEDGER_ID,a.Amortization_Tenure,ML.ML_Name,MSDD.TENOR   
    ,a.AMORTIZATION,a.TENURE,le.FUNDING_LOCATION,acc.Drungkhag_Id,TransDate,a.FEE_PERCENTAGE,
    a.GST GstApply,Isnull(a.GstPer,0)GstPer,a.TDSApply,a.TDSPer,CASE when IRR_Applicable='Y' THEN 'Yes'  when IRR_Applicable='N' then 'No' END IRR_Applicable,MFTT_Code,
    Deal_API_Id,A.TAmount
    from LOAN_APLLICATION_FEE_DETAILS(NOLOCK)a  
    join MAST_LEAD_INFO le (nolock) on le.LEAD_ID=a.LEAD_ID 
    Join Mast_Management_Info(Nolock) Ma On Le.Lead_Id=Ma.PotentialId And Relationship='Borrower'
    Join
    (
     select top(1)PotentialID,Drungkhag_Id from Customer_Adress_Details(Nolock) 
     where PotentialID=@TXN_ID
    )Acc On A.LEAD_ID=Acc.PotentialID 
    Join View_BranchesAndRO(Nolock) BT On le.FUNDING_LOCATION=BT.Mbri_Id
    LEFT JOIN Mast_Financial_Transaction_Types(NOLOCK)b ON b.Txn_Id=a.FEE_TYPE    
    LEFT JOIN Mast_Ledger ML(NOLOCK) on ML.ml_id = a.AMORTIZATION_LEDGER_ID   
    LEFT OUTER JOIN Mast_Scheme_Details (NOLOCK)MSDD ON A.LEAD_ID=MSDD.PotentialNo   
    WHERE a.LEAD_ID=@TXN_ID  and a.TIME_OF_COLLECTION='DD'
  )AA 
  Join Mast_Branch_Info(Nolock) Br2 On AA.FUNDING_LOCATION=Br2.MBRI_ID
  )AA
  --Outer AppLy Dbo.UFN_GET_GST_PARAMETERS_Fee(AA.GST_Amount,0,StateId,CustStateId,TransDate,FEE_DISCRIPTION,'N','N',1) BB
  outer AppLy Dbo. UFN_GET_EXcluedGST( StateId,CustStateId,TransDate,Case When GST='Y' Then (case when  Deal_API_Id is not null then TAmount else FEE_DISCRIPTION end) Else 0 End )BB
  Outer Apply Dbo.udf_calc_TDS_Fee(TDS_Amount,FEE_DISCRIPTION,TransDate) CC
 END
 ELSE
 BEGIN
   select LEAD_ID,AAA.TXN_ID,  FEE_NAME, FEE_DISCRIPTION
   , GST,  GSTPer,  GSTAmount, TDS , TDSPer, TDS_Amount, FEE_TYPE,  
    FEE_TIME_OF_COLLECTION_ID,  FEE_TIME_OF_COLLECTION,
    FEE_BASED_ON,  FEE_BASED_ON_ID,  IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, ML_Name,  TENOR, STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
   TENURE,
   (Case When GST='Y' Then 
   case when  isnull(Deal_API_Id,0) <-1 then
   CONVERT(NUMERIC(18,2),isnull(TAmount,0)) else
   CONVERT(NUMERIC(18,2),isnull(FEE_AMOUNT,0)) end
   Else 
   case when  isnull(Deal_API_Id,0) <-1 then CONVERT(NUMERIC(18,2),isnull(TAmount,0)) Else CONVERT(NUMERIC(18,2),isnull(FEE_AMOUNT,0)) End End)
   FEE_AMOUNT, FEE_PERCENTAGE,  GstTxnId,  TdsTxnId,
    IRR_Applicable,MFTT_Code,  
    (Case When GST='Y' Then 
    CONVERT(NUMERIC(18,2),isnull(CGST_PAYABLE_AMOUNT,0)+isnull(SGST_PAYABLE_AMOUNT,0)+isnull(IGST_PAYABLE_AMOUNT,0)+isnull(UTGST_PAYABLE_AMOUNT,0))
    Else 0 End
    )GAMount  ,   
   CONVERT(NUMERIC(18,2),case when isnull(Deal_API_Id,0) <-1 then isnull(TAmount,0) else  isnull(FEE_AMOUNT,0)  end)+ (Case When GST='Y' Then 
    CONVERT(NUMERIC(18,2),isnull(CGST_PAYABLE_AMOUNT,0)+isnull(SGST_PAYABLE_AMOUNT,0)+isnull(IGST_PAYABLE_AMOUNT,0)+isnull(UTGST_PAYABLE_AMOUNT,0))
    Else 0 End
    ) TAmount,
    EFL_Flag
  from (
       select  LEAD_ID,AA.TXN_ID,  FEE_NAME, FEE_DISCRIPTION, GST,  GSTPer,  GSTAmount, TDS , TDSPer, TDS_Amount, FEE_TYPE,  
       FEE_TIME_OF_COLLECTION_ID,  FEE_TIME_OF_COLLECTION,
       FEE_BASED_ON,  FEE_BASED_ON_ID,  IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, ML_Name,  TENOR, STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
       TENURE,FEE_AMOUNT, FEE_PERCENTAGE,  GstTxnId,  TdsTxnId,
       IRR_Applicable,MFTT_Code,  GAMount  ,   TAmount
       ,FUNDING_LOCATION,Br2.Drongk_Id StateId,AA.Drungkhag_Id CustStateId,CURRENT_TRANSACTION_DATE,Deal_API_Id,
       EFL_Flag
       from (
       select f.LEAD_ID, f.TXN_ID, MFTT_Name FEE_NAME, FEE_DISCRIPTION, GST, 0 GSTPer, 0 GSTAmount, TDS ,0 TDSPer, TDS_Amount, FEE_TYPE,  
       TIME_OF_COLLECTION FEE_TIME_OF_COLLECTION_ID, case WHEN TIME_OF_COLLECTION='BD' THEN 'Callectable'
       WHEN TIME_OF_COLLECTION='DD' THEN 'Deductable' else  'Deductable' end
       FEE_TIME_OF_COLLECTION,
       0 FEE_BASED_ON, 0 FEE_BASED_ON_ID, 0 IS_AMORTIZATION, AMORTIZATION_LEDGER_ID, Amortization_Tenure ML_Name, 0 TENOR, f.STATUS, SECOUND_PARTY, ARTICLE, AMORTIZATION,
       TENURE, Convert(Numeric(18,0),(Case When Isnull(FEE_AMOUNT,0)>0 Then Isnull(FEE_AMOUNT,0) 
       Else Isnull(Le.LOAN_AMOUNT_REQUESTED,0)*(Isnull(FEE_PERCENTAGE,0)/100.00) End))
       FEE_AMOUNT, FEE_PERCENTAGE, 0 GstTxnId, 0 TdsTxnId,
       CASE when IRR_Applicable='Y' THEN 'Yes'  when IRR_Applicable='N' then 'No' END IRR_Applicable,MFTT_Code,
       GAMount  ,TAmount,FUNDING_LOCATION,acc.Drungkhag_Id,ll.CURRENT_TRANSACTION_DATE,Deal_API_Id,
       EFL_Flag
       from LOAN_APLLICATION_FEE_DETAILS(nolock)f
       Join Mast_Management_Info(Nolock) Ma On f.LEAD_ID=Ma.PotentialId And Relationship='Borrower'
       Join
        (
         select top(1)PotentialID,Drungkhag_Id from Customer_Adress_Details(Nolock) 
         where PotentialID=@TXN_ID
        )Acc On f.LEAD_ID=Acc.PotentialID 
       join Mast_Financial_Transaction_Types(nolock)t on t.Txn_Id=f.FEE_TYPE
       join MAST_LEAD_INFO le (nolock) on le.LEAD_ID=f.LEAD_ID 
       join LATESTTRANSACTIONDATE ll on ll.MBRI_ID=le.FUNDING_LOCATION
       where f.LEAD_ID=@TXN_ID
    )AA
  Join Mast_Branch_Info(Nolock) Br2 On AA.FUNDING_LOCATION=Br2.MBRI_ID
  )AAA
  outer AppLy Dbo. UFN_GET_EXcluedGST( StateId,CustStateId,CURRENT_TRANSACTION_DATE,Case When GST='Y' Then (case when  isnull(Deal_API_Id,0) <-1 then TAmount else FEE_AMOUNT end) Else 0 End )BB
 END 
 END   
 ELSE IF(@FLAG='DV')   
 BEGIN  
     IF NOT EXISTS(SELECT 'X' FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO WHERE CUSTOMER_ID=@LEAD_ID)  
     BEGIN  
   SELECT '0' as TXN_ID,TDCI.MDCI_DOC_CONFIG_TXNID,DOCUMENT_TYPE as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,TDCI.LEAD_MANDATORY as LEAD_MANDATORY  
    ,'' as MPU_FILEPATH,'' as MPU_FILENAME, '' as Relationship, '' DOC_DESCRIPTION  
    ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER  , '0' API 
   FROM MAST_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)MDC  
    LEFT JOIN TXN_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)TDCI ON MDC.TXN_ID = TDCI.MDCI_DOC_CONFIG_TXNID  
    left JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON TDCI.DOCUMENT_TYPE = MKD.Txn_id  
    WHERE MDC.CUSTOMER_TYPE= CASE WHEN @CUSTOMER_ID=1 THEN 'CO' WHEN @CUSTOMER_ID=2 THEN 'CM' END  
    AND TDCI.LEAD_MANDATORY='Y' AND MKD.Type='PR'  AND TDCI.LOAN_TYPE_ID=0
  END 
  ELSE  
  BEGIN  
		SELECT DISTINCT A.TXN_ID,isnull(API_DoCID,0)  AS MDCI_DOC_CONFIG_TXNID,A.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,B.DOC_NAME as DOCUMENT_TYPE, 
		''as LEAD_MANDATORY  --C.LEAD_MANDATORY
		,replace (A.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/','')
		as MPU_FILEPATH,
		replace (isnull(A.TCKD_ACTUAL_FILENAME,A.TCKD_SERVER_FILENAME),'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/','')
		as MPU_FILENAME, '' as Relationship  
		, A.TCKD_DESCRIPTION AS DOC_DESCRIPTION  
		,CASE WHEN B.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER, '0' API 
		FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)A  
		left JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)B ON A.TCKD_DOCUMENT_ID = B.TXN_ID  
		WHERE A.CUSTOMER_ID=@LEAD_ID   and lead_id is null AND ISNULL(API_DoCID,0)=0 ----jAYAM
		union all
		SELECT DISTINCT A.TXN_ID,isnull(API_DoCID,0)  AS MDCI_DOC_CONFIG_TXNID,A.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,
		B.DOC_NAME as DOCUMENT_TYPE, ''as LEAD_MANDATORY  --C.LEAD_MANDATORY
		,(select value from  udf_split(replace (A.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/',''),'/') where id=2)
		--replace (A.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/','')
		as MPU_FILEPATH,
		replace (isnull(A.TCKD_ACTUAL_FILENAME,A.TCKD_SERVER_FILENAME),'https://clik-jayam-uat.s3.ap-south-1.amazonaws.com/','')
		as MPU_FILENAME, '' as Relationship  
		, A.TCKD_DESCRIPTION AS DOC_DESCRIPTION  
		,CASE WHEN B.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER  , A.API_DoCID API
		FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)A  
		left JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)B ON A.TCKD_DOCUMENT_ID = B.TXN_ID
		join Txn_Cust_Doc_API(nolock)C on A.CUSTOMER_ID=C.MMI_ID and A.API_DoCID=C.TXN_ID
		WHERE A.CUSTOMER_ID=@LEAD_ID   and App_Type=0 ---CLICK
	  END   
 --END 
 end 
 IF @FLAG = 'DL'   
 BEGIN  
	DECLARE @DOC_TYPE_G VARCHAR(20)='' ,@LOAN_PRODUCT_G VARCHAR(50),@APIData int=0,@Jayamdata int=0

	SELECT @APIData=count(A.API_DoCID) FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)A
	join Txn_Cust_Doc_API(nolock)B on A.CUSTOMER_ID=B.MMI_ID and A.API_DoCID=B.TXN_ID
	WHERE field2=@Lead_Id and B.App_Type=0

	SELECT @Jayamdata=count(TXN_ID) FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK) WHERE LEAD_ID=@Lead_Id
	
    SELECT @LOAN_PRODUCT_G=ISNULL(PRODUCT,0) FROM Mast_Scheme_Details(NOLOCK) WHERE PotentialNo=@Lead_Id
 SELECT @DOC_TYPE_G=case WHEN RICB_Customer_Type_Id=1 then'CO' ELSE'CM'END FROM Mast_Account_Info(NOLOCK) WHERE TXN_ID=@CUSTOMER_ID  
 SELECT @LOAN_TYPE= CASE WHEN @LOAN_TYPE =0 THEN @LOAN_PRODUCT_G ELSE @LOAN_TYPE END
 

	IF (@Jayamdata>0 and @APIData>0) /* AND @LOAN_PRODUCT_G=@LOAN_TYPE*/
	BEGIN   
	print 'A'
		--SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,'' as LEAD_MANDATORY  
		--,KYC_DOC.TCKD_FILEPATH as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, 
		--KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
		--,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,
		--KYC_DOC.TXN_ID, '0' API
		--FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC  
		--LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
		--WHERE KYC_DOC.LEAD_ID=@Lead_Id AND ISNULL(KYC_DOC.API_DoCID,0)=0

		SELECT DISTINCT  KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,'' as LEAD_MANDATORY  
		,--KYC_DOC.TCKD_FILEPATH 
		case when KYC_DOC.TCKD_FILEPATH like'https://customerapp-appventure.s3.ap-south-1%' 
		then (select value from  udf_split(replace (KYC_DOC.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/',''),'/') where id=2)
		else KYC_DOC.TCKD_FILEPATH end
		as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, 
		KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
		,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,
		KYC_DOC.TXN_ID, '0' API
		FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC  
		LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
		WHERE KYC_DOC.LEAD_ID=@Lead_Id AND ISNULL(KYC_DOC.API_DoCID,0)=0
		UNION ALL
		SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME+' $API' as DOCUMENT_TYPE,'API' as LEAD_MANDATORY  
	   ,(select value from  udf_split(replace (KYC_DOC.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/',''),'/') where id=2)
	    as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
	   ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER 
	   ,KYC_DOC.TXN_ID, KYC_DOC.API_DoCID API
	   FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC 
	   join Txn_Cust_Doc_API(nolock)B on KYC_DOC.CUSTOMER_ID=B.MMI_ID and KYC_DOC.API_DoCID=B.TXN_ID
	   LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
	   WHERE B.field2=@Lead_Id and B.App_Type=0
		--SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME+' $API' as DOCUMENT_TYPE,'API' as LEAD_MANDATORY  
	 --  ,KYC_DOC.TCKD_FILEPATH as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
	 --  ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER 
	 --  ,KYC_DOC.TXN_ID, KYC_DOC.API_DoCID API
	 --  FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC 
	 --  join Txn_Cust_Doc_API(nolock)B on KYC_DOC.CUSTOMER_ID=B.MMI_ID and KYC_DOC.API_DoCID=B.TXN_ID
	 --  LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
	 --  WHERE B.field2=@Lead_Id and B.App_Type=0
  END
  else
  IF (@Jayamdata=0 and @APIData>0) /* AND @LOAN_PRODUCT_G=@LOAN_TYPE*/
	BEGIN   
		SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME+' $API' as DOCUMENT_TYPE,'API' as LEAD_MANDATORY  
	   ,(select value from  udf_split(replace (KYC_DOC.TCKD_FILEPATH,'https://customerapp-appventure.s3.ap-south-1.amazonaws.com/',''),'/') where id=2)
	    as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
	   ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER 
	   ,KYC_DOC.TXN_ID, KYC_DOC.API_DoCID API
	   FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC 
	   join Txn_Cust_Doc_API(nolock)B on KYC_DOC.CUSTOMER_ID=B.MMI_ID and KYC_DOC.API_DoCID=B.TXN_ID
	   LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
	   WHERE B.field2=@Lead_Id and B.App_Type=0
	
  END
   ELSE  IF (@Jayamdata>0 or @APIData=0)  
  BEGIN 
  print 'AA'
	SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,'' as LEAD_MANDATORY  
	,KYC_DOC.TCKD_FILEPATH as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
	,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,KYC_DOC.TXN_ID,'0' API  
	FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC  
	LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
	WHERE KYC_DOC.LEAD_ID=@Lead_Id and isnull(API_DoCID,0)=0 and Document_type='PO'
	union all
	SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,'' as LEAD_MANDATORY  
	,KYC_DOC.TCKD_FILEPATH as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
	,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,KYC_DOC.TXN_ID,'0' API  
	FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC  
	LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
	WHERE KYC_DOC.customer_id=@CUSTOMER_ID and isnull(API_DoCID,0)=0 and LEAD_ID is null
  end
  else
 BEGIN    
 IF EXISTS(SELECT 'X' FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK) WHERE CUSTOMER_ID=@CUSTOMER_ID )  
  BEGIN   
   SELECT DISTINCT KYC_DOC.TCKD_DOCUMENT_ID as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,'' as LEAD_MANDATORY  
   ,KYC_DOC.TCKD_FILEPATH as MPU_FILEPATH,KYC_DOC.TCKD_SERVER_FILENAME as MPU_FILENAME, '' as Relationship, KYC_DOC.TCKD_DESCRIPTION DOC_DESCRIPTION  
   ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,KYC_DOC.TXN_ID,'0' API  
  FROM TXN_CUSTOMER_KYC_DOCUMENTS_INFO(NOLOCK)KYC_DOC  
   LEFT JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON KYC_DOC.TCKD_DOCUMENT_ID = MKD.Txn_id  
   WHERE KYC_DOC.CUSTOMER_ID=@CUSTOMER_ID and isnull(API_DoCID,0)=0
   UNION ALL 
   SELECT DISTINCT DOCUMENT_TYPE as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,TDCI.LEAD_MANDATORY as LEAD_MANDATORY  
   ,'' as MPU_FILEPATH,'' as MPU_FILENAME, '' as Relationship, '' DOC_DESCRIPTION  
   ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER,0 TXN_ID ,'0' API  
   FROM MAST_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)MDC  
   LEFT JOIN TXN_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)TDCI ON MDC.TXN_ID = TDCI.MDCI_DOC_CONFIG_TXNID  AND TDCI.LOAN_TYPE_ID <>0
   left JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON TDCI.DOCUMENT_TYPE = MKD.Txn_id
   WHERE MDC.CUSTOMER_TYPE=@DOC_TYPE_G AND TDCI.LEAD_MANDATORY= CASE WHEN TDCI.LEAD_MANDATORY ='N' AND TDCI.PROCESS_MANDATORY='N'
   THEN 'NO' WHEN TDCI.LEAD_MANDATORY ='Y' AND TDCI.PROCESS_MANDATORY='N' THEN 'Y' WHEN TDCI.LEAD_MANDATORY ='N' AND TDCI.PROCESS_MANDATORY='Y'
   THEN 'N' ELSE 'Y' END
   AND TDCI.LOAN_TYPE_ID=@LOAN_TYPE
  END  
ELSE  
  BEGIN 
   SELECT DISTINCT DOCUMENT_TYPE as DOCUMENT_TYPE_ID,MKD.DOC_NAME as DOCUMENT_TYPE,TDCI.LEAD_MANDATORY as LEAD_MANDATORY  
   ,'' as MPU_FILEPATH,'' as MPU_FILENAME, '' as Relationship, '' DOC_DESCRIPTION  
  ,CASE WHEN MKD.Type='PO' THEN 'Loan Documents' ELSE 'KYC' END AS DOCUMENT_TYPE_MASTER  ,'0' API  
 FROM MAST_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)MDC  
   LEFT JOIN TXN_DOCUMENTS_CONFIGURATION_INFO(NOLOCK)TDCI ON MDC.TXN_ID = TDCI.MDCI_DOC_CONFIG_TXNID  
   left JOIN MAST_DOCUMENTS_MASTR_INFO(NOLOCK)MKD ON TDCI.DOCUMENT_TYPE = MKD.Txn_id  
   WHERE MDC.CUSTOMER_TYPE=@DOC_TYPE_G AND TDCI.PROCESS_MANDATORY='Y' /*TDCI.LEAD_MANDATORY='Y'*/ AND TDCI.LOAN_TYPE_ID=@LOAN_TYPE  -- MKD.Type= 'PO'
  END   
  END
  end 
 ELSE IF(@FLAG='CAD')
 BEGIN
  SELECT DISTINCT a.TXN_ID,CUSTOMER_ID,RICB_Branch_Office,REPLACE(CONVERT(VARCHAR(50),RICB_Date,106),'_','')AS RICB_Date,RICB_Customer_Type_Id  
  ,First_Name as RICB_CON_FirstName,Last_Name as RICB_CON_LastName,Middle_Name as RICB_Con_MiddleName,A.RICB_CON_Name as RICB_CON_Name,REPLACE(CONVERT(VARCHAR(50),RICB_CON_Date_of_Birth,106),'_','') AS RICB_CON_Date_of_Birth,RICB_CON_Occupation  
  ,FirmName as RICB_CON_FirmName ,RICB_CON_Sex,RICB_CON_Mobile_No,RICB_CON_Telephone_No,AADHAR,RICB_CON_Email_Address,RICB_CON_Nationality,RICB_CON_Base_On_Nationality  
  ,RICB_CON_Location,RICB_COM_Name_of_the_Business,RICB_Adhar_No,RICB_COM_CIT_BIT_No,Required_pan,rq_pan,RICB_COM_Licence_No,REPLACE(CONVERT(VARCHAR(50),RICB_COM_Date_of_Incorporation,106),'_','')AS RICB_COM_Date_of_Incorporation,RICB_COM_Validity  
  ,RICB_COM_Nature_of_Business,RICB_COM_Type_of_Business_Id,BOI.MBRI_Name AS Branch_Office_Name,A.KYC_CUST_PATH as Doc_Url,A.KYC_CUST_Name AS Doc_Name,  
  Document_Signature_Name,Document_Signature_Url,Document_Biometric_Name,Document_Biometric_url,RICB_Com_Organization_Type,Employee,Board_of_Directors
  ,A.RICB_CON_Salutation,A.RICB_COM_Salutation ,ClientPolitiallyExposed as Con_ClientPolitiallyExposed,PanNo Con_PanNo,MSG.Group_Name,RICB_CON_Fax_No
  FROM Mast_Account_Info(NOLOCK) A   
  LEFT JOIN Mast_Branch_Info(NOLOCK)BOI ON A.RICB_Branch_Office=BOI.MBRI_ID  
   LEFT JOIN MAST_SANY_GROUP_INFO(nolock) MSG ON MSG.TXN_ID=A.GROUP_CODE 
  WHERE CUSTOMER_ID =@CUSTOMER_ID
  --
 END  
 ELSE IF @FLAG='LBD'    
  BEGIN             
   IF EXISTS(select 'X' from MAST_PROPOSAL_BANK_DETAILS(nolock) WHERE CUSTOMER_ID=@CUSTOMER_ID  OR LEAD_ID=@LEAD_ID )   
BEGIN   
    select Bank_ID, IFSCCode, Bank_Name, Branch, AccountHolderName, AccountNumber, AccountType, MICR_CODE,Txn_ID,NACH,IS_PRIMARY,DOC_NAME,DOC_URL,BRANCH_ADDRESS
 ,''MinimumBal,''MaximumBal,''AverageBal,''NoOfYearsHeld,''ChequeReturns,''Remarks 
 from MAST_PROPOSAL_BANK_DETAILS(nolock)     
    WHERE CUSTOMER_ID=@CUSTOMER_ID  OR  LEAD_ID=@LEAD_ID  --CUSTOMER_ID=@CUSTOMER_ID OR  
   END    
  else    
   BEGIN    
    SELECT L.LEAD_ID, L.BANK_ID AS Bank_ID , L.IFSCCODE as IFSCCode, L.BANK_NAME AS Bank_Name, L.BRANCH AS Branch ,     
 L.AC_HOLDER_NAME as AccountHolderName , L.ACCOUNT_NUMBER as AccountNumber, L.AC_TYPE AS AccountType, L.MICR_CODE AS MICR_CODE,L.TXN_ID,L.NACH,L.IS_PRIMARY    
 ,L.DOC_NAME,L.DOC_URL,L.BRANCH_ADDRESS ,
 0 MinimumBal,0MaximumBal,0 AverageBal,'0' NoOfYearsHeld,'0'ChequeReturns,''Remarks,'' Account_Limit
 FROM MAST_LEAD_BANK_DETAILS_INFO (NOLOCK)L    
  left join (
   select sum(Average)/IDS Average,A.LeadId,A.IFSCCODE from Txn_Bank_Analysis_details(nolock)A
   left join 
    (
      select Customer_id,IFSCCODE,COUNT(*)IDS from Txn_Bank_Analysis_details(nolock)
      where LeadId=@LEAD_ID and Average>0
      group by Customer_id,IFSCCODE
    )B on B.Customer_id=A.Customer_id and A.IFSCCODE=B.IFSCCODE
   where LeadId =@LEAD_ID 
   group by A.LeadId,A.IFSCCODE,IDS
  )AA on AA.LeadId=L.LEAD_ID and AA.IFSCCODE=L.IFSCCODE
 LEFT OUTER JOIN Customer_Bank_Details (NOLOCK) C ON L.TXN_ID=C.LGBB_TXNID WHERE L.LEAD_ID=@LEAD_ID AND C.TXN_ID IS NULL    
 UNION    all
 SELECT NULL, convert(varchar(max),Bank_ID)Bank_ID, B.IFSCCode, Bank_Name, Branch, AccountHolderName, AccountNumber, AccountType,
 MICR_CODE,LGBB_TXNID AS TXN_ID ,NACH,IS_PRIMARY,DOC_NAME,DOC_URL,BRANCH_ADDRESS,
 MinimumBal,MaximumBal,isnull(Average,'0') AverageBal,NoOfYearsHeld,ChequeReturns,Remarks,Account_Limit
 FROM Customer_Bank_Details (NOLOCK)  B 
  left join (
   select sum(Average)/IDS Average,A.Customer_id,A.IFSCCODE from Txn_Bank_Analysis_details(nolock)A
   left join 
    (
      select Customer_id,IFSCCODE,COUNT(*)IDS from Txn_Bank_Analysis_details(nolock)
      where LeadId=@LEAD_ID and Average>0
      group by Customer_id,IFSCCODE
    )B on B.Customer_id=A.Customer_id and A.IFSCCODE=B.IFSCCODE
   where LeadId =@LEAD_ID 
   group by A.Customer_id,A.IFSCCODE,IDS
  )AA on AA.Customer_id=B.Customer_ID and AA.IFSCCODE=B.IFSCCode
 WHERE B.Customer_ID = @CUSTOMER_ID   
   END     
  END  
 ELSE IF @FLAG='PDC'    
 BEGIN         
    SELECT a.TxnID AS TXN_ID, a.MSPDC_Bank AS PDC_BANK,b.Bank_Name,a.MSPDC_BankBranch AS PDC_BRANCH,a.MSPDC_ChequeNo as CHEQUE_NO  
    ,CAST(a.MSPDC_ChequeAmount as NUMERIC(18,0)) as CHEQUE_AMOUNT,a.MPDC_NewRemarks AS REMARKS,Pdc_Doc_Name AS PDC_DOC_NAME,Pdc_Doc_Path as PDC_DOC_PATH ,REPLACE(CONVERT(VARCHAR(50),PDC_RETURN_DATE,106),'','_')AS PDC_RETURN_DATE  
    ,SPDC_CORIOR_ID,replace(convert(Varchar(50),SPDC_CORIOR_DATE,106),' ','-') as SPDC_CORIOR_DATE,SPDC_CORIOR_NUMBER,SPDC_VENDOR_ID,SPDC_RELATION_ID,SPDC_RELATION_NAME,SPDC_CUSTOMER_ID,SPDC_BANK_AC_NO
    ,COR.Corier_Name,VEN.Vendor_Name,mai.NAME,a.IFSC_TXNID AS MSPDC_IFSC_ID,IFC.IFSCCode AS MSPDC_IFSC_CODE
    FROM Mast_SPDC_Info(NOLOCK)a   
    LEFT JOIN  Mast_Bank_MasterNewInfo(NOLOCK)b ON a.MSPDC_Bank=b.Txn_ID  
   LEFT JOIN Mast_Corier_Name_Info(Nolock)COR on COR.Txn_Id=a.SPDC_CORIOR_ID
    LEFT JOIN Mast_Vendor_Name_Info(Nolock)VEN on VEN.Txn_Id=a.SPDC_VENDOR_ID
    Left join Mast_Account_Info(Nolock)MAI on MAi.TXN_ID=a.SPDC_CUSTOMER_ID
    LEFT JOIN Mast_IfscBank_Info(NOLOCK)IFC ON IFC.TxnID=a.IFSC_TXNID
    WHERE a.PotentialID=@TXN_ID  
 END   
 ELSE IF @FLAG='PDC_AUTH' 
 BEGIN         
    SELECT a.TxnID AS TXN_ID, a.MSPDC_Bank AS PDC_BANK,b.Bank_Name,a.MSPDC_BankBranch AS PDC_BRANCH,a.MSPDC_ChequeNo as CHEQUE_NO  
    ,CAST(a.MSPDC_ChequeAmount as NUMERIC(18,0)) as CHEQUE_AMOUNT,a.MPDC_NewRemarks AS REMARKS,Pdc_Doc_Name AS PDC_DOC_NAME,Pdc_Doc_Path as PDC_DOC_PATH ,REPLACE(CONVERT(VARCHAR(50),PDC_RETURN_DATE,106),'','_')AS PDC_RETURN_DATE  
    ,SPDC_CORIOR_ID,replace(convert(Varchar(50),SPDC_CORIOR_DATE,106),' ','-') as SPDC_CORIOR_DATE,SPDC_CORIOR_NUMBER,SPDC_VENDOR_ID,SPDC_RELATION_ID,SPDC_RELATION_NAME,SPDC_CUSTOMER_ID,SPDC_BANK_AC_NO
    ,COR.Corier_Name,VEN.Vendor_Name,mai.NAME,a.IFSC_TXNID AS MSPDC_IFSC_ID,IFC.IFSCCode AS MSPDC_IFSC_CODE,
  ''AccountNumber  
    FROM Track_Mast_SPDC_Info(NOLOCK)a   
    LEFT JOIN  Mast_Bank_MasterNewInfo(NOLOCK)b ON a.MSPDC_Bank=b.Txn_ID  
    LEFT JOIN Mast_Corier_Name_Info(Nolock)COR on COR.Txn_Id=a.SPDC_CORIOR_ID
    LEFT JOIN Mast_Vendor_Name_Info(Nolock)VEN on VEN.Txn_Id=a.SPDC_VENDOR_ID
    Left join Mast_Account_Info(Nolock)MAI on MAi.TXN_ID=a.SPDC_CUSTOMER_ID
    LEFT JOIN Mast_IfscBank_Info(NOLOCK)IFC ON IFC.TxnID=a.IFSC_TXNID
    WHERE a.PotentialID=@TXN_ID  and isnull(PDC_Auth_Flag,'N')='N'
 END 
  ELSE IF @FLAG='TSH'  
    BEGIN  
      SELECT Name_Of_Partner,CID_NO,Share_holding_Percentage,Document_Name,Document_Url
      ,NATIONAL_ID,NATIONAL_ID AS NATIONAL_NAME,Mobile_No Email,Email Mobile_No
       from TXN_Shareholder_Pattern_Details(nolock) A
       --LEFT JOIN MAST_NATIONALITY_MASTER_INFO(NOLOCK)MNI ON MNI.TXN_ID=A.NATIONAL_ID
      where A.CUSTOMER_ID=@CUSTOMER_ID  
    END  
 Else If @FLAG='CIF' 
 begin
  if (@TXN_ID<>0)
   begin
  if EXISTS(select 'a' from Mast_Account_Info where CIF=@Cifno)
    begin
    SET @MSG ='CIf Number  Already EXISTS'
    return
   end
  End
  else 
  begin
 SELECT''
   --if EXISTS(select 'a' from Mast_Account_Info where CIF=@Cifno and TXN_ID<>@TXN_ID )
   --begin
   --SET @MSG ='CIf Number  Already EXISTS  For Another Member'
   --return
   --End
  End
 end
end



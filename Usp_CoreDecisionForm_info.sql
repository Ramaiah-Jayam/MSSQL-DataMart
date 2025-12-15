USE EFL_Live ;

Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE [dbo].[Usp_CoreDecisionForm_info]                
 (                
 @UserID Int =null                
, @Lead_ID Int= null                
, @Decision_Authority Int= NULL                
, @Decision_AuthName varchar(250)= NULL                
, @Decision_AuthNameOther varchar(250)= NULL                
, @Approved_Exposure Money =NULL                
, @Sanctioned_SIDBI Int =NULL                
, @LTV Money =NULL                
, @Payment_Terms int= NULL                
, @PropOwner_Proof char(1) =NULL                
, @PropOwner_Copies Int =NULL                
, @EMI_Bank_Name varchar(250) =NULL                
, @EMI_AcNo varchar(50)= NULL                
, @GroupTurnover_PerY Money =NULL                
, @BankingScore Money =NULL                
, @FH_MOS_Score Money =NULL                
, @DMS_Score Money =NULL                
, @Customer_Score Money =NULL                
, @Security_Score Money =NULL                
, @Ele_Bill_PerM Money= NULL                
, @IRR Money =NULL                
, @Sanction_SolarPurch_Expo Money =null                
, @Sanction_SolarPurch_Fina Varchar(255)=null                
, @Sanction_StandMachine_Expo Money =null                
, @Sanction_StandMachine_Fina Varchar(255) =null                
, @Sanction_LAPCapital_Expo Money= null                
, @Sanction_LAPCapital_Fina Varchar(255)=null                
, @Sanction_BLCapital_Expo Money =null                
, @Sanction_BLCapital_Fina Varchar(255)=null                
, @Sanction_Industrial_Expo Money =null                
, @Sanction_Industrial_Fina Varchar(255)=null                
, @Sanction_BalanceTrans_Expo Money =null                
, @Sanction_BalanceTrans_Fina Varchar(255)=null                
, @Oppor_SolarPurch_Expo Money =null                
, @Oppor_SolarPurch_Type Varchar(max)=null                            
, @Oppor_SolarPurch_Reason Varchar(max)=null                            
, @Oppor_StandMachine_Expo Money =null                            
, @Oppor_StandMachine_Type Varchar(max) =null                            
, @Oppor_StandMachine_Reason Varchar(max)=null                            
, @Oppor_LAPCapital_Exposure Money =null                            
, @Oppor_LAPCapital_Type Varchar(max)=null                            
, @Oppor_LAPCapital_Reason Varchar(max)=null                            
, @Oppor_BLCapital_Expo Money =null                            
, @Oppor_BLCapital_Type Varchar(max)=null                            
, @Oppor_BLCapital_Reason Varchar(max)=null                            
, @Oppor_Industrial_Expo Money =null                            
, @Oppor_Industrial_Type Varchar(max)=null                            
, @Oppor_Industrial_Reason Varchar(max)=null                            
, @Oppor_DebtConsol_Expo Money =null                            
, @Oppor_DebtConsol_Type Varchar(max)=null                            
, @Oppor_DebtConsol_Reason Varchar(max)=null                            
, @Oppor_MachineLoanBT_Expo Money =null                            
, @Oppor_MachineLoanBT_Type Varchar(max)=null                            
, @Oppor_MachineLoanBT_Reason Varchar(max)=null                            
, @Oppor_PropLoanBT_Expo Money =null                            
, @Oppor_PropLoanBT_Type Varchar(max)=null                            
, @Oppor_PropLoanBT_Reason Varchar(max)=null                            
,@MSG varchar(max)=null output                            
, @FILTERTEXT varchar(max)=null                            
--Core Decision                            
, @NameOfManufacturer Varchar(max)=null                            
, @UpFrontMargin Varchar(max)=null                            
, @DefMargin Varchar(max)=null                            
, @DefMargin_FromMonth Varchar(255)= null                
, @DefMargin_ToMonth Varchar(255) =null                
, @NetTenure Varchar(255) =null      
, @Payment_DisbursementTerms Varchar(max)=null                            
,@Flag Varchar(max)=null      
--Personal Guarantee grid                            
, @PersonalGuarantee Varchar(max)=null                            
, @With1SPDC Varchar(max)=null                            
--CorporateGuarantee grid                            
, @CorporateGuarantee Varchar(max)=null       
, @WithSPDC Varchar(max)=null                            
, @SPDCNumber Varchar(max)=null                  
--AdditionalGuarantee grid                 
, @AdditionalGuarantee Varchar(max)=null                              
, @SPDC Varchar(max)=null                              
, @Borrower Varchar(max)=null                              
--Additional Sanction Conditions grid                
, @SanctionConditions Varchar(max)=null                            
--Special Conditions to be Mentioned in Sanction Letter (if any) add grid               
, @SanctionLetterConditions Varchar(max)=null                
--Any other Conditions to be Complied before Disbursement add grid                
, @DisbursementConditions Varchar(255)=null                
, @Rejection_Reasons_Basic int =null                
, @Rejection_Reasons_Security_Related int =null                
, @Rejection_Reasons_Financials_Banking_Related int =null                
, @Rejection_Reasons_Business_Related int =null                
, @Rejection_Reasons_Others Varchar(max)=null                            
,@modelid Varchar(max)=null                         
,@suppilerid Varchar(max)=null                            
,@TXN_IDS  varchar(max) =null                
,@Hold_Remarks varchar(max) = null                             
,@Drop  Varchar(255)=null                        
,@SECURITY_ID varchar(max) = null                         
,@Property_Type_Id varchar(max) = null                         
,@Property_Classification_Id varchar(max) = null                         
,@Description_Property varchar(max) = null                         
,@Collateral_LTV varchar(max) = null                         
,@Market_Value varchar(max) = null                         
,@Type_of_Mortgage varchar(max) = null                         
,@Collateral_Net_Tenure varchar(max) = null                         
,@P_D_Terms varchar(max) = null,                
----------special condition grid               
@Conditionname varchar(max)=null,              
@decisiontwo varchar(max)=null,              
@Condition varchar(max) = null,              
@Description varchar(max) = null              
 )                
 AS                
 BEGIN             
 BEGIN TRY                
 IF(@FLAG='I')                
 BEGIN                
   declare @TranDate date  
   select @TranDate=CURRENT_TRANSACTION_DATE from mast_lead_info(nolock)A  
   join LATESTTRANSACTIONDATE_DataMarrt B on A.FUNDING_LOCATION=B.MBRI_ID  
   where lead_id=@Lead_Id  
 if exists ( Select 'A' from txn_Sanction_Docu_info (Nolock) Where  Lead_ID=@Lead_Id)                    
 begin                    
  set @MSG='Selected Lead Moved Operation,So Update Not Possible '                    
  return                    
 End                    
  if exists ( Select 'A' from Txn_CoreDecisionForm_reject(Nolock) where lead_id=@Lead_ID)                
 begin                
  set @MSG='Selected Lead Rejected,So Update Not Possible '                
  return                
 End                
  begin transaction Decision                 
 Declare @TXN_ID Int = null                
 INSERT INTO audit_Txn_CoreDecisionForm_Hold               
 (Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue )               
 select Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue from Txn_CoreDecisionForm_Hold (nolock)               
 where lead_id=@Lead_ID              
 delete  from Txn_CoreDecisionForm_Hold where lead_id=@Lead_ID              
 INSERT INTO [Txn_CoreDecisionForm_Details_Audit]   
  (                
 TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies          
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId,First_tran_date                
  )                
  Select TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId ,Tran_Date                 
  From Txn_CoreDecisionForm_Details(nolock) Where Lead_ID=@Lead_ID        
        
  declare @lasttrandate date=null
  select top(1)@lasttrandate= First_tran_date From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID and First_tran_date is not null order by Txn_id  asc
         
  Delete From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID        
  print 'A'      
        
 INSERT INTO Txn_CoreDecisionForm_Details                 
  (                  
  TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure          
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId,Tran_Date,First_tran_date                    
  )                
 VALUES (                
  @Drop,@Lead_ID, @Decision_Authority, @Decision_AuthName, @Decision_AuthNameOther, @Approved_Exposure, @Sanctioned_SIDBI, @LTV, @Payment_Terms                
  , @PropOwner_Proof, @PropOwner_Copies, @EMI_Bank_Name, @EMI_AcNo, @GroupTurnover_PerY, @BankingScore, @FH_MOS_Score, @DMS_Score, @Customer_Score                
  , @Security_Score, @Ele_Bill_PerM, @IRR, @Sanction_SolarPurch_Expo, @Sanction_SolarPurch_Fina, @Sanction_StandMachine_Expo, @Sanction_StandMachine_Fina                
  , @Sanction_LAPCapital_Expo, @Sanction_LAPCapital_Fina, @Sanction_BLCapital_Expo, @Sanction_BLCapital_Fina, @Sanction_Industrial_Expo, @Sanction_Industrial_Fina                
  , @Sanction_BalanceTrans_Expo, @Sanction_BalanceTrans_Fina, @Oppor_SolarPurch_Expo, @Oppor_SolarPurch_Type, @Oppor_SolarPurch_Reason, @Oppor_StandMachine_Expo                
  , @Oppor_StandMachine_Type, @Oppor_StandMachine_Reason, @Oppor_LAPCapital_Exposure, @Oppor_LAPCapital_Type, @Oppor_LAPCapital_Reason, @Oppor_BLCapital_Expo                
  , @Oppor_BLCapital_Type, @Oppor_BLCapital_Reason, @Oppor_Industrial_Expo, @Oppor_Industrial_Type, @Oppor_Industrial_Reason, @Oppor_DebtConsol_Expo                
  , @Oppor_DebtConsol_Type, @Oppor_DebtConsol_Reason,@Oppor_MachineLoanBT_Expo, @Oppor_MachineLoanBT_Type, @Oppor_MachineLoanBT_Reason                
  , @Oppor_PropLoanBT_Expo, @Oppor_PropLoanBT_Type, @Oppor_PropLoanBT_Reason, @UserID,@TranDate,isnull(@lasttrandate,@TranDate))                    
  SET @TXN_ID = SCOPE_IDENTITY() ;  
  

  ----Grid Values taken into Temp Table                
  Select NM.Id , NM.Value NameOfManufacturer, Uf.Value UpFrontMargin, DM.Value DefMargin, FM.Value DefMargin_FromMonth, TM.Value DefMargin_ToMonth                
   , NT.Value NetTenure, DT.Value Payment_DisbursementTerms,gt.value modelid,ht.value suppilerid,Coll.value CollID                
  Into #Txn_CoreDecision_Details                
  From Udf_split(@NameOfManufacturer, '|') NM                
  JOIN Udf_split(@UpFrontMargin, '|') Uf ON NM.Id = Uf.Id                
  JOIN Udf_split(@DefMargin, '|') DM ON NM.Id = DM.Id                  
  JOIN Udf_split(@DefMargin_FromMonth, '|') FM ON NM.Id = FM.Id                  
  JOIN Udf_split(@DefMargin_ToMonth, '|') TM ON NM.Id = TM.Id                  
  JOIN Udf_split(@NetTenure, '|') NT ON NM.Id = NT.Id                  
  JOIN Udf_split(@Payment_DisbursementTerms, '|') DT ON NM.Id = DT.Id                
  JOIN Udf_split(@modelid, '|') gt ON NM.Id = gt.Id                
  JOIN Udf_split(@suppilerid, '|') ht ON NM.Id = ht.Id                
  join Udf_split(@TXN_IDS, '|') Coll ON Coll.Id = NM.Id                

 SELECT NM.Id , NM.Value PersonalGuarantee, Uf.Value With1SPDC                 
  INTO #Txn_PersonalGuarantee_Details                
  FROM Udf_split(@PersonalGuarantee, '|') NM                
  JOIN Udf_split(@With1SPDC, '|') Uf ON NM.Id = Uf.Id                
  
  SELECT CG.Id , CG.Value CorporateGuarantee, 'No' WithSPDC , N.Value SPDCNumber                 
  INTO #Txn_CorporateGuarantee_Details                
  FROM Udf_split(@CorporateGuarantee, '|') CG                
  left JOIN Udf_split(@WithSPDC, '|') SP ON CG.Id = SP.Id                
  JOIN Udf_split(@SPDCNumber, '|') N ON CG.Id = N.Id                  
  ----Additional Guarantee------                  
 
 SELECT AG.Id , AG.Value AdditionalGuarantee, SC.Value SPDC , B.Value Borrower                       
  INTO #Txn_AdditionGuarantee_Details                              
  FROM Udf_split(@AdditionalGuarantee, '|') AG                           
  JOIN Udf_split(@SPDC, '|') SC ON AG.Id = SC.Id              
  JOIN Udf_split(@Borrower, '|') B ON AG.Id = B.Id                   
  ----Grid Values Insert Into Grid Table Start                
 
 Insert Into [Audit_Txn_CoreDecision_Details] ( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )                
  Select CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid                 
  From Txn_CoreDecision_Details(nolock) Where  Lead_ID=@Lead_ID       
        
  Delete From Txn_CoreDecision_Details Where  Lead_ID=@Lead_ID  --vechile         
        
  INSERT INTO Txn_CoreDecision_Details                 
   ( CollTxn_id,CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )                
  Select convert(int,CollID), @TXN_ID , @Lead_ID, NameOfManufacturer , UpFrontMargin , DefMargin , DefMargin_FromMonth , DefMargin_ToMonth , NetTenure , Payment_DisbursementTerms , @UserID,modelid,suppilerid                 
  FROM #Txn_CoreDecision_Details   (nolock)              
  ORDER BY ID                

 Insert Into  [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId  from  Txn_PersonalGuarantee_Details(nolock)  where Lead_ID=@Lead_ID                
 Delete From Txn_PersonalGuarantee_Details  where Lead_ID=@Lead_ID                

 INSERT INTO Txn_PersonalGuarantee_Details                 
   ( CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId )                
  SELECT @TXN_ID, @Lead_ID, PersonalGuarantee , With1SPDC ,@UserID                 
  From #Txn_PersonalGuarantee_Details  (nolock)              
  ORDER BY ID                
 
 Insert Into [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId  from Txn_CorporateGuarantee_Details(nolock) where Lead_ID=@Lead_ID                
 delete From Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID                
 
 INSERT INTO Txn_CorporateGuarantee_Details                 
   ( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId )                
  SELECT @TXN_ID, @Lead_ID, CorporateGuarantee , WithSPDC , SPDCNumber , @UserID                  
  FROM #Txn_CorporateGuarantee_Details (nolock)               
  ORDER BY ID                

   Insert Into Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)                              
  Select CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId  from Txn_AdditionGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                              
  delete From Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID                              
 
 INSERT INTO Txn_AdditionGuarantee_Details                               
   ( CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId )                              
  SELECT @TXN_ID, @Lead_ID, AdditionalGuarantee , SPDC , Borrower , @UserID                    
  FROM #Txn_AdditionGuarantee_Details  (Nolock)                            
  ORDER BY ID                        
 
 Insert Into [Txn_SanctionConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
  Select  CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId  From Txn_SanctionConditions_Details(nolock) Where  Lead_ID=@Lead_ID                
 delete From Txn_SanctionConditions_Details where Lead_ID=@Lead_ID                

 INSERT INTO Txn_SanctionConditions_Details                 
   ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
  SELECT @TXN_ID, @Lead_ID, SD.Value , @UserID                 
  FROM Udf_split(@SanctionConditions, '|') SD                
 
 Insert Into  [Txn_SanctionLetterConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
  Select CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId  From   Txn_SanctionLetterConditions_Details(nolock) Where Lead_ID=@Lead_ID                
 delete From Txn_SanctionLetterConditions_Details where Lead_ID=@Lead_ID                

 INSERT INTO Txn_SanctionLetterConditions_Details                 
   ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
 SELECT @TXN_ID, @Lead_ID, SL.Value , @UserID                 
  FROM Udf_split(@SanctionLetterConditions, '|') SL                
 
 INSERT INTO Txn_DisbursementConditions_Details_aduit  ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )               
   Select CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId  From   Txn_DisbursementConditions_Details(nolock) Where Lead_ID=@Lead_ID                
  delete From Txn_DisbursementConditions_Details where Lead_ID=@Lead_ID               
 
 INSERT INTO Txn_DisbursementConditions_Details                 
   ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )                
  SELECT @TXN_ID, @Lead_ID, D.Value , @UserID                 
  FROM Udf_split(@DisbursementConditions, '|') D                
 update MAST_LEAD_INFO set STATUS='8' where LEAD_ID=@Lead_id                


 delete from Txn_Collateral_Core_Decision_Info where TCCDI_Lead_Id=@Lead_ID    -----Lan and buliding                    

 INSERT INTO Txn_Collateral_Core_Decision_Info(TCCDI_CDF_Txn_ID,TCCDI_Lead_Id,TCCDI_Security_Id,                        
  TCCDI_Property_TypeId,TCCDI_LTV,TCCDI_Description,TCCDI_Property_Classification_Id,                        
  TCCDI_Market_Value,TCCDI_Type_of_Mortgage,TCCDI_Net_Tenure,TCCDI_PD_Terms,TCCDI_UserId,TCCDI_Entry_Date)                        
  select Distinct @TXN_ID,@Lead_ID,NM.Value,Uf.Value,TM.Value,FM.Value,DM.Value,NT.Value,                        
  DT.Value,NA.Value,DA.Value,@UserId, GETDATE()                        
  From Udf_split(@SECURITY_ID, '|') NM                              
  Left JOIN Udf_split(@Property_Type_Id, '|') Uf ON NM.Id = Uf.Id                              
  Left JOIN Udf_split(@Property_Classification_Id, '|') DM ON NM.Id = DM.Id                              
  Left JOIN Udf_split(@Description_Property, '|') FM ON NM.Id = FM.Id                              
  Left JOIN Udf_split(@Collateral_LTV, '|') TM ON NM.Id = TM.Id                              
  Left JOIN Udf_split(@Market_Value, '|') NT ON NM.Id = NT.Id                              
  Left JOIN Udf_split(@Type_of_Mortgage, '|') DT ON NM.Id = DT.Id                        
  Left JOIN Udf_split(@Collateral_Net_Tenure, '|') NA ON NM.Id = NA.Id                              
  Left JOIN Udf_split(@P_D_Terms, '|') DA ON NM.Id = DA.Id  
  
        ---------------------Special condition Grid               
  delete from Mast_Core_Decision_save_Mitigates_Grid_Data where Lead_ID=@LEAD_ID            
  -----Mast_save_Mitigates_Grid_Data              
 INSERT INTO Mast_Core_Decision_save_Mitigates_Grid_Data(Lead_ID, Condition, Description)            
 SELECT @LEAD_ID, B.Value, C.Value              
 FROM dbo.Udf_Split(@Condition, '|') B               
 LEFT JOIN dbo.Udf_Split(@Description, '|') C ON B.Id = C.Id    

  INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)                        
  VALUES (GETDATE(), 8, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Completed');                

commit transaction Decision                
  set @MSG='Case Is Approved And Moved To CAM Generation'                
 END                
 IF(@FLAG = 'H')                
 BEGIN                    
  select @TranDate=CURRENT_TRANSACTION_DATE from mast_lead_info(nolock)A  
   join LATESTTRANSACTIONDATE_DataMarrt B on A.FUNDING_LOCATION=B.MBRI_ID  
   where lead_id=@Lead_ID 
 if exists(select 'X' From Txn_CoreDecisionForm_reject Where Lead_ID=@Lead_ID)              
 begin              
  set @MSG='Case Is Rejected, so stage changes not possiable'                
  return              
 end              
 begin transaction Decision               
 if not exists(select 'X' from Txn_CoreDecisionForm_Hold(nolock) where Lead_ID=@Lead_ID)                  
  begin                  
  INSERT INTO [Txn_CoreDecisionForm_Details_Audit]                 
  (                  
 TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  )                
  Select TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  From Txn_CoreDecisionForm_Details (Nolock)Where Lead_ID=@Lead_ID        
        
  Delete From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID       
        
Insert Into [Audit_Txn_CoreDecision_Details] ( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )        
 Select CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid                 
  From Txn_CoreDecision_Details (Nolock)Where  Lead_ID=@Lead_ID                
  Delete From Txn_CoreDecision_Details Where  Lead_ID=@Lead_ID                   
Insert Into  [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId  from  Txn_PersonalGuarantee_Details(Nolock)  where Lead_ID=@Lead_ID                
  Delete From Txn_PersonalGuarantee_Details  where Lead_ID=@Lead_ID                
  Insert Into [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId  from Txn_CorporateGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                
  delete From Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID                
   ---Additional Guarantee---                  
    Insert Into Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)                              
  Select CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId  from Txn_AdditionGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                               
  delete From Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID                   
---Additional Guarantee---                    
   Insert Into [Txn_SanctionConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
  Select  CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId  From Txn_SanctionConditions_Details(Nolock) Where  Lead_ID=@Lead_ID                
  delete From Txn_SanctionConditions_Details where Lead_ID=@Lead_ID               
    Insert Into  [Txn_SanctionLetterConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
  Select CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId  From   Txn_SanctionLetterConditions_Details (Nolock)Where Lead_ID=@Lead_ID                
  delete From Txn_SanctionLetterConditions_Details where Lead_ID=@Lead_ID               
  INSERT INTO Txn_DisbursementConditions_Details_aduit  ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )               
  Select CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId  From   Txn_DisbursementConditions_Details(Nolock) Where Lead_ID=@Lead_ID                
  delete From Txn_DisbursementConditions_Details where Lead_ID=@Lead_ID                   
INSERT INTO Txn_CoreDecisionForm_Hold               
(Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue,Tran_Date )                    
VALUES(@Lead_ID,@Hold_Remarks,GETDATE(),@UserId,@Drop,@TranDate)                    
  end              
  else              
  begin              
   INSERT INTO [Txn_CoreDecisionForm_Details_Audit]                 
  (                  
 TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  )                
  Select TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  From Txn_CoreDecisionForm_Details(Nolock) Where Lead_ID=@Lead_ID       
        
  Delete From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID        
        
Insert Into [Audit_Txn_CoreDecision_Details] ( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )                
  Select CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid                 
  From Txn_CoreDecision_Details (Nolock)Where  Lead_ID=@Lead_ID                
  Delete From Txn_CoreDecision_Details Where  Lead_ID=@Lead_ID                   
Insert Into  [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId  from  Txn_PersonalGuarantee_Details  (Nolock)where Lead_ID=@Lead_ID                
  Delete From Txn_PersonalGuarantee_Details  where Lead_ID=@Lead_ID                
  Insert Into [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId  from Txn_CorporateGuarantee_Details (Nolock)where Lead_ID=@Lead_ID                
  delete From Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID                
       ---Additional Guarantee--- 
    Insert Into Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)                              
  Select CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId  from Txn_AdditionGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                               
  delete From Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID                   
---Additional Guarantee---                         
   Insert Into [Txn_SanctionConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
  Select  CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId  From Txn_SanctionConditions_Details (Nolock)Where  Lead_ID=@Lead_ID                
  delete From Txn_SanctionConditions_Details where Lead_ID=@Lead_ID               
    Insert Into  [Txn_SanctionLetterConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
  Select CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId  From   Txn_SanctionLetterConditions_Details (Nolock)Where Lead_ID=@Lead_ID               delete From Txn_SanctionLetterConditions_Details where Lead_ID=@Lead_ID               
  INSERT INTO Txn_DisbursementConditions_Details_aduit  ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )               
  Select CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId  From   Txn_DisbursementConditions_Details(Nolock) Where Lead_ID=@Lead_ID                
  delete From Txn_DisbursementConditions_Details where Lead_ID=@Lead_ID               
   insert into audit_Txn_CoreDecisionForm_reject                
    (TypeValue,userid,Lead_ID,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,Rejection_Reasons_Business_Related,Rejection_Reasons_Others)               
    select TypeValue,userid,Lead_ID,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,Rejection_Reasons_Business_Related,Rejection_Reasons_Others              
 from Txn_CoreDecisionForm_reject(Nolock) where lead_id=@Lead_ID               
  delete from Txn_CoreDecisionForm_reject where lead_id=@Lead_ID              
 INSERT INTO audit_Txn_CoreDecisionForm_Hold               
 (Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue )               
 select Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue from Txn_CoreDecisionForm_Hold (nolock)               
 where lead_id=@Lead_ID              
 update Txn_CoreDecisionForm_Hold set Hold_Remarks=@Hold_Remarks,Hold_Date=GETDATE(),userid=@UserId,TypeValue=@Drop,Tran_Date=@TranDate                  
   where lead_id=@Lead_ID              
  end              
   update MAST_LEAD_INFO set STATUS='15' where LEAD_ID=@Lead_id                
    INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)                        
       VALUES (GETDATE(), 15, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision HOLD');                 
  SET @MSG = 'Case Holded Successfully'                
  SELECT @MSG                
 commit transaction Decision                
 END                
 IF(@FLAG = 'HH')                
 BEGIN                
 SELECT Hold_Remarks,TypeValue FROM Txn_CoreDecisionForm_Hold(NOLOCK) WHERE Lead_ID = @Lead_ID                
 END                
 if (@FLAG='R')                
 begin                
  select @TranDate=CURRENT_TRANSACTION_DATE from mast_lead_info(nolock)A  
   join LATESTTRANSACTIONDATE_DataMarrt B on A.FUNDING_LOCATION=B.MBRI_ID  
   where lead_id=@Lead_ID 
  begin transaction Decision                
  if not exists(select 'X' from Txn_CoreDecisionForm_reject(Nolock) where Lead_ID=@Lead_ID)              
  begin              
 INSERT INTO [Txn_CoreDecisionForm_Details_Audit]                 
 (       
 TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
 , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
 , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
 , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
 , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
 , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
 , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
 , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
 )                
 Select TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
 , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
 , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
 , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
 , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
 , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
 , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
 , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
 From Txn_CoreDecisionForm_Details(Nolock) Where Lead_ID=@Lead_ID                
 Delete From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID               
 Insert Into [Audit_Txn_CoreDecision_Details] ( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )                
 Select CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid                 
 From Txn_CoreDecision_Details (Nolock)Where  Lead_ID=@Lead_ID                
 Delete From Txn_CoreDecision_Details Where  Lead_ID=@Lead_ID                   
 Insert Into  [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)                
 Select CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId  from  Txn_PersonalGuarantee_Details(Nolock)  where Lead_ID=@Lead_ID                
 Delete From Txn_PersonalGuarantee_Details  where Lead_ID=@Lead_ID                
 Insert Into [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)                
 Select CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId  from Txn_CorporateGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                
 delete From Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID                
    ---Additional Guarantee---                  
    Insert Into Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)                              
  Select CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId  from Txn_AdditionGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                               
  delete From Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID                   
---Additional Guarantee---                            
 Insert Into [Txn_SanctionConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
 Select  CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId  From Txn_SanctionConditions_Details(Nolock) Where  Lead_ID=@Lead_ID                
 delete From Txn_SanctionConditions_Details where Lead_ID=@Lead_ID               
 Insert Into  [Txn_SanctionLetterConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
 Select CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId  From   Txn_SanctionLetterConditions_Details Where Lead_ID=@Lead_ID                
 delete From Txn_SanctionLetterConditions_Details where Lead_ID=@Lead_ID               
 INSERT INTO Txn_DisbursementConditions_Details_aduit  ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )               
 Select CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId  From   Txn_DisbursementConditions_Details(Nolock) Where Lead_ID=@Lead_ID                
 delete From Txn_DisbursementConditions_Details where Lead_ID=@Lead_ID               
 INSERT INTO audit_Txn_CoreDecisionForm_Hold               
 (Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue )               
 select Lead_ID,Hold_Remarks,Hold_Date,userid,TypeValue from Txn_CoreDecisionForm_Hold (nolock)               
 where lead_id=@Lead_ID              
 delete  from Txn_CoreDecisionForm_Hold where lead_id=@Lead_ID              
 insert into Txn_CoreDecisionForm_reject                
 (TypeValue,userid,Lead_ID,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,Rejection_Reasons_Business_Related,Rejection_Reasons_Others,Tran_Date)                    
 values(@Drop,@UserId,@Lead_ID,@Rejection_Reasons_Basic,@Rejection_Reasons_Security_Related,@Rejection_Reasons_Financials_Banking_Related,@Rejection_Reasons_Business_Related,@Rejection_Reasons_Others,@TranDate)                    
   --update MAST_LEAD_INFO set STATUS='9' where LEAD_ID=@Lead_id                
   --INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)                        
   --VALUES (GETDATE(), 9, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Rejected');                 
  end              
  else              
  begin              
    INSERT INTO [Txn_CoreDecisionForm_Details_Audit]                 
  (                  
 TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo       
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  )                
  Select TypeValue,Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies                
  , EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo                
  , Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo                
  , Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo                
  , Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure                
  , Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo                
  , Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo                
  , Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId                
  From Txn_CoreDecisionForm_Details (Nolock)Where Lead_ID=@Lead_ID                
  Delete From Txn_CoreDecisionForm_Details Where Lead_ID=@Lead_ID               
Insert Into [Audit_Txn_CoreDecision_Details] ( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid )                
Select CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms , Create_UserId,Modelid,Supplierid                 
  From Txn_CoreDecision_Details (Nolock)Where  Lead_ID=@Lead_ID                
  Delete From Txn_CoreDecision_Details Where  Lead_ID=@Lead_ID                   
Insert Into  [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId  from  Txn_PersonalGuarantee_Details (Nolock) where Lead_ID=@Lead_ID                
  Delete From Txn_PersonalGuarantee_Details  where Lead_ID=@Lead_ID                
  Insert Into [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)                
  Select CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId  from Txn_CorporateGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                
  delete From Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID                
    ---Additional Guarantee---                  
   Insert Into Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)                              
  Select CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId  from Txn_AdditionGuarantee_Details(Nolock) where Lead_ID=@Lead_ID                               
  delete From Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID                   
---Additional Guarantee---                            
   Insert Into [Txn_SanctionConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId )                
  Select  CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId  From Txn_SanctionConditions_Details(Nolock) Where  Lead_ID=@Lead_ID                
  delete From Txn_SanctionConditions_Details where Lead_ID=@Lead_ID        
    Insert Into [Txn_SanctionLetterConditions_Details_Aduit] ( CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId )                
  Select CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId  From   Txn_SanctionLetterConditions_Details(Nolock) Where Lead_ID=@Lead_ID                
  delete From Txn_SanctionLetterConditions_Details where Lead_ID=@Lead_ID               
  INSERT INTO Txn_DisbursementConditions_Details_aduit  ( CDF_Txn_ID , Lead_ID, DisbursementConditions, Create_UserId )               
  Select CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId  From   Txn_DisbursementConditions_Details(Nolock) Where Lead_ID=@Lead_ID                
  delete From Txn_DisbursementConditions_Details where Lead_ID=@Lead_ID               
 insert into audit_Txn_CoreDecisionForm_reject                
    (TypeValue,userid,Lead_ID,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,Rejection_Reasons_Business_Related,Rejection_Reasons_Others)               
    select TypeValue,userid,Lead_ID,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,Rejection_Reasons_Business_Related,Rejection_Reasons_Others              
 from Txn_CoreDecisionForm_reject (Nolock)where lead_id=@Lead_ID               
    update Txn_CoreDecisionForm_reject set Rejection_Reasons_Basic=@Rejection_Reasons_Basic,Rejection_Reasons_Security_Related=@Rejection_Reasons_Security_Related              
 ,Rejection_Reasons_Financials_Banking_Related=@Rejection_Reasons_Financials_Banking_Related,TypeValue=@Drop,              
 Rejection_Reasons_Business_Related=@Rejection_Reasons_Business_Related,Rejection_Reasons_Others=@Rejection_Reasons_Others,              
 userid=@UserId,Tran_Date=@TranDate                  
 where lead_id=@Lead_ID              
  end                  
 update MAST_LEAD_INFO set STATUS='14' where LEAD_ID=@Lead_id                
 INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)                        
 VALUES (GETDATE(), 14, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Rejected');                 
 commit transaction Decision                
  set @MSG='Case Rejected Successfully'                
 end                
 IF(@FLAG='L')                    
 BEGIN                     
  SELECT TOP(20) CONVERT(VARCHAR,LEAD_ID) LEAD_ID --, caa.Type_Of_Product, Caa.Name                
  FROM MAST_LEAD_INFO(nolock)ag                
  join mast_LoanProduct_info(nolock)mlp on mlp.mlp_id=ag.PRODUCT                
  join Mast_LoanCategory_Info(nolock)cae on cae.MCI_ID=mlp.MLP_Category                
  LEFT join Mats_Product_Category_Info(nolock)caa on caa.Txn_Id=cae.Product_Category_id                
  WHERE LEAD_ID LIKE '%'+@FILTERTEXT+'%'  and isnull(caa.Type_Of_Product,'B') in('C','B') --and ag.STATUS<>3                     
 END                   
IF(@FLAG='P')                
BEGIN  
	if exists(select 'X' from Txn_PersonalGuarantee_Details(nolock) where Lead_ID=@Lead_ID)
	begin
		select PersonalGuarantee,With1SPDC from Txn_PersonalGuarantee_Details where Lead_ID=@Lead_ID
	end
	else
	begin
		SELECT DISTINCT             
		a. Name AS PersonalGuarantee,                 
		CASE              
		WHEN b.SPDC = 1 THEN 'With SPDC'                 
		WHEN b.SPDC = 2 THEN 'With SPDC as per special condition'                 
		WHEN b.SPDC = 3 THEN 'Without SPDC'                 
		WHEN b.SPDC = 4 THEN 'Half-Yearly (All)'                 
		WHEN b.SPDC = 5 THEN 'Quarterly (All)'               
		WHEN b.SPDC = 6 THEN 'Quarterly for First 2 Quarters & Half-Yearly thereafter'                  
		WHEN b.SPDC = 7 THEN 'Parallel for First 6 Months & Half-Yearly thereafter'                  
		WHEN b.SPDC = 8 THEN 'Parallel (All)'           
		ELSE 'Unknown'                 
		END AS With1SPDC         
		FROM Mast_Account_Info (NOLOCK) A                
		LEFT JOIN Mast_Management_Info (NOLOCK) B ON A.CUSTOMER_ID = B.Customer_Id                
		WHERE  B.PotentialID =@Lead_ID   and  a.RICB_Customer_Type_Id not in ('2') and  b.Relationship not in ('BORROWER')  
   end
END                
IF(@FLAG='C')                
BEGIN   
if exists(select 'X' from Txn_CorporateGuarantee_Details(nolock) where Lead_ID=@Lead_ID)
	begin
		select CorporateGuarantee,SPDCnumber from Txn_CorporateGuarantee_Details where Lead_ID=@Lead_ID
	end
	else
	begin
   SELECT                  
    a.NAME AS CorporateGuarantee,                
    CASE                
        WHEN b.SPDC = 1 THEN 'With SPDC'                 
        WHEN b.SPDC = 2 THEN 'With SPDC as per special condition'                 
        WHEN b.SPDC = 3 THEN 'Without SPDC'                 
        WHEN b.SPDC = 4 THEN 'Half-Yearly (All)'                 
        WHEN b.SPDC = 5 THEN 'Quarterly (All)'                  
        WHEN b.SPDC = 6 THEN 'Quarterly for First 2 Quarters & Half-Yearly thereafter'                  
        WHEN b.SPDC = 7 THEN 'Parallel for First 6 Months & Half-Yearly thereafter'                  
        WHEN b.SPDC = 8 THEN 'Parallel (All)'                  
        ELSE 'Unknown'                 
    END AS SPDCnumber                
FROM                 
    Mast_Account_Info (NOLOCK) A                
LEFT JOIN                 
    Mast_Management_Info (NOLOCK) B ON A.CUSTOMER_ID = B.Customer_Id                
WHERE                 
    B.PotentialID = @Lead_ID  AND a.RICB_Customer_Type_Id NOT IN ('1')  AND b.Relationship NOT IN ('BORROWER'); 
	end
End                      
IF(@FLAG='AG')                              
BEGIN                          
 if exists(select 'X' from Txn_AdditionGuarantee_Details where Lead_ID=@Lead_ID)                      
 begin                      
    SELECT Distinct  AdditionalGuarantee,SPDC,                      
 Borrower FROM Txn_AdditionGuarantee_Details(Nolock)                          
   WHERE Lead_ID=@Lead_ID                    
end                      
else                      
begin                      
   SELECT Distinct  AdditionalGuarantee,SPDC,                      
  Borrower FROM Txn_AdditionGuarantee_Details(Nolock)                         
   WHERE Lead_ID=@Lead_ID                        
end                      
END                     
IF(@FLAG='SD')                
BEGIN                              
    SELECT Distinct SanctionConditions FROM Txn_SanctionConditions_Details (Nolock)WHERE Lead_ID=@Lead_ID                             
END                     
IF(@FLAG='SL')                              
BEGIN                              
    SELECT Distinct SanctionLetterConditions FROM Txn_SanctionLetterConditions_Details (Nolock)WHERE Lead_ID=@Lead_ID                              
END                              
IF(@FLAG='DI')                              
BEGIN                              
   SELECT Distinct DisbursementConditions FROM Txn_DisbursementConditions_Details (Nolock)WHERE Lead_ID=@Lead_ID                              
END                              
IF(@FLAG='V')                
BEGIN                
 SELECT  spp.sp_name [NameOfManufacturer],      
   isnull(A.UpFrontMargin,0) [UpFrontMargin],    
   isnull(A.DefMargin,0) as  DefMargin,        
   isnull(A.DefMargin_FromMonth,0) DefMargin_FromMonth,    
   isnull(a.DefMargin_ToMonth,0) DefMargin_ToMonth,    
   isnull(A.NetTenure,0) NetTenure,    
   tvpm.TXN_ID,msi.SP_NAME,j.NAME ,              
   msi.TXN_ID[suppilerid] ,    
   TVPM.TXN_ID[modelid],     
   A.CollTxn_id [TXN_ID],    
   A.Payment_DisbursementTerms as Payment_DisbursementTerms ,        
   muz.TCCDI_PD_Terms as P_D_Terms ,muz.TCCDI_Net_Tenure as Net_Tenure ,muz.TCCDI_Type_of_Mortgage as Type_of_Mortgage ,        
   muz.TCCDI_Market_Value as Market_Value,muz.TCCDI_LTV as LTV         
   FROM TXN_VEHICLE_PLANT_MACHINARY_INFO (NOLOCK)TVPM                 
   join MASTER_VEHICLE_PLANT_MACHINARY_INFO (NOLOCK)C on C.VPM_CODE=TVPM.VPM_CODE                
   left join Txn_CoreDecision_Details(nolock)A on A.Lead_ID=TVPM.lead_id and CollTxn_id=TVPM.TXN_ID           
   left join Txn_Collateral_Core_Decision_Info (nolock) muz on muz.TCCDI_Lead_Id = A.Lead_ID and muz.TCCDI_Security_Id  =A.Txn_ID     
   LEFT JOIN (                  
     SELECT SUM(ISNULL(LOAN_AMOUNT,0))AS LOAN_AMOUNT,VPM_CODE,STATUS_FLAG FROM TXN_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK)                   
     GROUP BY VPM_CODE,STATUS_FLAG                  
 )DVPMD ON TVPM.VPM_CODE=DVPMD.VPM_CODE AND DVPMD.STATUS_FLAG='P'                  
 left join Mast_Scheme_Details  (nolock)sc on sc.PotentialNo=TVPM.LEAD_ID                
 left join Mast_loanProduct_Info (nolock) mlp on mlp.Mlp_id=sc.PRODUCT                
 left join Mast_Suppliers_Info(nolock) msi on msi.TXN_ID =C.vpm_nameofsupplier                
 left join Mast_USP_Model_INFO (nolock) j on j.TXN_ID =C.vpm_model                
 left join Mast_Suppliers_Info (Nolock)spp on spp.TXN_ID=c.VPM_Manufacturer and spp.SP_Disbursement=2                 
  WHERE TVPM.Lead_Id=@Lead_ID                   
   --WHERE Lead_ID=@Lead_ID                
END                
IF(@FLAG='F')                
BEGIN                
if exists(select 'X' from Txn_CoreDecisionForm_Details where Lead_ID=@Lead_ID)                      
begin                      
        SELECT Distinct Oppor_SolarPurch_Type,Oppor_StandMachine_Type,Oppor_LAPCapital_Type,Oppor_BLCapital_Type,                              
  Oppor_Industrial_Type,Oppor_DebtConsol_Type,Oppor_MachineLoanBT_Type,Oppor_PropLoanBT_Type,                
  Decision_Authority,Payment_Terms, Decision_AuthName,Decision_AuthNameOther,Approved_Exposure,                              
  Sanctioned_SIDBI,LTV,isnull(D.Bank_Name,EMI_Bank_Name) As EMI_Bank_Name,PropOwner_Proof,PropOwner_Copies,                              
  isnull(B.PDC_BankAcNo,EMI_AcNo) as EMI_AcNo,GroupTurnover_PerY,BankingScore,FH_MOS_Score,DMS_Score,Customer_Score,                              
  Security_Score,Ele_Bill_PerM,IRR,Sanction_SolarPurch_Expo,Sanction_SolarPurch_Fina,                              
  Sanction_StandMachine_Expo,Sanction_StandMachine_Fina,Sanction_LAPCapital_Expo,                
  Sanction_LAPCapital_Fina,Sanction_BLCapital_Expo,Sanction_BLCapital_Fina,Sanction_Industrial_Expo,                
  Sanction_Industrial_Fina,Sanction_BalanceTrans_Expo,Sanction_BalanceTrans_Fina,Oppor_SolarPurch_Expo,                
  Oppor_SolarPurch_Reason,Oppor_StandMachine_Expo,Oppor_StandMachine_Reason,Oppor_Industrial_Expo,                
  Oppor_Industrial_Reason,Oppor_LAPCapital_Exposure,Oppor_LAPCapital_Reason,Oppor_BLCapital_Expo,                
  Oppor_BLCapital_Reason,Oppor_DebtConsol_Expo,Oppor_DebtConsol_Reason,Oppor_MachineLoanBT_Expo,                
  Oppor_MachineLoanBT_Reason,Oppor_PropLoanBT_Expo,Oppor_PropLoanBT_Reason ,TypeValue                
  FROM Txn_CoreDecisionForm_Details(nolock)  A                          
  left join Mast_Cus_bank_info(nolock) B on A.Lead_ID=B.Lead_ID                          
  left join Mast_IfscBank_Info(nolock)C on B.PDC_IFSC_TxnId=TxnID                            
  left join Mast_Bank_MasterNewInfo(nolock)D on D.Txn_ID=C.MBI_Name                            
  WHERE A.Lead_ID=@Lead_ID              
  END                
 else                      
 begin                      
    SELECT Distinct null Oppor_SolarPurch_Type,null Oppor_StandMachine_Type,null Oppor_LAPCapital_Type,null Oppor_BLCapital_Type,                              
  null Oppor_Industrial_Type,null Oppor_DebtConsol_Type,null Oppor_MachineLoanBT_Type,null Oppor_PropLoanBT_Type,                              
  null Decision_Authority,null Payment_Terms, null Decision_AuthName,null Decision_AuthNameOther,null Approved_Exposure,                              
  null Sanctioned_SIDBI,null LTV,D.Bank_Name As EMI_Bank_Name,null PropOwner_Proof,null PropOwner_Copies,                              
  PDC_BankAcNo EMI_AcNo,null GroupTurnover_PerY,null BankingScore,null FH_MOS_Score,null DMS_Score,null Customer_Score,                            
  null Security_Score,null Ele_Bill_PerM,null IRR,null Sanction_SolarPurch_Expo,null Sanction_SolarPurch_Fina,                
  null Sanction_StandMachine_Expo,null Sanction_StandMachine_Fina,null Sanction_LAPCapital_Expo,                              
  null Sanction_LAPCapital_Fina,null Sanction_BLCapital_Expo,null Sanction_BLCapital_Fina,null Sanction_Industrial_Expo,                              
  null Sanction_Industrial_Fina,null Sanction_BalanceTrans_Expo,null Sanction_BalanceTrans_Fina,null Oppor_SolarPurch_Expo,                              
  null Oppor_SolarPurch_Reason,null Oppor_StandMachine_Expo,null Oppor_StandMachine_Reason,null Oppor_Industrial_Expo,                              
  null Oppor_Industrial_Reason,null Oppor_LAPCapital_Exposure,null Oppor_LAPCapital_Reason,null Oppor_BLCapital_Expo,                              
  null Oppor_BLCapital_Reason,null Oppor_DebtConsol_Expo,null Oppor_DebtConsol_Reason,null Oppor_MachineLoanBT_Expo,                              
  null Oppor_MachineLoanBT_Reason,null Oppor_PropLoanBT_Expo,null Oppor_PropLoanBT_Reason ,null TypeValue                              
  FROM Mast_Cus_bank_info(nolock) B                             
  join Mast_IfscBank_Info(nolock)C on B.PDC_IFSC_TxnId=TxnID                            
  join Mast_Bank_MasterNewInfo(nolock)D on D.Txn_ID=C.MBI_Name                            
  WHERE B.Lead_ID=@Lead_ID                       
 end                      
END                              
if (@flag = 'M')              
begin              
  select   TypeValue,Rejection_Reasons_Basic,Rejection_Reasons_Security_Related,Rejection_Reasons_Financials_Banking_Related,                  
  Rejection_Reasons_Business_Related,Rejection_Reasons_Others FROM Txn_CoreDecisionForm_reject(Nolock) WHERE Lead_ID=@Lead_ID                   
  end              
    IF(@Flag = 'Z')-------special condition Grid               
 BEGIN              
 SELECT TxnID TXN_ID, Lead_ID,               
 case when Condition=1 then 'Credit'              
 when Condition=2 then 'Legal'              
 when Condition=3 then 'OPS'              
 when Condition=4 then 'OPS disbursal'              
 when Condition=5 then 'RCU'              
 when Condition=6 then 'Technical' end Condition,Condition  TxnID,  Description FROM               
 ---Mast_save_Mitigates_Grid_Data(NOLOCK)               
 Mast_Core_Decision_save_Mitigates_Grid_Data (NOLOCK)              
 WHERE Lead_ID =@Lead_ID              
 END                   
  if (@flag = 'CD')                            
begin                            
if exists(select 'X' from Txn_Collateral_Core_Decision_Info(Nolock) where TCCDI_Lead_Id=@Lead_ID)                          
Begin                        
 SELECT DISTINCT                 
    t.TXN_ID AS SECURITY_ID,      
    B.TXN_ID AS Property_Type_Id,                
    B.NAME AS Property_Type_Name,                
    TCCDI_LTV AS LTV,       
    TCCDI_Description AS SO_Building_Description,                
 Property_Classification As Property_Classification_Id,                
    CASE                 
        WHEN Property_Classification = 1 THEN 'SORP (within City Limits)'                
        WHEN Property_Classification = 2 THEN 'Rented/Vacant'                
        WHEN Property_Classification = 3 THEN 'Residential'                
        WHEN Property_Classification = 4 THEN 'Grampanchayat Property (Only SORP and SOCP)'                
        WHEN Property_Classification = 5 THEN 'SOCP (within City Limits)'                
        WHEN Property_Classification = 6 THEN 'SOCP (Others and not in Grampanchayat)'                
        WHEN Property_Classification = 10 THEN 'Industrial Property (in Govt. Ind. Area)'                
        WHEN Property_Classification = 7 THEN 'Industrial Property (in Pvt. Ind. Area + Within City)'                
        WHEN Property_Classification = 8 THEN 'Industrial Property (Others)'                
        WHEN Property_Classification = 9 THEN 'Rented (Commercial)'                
        WHEN Property_Classification = 28 THEN 'Residential Plot'                
        WHEN Property_Classification = 11 THEN 'Industrial Plot'                
        WHEN Property_Classification = 12 THEN 'Residential Flat'                
        WHEN Property_Classification = 13 THEN 'Commercial Flat'                
     WHEN Property_Classification = 14 THEN 'Bungalow/Villa'                
        WHEN Property_Classification = 15 THEN 'Commercial Plot'                
        WHEN Property_Classification = 16 THEN 'Row House'                
        WHEN Property_Classification = 17 THEN 'Within City Jurisdiction'                
        WHEN Property_Classification = 18 THEN 'Metropolitan'                
        WHEN Property_Classification = 19 THEN 'Tier 1'                
        WHEN Property_Classification = 20 THEN 'More Than 25 kms from City Border'                
        WHEN Property_Classification = 21 THEN 'Tier 3'                
        WHEN Property_Classification = 22 THEN 'Taluka Place'                
        WHEN Property_Classification = 23 THEN 'Village'                
        WHEN Property_Classification = 24 THEN 'Tier 2'                
        WHEN Property_Classification = 25 THEN 'Upto 25 kms from City Border'                
        WHEN Property_Classification = 26 THEN 'Beyond 50 kms from City Border + Having Minimum 100 Industrial Units'                
        WHEN Property_Classification = 27 THEN 'Within City Jurisdiction / Adjacent to City within 50 kms from City Border'                
        ELSE 'Unknown'                 
    END AS Property_Classification_Name,                
    TCCDI_Market_Value AS Market_Value,                
    TCCDI_Type_of_Mortgage AS Type_of_Mortgage,                
    TCCDI_Net_Tenure AS Net_Tenure,                
 TCCDI_PD_Terms As P_D_Terms                 
FROM MASTER_SECURITY_OFFERED_INFO (NOLOCK) A   
join TXN_SECURITY_OFFERED_INFO t on t.SO_CODE=a.SO_CODE  
JOIN MAST_PROPERTY_TYPE_INFO (NOLOCK) B ON A.SO_Property_Type = B.TXN_ID                
JOIN Txn_Collateral_Core_Decision_Info (NOLOCK) C ON C.TCCDI_Lead_Id=T.LEAD_ID and  t.TXN_ID  = C.TCCDI_Security_Id                
WHERE t.LEAD_ID = @Lead_ID                       
End                      
else                      
begin                      
SELECT DISTINCT                 
    t.TXN_ID AS SECURITY_ID,                
    B.TXN_ID AS Property_Type_Id,                
    B.NAME AS Property_Type_Name,                
    NULL AS LTV,                
    a.SO_Building_Description,                
    Property_Classification AS Property_Classification_Id,                
    CASE                 
        WHEN Property_Classification = 1 THEN 'SORP (within City Limits)'                
        WHEN Property_Classification = 2 THEN 'Rented/Vacant'                
        WHEN Property_Classification = 3 THEN 'Residential'                
        WHEN Property_Classification = 4 THEN 'Grampanchayat Property (Only SORP and SOCP)'                
        WHEN Property_Classification = 5 THEN 'SOCP (within City Limits)'                
        WHEN Property_Classification = 6 THEN 'SOCP (Others and not in Grampanchayat)'                
        WHEN Property_Classification = 10 THEN 'Industrial Property (in Govt. Ind. Area)'                
        WHEN Property_Classification = 7 THEN 'Industrial Property (in Pvt. Ind. Area + Within City)'  
        WHEN Property_Classification = 8 THEN 'Industrial Property (Others)'                
        WHEN Property_Classification = 9 THEN 'Rented (Commercial)'                
        WHEN Property_Classification = 28 THEN 'Residential Plot'            
        WHEN Property_Classification = 11 THEN 'Industrial Plot'                
        WHEN Property_Classification = 12 THEN 'Residential Flat'                
        WHEN Property_Classification = 13 THEN 'Commercial Flat'                
        WHEN Property_Classification = 14 THEN 'Bungalow/Villa'                
        WHEN Property_Classification = 15 THEN 'Commercial Plot'                
        WHEN Property_Classification = 16 THEN 'Row House'                
        WHEN Property_Classification = 17 THEN 'Within City Jurisdiction'                
        WHEN Property_Classification = 18 THEN 'Metropolitan'                
        WHEN Property_Classification = 19 THEN 'Tier 1'                
        WHEN Property_Classification = 20 THEN 'More Than 25 kms from City Border'                
        WHEN Property_Classification = 21 THEN 'Tier 3'                
        WHEN Property_Classification = 22 THEN 'Taluka Place'                
     WHEN Property_Classification = 23 THEN 'Village'                
        WHEN Property_Classification = 24 THEN 'Tier 2'                
        WHEN Property_Classification = 25 THEN 'Upto 25 kms from City Border'                
        WHEN Property_Classification = 26 THEN 'Beyond 50 kms from City Border + Having Minimum 100 Industrial Units'                
        WHEN Property_Classification = 27 THEN 'Within City Jurisdiction / Adjacent to City within 50 kms from City Border'                
        ELSE 'Unknown'                
    END AS Property_Classification_Name,                
    NULL AS Market_Value,                
    NULL AS Type_of_Mortgage,                
    NULL AS Net_Tenure,     
    NULL AS P_D_Terms                
FROM MASTER_SECURITY_OFFERED_INFO (NOLOCK) A    
join TXN_SECURITY_OFFERED_INFO t on t.SO_CODE=a.SO_CODE  
JOIN MAST_PROPERTY_TYPE_INFO (NOLOCK) B ON A.SO_Property_Type = B.TXN_ID                
WHERE t.LEAD_ID = @Lead_ID                
End                      
  end                   
END TRY                              
BEGIN CATCH                
 -- Log exceptions or errors                
 INSERT INTO Exceptions (Exception, Form, DATE, Uid)                
 VALUES (Error_Message() + 'At Line No :' + CAST(Error_Line() AS VARCHAR) + ':' + CONVERT(VARCHAR, ''), ERROR_PROCEDURE(), GetDate(), NULL)                
 SELECT Error_Message() message, 'False' STATUS            
END CATCH                
END



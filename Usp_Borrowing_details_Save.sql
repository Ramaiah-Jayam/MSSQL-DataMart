Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE proc Usp_Borrowing_details_Save          
(          
@Flag char(2)=null,        
@lead_id int=null        
,@NewInternal int=null,@SourceSystem int=null,@LiabilityType varchar(250)=null,@loantype_new int=null,@InstitutionName  varchar(250)          
=null,@PrincipalOutstanding money=null,@JointLiability char(1)=null,@JointLiabilityPercentage money=null,@AccountNumber varchar(100)          
=null,@SanctionAmount money=null,@EMIStartDate datetime=null,@MOB varchar(250)=null,@Maturity datetime=null,@InstallmentFrequency int=null,@Amount money          
=null,@ROIPercentage money=null,@NoofDefaultsint int=null,@Considerforobligation char(1)=null,@IsBalanceTransfer char(1)=null,@ClosureAmount money          
=null,@EndUseofLoan varchar(250)=null,@SecurityGiven varchar(250)=null,@Description varchar(250)=null,@ClosureDate datetime=null,@Comments varchar(250)          
=null,@Month varchar(250)=null,@Year varchar(250)=null,@EMIClearanceDateStatus varchar(250)=null,@NoofBouncings  varchar(250)=null,@Customer_name varchar (100)=null,          
@CIBIL int=null,@dl6Months int=null,@BankName varchar(250)=null,@MDTI_USERID int=null,@Customer_id INT = NULL,          
@txn_id int = null, @Msg varchar(max) output          
)          
As          
begin          
 begin try          
 IF @Flag = 'I'          
 begin          
 if exists ( Select 'A' from txn_Sanction_Docu_info (Nolock) Where  Lead_ID=@Lead_Id)          
 begin          
  select @Msg='Selected Lead Moved Operation,So Update Not Possible '          
  return          
 End          
 ELSE          
 BEGIN          
 begin Tran Borroweing_detals          
 --insert into audit_Txn_Borrowing_details(lead_id , NewInternal ,SourceSystem ,LiabilityType ,loantype_new ,InstitutionName  ,PrincipalOutstanding           
 --,JointLiability ,JointLiabilityPercentage ,AccountNumber,SanctionAmount ,EMIStartDate ,MOB ,Maturity           
 --,InstallmentFrequency ,Amount ,ROIPercentage ,NoofDefaultsint ,Considerforobligation ,IsBalanceTransfer ,ClosureAmount           
 --,EndUseofLoan ,SecurityGiven ,Description ,ClosureDate ,Comments ,Month ,Year           
 --,EMIClearanceDateStatus ,NoofBouncings  ,CIBIL ,dl6Months ,BankName ,Userid ,Customer_id)          
 --select lead_id , NewInternal ,SourceSystem ,LiabilityType ,loantype_new ,InstitutionName  ,PrincipalOutstanding           
 --,JointLiability ,JointLiabilityPercentage ,AccountNumber,SanctionAmount ,EMIStartDate ,MOB ,Maturity           
 --,InstallmentFrequency ,Amount ,ROIPercentage ,NoofDefaultsint ,Considerforobligation ,IsBalanceTransfer ,ClosureAmount           
 --,EndUseofLoan ,SecurityGiven ,Description ,ClosureDate ,Comments ,Month ,Year           
 --,EMIClearanceDateStatus ,NoofBouncings  ,CIBIL ,dl6Months ,BankName ,Userid ,Customer_id from Txn_Borrowing_details(nolock)          
 --where   Customer_id=@Customer_id and lead_id=@lead_id          
 --delete from Txn_Borrowing_details where txn_id = @txn_id --AND  Customer_id=@Customer_id and lead_id=@lead_id          
 insert into Txn_Borrowing_details(lead_id , NewInternal ,SourceSystem ,LiabilityType ,loantype_new ,InstitutionName  ,PrincipalOutstanding           
 ,JointLiability ,JointLiabilityPercentage ,AccountNumber,SanctionAmount ,EMIStartDate ,MOB ,Maturity           
 ,InstallmentFrequency ,Amount ,ROIPercentage ,NoofDefaultsint ,Considerforobligation ,IsBalanceTransfer ,ClosureAmount           
 ,EndUseofLoan ,SecurityGiven ,Description ,ClosureDate ,Comments ,Month ,Year           
 ,EMIClearanceDateStatus ,NoofBouncings  ,CIBIL ,dl6Months ,BankName ,Userid ,Customer_id)          
 values(@lead_id , @NewInternal ,@SourceSystem ,@LiabilityType ,@loantype_new ,@InstitutionName  ,@PrincipalOutstanding           
 ,@JointLiability ,@JointLiabilityPercentage ,@AccountNumber,@SanctionAmount ,@EMIStartDate ,@MOB ,@Maturity           
 ,@InstallmentFrequency ,@Amount ,@ROIPercentage ,@NoofDefaultsint ,@Considerforobligation ,@IsBalanceTransfer ,@ClosureAmount           
 ,@EndUseofLoan ,@SecurityGiven ,@Description ,@ClosureDate ,@Comments ,@Month ,@Year           
 ,@EMIClearanceDateStatus ,@NoofBouncings  ,@CIBIL ,@dl6Months ,@BankName ,@MDTI_USERID,@Customer_id)          
        
 COMMIT Tran Borroweing_detals          
 SET @Msg='Saved Successfully'          
 SELECT @Msg          
 END          
 END          
 ELSE IF @Flag = 'D'          
    BEGIN          
        
        
 insert into audit_Txn_Borrowing_details(lead_id , NewInternal ,SourceSystem ,LiabilityType ,loantype_new ,InstitutionName  ,PrincipalOutstanding           
 ,JointLiability ,JointLiabilityPercentage ,AccountNumber,SanctionAmount ,EMIStartDate ,MOB ,Maturity           
 ,InstallmentFrequency ,Amount ,ROIPercentage ,NoofDefaultsint ,Considerforobligation ,IsBalanceTransfer ,ClosureAmount           
 ,EndUseofLoan ,SecurityGiven ,Description ,ClosureDate ,Comments ,Month ,Year           
 ,EMIClearanceDateStatus ,NoofBouncings  ,CIBIL ,dl6Months ,BankName ,Userid ,Customer_id)          
 select lead_id , NewInternal ,SourceSystem ,LiabilityType ,loantype_new ,InstitutionName  ,PrincipalOutstanding           
 ,JointLiability ,JointLiabilityPercentage ,AccountNumber,SanctionAmount ,EMIStartDate ,MOB ,Maturity           
 ,InstallmentFrequency ,Amount ,ROIPercentage ,NoofDefaultsint ,Considerforobligation ,IsBalanceTransfer ,ClosureAmount           
 ,EndUseofLoan ,SecurityGiven ,Description ,ClosureDate ,Comments ,Month ,Year           
 ,EMIClearanceDateStatus ,NoofBouncings  ,CIBIL ,dl6Months ,BankName ,Userid ,Customer_id from Txn_Borrowing_details(nolock)          
 where  txn_id = @txn_id          
 delete from Txn_Borrowing_details where txn_id = @txn_id --AND  Customer_id=@Customer_id and lead_id=@lead_id          
        
        
        
        
        DELETE FROM Txn_Borrowing_details WHERE txn_id = @txn_id;          
        SET @Msg = 'Deleted Successfully'          
        SELECT @Msg          
    END          
        
        
    IF @Flag = 'U'        
 if exists ( Select 'A' from txn_Sanction_Docu_info (Nolock) Where  Lead_ID=@lead_id)            
 begin            
  set @Msg='Selected Lead Moved Operation,So Update Not Possible '            
  return            
 End       
    BEGIN          
            UPDATE Txn_Borrowing_details          
            SET           
                NewInternal = @NewInternal,SourceSystem = @SourceSystem,LiabilityType = @LiabilityType,loantype_new = @loantype_new,          
                InstitutionName = @InstitutionName,PrincipalOutstanding = @PrincipalOutstanding,JointLiability = @JointLiability,          
                JointLiabilityPercentage = @JointLiabilityPercentage,AccountNumber = @AccountNumber,SanctionAmount = @SanctionAmount,          
                EMIStartDate = @EMIStartDate,MOB = @MOB,Maturity = @Maturity,InstallmentFrequency = @InstallmentFrequency,          
                Amount = @Amount,ROIPercentage = @ROIPercentage,NoofDefaultsint = @NoofDefaultsint,Considerforobligation = @Considerforobligation,          
                IsBalanceTransfer = @IsBalanceTransfer,ClosureAmount = @ClosureAmount,EndUseofLoan = @EndUseofLoan,SecurityGiven = @SecurityGiven,          
                Description = @Description,ClosureDate = @ClosureDate,Comments = @Comments,Month = @Month,Year = @Year,          
                EMIClearanceDateStatus = @EMIClearanceDateStatus,NoofBouncings = @NoofBouncings,CIBIL = @CIBIL,dl6Months = @dl6Months,          
                BankName = @BankName  WHERE txn_id = @txn_id --AND lead_id = @Lead_Id          
           SET @Msg = 'Updated Successfully';          
            SELECT @Msg          
            END          
 End Try          
 Begin Catch          
  Rollback Tran Borroweing_detals          
   Insert into Exceptions(Exception,Form,Date,Uid)          
   values(Error_Message() + 'At Line No :'+ Cast(Error_Line() as varchar),ERROR_PROCEDURE(),GetDate(),@MDTI_USERID)          
 End Catch          
end 


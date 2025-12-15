USE EFL_Live

CREATE PROCEDURE [dbo].[Usp_CoreDecisionForm_info] (
	@UserID INT = NULL, @Lead_ID INT = NULL, @Decision_Authority INT = NULL, @Decision_AuthName VARCHAR(250) = NULL
	, @Decision_AuthNameOther VARCHAR(250) = NULL, @Approved_Exposure MONEY = NULL, @Sanctioned_SIDBI INT = NULL
	, @LTV MONEY = NULL, @Payment_Terms INT = NULL, @PropOwner_Proof CHAR(1) = NULL, @PropOwner_Copies INT = NULL
	, @EMI_Bank_Name VARCHAR(250) = NULL, @EMI_AcNo VARCHAR(50) = NULL, @GroupTurnover_PerY MONEY = NULL
	, @BankingScore MONEY = NULL, @FH_MOS_Score MONEY = NULL, @DMS_Score MONEY = NULL, @Customer_Score MONEY = NULL
	, @Security_Score MONEY = NULL, @Ele_Bill_PerM MONEY = NULL, @IRR MONEY = NULL, @Sanction_SolarPurch_Expo MONEY = NULL
	, @Sanction_SolarPurch_Fina VARCHAR(255) = NULL, @Sanction_StandMachine_Expo MONEY = NULL
	, @Sanction_StandMachine_Fina VARCHAR(255) = NULL, @Sanction_LAPCapital_Expo MONEY = NULL
	, @Sanction_LAPCapital_Fina VARCHAR(255) = NULL, @Sanction_BLCapital_Expo MONEY = NULL
	, @Sanction_BLCapital_Fina VARCHAR(255) = NULL, @Sanction_Industrial_Expo MONEY = NULL
	, @Sanction_Industrial_Fina VARCHAR(255) = NULL, @Sanction_BalanceTrans_Expo MONEY = NULL
	, @Sanction_BalanceTrans_Fina VARCHAR(255) = NULL, @Oppor_SolarPurch_Expo MONEY = NULL
	, @Oppor_SolarPurch_Type VARCHAR(max) = NULL, @Oppor_SolarPurch_Reason VARCHAR(max) = NULL
	, @Oppor_StandMachine_Expo MONEY = NULL, @Oppor_StandMachine_Type VARCHAR(max) = NULL
	, @Oppor_StandMachine_Reason VARCHAR(max) = NULL, @Oppor_LAPCapital_Exposure MONEY = NULL
	, @Oppor_LAPCapital_Type VARCHAR(max) = NULL, @Oppor_LAPCapital_Reason VARCHAR(max) = NULL
	, @Oppor_BLCapital_Expo MONEY = NULL, @Oppor_BLCapital_Type VARCHAR(max) = NULL
	, @Oppor_BLCapital_Reason VARCHAR(max) = NULL, @Oppor_Industrial_Expo MONEY = NULL
	, @Oppor_Industrial_Type VARCHAR(max) = NULL, @Oppor_Industrial_Reason VARCHAR(max) = NULL
	, @Oppor_DebtConsol_Expo MONEY = NULL, @Oppor_DebtConsol_Type VARCHAR(max) = NULL
	, @Oppor_DebtConsol_Reason VARCHAR(max) = NULL, @Oppor_MachineLoanBT_Expo MONEY = NULL
	, @Oppor_MachineLoanBT_Type VARCHAR(max) = NULL, @Oppor_MachineLoanBT_Reason VARCHAR(max) = NULL
	, @Oppor_PropLoanBT_Expo MONEY = NULL, @Oppor_PropLoanBT_Type VARCHAR(max) = NULL
	, @Oppor_PropLoanBT_Reason VARCHAR(max) = NULL, @MSG VARCHAR(max) = NULL OUTPUT, @FILTERTEXT VARCHAR(max) = NULL
	--Core Decision                            
	, @NameOfManufacturer VARCHAR(max) = NULL, @UpFrontMargin VARCHAR(max) = NULL, @DefMargin VARCHAR(max) = NULL
	, @DefMargin_FromMonth VARCHAR(255) = NULL, @DefMargin_ToMonth VARCHAR(255) = NULL, @NetTenure VARCHAR(255) = NULL
	, @Payment_DisbursementTerms VARCHAR(max) = NULL, @Flag VARCHAR(max) = NULL
	--Personal Guarantee grid                            
	, @PersonalGuarantee VARCHAR(max) = NULL, @With1SPDC VARCHAR(max) = NULL
	--CorporateGuarantee grid                            
	, @CorporateGuarantee VARCHAR(max) = NULL, @WithSPDC VARCHAR(max) = NULL, @SPDCNumber VARCHAR(max) = NULL
	--AdditionalGuarantee grid                 
	, @AdditionalGuarantee VARCHAR(max) = NULL, @SPDC VARCHAR(max) = NULL, @Borrower VARCHAR(max) = NULL
	--Additional Sanction Conditions grid                
	, @SanctionConditions VARCHAR(max) = NULL
	--Special Conditions to be Mentioned in Sanction Letter (if any) add grid               
	, @SanctionLetterConditions VARCHAR(max) = NULL
	--Any other Conditions to be Complied before Disbursement add grid                
	, @DisbursementConditions VARCHAR(255) = NULL, @Rejection_Reasons_Basic INT = NULL
	, @Rejection_Reasons_Security_Related INT = NULL, @Rejection_Reasons_Financials_Banking_Related INT = NULL
	, @Rejection_Reasons_Business_Related INT = NULL, @Rejection_Reasons_Others VARCHAR(max) = NULL
	, @modelid VARCHAR(max) = NULL, @suppilerid VARCHAR(max) = NULL, @TXN_IDS VARCHAR(max) = NULL
	, @Hold_Remarks VARCHAR(max) = NULL, @Drop VARCHAR(255) = NULL, @SECURITY_ID VARCHAR(max) = NULL
	, @Property_Type_Id VARCHAR(max) = NULL, @Property_Classification_Id VARCHAR(max) = NULL
	, @Description_Property VARCHAR(max) = NULL, @Collateral_LTV VARCHAR(max) = NULL
	, @Market_Value VARCHAR(max) = NULL, @Type_of_Mortgage VARCHAR(max) = NULL, @Collateral_Net_Tenure VARCHAR(max) = NULL
	, @P_D_Terms VARCHAR(max) = NULL,
	----------special condition grid               
	@Conditionname VARCHAR(max) = NULL, @decisiontwo VARCHAR(max) = NULL, @Condition VARCHAR(max) = NULL, @Description VARCHAR(max) = NULL
	)
AS
BEGIN
	BEGIN TRY
		IF (@FLAG = 'I')
		BEGIN
			DECLARE @TranDate DATE

			SELECT @TranDate = CURRENT_TRANSACTION_DATE
			FROM mast_lead_info(NOLOCK) A
			JOIN LATESTTRANSACTIONDATE_DataMarrt B ON A.FUNDING_LOCATION = B.MBRI_ID
			WHERE lead_id = @Lead_Id

			IF EXISTS (	SELECT 'A'	FROM txn_Sanction_Docu_info(NOLOCK)	WHERE Lead_ID = @Lead_Id	)
			BEGIN
				SET @MSG = 'Selected Lead Moved Operation,So Update Not Possible '

				RETURN
			END

			IF EXISTS ( SELECT 'A' FROM Txn_CoreDecisionForm_reject(NOLOCK) WHERE lead_id = @Lead_ID )
			BEGIN
				SET @MSG = 'Selected Lead Rejected,So Update Not Possible '

				RETURN
			END

			BEGIN TRANSACTION Decision

			DECLARE @TXN_ID INT = NULL

			INSERT INTO audit_Txn_CoreDecisionForm_Hold (Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue)
			SELECT Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue
			FROM Txn_CoreDecisionForm_Hold(NOLOCK)
			WHERE lead_id = @Lead_ID

			DELETE		FROM Txn_CoreDecisionForm_Hold	WHERE lead_id = @Lead_ID

			INSERT INTO [Txn_CoreDecisionForm_Details_Audit] (
				TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
				Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId, First_tran_date
				)
			SELECT TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
				Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId, Tran_Date
			FROM Txn_CoreDecisionForm_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DECLARE @lasttrandate DATE = NULL

			SELECT TOP (1) @lasttrandate = First_tran_date
			FROM Txn_CoreDecisionForm_Details
			WHERE Lead_ID = @Lead_ID AND First_tran_date IS NOT NULL
			ORDER BY Txn_id ASC

			DELETE
			FROM Txn_CoreDecisionForm_Details
			WHERE Lead_ID = @Lead_ID

			PRINT 'A'

			INSERT INTO Txn_CoreDecisionForm_Details (
				TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
				Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId, Tran_Date, First_tran_date
				)
			VALUES (
				@Drop, @Lead_ID, @Decision_Authority, @Decision_AuthName, @Decision_AuthNameOther, @Approved_Exposure, @Sanctioned_SIDBI, @LTV, @Payment_Terms, @PropOwner_Proof, @PropOwner_Copies, @EMI_Bank_Name, @EMI_AcNo, @GroupTurnover_PerY, @BankingScore, @FH_MOS_Score, @DMS_Score, @Customer_Score, @Security_Score, @Ele_Bill_PerM, @IRR, @Sanction_SolarPurch_Expo, @Sanction_SolarPurch_Fina, @Sanction_StandMachine_Expo, @Sanction_StandMachine_Fina, @Sanction_LAPCapital_Expo, @Sanction_LAPCapital_Fina, @Sanction_BLCapital_Expo, @Sanction_BLCapital_Fina, @Sanction_Industrial_Expo, @Sanction_Industrial_Fina, @Sanction_BalanceTrans_Expo, @Sanction_BalanceTrans_Fina, @Oppor_SolarPurch_Expo, @Oppor_SolarPurch_Type, @Oppor_SolarPurch_Reason, @Oppor_StandMachine_Expo, @Oppor_StandMachine_Type, @Oppor_StandMachine_Reason, @Oppor_LAPCapital_Exposure, @Oppor_LAPCapital_Type, @Oppor_LAPCapital_Reason, @Oppor_BLCapital_Expo, @Oppor_BLCapital_Type, @Oppor_BLCapital_Reason, @Oppor_Industrial_Expo, @Oppor_Industrial_Type, 
				@Oppor_Industrial_Reason, @Oppor_DebtConsol_Expo, @Oppor_DebtConsol_Type, @Oppor_DebtConsol_Reason, @Oppor_MachineLoanBT_Expo, @Oppor_MachineLoanBT_Type, @Oppor_MachineLoanBT_Reason, @Oppor_PropLoanBT_Expo, @Oppor_PropLoanBT_Type, @Oppor_PropLoanBT_Reason, @UserID, @TranDate, isnull(@lasttrandate, @TranDate)
				)

			SET @TXN_ID = SCOPE_IDENTITY();

			----Grid Values taken into Temp Table                
			SELECT NM.Id, NM.Value NameOfManufacturer, Uf.Value UpFrontMargin, DM.Value DefMargin, FM.Value DefMargin_FromMonth, TM.Value DefMargin_ToMonth, NT.Value NetTenure, DT.Value Payment_DisbursementTerms, gt.value modelid, ht.value suppilerid, Coll.value CollID
			INTO #Txn_CoreDecision_Details
			FROM Udf_split(@NameOfManufacturer, '|') NM
			JOIN Udf_split(@UpFrontMargin, '|') Uf ON NM.Id = Uf.Id
			JOIN Udf_split(@DefMargin, '|') DM ON NM.Id = DM.Id
			JOIN Udf_split(@DefMargin_FromMonth, '|') FM ON NM.Id = FM.Id
			JOIN Udf_split(@DefMargin_ToMonth, '|') TM ON NM.Id = TM.Id
			JOIN Udf_split(@NetTenure, '|') NT ON NM.Id = NT.Id
			JOIN Udf_split(@Payment_DisbursementTerms, '|') DT ON NM.Id = DT.Id
			JOIN Udf_split(@modelid, '|') gt ON NM.Id = gt.Id
			JOIN Udf_split(@suppilerid, '|') ht ON NM.Id = ht.Id
			JOIN Udf_split(@TXN_IDS, '|') Coll ON Coll.Id = NM.Id

			SELECT NM.Id, NM.Value PersonalGuarantee, Uf.Value With1SPDC
			INTO #Txn_PersonalGuarantee_Details
			FROM Udf_split(@PersonalGuarantee, '|') NM
			JOIN Udf_split(@With1SPDC, '|') Uf ON NM.Id = Uf.Id

			SELECT CG.Id, CG.Value CorporateGuarantee, 'No' WithSPDC, N.Value SPDCNumber
			INTO #Txn_CorporateGuarantee_Details
			FROM Udf_split(@CorporateGuarantee, '|') CG
			LEFT JOIN Udf_split(@WithSPDC, '|') SP ON CG.Id = SP.Id
			JOIN Udf_split(@SPDCNumber, '|') N ON CG.Id = N.Id

			----Additional Guarantee------                  
			SELECT AG.Id, AG.Value AdditionalGuarantee, SC.Value SPDC, B.Value Borrower
			INTO #Txn_AdditionGuarantee_Details
			FROM Udf_split(@AdditionalGuarantee, '|') AG
			JOIN Udf_split(@SPDC, '|') SC ON AG.Id = SC.Id
			JOIN Udf_split(@Borrower, '|') B ON AG.Id = B.Id

			----Grid Values Insert Into Grid Table Start                
			INSERT INTO [Audit_Txn_CoreDecision_Details] 
				( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth
				, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
			SELECT CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth
				, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid
			FROM Txn_CoreDecision_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_CoreDecision_Details
			WHERE Lead_ID = @Lead_ID --vechile         

			INSERT INTO Txn_CoreDecision_Details 
				( CollTxn_id, CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth
				, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
			SELECT convert(INT, CollID), @TXN_ID, @Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, @UserID, modelid, suppilerid
			FROM #Txn_CoreDecision_Details(NOLOCK)
			ORDER BY ID

			INSERT INTO [Txn_PersonalGuarantee_Details_Aduit] 
				( CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId
			FROM Txn_PersonalGuarantee_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_PersonalGuarantee_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_PersonalGuarantee_Details 
				( CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, PersonalGuarantee, With1SPDC, @UserID
			FROM #Txn_PersonalGuarantee_Details(NOLOCK)
			ORDER BY ID

			INSERT INTO [Txn_CorporateGuarantee_Details_aduit] 
				( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId
			FROM Txn_CorporateGuarantee_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_CorporateGuarantee_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_CorporateGuarantee_Details 
				( CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, @UserID
			FROM #Txn_CorporateGuarantee_Details(NOLOCK)
			ORDER BY ID

			INSERT INTO Txn_AdditionGuarantee_Details_Audit 
				( CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId
			FROM Txn_AdditionGuarantee_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_AdditionGuarantee_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_AdditionGuarantee_Details 
				( CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, AdditionalGuarantee, SPDC, Borrower, @UserID
			FROM #Txn_AdditionGuarantee_Details(NOLOCK)
			ORDER BY ID

			INSERT INTO [Txn_SanctionConditions_Details_Aduit] 
				( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId
			FROM Txn_SanctionConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_SanctionConditions_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_SanctionConditions_Details 
				( CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, SD.Value, @UserID
			FROM Udf_split(@SanctionConditions, '|') SD

			INSERT INTO [Txn_SanctionLetterConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId
			FROM Txn_SanctionLetterConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_SanctionLetterConditions_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_SanctionLetterConditions_Details (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, SL.Value, @UserID
			FROM Udf_split(@SanctionLetterConditions, '|') SL

			INSERT INTO Txn_DisbursementConditions_Details_aduit (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
			SELECT CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId
			FROM Txn_DisbursementConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID

			DELETE
			FROM Txn_DisbursementConditions_Details
			WHERE Lead_ID = @Lead_ID

			INSERT INTO Txn_DisbursementConditions_Details (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
			SELECT @TXN_ID, @Lead_ID, D.Value, @UserID
			FROM Udf_split(@DisbursementConditions, '|') D

			UPDATE MAST_LEAD_INFO
			SET STATUS = '8'
			WHERE LEAD_ID = @Lead_id

			DELETE
			FROM Txn_Collateral_Core_Decision_Info
			WHERE TCCDI_Lead_Id = @Lead_ID -----Lan and buliding                    

			INSERT INTO Txn_Collateral_Core_Decision_Info 
				( TCCDI_CDF_Txn_ID, TCCDI_Lead_Id, TCCDI_Security_Id, TCCDI_Property_TypeId, TCCDI_LTV, TCCDI_Description, TCCDI_Property_Classification_Id, TCCDI_Market_Value, TCCDI_Type_of_Mortgage, TCCDI_Net_Tenure, TCCDI_PD_Terms, TCCDI_UserId, TCCDI_Entry_Date)
			SELECT DISTINCT @TXN_ID, @Lead_ID, NM.Value, Uf.Value, TM.Value, FM.Value, DM.Value, NT.Value, DT.Value, NA.Value, DA.Value, @UserId, GETDATE()
			FROM Udf_split(@SECURITY_ID, '|') NM
			LEFT JOIN Udf_split(@Property_Type_Id, '|') Uf ON NM.Id = Uf.Id
			LEFT JOIN Udf_split(@Property_Classification_Id, '|') DM ON NM.Id = DM.Id
			LEFT JOIN Udf_split(@Description_Property, '|') FM ON NM.Id = FM.Id
			LEFT JOIN Udf_split(@Collateral_LTV, '|') TM ON NM.Id = TM.Id
			LEFT JOIN Udf_split(@Market_Value, '|') NT ON NM.Id = NT.Id
			LEFT JOIN Udf_split(@Type_of_Mortgage, '|') DT ON NM.Id = DT.Id
			LEFT JOIN Udf_split(@Collateral_Net_Tenure, '|') NA ON NM.Id = NA.Id
			LEFT JOIN Udf_split(@P_D_Terms, '|') DA ON NM.Id = DA.Id

			---------------------Special condition Grid               
			DELETE
			FROM Mast_Core_Decision_save_Mitigates_Grid_Data
			WHERE Lead_ID = @LEAD_ID

			-----Mast_save_Mitigates_Grid_Data              
			INSERT INTO Mast_Core_Decision_save_Mitigates_Grid_Data (Lead_ID, Condition, Description)
			SELECT @LEAD_ID, B.Value, C.Value
			FROM dbo.Udf_Split(@Condition, '|') B
			LEFT JOIN dbo.Udf_Split(@Description, '|') C ON B.Id = C.Id

			INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)
			VALUES (GETDATE(), 8, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Completed');

			COMMIT TRANSACTION Decision

			SET @MSG = 'Case Is Approved And Moved To CAM Generation'
		END

		IF (@FLAG = 'H')
		BEGIN
			SELECT @TranDate = CURRENT_TRANSACTION_DATE
			FROM mast_lead_info(NOLOCK) A
			JOIN LATESTTRANSACTIONDATE_DataMarrt B ON A.FUNDING_LOCATION = B.MBRI_ID
			WHERE lead_id = @Lead_ID

			IF EXISTS ( SELECT 'X'	FROM Txn_CoreDecisionForm_reject WHERE Lead_ID = @Lead_ID )
			BEGIN
				SET @MSG = 'Case Is Rejected, so stage changes not possiable'

				RETURN
			END

			BEGIN TRANSACTION Decision

			IF NOT EXISTS (	SELECT 'X'	FROM Txn_CoreDecisionForm_Hold(NOLOCK)	WHERE Lead_ID = @Lead_ID )
			BEGIN
				INSERT INTO [Txn_CoreDecisionForm_Details_Audit] (
					TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure
					, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo
					, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
					)
				SELECT TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
				FROM Txn_CoreDecisionForm_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Audit_Txn_CoreDecision_Details] 
					( CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
				SELECT CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid
				FROM Txn_CoreDecision_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecision_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId
				FROM Txn_PersonalGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId
				FROM Txn_CorporateGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CorporateGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                  
				INSERT INTO Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_AdditionGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Sanction Conditions---                    
				INSERT INTO [Txn_SanctionConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId
				FROM Txn_SanctionConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_SanctionLetterConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId
				FROM Txn_SanctionLetterConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionLetterConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO Txn_DisbursementConditions_Details_aduit (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId
				FROM Txn_DisbursementConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_DisbursementConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO Txn_CoreDecisionForm_Hold (Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue, Tran_Date)
				VALUES (@Lead_ID, @Hold_Remarks, GETDATE(), @UserId, @Drop, @TranDate)
			END
			ELSE
			BEGIN
				INSERT INTO [Txn_CoreDecisionForm_Details_Audit] (
					TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
					)
				SELECT TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
				FROM Txn_CoreDecisionForm_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Audit_Txn_CoreDecision_Details] (CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
				SELECT CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid
				FROM Txn_CoreDecision_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecision_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId
				FROM Txn_PersonalGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId
				FROM Txn_CorporateGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CorporateGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee--- 
				INSERT INTO Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_AdditionGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                         
				INSERT INTO [Txn_SanctionConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId
				FROM Txn_SanctionConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_SanctionLetterConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId
				FROM Txn_SanctionLetterConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionLetterConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO Txn_DisbursementConditions_Details_aduit (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId
				FROM Txn_DisbursementConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_DisbursementConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO audit_Txn_CoreDecisionForm_reject (TypeValue, userid, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others)
				SELECT TypeValue, userid, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others
				FROM Txn_CoreDecisionForm_reject(NOLOCK)
				WHERE lead_id = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_reject
				WHERE lead_id = @Lead_ID

				INSERT INTO audit_Txn_CoreDecisionForm_Hold (Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue)
				SELECT Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue
				FROM Txn_CoreDecisionForm_Hold(NOLOCK)
				WHERE lead_id = @Lead_ID

				UPDATE Txn_CoreDecisionForm_Hold
				SET Hold_Remarks = @Hold_Remarks, Hold_Date = GETDATE(), userid = @UserId, TypeValue = @Drop, Tran_Date = @TranDate
				WHERE lead_id = @Lead_ID
			END

			UPDATE MAST_LEAD_INFO
			SET STATUS = '15'
			WHERE LEAD_ID = @Lead_id

			INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)
			VALUES (GETDATE(), 15, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision HOLD');

			SET @MSG = 'Case Holded Successfully'

			SELECT @MSG

			COMMIT TRANSACTION Decision
		END

		IF (@FLAG = 'HH')
		BEGIN
			SELECT Hold_Remarks, TypeValue
			FROM Txn_CoreDecisionForm_Hold(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@FLAG = 'R')
		BEGIN
			SELECT @TranDate = CURRENT_TRANSACTION_DATE
			FROM mast_lead_info(NOLOCK) A
			JOIN LATESTTRANSACTIONDATE_DataMarrt B ON A.FUNDING_LOCATION = B.MBRI_ID
			WHERE lead_id = @Lead_ID

			BEGIN TRANSACTION Decision

			IF NOT EXISTS (
					SELECT 'X'
					FROM Txn_CoreDecisionForm_reject(NOLOCK)
					WHERE Lead_ID = @Lead_ID
					)
			BEGIN
				INSERT INTO [Txn_CoreDecisionForm_Details_Audit] (
					TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
					)
				SELECT TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
				FROM Txn_CoreDecisionForm_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Audit_Txn_CoreDecision_Details] (CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
				SELECT CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid
				FROM Txn_CoreDecision_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecision_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId
				FROM Txn_PersonalGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId
				FROM Txn_CorporateGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CorporateGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                  
				INSERT INTO Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_AdditionGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                            
				INSERT INTO [Txn_SanctionConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId
				FROM Txn_SanctionConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_SanctionLetterConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId
				FROM Txn_SanctionLetterConditions_Details
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionLetterConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO Txn_DisbursementConditions_Details_aduit (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId
				FROM Txn_DisbursementConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_DisbursementConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO audit_Txn_CoreDecisionForm_Hold (Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue)
				SELECT Lead_ID, Hold_Remarks, Hold_Date, userid, TypeValue
				FROM Txn_CoreDecisionForm_Hold(NOLOCK)
				WHERE lead_id = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_Hold
				WHERE lead_id = @Lead_ID

				INSERT INTO Txn_CoreDecisionForm_reject (TypeValue, userid, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others, Tran_Date)
				VALUES (@Drop, @UserId, @Lead_ID, @Rejection_Reasons_Basic, @Rejection_Reasons_Security_Related, @Rejection_Reasons_Financials_Banking_Related, @Rejection_Reasons_Business_Related, @Rejection_Reasons_Others, @TranDate)
					--update MAST_LEAD_INFO set STATUS='9' where LEAD_ID=@Lead_id                
					--INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)                        
					--VALUES (GETDATE(), 9, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Rejected');                 
			END
			ELSE
			BEGIN
				INSERT INTO [Txn_CoreDecisionForm_Details_Audit] (
					TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
					)
				SELECT TypeValue, Lead_ID, Decision_Authority, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, Payment_Terms, PropOwner_Proof, PropOwner_Copies, EMI_Bank_Name, EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Type, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Type, Oppor_StandMachine_Reason, Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Type, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Type, Oppor_BLCapital_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Type, Oppor_Industrial_Reason, Oppor_DebtConsol_Expo, 
					Oppor_DebtConsol_Type, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Type, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Type, Oppor_PropLoanBT_Reason, Create_UserId
				FROM Txn_CoreDecisionForm_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecisionForm_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Audit_Txn_CoreDecision_Details] (CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid)
				SELECT CDF_Txn_ID, Lead_ID, NameOfManufacturer, UpFrontMargin, DefMargin, DefMargin_FromMonth, DefMargin_ToMonth, NetTenure, Payment_DisbursementTerms, Create_UserId, Modelid, Supplierid
				FROM Txn_CoreDecision_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CoreDecision_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_PersonalGuarantee_Details_Aduit] (CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, PersonalGuarantee, With1SPDC, Create_UserId
				FROM Txn_PersonalGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_CorporateGuarantee_Details_aduit] (CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, CorporateGuarantee, WithSPDC, SPDCNumber, Create_UserId
				FROM Txn_CorporateGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_CorporateGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                  
				INSERT INTO Txn_AdditionGuarantee_Details_Audit (CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, AdditionalGuarantee, SPDC, Borrower, Create_UserId
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_AdditionGuarantee_Details
				WHERE Lead_ID = @Lead_ID

				---Additional Guarantee---                            
				INSERT INTO [Txn_SanctionConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionConditions, Create_UserId
				FROM Txn_SanctionConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO [Txn_SanctionLetterConditions_Details_Aduit] (CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, SanctionLetterConditions, Create_UserId
				FROM Txn_SanctionLetterConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_SanctionLetterConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO Txn_DisbursementConditions_Details_aduit (CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId)
				SELECT CDF_Txn_ID, Lead_ID, DisbursementConditions, Create_UserId
				FROM Txn_DisbursementConditions_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID

				DELETE
				FROM Txn_DisbursementConditions_Details
				WHERE Lead_ID = @Lead_ID

				INSERT INTO audit_Txn_CoreDecisionForm_reject (TypeValue, userid, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others)
				SELECT TypeValue, userid, Lead_ID, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others
				FROM Txn_CoreDecisionForm_reject(NOLOCK)
				WHERE lead_id = @Lead_ID

				UPDATE Txn_CoreDecisionForm_reject
				SET Rejection_Reasons_Basic = @Rejection_Reasons_Basic, Rejection_Reasons_Security_Related = @Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related = @Rejection_Reasons_Financials_Banking_Related, TypeValue = @Drop, Rejection_Reasons_Business_Related = @Rejection_Reasons_Business_Related, Rejection_Reasons_Others = @Rejection_Reasons_Others, userid = @UserId, Tran_Date = @TranDate
				WHERE lead_id = @Lead_ID
			END

			UPDATE MAST_LEAD_INFO
			SET STATUS = '14'
			WHERE LEAD_ID = @Lead_id

			INSERT INTO MAST_LEAD_STAGES_INFO (MLSI_DATE, MLSI_STAGEID, MLSI_PLATFORM, LEADID, USERID, LASTMODIFIEDUSERID, MODIFIEDDATE, LASTMODIFIEDDATE, REMARKS)
			VALUES (GETDATE(), 14, 1, @LEAD_ID, @UserId, @UserId, GETDATE(), GETDATE(), 'Core Decision Rejected');

			COMMIT TRANSACTION Decision

			SET @MSG = 'Case Rejected Successfully'
		END

		IF (@FLAG = 'L')
		BEGIN
			SELECT TOP (20) CONVERT(VARCHAR, LEAD_ID) LEAD_ID --, caa.Type_Of_Product, Caa.Name                
			FROM MAST_LEAD_INFO(NOLOCK) ag
			JOIN mast_LoanProduct_info(NOLOCK) mlp ON mlp.mlp_id = ag.PRODUCT
			JOIN Mast_LoanCategory_Info(NOLOCK) cae ON cae.MCI_ID = mlp.MLP_Category
			LEFT JOIN Mats_Product_Category_Info(NOLOCK) caa ON caa.Txn_Id = cae.Product_Category_id
			WHERE LEAD_ID LIKE '%' + @FILTERTEXT + '%' AND isnull(caa.Type_Of_Product, 'B') IN ('C', 'B') --and ag.STATUS<>3                     
		END

		IF (@FLAG = 'P')
		BEGIN
			IF EXISTS (	SELECT 'X' FROM Txn_PersonalGuarantee_Details(NOLOCK) WHERE Lead_ID = @Lead_ID	)
			BEGIN
				SELECT PersonalGuarantee, With1SPDC, *
				FROM Txn_PersonalGuarantee_Details
				WHERE Lead_ID = @Lead_ID
			END
			ELSE
			BEGIN
				SELECT DISTINCT a.Name AS PersonalGuarantee, CASE WHEN b.SPDC = 1 THEN 'With SPDC' WHEN b.SPDC = 2 THEN 'With SPDC as per special condition' WHEN b.SPDC = 3 THEN 'Without SPDC' WHEN b.SPDC = 4 THEN 'Half-Yearly (All)' WHEN b.SPDC = 5 THEN 'Quarterly (All)' WHEN b.SPDC = 6 THEN 'Quarterly for First 2 Quarters & Half-Yearly thereafter' WHEN b.SPDC = 7 THEN 'Parallel for First 6 Months & Half-Yearly thereafter' WHEN b.SPDC = 8 THEN 'Parallel (All)' ELSE 'Unknown' END AS With1SPDC
				FROM Mast_Account_Info(NOLOCK) A
				LEFT JOIN Mast_Management_Info(NOLOCK) B ON A.CUSTOMER_ID = B.Customer_Id
				WHERE B.PotentialID = @Lead_ID AND a.RICB_Customer_Type_Id NOT IN ('2') AND b.Relationship NOT IN ('BORROWER')
			END
		END

		IF (@FLAG = 'C')
		BEGIN
			IF EXISTS (
					SELECT 'X'
					FROM Txn_CorporateGuarantee_Details(NOLOCK)
					WHERE Lead_ID = @Lead_ID
					)
			BEGIN
				SELECT CorporateGuarantee, SPDCnumber
				FROM Txn_CorporateGuarantee_Details
				WHERE Lead_ID = @Lead_ID
			END
			ELSE
			BEGIN
				SELECT a.NAME AS CorporateGuarantee, CASE WHEN b.SPDC = 1 THEN 'With SPDC' WHEN b.SPDC = 2 THEN 'With SPDC as per special condition' WHEN b.SPDC = 3 THEN 'Without SPDC' WHEN b.SPDC = 4 THEN 'Half-Yearly (All)' WHEN b.SPDC = 5 THEN 'Quarterly (All)' WHEN b.SPDC = 6 THEN 'Quarterly for First 2 Quarters & Half-Yearly thereafter' WHEN b.SPDC = 7 THEN 'Parallel for First 6 Months & Half-Yearly thereafter' WHEN b.SPDC = 8 THEN 'Parallel (All)' ELSE 'Unknown' END AS SPDCnumber
				FROM Mast_Account_Info(NOLOCK) A
				LEFT JOIN Mast_Management_Info(NOLOCK) B ON A.CUSTOMER_ID = B.Customer_Id
				WHERE B.PotentialID = @Lead_ID AND a.RICB_Customer_Type_Id NOT IN ('1') AND b.Relationship NOT IN ('BORROWER');
			END
		END

		IF (@FLAG = 'AG')
		BEGIN
			IF EXISTS (
					SELECT 'X'
					FROM Txn_AdditionGuarantee_Details
					WHERE Lead_ID = @Lead_ID
					)
			BEGIN
				SELECT DISTINCT AdditionalGuarantee, SPDC, Borrower
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID
			END
			ELSE
			BEGIN
				SELECT DISTINCT AdditionalGuarantee, SPDC, Borrower
				FROM Txn_AdditionGuarantee_Details(NOLOCK)
				WHERE Lead_ID = @Lead_ID
			END
		END

		IF (@FLAG = 'SD')
		BEGIN
			SELECT DISTINCT SanctionConditions
			FROM Txn_SanctionConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@FLAG = 'SL')
		BEGIN
			SELECT DISTINCT SanctionLetterConditions
			FROM Txn_SanctionLetterConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@FLAG = 'DI')
		BEGIN
			SELECT DISTINCT DisbursementConditions
			FROM Txn_DisbursementConditions_Details(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@FLAG = 'V')
		BEGIN
			SELECT spp.sp_name [NameOfManufacturer], isnull(A.UpFrontMargin, 0) [UpFrontMargin], isnull(A.DefMargin, 0) AS DefMargin, isnull(A.DefMargin_FromMonth, 0) DefMargin_FromMonth, isnull(a.DefMargin_ToMonth, 0) DefMargin_ToMonth, isnull(A.NetTenure, 0) NetTenure, tvpm.TXN_ID, msi.SP_NAME, j.NAME, msi.TXN_ID [suppilerid], TVPM.TXN_ID [modelid], A.CollTxn_id [TXN_ID], A.Payment_DisbursementTerms AS Payment_DisbursementTerms, muz.TCCDI_PD_Terms AS P_D_Terms, muz.TCCDI_Net_Tenure AS Net_Tenure, muz.TCCDI_Type_of_Mortgage AS Type_of_Mortgage, muz.TCCDI_Market_Value AS Market_Value, muz.TCCDI_LTV AS LTV
			FROM TXN_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK) TVPM
			JOIN MASTER_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK) C ON C.VPM_CODE = TVPM.VPM_CODE
			LEFT JOIN Txn_CoreDecision_Details(NOLOCK) A ON A.Lead_ID = TVPM.lead_id AND CollTxn_id = TVPM.TXN_ID
			LEFT JOIN Txn_Collateral_Core_Decision_Info(NOLOCK) muz ON muz.TCCDI_Lead_Id = A.Lead_ID AND muz.TCCDI_Security_Id = A.Txn_ID
			LEFT JOIN (
				SELECT SUM(ISNULL(LOAN_AMOUNT, 0)) AS LOAN_AMOUNT, VPM_CODE, STATUS_FLAG
				FROM TXN_VEHICLE_PLANT_MACHINARY_INFO(NOLOCK)
				GROUP BY VPM_CODE, STATUS_FLAG
				) DVPMD ON TVPM.VPM_CODE = DVPMD.VPM_CODE AND DVPMD.STATUS_FLAG = 'P'
			LEFT JOIN Mast_Scheme_Details(NOLOCK) sc ON sc.PotentialNo = TVPM.LEAD_ID
			LEFT JOIN Mast_loanProduct_Info(NOLOCK) mlp ON mlp.Mlp_id = sc.PRODUCT
			LEFT JOIN Mast_Suppliers_Info(NOLOCK) msi ON msi.TXN_ID = C.vpm_nameofsupplier
			LEFT JOIN Mast_USP_Model_INFO(NOLOCK) j ON j.TXN_ID = C.vpm_model
			LEFT JOIN Mast_Suppliers_Info(NOLOCK) spp ON spp.TXN_ID = c.VPM_Manufacturer AND spp.SP_Disbursement = 2
			WHERE TVPM.Lead_Id = @Lead_ID
				--WHERE Lead_ID=@Lead_ID                
		END

		IF (@FLAG = 'F')
		BEGIN
			IF EXISTS (
					SELECT 'X'
					FROM Txn_CoreDecisionForm_Details
					WHERE Lead_ID = @Lead_ID
					)
			BEGIN
				SELECT DISTINCT Oppor_SolarPurch_Type, Oppor_StandMachine_Type, Oppor_LAPCapital_Type, Oppor_BLCapital_Type, Oppor_Industrial_Type, Oppor_DebtConsol_Type, Oppor_MachineLoanBT_Type, Oppor_PropLoanBT_Type, Decision_Authority, Payment_Terms, Decision_AuthName, Decision_AuthNameOther, Approved_Exposure, Sanctioned_SIDBI, LTV, isnull(D.Bank_Name, EMI_Bank_Name) AS EMI_Bank_Name, PropOwner_Proof, PropOwner_Copies, isnull(B.PDC_BankAcNo, EMI_AcNo) AS EMI_AcNo, GroupTurnover_PerY, BankingScore, FH_MOS_Score, DMS_Score, Customer_Score, Security_Score, Ele_Bill_PerM, IRR, Sanction_SolarPurch_Expo, Sanction_SolarPurch_Fina, Sanction_StandMachine_Expo, Sanction_StandMachine_Fina, Sanction_LAPCapital_Expo, Sanction_LAPCapital_Fina, Sanction_BLCapital_Expo, Sanction_BLCapital_Fina, Sanction_Industrial_Expo, Sanction_Industrial_Fina, Sanction_BalanceTrans_Expo, Sanction_BalanceTrans_Fina, Oppor_SolarPurch_Expo, Oppor_SolarPurch_Reason, Oppor_StandMachine_Expo, Oppor_StandMachine_Reason, Oppor_Industrial_Expo, Oppor_Industrial_Reason, 
					Oppor_LAPCapital_Exposure, Oppor_LAPCapital_Reason, Oppor_BLCapital_Expo, Oppor_BLCapital_Reason, Oppor_DebtConsol_Expo, Oppor_DebtConsol_Reason, Oppor_MachineLoanBT_Expo, Oppor_MachineLoanBT_Reason, Oppor_PropLoanBT_Expo, Oppor_PropLoanBT_Reason, TypeValue
				FROM Txn_CoreDecisionForm_Details(NOLOCK) A
				LEFT JOIN Mast_Cus_bank_info(NOLOCK) B ON A.Lead_ID = B.Lead_ID
				LEFT JOIN Mast_IfscBank_Info(NOLOCK) C ON B.PDC_IFSC_TxnId = TxnID
				LEFT JOIN Mast_Bank_MasterNewInfo(NOLOCK) D ON D.Txn_ID = C.MBI_Name
				WHERE A.Lead_ID = @Lead_ID
			END
			ELSE
			BEGIN
				SELECT DISTINCT NULL Oppor_SolarPurch_Type, NULL Oppor_StandMachine_Type, NULL Oppor_LAPCapital_Type, NULL Oppor_BLCapital_Type, NULL Oppor_Industrial_Type, NULL Oppor_DebtConsol_Type, NULL Oppor_MachineLoanBT_Type, NULL Oppor_PropLoanBT_Type, NULL Decision_Authority, NULL Payment_Terms, NULL Decision_AuthName, NULL Decision_AuthNameOther, NULL Approved_Exposure, NULL Sanctioned_SIDBI, NULL LTV, D.Bank_Name AS EMI_Bank_Name, NULL PropOwner_Proof, NULL PropOwner_Copies, PDC_BankAcNo EMI_AcNo, NULL GroupTurnover_PerY, NULL BankingScore, NULL FH_MOS_Score, NULL DMS_Score, NULL Customer_Score, NULL Security_Score, NULL Ele_Bill_PerM, NULL IRR, NULL Sanction_SolarPurch_Expo, NULL Sanction_SolarPurch_Fina, NULL Sanction_StandMachine_Expo, NULL Sanction_StandMachine_Fina, NULL Sanction_LAPCapital_Expo, NULL Sanction_LAPCapital_Fina, NULL Sanction_BLCapital_Expo, NULL Sanction_BLCapital_Fina, NULL Sanction_Industrial_Expo, NULL Sanction_Industrial_Fina, NULL Sanction_BalanceTrans_Expo, NULL Sanction_BalanceTrans_Fina, NULL Oppor_SolarPurch_Expo, NULL 
					Oppor_SolarPurch_Reason, NULL Oppor_StandMachine_Expo, NULL Oppor_StandMachine_Reason, NULL Oppor_Industrial_Expo, NULL Oppor_Industrial_Reason, NULL Oppor_LAPCapital_Exposure, NULL Oppor_LAPCapital_Reason, NULL Oppor_BLCapital_Expo, NULL Oppor_BLCapital_Reason, NULL Oppor_DebtConsol_Expo, NULL Oppor_DebtConsol_Reason, NULL Oppor_MachineLoanBT_Expo, NULL Oppor_MachineLoanBT_Reason, NULL Oppor_PropLoanBT_Expo, NULL Oppor_PropLoanBT_Reason, NULL TypeValue
				FROM Mast_Cus_bank_info(NOLOCK) B
				JOIN Mast_IfscBank_Info(NOLOCK) C ON B.PDC_IFSC_TxnId = TxnID
				JOIN Mast_Bank_MasterNewInfo(NOLOCK) D ON D.Txn_ID = C.MBI_Name
				WHERE B.Lead_ID = @Lead_ID
			END
		END

		IF (@flag = 'M')
		BEGIN
			SELECT TypeValue, Rejection_Reasons_Basic, Rejection_Reasons_Security_Related, Rejection_Reasons_Financials_Banking_Related, Rejection_Reasons_Business_Related, Rejection_Reasons_Others
			FROM Txn_CoreDecisionForm_reject(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@Flag = 'Z') -------special condition Grid               
		BEGIN
			SELECT TxnID TXN_ID, Lead_ID, CASE WHEN Condition = 1 THEN 'Credit' WHEN Condition = 2 THEN 'Legal' WHEN Condition = 3 THEN 'OPS' WHEN Condition = 4 THEN 'OPS disbursal' WHEN Condition = 5 THEN 'RCU' WHEN Condition = 6 THEN 'Technical' END Condition, Condition TxnID, Description
			FROM
				---Mast_save_Mitigates_Grid_Data(NOLOCK)               
				Mast_Core_Decision_save_Mitigates_Grid_Data(NOLOCK)
			WHERE Lead_ID = @Lead_ID
		END

		IF (@flag = 'CD')
		BEGIN
			IF EXISTS (
					SELECT 'X'
					FROM Txn_Collateral_Core_Decision_Info(NOLOCK)
					WHERE TCCDI_Lead_Id = @Lead_ID
					)
			BEGIN
				SELECT DISTINCT t.TXN_ID AS SECURITY_ID, B.TXN_ID AS Property_Type_Id, B.NAME AS Property_Type_Name, TCCDI_LTV AS LTV, TCCDI_Description AS SO_Building_Description, Property_Classification AS Property_Classification_Id, CASE WHEN Property_Classification = 1 THEN 'SORP (within City Limits)' WHEN Property_Classification = 2 THEN 'Rented/Vacant' WHEN Property_Classification = 3 THEN 'Residential' WHEN Property_Classification = 4 THEN 'Grampanchayat Property (Only SORP and SOCP)' WHEN Property_Classification = 5 THEN 'SOCP (within City Limits)' WHEN Property_Classification = 6 THEN 'SOCP (Others and not in Grampanchayat)' WHEN Property_Classification = 10 THEN 'Industrial Property (in Govt. Ind. Area)' WHEN Property_Classification = 7 THEN 'Industrial Property (in Pvt. Ind. Area + Within City)' WHEN Property_Classification = 8 THEN 'Industrial Property (Others)' WHEN Property_Classification = 9 THEN 'Rented (Commercial)' WHEN Property_Classification = 28 THEN 'Residential Plot' WHEN Property_Classification = 11 THEN 'Industrial Plot' WHEN Property_Classification = 12 
							THEN 'Residential Flat' WHEN Property_Classification = 13 THEN 'Commercial Flat' WHEN Property_Classification = 14 THEN 'Bungalow/Villa' WHEN Property_Classification = 15 THEN 'Commercial Plot' WHEN Property_Classification = 16 THEN 'Row House' WHEN Property_Classification = 17 THEN 'Within City Jurisdiction' WHEN Property_Classification = 18 THEN 'Metropolitan' WHEN Property_Classification = 19 THEN 'Tier 1' WHEN Property_Classification = 20 THEN 'More Than 25 kms from City Border' WHEN Property_Classification = 21 THEN 'Tier 3' WHEN Property_Classification = 22 THEN 'Taluka Place' WHEN Property_Classification = 23 THEN 'Village' WHEN Property_Classification = 24 THEN 'Tier 2' WHEN Property_Classification = 25 THEN 'Upto 25 kms from City Border' WHEN Property_Classification = 26 THEN 'Beyond 50 kms from City Border + Having Minimum 100 Industrial Units' WHEN Property_Classification = 27 THEN 'Within City Jurisdiction / Adjacent to City within 50 kms from City Border' ELSE 'Unknown' END AS Property_Classification_Name, TCCDI_Market_Value AS Market_Value, 
					TCCDI_Type_of_Mortgage AS Type_of_Mortgage, TCCDI_Net_Tenure AS Net_Tenure, TCCDI_PD_Terms AS P_D_Terms
				FROM MASTER_SECURITY_OFFERED_INFO(NOLOCK) A
				JOIN TXN_SECURITY_OFFERED_INFO t ON t.SO_CODE = a.SO_CODE
				JOIN MAST_PROPERTY_TYPE_INFO(NOLOCK) B ON A.SO_Property_Type = B.TXN_ID
				JOIN Txn_Collateral_Core_Decision_Info(NOLOCK) C ON C.TCCDI_Lead_Id = T.LEAD_ID AND t.TXN_ID = C.TCCDI_Security_Id
				WHERE t.LEAD_ID = @Lead_ID
			END
			ELSE
			BEGIN
				SELECT DISTINCT t.TXN_ID AS SECURITY_ID, B.TXN_ID AS Property_Type_Id, B.NAME AS Property_Type_Name
				, NULL AS LTV, a.SO_Building_Description, Property_Classification AS Property_Classification_Id
				, CASE	WHEN Property_Classification = 1	THEN 'SORP (within City Limits)'
		WHEN Property_Classification = 2			THEN 'Rented/Vacant'
		WHEN Property_Classification = 3			THEN 'Residential'
		WHEN Property_Classification = 4			THEN 'Grampanchayat Property (Only SORP and SOCP)'
		WHEN Property_Classification = 5			THEN 'SOCP (within City Limits)'
		WHEN Property_Classification = 6			THEN 'SOCP (Others and not in Grampanchayat)'
		WHEN Property_Classification = 10			THEN 'Industrial Property (in Govt. Ind. Area)'
		WHEN Property_Classification = 7			THEN 'Industrial Property (in Pvt. Ind. Area + Within City)'
		WHEN Property_Classification = 8			THEN 'Industrial Property (Others)'
		WHEN Property_Classification = 9			THEN 'Rented (Commercial)'
		WHEN Property_Classification = 28			THEN 'Residential Plot'
		WHEN Property_Classification = 11			THEN 'Industrial Plot'
		WHEN Property_Classification = 12			THEN 'Residential Flat'
		WHEN Property_Classification = 13			THEN 'Commercial Flat'
		WHEN Property_Classification = 14			THEN 'Bungalow/Villa'
		WHEN Property_Classification = 15			THEN 'Commercial Plot'
		WHEN Property_Classification = 16			THEN 'Row House'
		WHEN Property_Classification = 17			THEN 'Within City Jurisdiction'
		WHEN Property_Classification = 18			THEN 'Metropolitan'
		WHEN Property_Classification = 19			THEN 'Tier 1'
		WHEN Property_Classification = 20			THEN 'More Than 25 kms from City Border'
		WHEN Property_Classification = 21			THEN 'Tier 3'
		WHEN Property_Classification = 22			THEN 'Taluka Place'
		WHEN Property_Classification = 23			THEN 'Village'
		WHEN Property_Classification = 24			THEN 'Tier 2'
		WHEN Property_Classification = 25			THEN 'Upto 25 kms from City Border'
		WHEN Property_Classification = 26			THEN 'Beyond 50 kms from City Border + Having Minimum 100 Industrial Units'
		WHEN Property_Classification = 27			THEN 'Within City Jurisdiction / Adjacent to City within 50 kms from City Border'
		ELSE 'Unknown'
		END AS Property_Classification_Name, NULL AS Market_Value, NULL AS Type_of_Mortgage, NULL AS Net_Tenure, NULL AS P_D_Terms
FROM MASTER_SECURITY_OFFERED_INFO(NOLOCK) A
JOIN TXN_SECURITY_OFFERED_INFO t ON t.SO_CODE = a.SO_CODE
JOIN MAST_PROPERTY_TYPE_INFO(NOLOCK) B ON A.SO_Property_Type = B.TXN_ID
WHERE t.LEAD_ID = @Lead_ID
			END
		END
	END TRY

	BEGIN CATCH
		-- Log exceptions or errors                
		INSERT INTO Exceptions (Exception, Form, DATE, Uid)
		VALUES (Error_Message() + 'At Line No :' + CAST(Error_Line() AS VARCHAR) + ':' + CONVERT(VARCHAR, ''), ERROR_PROCEDURE(), GetDate(), NULL)

		SELECT Error_Message() message, 'False' STATUS
	END CATCH
END
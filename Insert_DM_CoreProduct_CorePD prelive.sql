

ALTER PROCEDURE Insert_DM_CoreProduct_CorePD
AS
BEGIN
	SET NOCOUNT ON;
BEGIN TRY
		DECLARE @RowCount Int = 0 ;
		
		--------------Fetch Of Core PD Details
			DELETE DM 
			FROM DM_CorePD_Details (nolock) DM
			LEFT JOIN Txn_Pd_Details PD WITH (NOLOCK) ON DM.CorePD_ID = PD.Txnid
			WHERE PD.Txnid is null
					
			----Deleting Modified Records
			SELECT DM.CorePD_ID
			INTO #CDPD_Txn_id
			FROM Txn_Pd_Details (NOLOCK) PD  
			JOIN DM_CorePD_Details (NOLOCK) DM ON DM.CorePD_ID = PD.Txnid
			WHERE PD.Modify_Date != DM.Modify_Date
			

			IF EXISTS ( SELECT TOP 1 'A' FROM #CDPD_Txn_id )
			BEGIN
				DELETE DM
				FROM DM_CorePD_Details(nolock) DM
				JOIN #CDPD_Txn_id  M ON DM.CorePD_ID = M.CorePD_ID
			END ;
			DROP TABLE #CDPD_Txn_id


	INSERT INTO DM_CorePD_Details
		(	CorePD_ID, Lead_Id 
			, DistanceFromBranchInKM, ProductManufactured_JobWork_Traded, PD_Doneby, DateOfPD_Done, CustomerDependencyPercent
			, NameOfPersonMet,	HowManyUnitsCustomerHave, HistoryOfPromoter, NatureOfBusiness, WorkingForWhichIndustries
			, Projection_ExpansionPlanInComing5Years,	HighestCustomerDependency, CustomerIncreasePlans
			, IsOutsourcing_DoneAtPresent_PMinLacs, EntrepreneurshipSkills, AssociateGroupConcernsDetails
			, SuccessionPlans_ifAge50, Total_HisExperienceInBusiness, IfAnyNonFamilyMemberAreStakeHolder, DateOfChangeOfLastConstitutionIfAny
			, WorkersDetail, ChangeInNameOfCompany_IfAnyWithReasons, ShiftsOfWork, IsApplicantIsAnWomenEntrepreneur_Proprietor_Partner_Director, CMR_Score
			, SourceOfMargin, PurposeOfLoan, ReasonForPurchasingAsset, DPDs_Overdue_HighEnquries_CIBIL, LossInAnyYear, NegativeNetworth
			, DecreaseInNetworthInAnyYear,	TurnoverDecreaseInAnyYear, ContinuousDecreaseInBankBalances_ABB, ContinuousDecreaseInBankCredits_BTO
			, LotOfBusinessLoansTakenInLast_9Months, LargeVariationIn_Debtors_Creditors_Stock, StatutoryDuesUnpaidForMoreThan_3Months
			, IrregularTrackInLast_6Months, FrankOpinionOf_CRM_onDoabilityOfThisCase,	MoreThan_6MonthsDebtors, RecommendationOf_HOCredit
			, ObservationOf_HOCredit, Decision, BasisOfDecision, MajorStrengthObservedByCreditManagerAtHO
			, MajorWeaknessObservedByCreditManagerAtHO,	 QueriesByCreditManagerAt_HO_withAnswer, PossibilityOfCollateralObservedByCreditManagerAtHO
			, RecommendationByCreditManagerAtHO, FinalRecommendationOf_HCR, DecisionGivenByCreditCommittee, DecisionDate, GistOfDiscussionIn_CC
			, BasisOfDecisionMakingIn_CC, OwnedByApplicant, Plot_Area, Market_Value, Name_of_owner
			, OwnerRelationWith_Prop_Partner_Director, SinceWhenApplicantIsStayingAtGivenAddress_Year
			, DistanceFromBranch, WhetherPropertyIsFreeFromAnyCharge, LeasePeriodExpiryDate
			, modify_By, Modify_Date --, DataMartInsertDate
		)
	SELECT PD.TxnId UniqueID, L.LEAD_ID Lead_Id 
		, PD.DistanceBranch [Distance from branch in Km], PD.Product_Job_Traded [Product Manufactured/Job Work/Traded]
		, PD.Pduser [PD Done by ], PD.PdDate [Date of PD done], PD.Percent_Value [Percent], PD.Nameofperson [Name of person met]
		, PD.units_customer [How many units customer have]
		, PD.HistoryofPromoter [History of Promoter], PD.Nature_Business [Nature Of Business], PD.WorkingIndustri [Working for which Industries]
		, PD.Projection_Expansion [Projection & Expansion plan in coming 5 years], PD.customerdependency [Highest customer dependency]
		, PD.Customer_increase_plans [Customer increase plans], PD.outsourcing_present_PM [Is outsourcing done at present pm(in lacs )]
		, PD.Entrepreneurship [Entrepreneurship skills(in general)], PD.Associate_Group [Associate/Group concerns details]
		, PD.Succession_plans [Succession plans (if age > 50)], PD.experience [Total Experience in Business/His experience in business]
		, PD.family_member [If any non -family member/s is/are stake holder/s, will the key person continue with him/them for next 4 years]
		, PD.Date_Change_constitution [Date of Change of last constitution if any]
		, PD.Workers_detail [Workers detail (Total No and Total Salary P M given)]
		, PD.Change_Ofcompanyreasons [Change in Name of company if any with reasons], PD.Shifts_work [Shifts of work]
		, PD.Women_Enterprenuer [Is Applicant is an Women Entrepreneur?(Select Yes if women is proprietor/partner/director)] 
		, CASE PD.Cmr_score WHEN 0 THEN 'Select' WHEN 11 THEN 'NA' ELSE PD.Cmr_score END [CMR Score] 
		, PD.Source_Margin [Source of Margin]
		, PD.Purpose_Loan [Purpose of Loan], PD.Reason_Purchasing_Asset [Reason for Purchasing Asset]
		, PD.DPDs_Overdue [DPDs / Overdue / High Enquries - in CIBIL], PD.Loss_Year [Loss in Any Year]
		, PD.Negative_Networth [Negative Networth], PD.Decrease_Networth_Year [Decrease in Networth in Any Year]
		, PD.Turnover_Decrease_Year [Turnover Decrease in Any Year / Current Year]
		, PD.Continuous_Decrease_Balances [Continuous Decrease in Bank Balances (ABB)]
		, PD.Continuous_Decrease_Credits [Continuous Decrease in Bank Credits (BTO)]
		, PD.Business_Loans_Taken [Lot of Business Loans Taken in Last 9 Months]
		, PD.Large_Variation_Debtors_Creditors_Stock [Large Variation in Debtors/Creditors/Stock]
		, PD.Statutory_Dues_Unpaid_3Months [Statutory Dues Unpaid for More than 3 Months]
		, PD.Irregular_Tracks [Irregular Track/s in Last 6 Months], PD.Frank_Opinion_CRM [Frank Opinion of CRM on Doability of This Case]
		, PD.Statutory_Dues_Unpaid_6Months [More than 6 Months Debtors], PD.Recommendation_HOCredit [Recommendation of HO Credit]
		, PD.Observation_HOCredit [Observation of HO Credit], PD.Decision [Decision]
		, MB.Name [Basis of decision] /*Drop Down*/
		, PD.MajorStrength [Major Strength observed by Credit Manager at HO]
		, PD.MajorWeakness [Major Weakness Observed by Credit Manager at HO]
		, PD.Queries [Queries by Credit Manager at HO with answer]
		, PD.CollateralPossibility [Possibility of collateral observed by Credit Manager at HO]
		, PD.Recommendation [Recommendation by Credit Manager at HO]
		, PD.FinalRecommendation [Final Recommendation of HCR]
		, PD.CommitteeDecision [Decision given by Credit committee], PD.DecisionDate [Decision Date]
		, PD.DiscussionGist [Gist of Discussion in CC], PD.DecisionBasis [Basis of Decision making in CC]
		, Case Owned_by_Applicant When 'O' Then 'Owned' When 'R' Then 'Rent' END [Owned by Applicant]
		, Case Owned_by_Applicant When 'O' Then PDL.Plot_Area 
								  When 'R' Then Plot_Area_1 END [Plot Area]
		, Case Owned_by_Applicant When 'O' Then PDL.Market_Value END [Market Value]
		, Case Owned_by_Applicant When 'O' Then PDL.Name_of_owner 
								  When 'R' Then 'Rent' END [Name Of Owner]
		, Case Owned_by_Applicant When 'O' Then Owner_relation 
								  When 'R' Then 'Rent' END [Owner's relation with Prop/Partner/Director]
		, Case Owned_by_Applicant When 'O' Then [address] 
								  When 'R' Then address_1 END [Since when applicant is staying at given address (Years)]
		, Case Owned_by_Applicant When 'O' Then Distance_Branch 
								  When 'R' Then Distance_Branch_1 END [Distance from Branch]
		, Case Owned_by_Applicant When 'O' Then Case Property_charge When 'Y' Then 'Yes' When 'N' Then 'No' End 
								  When 'R' Then '' END [Whether property is free from any charge ]
		, Case Owned_by_Applicant When 'R' Then Expire_date END [Lease period & Expiry date]
		, PD.UserId , PD.Modify_Date
	FROM  Txn_Pd_Details PD
	LEFT JOIN MAST_LEAD_INFO L ON PD.Lead_Id = L.LEAD_ID
	LEFT JOIN Mast_Basisofdecision_info(nolock) MB ON Case When isnumeric(PD.Basis_decision) = 1 THen PD.Basis_decision END = MB.TXN_ID 
	LEFT JOIN Txn_Business_Premises_Detail PDL ON PD.TxnId = PDL.Pd_Id  AND PD.Lead_Id = PDL.Lead_id
	LEFT JOIN DM_CorePD_Details(nolock) DM ON PD.TxnId = DM.CorePD_ID
	WHERE PD.Lead_Id IS NOT NULL AND DM.CorePD_ID IS NULL
	
		SET @RowCount = isnull(@@ROWCOUNT, 0) ;
		INSERT INTO ETL_Log (TableName, Operation, RecordsAffected, LogTime, ExecutedBy, Remarks)
        VALUES ('DM_CorePD_Details', 'Insert', @RowCount, GETDATE() , 1, '');
		
		SELECT CONCAT('DM_CorePD_Details inserted: ', @RowCount);
		SET @RowCount = 0

		------Major Machine installed at applicant
		DELETE DM 
		FROM DM_CorePD_MajorMachineInstalled_Details (nolock) DM
		LEFT JOIN Txn_PD_Major_machine_Grid PDM WITH (NOLOCK) ON DM.UniqueID = PDM.Txnid
		WHERE PDM.Txnid is null
				
		----Deleting Modified Records
		SELECT DM.UniqueID
		INTO #CDPDM_Txn_id
		FROM Txn_PD_Major_machine_Grid (NOLOCK) PDM  
		JOIN DM_CorePD_MajorMachineInstalled_Details (NOLOCK) DM ON DM.UniqueID = PDM.Txnid
		WHERE PDM.Modify_Date != DM.Modify_Date

		IF EXISTS ( SELECT TOP 1 'A' FROM #CDPDM_Txn_id )
		BEGIN
			DELETE DM
			FROM DM_CorePD_MajorMachineInstalled_Details (nolock) DM
			JOIN #CDPDM_Txn_id  M ON DM.UniqueID = M.UniqueID
		END ;
		DROP TABLE #CDPDM_Txn_id
		
		INSERT INTO DM_CorePD_MajorMachineInstalled_Details 
			(	UniqueID , CorePD_ID , Lead_Id , NoOfMachine , AsssetDescription , MfgName , MfgYear , MachineValue , BankCharge
			, modify_By , Modify_Date	)
		SELECT PDM.Txnid UniqueID, Pd_Id CorePD_ID, PDM.Lead_Id [Lead Id]
		 , No_of_Machine [No of Machine] , Applicant_Associate [Assset Description]
		 , Mfg_Name [Mfg Name], Mfg_year [Mfg Year]
		 , Value [Value], Bank_charge [Bank Charge]
		 , PDM.UserId ,	PDM.Modify_Date
		FROM Txn_PD_Major_machine_Grid PDM WITH (NOLOCK)
		JOIN Txn_Pd_Details PD ON PDM.Pd_Id = PD.TxnId AND PDM.Lead_Id = PD.Lead_Id
		JOIN DM_CorePD_Details(NOLOCK) DM1 ON PDM.Pd_Id = DM1.CorePD_ID AND PDM.Lead_Id = DM1.Lead_Id
		LEFT JOIN DM_CorePD_MajorMachineInstalled_Details(NOLOCK) DM2 ON DM2.UniqueID = PDM.Txnid
		WHERE DM2.UniqueID IS NULL
		
		SET @RowCount = isnull(@@ROWCOUNT, 0) ;
		INSERT INTO ETL_Log (TableName, Operation, RecordsAffected, LogTime, ExecutedBy, Remarks)
        VALUES ('DM_CorePD_MajorMachineInstalled_Details', 'Insert', @RowCount, GETDATE() , 1, '');
		
		SELECT CONCAT('DM_CorePD_MajorMachineInstalled_Details inserted: ', @RowCount);
		SET @RowCount = 0

		------Associate/Group concerns details
		DELETE DM 
		FROM DM_CorePD_AssociateGroupConcerns_Details (nolock) DM
		LEFT JOIN Txn_PD_Associate_Groupconcerns_details PDG WITH (NOLOCK) ON DM.UniqueID = PDG.Txnid
		WHERE PDG.Txnid is null
				
		----Deleting Modified Records
		SELECT DM.UniqueID
		INTO #CDPDG_Txn_id
		FROM Txn_PD_Associate_Groupconcerns_details (NOLOCK) PDG  
		JOIN DM_CorePD_AssociateGroupConcerns_Details (NOLOCK) DM ON DM.UniqueID = PDG.Txnid
		WHERE PDG.Modify_Date != DM.Modify_Date

		IF EXISTS ( SELECT TOP 1 'A' FROM #CDPDG_Txn_id )
		BEGIN
			DELETE DM
			FROM DM_CorePD_AssociateGroupConcerns_Details (nolock) DM
			JOIN #CDPDG_Txn_id  M ON DM.UniqueID = M.UniqueID
		END ;
		DROP TABLE #CDPDG_Txn_id
				
		INSERT INTO DM_CorePD_AssociateGroupConcerns_Details 
			(
			UniqueID, CorePD_ID, Lead_Id, Name, vintage, ConstitutionCode, ConstitutionName
			, NameOfPromoterWithStake_inPercent, BuisnessActivity, MachineInstalled, WhetherGiving_CG
			, GstNo, modify_By, Modify_Date
			)
		SELECT PDG.Txnid UniqueID, PDG.Pd_Id CorePD_ID, L.LEAD_ID 
			 , PDG.Name [Name]
			 , PDG.Vintage [vintage]
			 , D.API_CODE [Constitution Code]
			 , Constitution ConstitutionName
			 , Name_promoter_stake [Name of Promoter with stake in %]
			 , PDG.Business_Activity [Buisness activity]
			 , Machine_Installed [Machine installed]
			 , Whether_Giving [Whther giving CG]
			 , PDG.GST_No [Gst No]
			 , PDG.UserId , PDG.Modify_Date
		SELECT Count(*)
		FROM Txn_PD_Associate_Groupconcerns_details PDG
		JOIN Txn_Pd_Details PD ON PDG.Pd_Id = PD.TxnId AND PDG.Lead_Id = PD.Lead_Id
		JOIN MAST_LEAD_INFO L ON PDG.Lead_Id = L.LEAD_ID
		LEFT JOIN MAST_CONSTITUTIONS_INFO(Nolock) D On PDG.Constitution_id = D.TXN_ID
		JOIN DM_CorePD_Details(NOLOCK) DM1 ON PDG.Pd_Id = DM1.CorePD_ID AND PDG.Lead_Id = DM1.Lead_Id
		LEFT JOIN DM_CorePD_AssociateGroupConcerns_Details (NOLOCK) DM2 ON DM2.UniqueID = PDG.Txnid
		WHERE DM2.UniqueID IS NULL
				
		SET @RowCount = isnull(@@ROWCOUNT, 0) ;
		INSERT INTO ETL_Log (TableName, Operation, RecordsAffected, LogTime, ExecutedBy, Remarks)
        VALUES ('DM_CorePD_AssociateGroupConcerns_Details', 'Insert', @RowCount, GETDATE() , 1, '');
		
		SELECT CONCAT('DM_CorePD_AssociateGroupConcerns_Details inserted: ', @RowCount);
		SET @RowCount = 0

				
		----Strength Grid Data
		DELETE DM 
		FROM DM_CorePD_StrengthOrWeakness_Details (nolock) DM
		LEFT JOIN Txn_PD_Strength PDS WITH (NOLOCK) ON Concat(PDS.LEAD_ID, '_', '1','_', PDS.txnid ) = DM.UniqueID
		WHERE DM.Type = 'Strength' AND PDS.Txnid is null

		----Deleting Modified Records
		SELECT DM.UniqueID
		INTO #PDSW_Txn_id
		FROM Txn_PD_Strength (NOLOCK) PDS  
		JOIN DM_CorePD_StrengthOrWeakness_Details (NOLOCK) DM ON Concat(PDS.LEAD_ID, '_', '1','_', PDS.txnid ) = DM.UniqueID
		WHERE  DM.Type = 'Strength' AND PDS.Modify_Date != DM.Modify_Date

		IF EXISTS ( SELECT TOP 1 'A' FROM #PDSW_Txn_id )
		BEGIN
			DELETE DM
			FROM DM_CorePD_StrengthOrWeakness_Details (nolock) DM
			JOIN #PDSW_Txn_id  M ON DM.UniqueID = M.UniqueID
		END ;
		DROP TABLE #PDSW_Txn_id

		INSERT INTO DM_CorePD_StrengthOrWeakness_Details
			( UniqueID, CorePD_ID, Lead_Id, Type , Strength_Weakness , modify_By , Modify_Date  )
		SELECT Concat(PDS.LEAD_ID, '_', '1','_', PDS.txnid ) UniqueID, PDS.PD_ID CorePD_ID, PDS.LEAD_ID, 'Strength' Type, MS.Name Strength
			, PDS.UserId ,	PDS.Modify_Date  
		FROM Txn_PD_Strength (nolock) PDS
		LEFT JOIN Mast_PD_Strength_info (nolock) MS on PDS.Strength = MS.TXN_ID --cast(MS.TXN_ID as varchar(50)) 
		JOIN Txn_Pd_Details PD ON PDS.Pd_Id = PD.TxnId AND PDS.Lead_Id = PD.Lead_Id
		JOIN MAST_LEAD_INFO L ON PDS.Lead_Id = L.LEAD_ID
		JOIN DM_CorePD_Details(NOLOCK) DM1 ON PDS.Pd_Id = DM1.CorePD_ID AND PDS.Lead_Id = DM1.Lead_Id
		LEFT JOIN DM_CorePD_StrengthOrWeakness_Details(NOLOCK) DM2 ON Concat(PDS.LEAD_ID, '_', '1','_', PDS.txnid ) = DM2.UniqueID
		WHERE ISNUMERIC(PDS.Strength) = 1 AND DM2.UniqueID IS NULL
		
		SET @RowCount = isnull(@@ROWCOUNT, 0) ;
		
		INSERT INTO ETL_Log (TableName, Operation, RecordsAffected, LogTime, ExecutedBy, Remarks)
        VALUES ('DM_CorePD_StrengthOrWeakness_Details Strength', 'Insert', @RowCount, GETDATE() , 1, '');
		
		SELECT CONCAT(' CorePD Strength inserted: ', @RowCount);
		SET @RowCount = 0
		
		-----Weakness
		DELETE DM 
		FROM DM_CorePD_StrengthOrWeakness_Details (nolock) DM
		LEFT JOIN Txn_PD_Weakness_Mitigates PDW WITH (NOLOCK) ON Concat(PDW.LEAD_ID, '_', '0','_', PDW.txnid ) = DM.UniqueID
		WHERE DM.Type = 'Weakness' AND PDW.Txnid is null

		----Deleting Modified Records
		SELECT DM.UniqueID
		INTO #PDW_Txn_id
		FROM Txn_PD_Weakness_Mitigates (NOLOCK) PDW  
		JOIN DM_CorePD_StrengthOrWeakness_Details (NOLOCK) DM ON Concat(PDW.LEAD_ID, '_', '0','_', PDW.txnid ) = DM.UniqueID
		WHERE  DM.Type = 'Weakness' AND PDW.Modify_Date != DM.Modify_Date

		IF EXISTS ( SELECT TOP 1 'A' FROM #PDW_Txn_id )
		BEGIN
			DELETE DM
			FROM DM_CorePD_StrengthOrWeakness_Details (nolock) DM
			JOIN #PDW_Txn_id  M ON DM.UniqueID = M.UniqueID
		END ;
		DROP TABLE #PDW_Txn_id

		INSERT INTO DM_CorePD_StrengthOrWeakness_Details
			( UniqueID, CorePD_ID, Lead_Id, Type , Strength_Weakness, Weakness_Mitigates , modify_By , Modify_Date )
		SELECT Concat(PDW.LEAD_ID, '_', '0','_', PDW.txnid ) UniqueID, PDW.PD_ID CorePD_ID, PDW.LEAD_ID
			, 'Weakness' Type, MW.Name weakness, PDW.Mitigates, PDW.UserId , PDW.Modify_Date
		FROM Txn_PD_Weakness_Mitigates (nolock) PDW   
		LEFT JOIN Mast_PD_Weakness_info (nolock) MW ON PDW.Weakness = MW.TXN_ID --Cast(MW.TXN_ID as varchar(50))         
		JOIN Txn_Pd_Details PD ON PDW.Pd_Id = PD.TxnId AND PDW.Lead_Id = PD.Lead_Id
		JOIN MAST_LEAD_INFO L ON PDW.Lead_Id = L.LEAD_ID
		JOIN DM_CorePD_Details(NOLOCK) DM1 ON PDW.Pd_Id = DM1.CorePD_ID AND PDW.Lead_Id = DM1.Lead_Id
		LEFT JOIN DM_CorePD_StrengthOrWeakness_Details (NOLOCK) DM2 ON Concat(PDW.LEAD_ID, '_', '0','_', PDW.txnid ) = DM2.UniqueID
		WHERE ISNUMERIC(PDW.Weakness) = 1 AND DM2.UniqueID IS NULL
	
		SET @RowCount = isnull(@@ROWCOUNT, 0) ;
		
		INSERT INTO ETL_Log (TableName, Operation, RecordsAffected, LogTime, ExecutedBy, Remarks)
        VALUES ('DM_CorePD_StrengthOrWeakness_Details Weakness', 'Insert', @RowCount, GETDATE() , 1, '');
		
		SELECT CONCAT('CorePD Weakness inserted: ', @RowCount);
		SET @RowCount = 0
		
END TRY
BEGIN CATCH
	INSERT INTO exceptions(Exception,Form,Date )
	VALUES (error_message()+convert(varchar,error_line()), error_procedure(), getdate() )
	SELECT 'Faild Insert' + error_message()+convert(varchar,error_line())
END CATCH
	SET NOCOUNT OFF;
END



--EXEC Insert_DM_CoreProduct_CorePD

--Select Count(*) FROM DM_CorePD_Details
--Select Count(*) FROM DM_CorePD_MajorMachineInstalled_Details
--Select Count(*) FROM DM_CorePD_AssociateGroupConcerns_Details
--Select Count(*) FROM DM_CorePD_StrengthOrWeakness_Details



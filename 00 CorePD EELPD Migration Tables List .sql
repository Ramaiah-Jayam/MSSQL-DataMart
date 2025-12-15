USE Pre_Live_EFL_2
USE EFL_LIVE

	Select * From sys.tables Where name like '%$%' order by create_date Desc

--Core PD Imported Tables
Select Count(*) From CorePDScreenFields_20250322$
Select Count(*) From CorePDAssociateGroupD_Grid_20250322$
Select Count(*) From CorePDStrength_20250322$
Select Count(*) From CorePDweakness_20250322$

	--Core PD Meta Data Tables
	Select Count(*) From CorePDAssociateGroupD_Grid_20250322$_metadata20250906
	Select Count(*) From CorePDScreenFields_20250322$_Metadata20250906
	
----Core Decission Imported Tables
Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$
Select Count(*) From CoreDecisionDec24_20250812$
Select Count(*) From CoreDecisionDec24_OpportunityFor_20250812$
Select Count(*) From CoreDecisionDec24_ConditionDisbursment_20250812$
Select Count(*) From CoreDecisionDec24_SanctionLetter_20250812$
Select Count(*) From CoreDecisionDec24_AdditionalSanctionConditions_20250812$
Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$
Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$
Select Count(*) From CoreDecisionDec24_Reject_20250812$

	-----Core Decission Meta Data Table
	Select Count(*) From CoreDecisionDec24_BaseDetails_20250815$_MetaData20250815
	Select Count(*) From CoreDecisionDec24_20250812$_MetaData20250815
	Select Count(*) From CoreDecisionDec24_PersonGuarantee_20250812$_Metadata20250815
	Select Count(*) From CoreDecisionDec24_ConditionDisbursment_20250812$_MetaData20250815
	Select Count(*) From CoreDecisionDec24_SanctionLetter_20250812$_MetaData20250815
	Select Count(*) From CoreDecisionDec24_AdditionalSanctionConditions_20250812$_MetaData20250815
	Select Count(*) From CoreDecisionDec24_CorporateGuarantee_20250812$_Metadata20250815
	
-----EELPD Migration Data Table
Select Count(*) From EELPD_Others_20250320$
Select Count(*) From EELPD_Agriculture_20250320$
Select Count(*) From EELPD_Business_20250320$
Select Count(*) From EELPD_SelfEmployedProfessional_20250320$
Select Count(*) From EELPD_BSCS_20250320$

	-----EELPD Meta Data Table
	Select Count(*) From EELPD_BSCS_20250320$_metadata20250904
	Select Count(*) From EELPD_Business_20250320$_metadata20250904
	Select Count(*) From EELPD_SelfEmployedProfessional_20250320$_metadata20250904
	Select Count(*) From EELPD_Others_20250320$_metadata20250904
	Select Count(*) From EELPD_Agriculture_20250320$_metadata20250904
	
-----EELPD TVR import Data Table
Select Count(*) From EELPD_TVR_DEC24_20250806$

	-----EELPD TVR Meta Data Table
	Select Count(*) From EELPD_TVR_DEC24_20250806$_MetaData20250905
	
-----EELPD Income and Expancess Imported Data Table
Select Count(*) From EEL_Income_Expenses_Screen_20250818$

	--EELPD Income and Expancess Meta Data Table
	Select Count(*) From EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820
	Select Count(*) From EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20250820
	Select Count(*) From EEL_Income_Expenses_Screen_20250818$_self_employed_professional_MetaData20250820
	Select Count(*) From EEL_Income_Expenses_Screen_20250818$_self_employed_non_professional_MetaData20250820
	Select Count(*) From EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820
	
-----EEL PD Meta Data Table
Select Count(*) From EELDecisionFormScreenFields_20250811$

	---EEL PD Meta Data Table
	Select Count(*) From EELDecisionFormScreenFields_20250811$_MetaData20250818
	Select Count(*) From EELDecisionFormScreenFields_20250811$_DecisionGrid_MetaData20250818
	
-----EELPD BankAnalysis Imported Data Table
Select Count(*) From EELPD_BankAnalysis_20250808$



--------------------------==========================================================

Dear Arun,
	Here is the list of migration data tables provided by the EFL team. Could you please import the following tables into the EFL_Live database from the Pre_Live_EFL_2 database on the 59.2019 server?

-----EELPD Income and Expancess Imported Data Table
Select Count(*) From EEL_Income_Expenses_Screen_20250818$

--Core PD Imported Tables
 CorePDScreenFields_20250322$
 CorePDAssociateGroupD_Grid_20250322$
 CorePDStrength_20250322$
 CorePDweakness_20250322$

 ----Core Decission Imported Tables
 CoreDecisionDec24_BaseDetails_20250815$
 CoreDecisionDec24_20250812$
 CoreDecisionDec24_OpportunityFor_20250812$
 CoreDecisionDec24_ConditionDisbursment_20250812$
 CoreDecisionDec24_SanctionLetter_20250812$
 CoreDecisionDec24_AdditionalSanctionConditions_20250812$
 CoreDecisionDec24_CorporateGuarantee_20250812$
 CoreDecisionDec24_PersonGuarantee_20250812$
 CoreDecisionDec24_Reject_20250812$

 -----EELPD Migration Data Table
 EELPD_Others_20250320$
 EELPD_Agriculture_20250320$
 EELPD_Business_20250320$
 EELPD_SelfEmployedProfessional_20250320$
 EELPD_BSCS_20250320$
 
-----EELPD TVR import Data Table
 EELPD_TVR_DEC24_20250806$

 -----EEL PD Meta Data Table
 EELDecisionFormScreenFields_20250811$

-----EELPD BankAnalysis Imported Data Table
 EELPD_BankAnalysis_20250808$



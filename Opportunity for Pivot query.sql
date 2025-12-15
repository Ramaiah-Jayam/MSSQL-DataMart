

USE EFL_Migration

--Solar Purchase
--Standard Machine Purchase
--Industrial Property Purchase
--LAP for Working Capital
--BL for Working Capital
--Debt Consolidation
--Machine Loan BT
--Property Loan BT


SELECT 
    JYM_LEAD_ID,
    ISNULL([Solar Purchase], 0) AS SolarPurchase,
    ISNULL([Standard Machine Purchase], 0) AS StandardMachinePurchase,
    ISNULL([Industrial Property Purchase], 0) AS IndustrialPropertyPurchase,
    ISNULL([LAP for Working Capital], 0) AS LAP_WorkingCapital,
    ISNULL([BL for Working Capital], 0) AS BL_WorkingCapital,
    ISNULL([Debt Consolidation], 0) AS DebtConsolidation,
    ISNULL([Machine Loan BT], 0) AS MachineLoanBT,
    ISNULL([Property Loan BT], 0) AS PropertyLoanBT
FROM (
    SELECT 
        JYM_LEAD_ID,
        [Opportunity for]
    FROM CoreDecisionDec24_OpportunityFor_20250812$
) AS Source
PIVOT (
    COUNT([Opportunity for])
    FOR [Opportunity for] IN (
        [Solar Purchase],
        [Standard Machine Purchase],
        [Industrial Property Purchase],
        [LAP for Working Capital],
        [BL for Working Capital],
        [Debt Consolidation],
        [Machine Loan BT],
        [Property Loan BT]
    )
) AS PivotTable
ORDER BY JYM_LEAD_ID;

----------------------------------------=================================================================
; WITH OpportunityForExposure AS (
SELECT JYM_LEAD_ID	,-- Exposure , Type , [Reason / Logic]
    ISNULL([Solar Purchase], 0) AS SolarPurchaseExposure,
    ISNULL([Standard Machine Purchase], 0) AS StandardMachinePurchaseExposure,
    ISNULL([Industrial Property Purchase], 0) AS IndustrialPropertyPurchaseExposure,
    ISNULL([LAP for Working Capital], 0) AS LAP_WorkingCapitalExposure,
    ISNULL([BL for Working Capital], 0) AS BL_WorkingCapitalExposure,
    ISNULL([Debt Consolidation], 0) AS DebtConsolidationExposure,
    ISNULL([Machine Loan BT], 0) AS MachineLoanBTExposure,
    ISNULL([Property Loan BT], 0) AS PropertyLoanBTExposure
FROM (
    SELECT JYM_LEAD_ID,  [Opportunity for], Exposure , Type , [Reason / Logic]
    FROM CoreDecisionDec24_OpportunityFor_20250812$
) AS Source
PIVOT (
    MAX(Exposure) --, Max(Type) , Max([Reason / Logic])
    FOR [Opportunity for] IN (
        [Solar Purchase],
        [Standard Machine Purchase],
        [Industrial Property Purchase],
        [LAP for Working Capital],
        [BL for Working Capital],
        [Debt Consolidation],
        [Machine Loan BT],
        [Property Loan BT]
    )
) AS PivotTable
--ORDER BY JYM_LEAD_ID 
)  --Select * From OpportunityForExposure

, OpportunityForType AS (
SELECT JYM_LEAD_ID	,-- Exposure , Type , [Reason / Logic]
    ISNULL([Solar Purchase], 0) AS SolarPurchaseType,
    ISNULL([Standard Machine Purchase], 0) AS StandardMachinePurchaseType,
    ISNULL([Industrial Property Purchase], 0) AS IndustrialPropertyPurchaseType,
    ISNULL([LAP for Working Capital], 0) AS LAP_WorkingCapitalType,
    ISNULL([BL for Working Capital], 0) AS BL_WorkingCapitalType,
    ISNULL([Debt Consolidation], 0) AS DebtConsolidationType,
    ISNULL([Machine Loan BT], 0) AS MachineLoanBTType,
    ISNULL([Property Loan BT], 0) AS PropertyLoanBTType
FROM (
    SELECT JYM_LEAD_ID,  [Opportunity for], Exposure , Type , [Reason / Logic]
    FROM CoreDecisionDec24_OpportunityFor_20250812$
) AS Source
PIVOT (
    MAX(Type) --, Max(Type) , Max([Reason / Logic])
    FOR [Opportunity for] IN (
        [Solar Purchase],
        [Standard Machine Purchase],
        [Industrial Property Purchase],
        [LAP for Working Capital],
        [BL for Working Capital],
        [Debt Consolidation],
        [Machine Loan BT],
        [Property Loan BT]
    )
) AS PivotTable
--ORDER BY JYM_LEAD_ID 
) --Select * From OpportunityForType

, OpportunityForReasonLogic AS (
SELECT JYM_LEAD_ID	,-- Exposure , Type , [Reason / Logic]
    ISNULL([Solar Purchase], 0) AS SolarPurchaseReasonLogic,
    ISNULL([Standard Machine Purchase], 0) AS StandardMachinePurchaseReasonLogic,
    ISNULL([Industrial Property Purchase], 0) AS IndustrialPropertyPurchaseReasonLogic,
    ISNULL([LAP for Working Capital], 0) AS LAP_WorkingCapitalReasonLogic,
    ISNULL([BL for Working Capital], 0) AS BL_WorkingCapitalReasonLogic,
    ISNULL([Debt Consolidation], 0) AS DebtConsolidationReasonLogic,
    ISNULL([Machine Loan BT], 0) AS MachineLoanBTReasonLogic,
    ISNULL([Property Loan BT], 0) AS PropertyLoanBTReasonLogic
FROM (
    SELECT JYM_LEAD_ID,  [Opportunity for], Exposure , Type , [Reason / Logic]
    FROM CoreDecisionDec24_OpportunityFor_20250812$
) AS Source
PIVOT (
    MAX([Reason / Logic]) --, Max(Type) , Max([Reason / Logic])
    FOR [Opportunity for] IN (
        [Solar Purchase],
        [Standard Machine Purchase],
        [Industrial Property Purchase],
        [LAP for Working Capital],
        [BL for Working Capital],
        [Debt Consolidation],
        [Machine Loan BT],
        [Property Loan BT]
    )
) AS PivotTable
--ORDER BY JYM_LEAD_ID 
)   

Select * From OpportunityForExposure E
LEFT JOIN OpportunityForType T ON E.JYM_LEAD_ID = T.JYM_LEAD_ID
LEFT JOIN OpportunityForReasonLogic R ON R.JYM_LEAD_ID = E.JYM_LEAD_ID
;

--------------------------------------------------====================================================

Select * 
From CoreDecisionDec24_OpportunityFor_20250812$

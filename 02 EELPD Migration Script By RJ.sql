
USE EFL_Live_29052025 ;
USE Pre_live_EFL_2
USE EFL_Datamart

SELECT top 1 * FROM Mast_BankEEL_PDSaving
SELECT top 1 * FROM Mast_BankEEL_Upload_PDSaving	--Not migration these tabel data
SELECT top 1 * FROM Mast_BankEEL_Addgrid_PDSaving	--Not migration these tabel data

SELECT top 1 * FROM Mast_BankEEL_PDSavingBusiness
SELECT top 1 * FROM Mast_BankEEL_Upload_PDSavingBusiness	--Not migration these tabel data
SELECT top 1 * FROM Mast_BankEEL_Addgrid_PDSavingBusiness	--Not migration these tabel data

--SELECT * INTO EELPD_BSCS_20250320$ FROM [EFL_LIVE_29052025].dbo.EELPD_BSCS_20250320$
--SELECT * INTO EELPD_SelfEmployedProfessional_20250320$ FROM [EFL_LIVE_29052025].dbo.EELPD_SelfEmployedProfessional_20250320$
--SELECT * INTO EELPD_Business_20250320$ FROM [EFL_LIVE_29052025].dbo.EELPD_Business_20250320$ --(Non Profeesional Self Employee)
--SELECT * INTO EELPD_Agriculture_20250320$ FROM [EFL_LIVE_29052025].dbo.EELPD_Agriculture_20250320$
--SELECT * INTO EELPD_Others_20250320$ FROM [EFL_LIVE_29052025].dbo.EELPD_Others_20250320$

--Alter Table EELPD_BSCS_20250320$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , Sno INT Identity(1,1) ;
--Alter Table EELPD_SelfEmployedProfessional_20250320$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , Sno INT Identity(1,1) ;
--Alter Table EELPD_Business_20250320$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , Sno INT Identity(1,1) ;
--Alter Table EELPD_Agriculture_20250320$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , Sno INT Identity(1,1) ;
--Alter Table EELPD_Others_20250320$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , Sno INT Identity(1,1) ;

SELECT I.SNO, I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, L.LeadId --, *
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM EELPD_Others_20250320$ I 
LEFT JOIN LeadInfo L ON I.[Lead Id] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan


SELECT COUNT(*) FROM EELPD_BSCS_20250320$								WHERE JYM_LEAD_ID IS NOT NULL ; --7470  (7461  Migrated Leads) 9	NEW Leads
SELECT COUNT(*) FROM EELPD_Business_20250320$ /*(Non Profeesional)*/	WHERE JYM_LEAD_ID IS NOT NULL ; --14947 (14933 Migrated Leads) 14	NEW Leads
SELECT COUNT(*) FROM EELPD_SelfEmployedProfessional_20250320$			WHERE JYM_LEAD_ID IS NOT NULL ; --108   (108   Migrated Leads) 0	NEW Leads
SELECT COUNT(*) FROM EELPD_Agriculture_20250320$						WHERE JYM_LEAD_ID IS NOT NULL ; --14    (14    Migrated Leads) 0	NEW Leads
SELECT COUNT(*) FROM EELPD_Others_20250320$								WHERE JYM_LEAD_ID IS NOT NULL ; --225   (225   Migrated Leads) 0	NEW Leads


	--------Check For Duplicate Records
	SELECT Count([Lead Id]) LeadCnt,  [Lead Id]  FROM EELPD_BSCS_20250320$  GROUP BY [Lead Id], LOAN_ACCOUNT_NO Having Count([Lead Id]) > 1
	SELECT Count([Lead Id]) LeadCnt,  [Lead Id]  FROM EELPD_SelfEmployedProfessional_20250320$ 
				WHERE Rank = 1 GROUP BY [Lead Id], LOAN_ACCOUNT_NO HAVING Count([Lead Id]) > 1
	SELECT Count([Lead Id]) LeadCnt,  [Lead Id]  FROM EELPD_Business_20250320$ WHERE Rank = 1 GROUP BY [Lead Id] , LOAN_ACCOUNT_NO Having Count([Lead Id]) > 1
	SELECT Count([Lead Id]) LeadCnt,  [Lead Id]  FROM EELPD_Agriculture_20250320$ WHERE Rank = 1 GROUP BY [Lead Id] , LOAN_ACCOUNT_NO Having Count([Lead Id]) > 1
	SELECT Count([Lead Id]) LeadCnt,  [Lead Id]  FROM EELPD_Others_20250320$ WHERE Rank = 1 GROUP BY [Lead Id] , LOAN_ACCOUNT_NO Having Count([Lead Id]) > 1
	--NO Duplicate records with Rank = 1

	
	----CHECK FOR EXCIST RECORDS
	SELECT top 1 * FROM Mast_BankEEL_PDSaving
	SELECT top 1 * FROM Mast_BankEEL_PDSavingBusiness
	
	SELECT I.JYM_LEAD_ID, PD.PotentialNo 
	--Update I SET JYM_Exist = 1
	--Delete PD
	FROM EELPD_BSCS_20250320$ I 
	JOIN Mast_BankEEL_PDSaving PD ON I.JYM_LEAD_ID = PD.PotentialNo
	WHERE PD.screen_Flag = 'SA' AND I.Rank = 1

		--3 Records exist (2 founded as testing Records)
		--Update I (2 rows affected) Completion time: 2025-09-04T15:41:46.6708407+05:30
		--Delete PD (3 rows affected) Completion time: 2025-09-04T15:41:46.6708407+05:30

	Select * From Mast_BankEEL_PDSaving Where PotentialNo in (2365 , 2365, 22881)
	Select * From Mast_BankEEL_PDSavingBusiness Where PotentialNo in (2365 , 2365, 22881)

	SELECT I.JYM_LEAD_ID, PD.PotentialNo, PD.*  
	--Update I SET JYM_Exist = 1
	FROM EELPD_Business_20250320$ I 
	JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo 
	WHERE screen_Flag = 'SE' AND Rank = 1
		--9 Records exist  from 3 leads

	SELECT I.JYM_LEAD_ID, PD.PotentialNo 
	FROM EELPD_SelfEmployedProfessional_20250320$ I JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo 
		--0 Records exist 
	
	SELECT I.JYM_LEAD_ID, PD.PotentialNo 
	FROM EELPD_Agriculture_20250320$ I JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo	
		--0 Records exist 
	
	SELECT I.JYM_LEAD_ID, PD.PotentialNo 
	FROM EELPD_Others_20250320$ I JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo		
		--0 Records exist 
	

SELECT COUNT(*) FROM EELPD_BSCS_20250320$								WHERE JYM_Exist IS NOT NULL ; --7470  (7461  Migrated Leads) 2	EXIST
SELECT COUNT(*) FROM EELPD_Business_20250320$ /*(Non Profeesional)*/	WHERE JYM_Exist IS NOT NULL ; --14947 (14933 Migrated Leads) 9	EXIST
SELECT COUNT(*) FROM EELPD_SelfEmployedProfessional_20250320$			WHERE JYM_Exist IS NOT NULL ; --108   (108   Migrated Leads) 0	NEW
SELECT COUNT(*) FROM EELPD_Agriculture_20250320$						WHERE JYM_Exist IS NOT NULL ; --14    (14    Migrated Leads) 0	NEW
SELECT COUNT(*) FROM EELPD_Others_20250320$								WHERE JYM_Exist IS NOT NULL ; --225   (225   Migrated Leads) 0	NEW


--Observation are taken into Excell	

	Select I.JYM_LEAD_ID, PD.PotentialNo
	From EELPD_BSCS_20250320$ I 
	JOIN Mast_BankEEL_PDSaving PD ON I.JYM_LEAD_ID = PD.PotentialNo
	--2365 , 22881 JYM_LEAD_ID records are already exist in table 

	Select * From EELPD_BSCS_20250320$ Where JYM_LEAD_ID in ( 2365 , 22881)
	Select * From Mast_BankEEL_PDSaving Where PotentialNo in ( 2365 , 22881)
	SELECT * FROM Mast_BankEEL_PDSavingBusiness Where PotentialNo in ( 2365 , 22881)

	--Delete From Mast_BankEEL_PDSaving Where PotentialNo in (2365 , 22881) ; 
	--According to Amar's email, these leads contain junk data. That these leads have to clear from the table 

-------------------Imported Table Validations
--STATE , [constitution], [Industry Code], [Sub - Industry Code], [Electricity board company ]

SELECT DISTINCT I.[constitution] , C.API_CODE
From EELPD_BSCS_20250320$ I 
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[constitution] = C.API_CODE
WHERE C.API_CODE is null ;
		--All Constitution Codes are match

SELECT DISTINCT I.STATE , S.DRO_CODE
From EELPD_BSCS_20250320$ I 
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO S ON I.STATE = S.DRO_CODE
WHERE S.DRO_CODE is null ;
		--All DRO_CODE are match

-----------Insdustry and Sub-industry validation=======
SELECT Distinct I.[Industry Code] , S.API_CODE
From EELPD_BSCS_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
WHERE S.API_CODE is null ;
		--All [Industry Code] are Match
SELECT Distinct I.[Sub - Industry Code] , SS.API_CODE
From EELPD_BSCS_20250320$ I 
LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = SS.API_CODE
WHERE SS.API_CODE is null ;
		--All [Sub - Industry Code] are Match

--Select * From Mast_SubSector_info Where SubSector_name in (' Engaged in seasonal occupation.', ' Pawn brokers')
--Update EELPD_BSCS_20250320$ SET [Sub - Industry Code] = NULL WHERE isnull([Sub - Industry Code], '') = '' 

SELECT Distinct I.[Industry Code] , S.API_CODE ,
		 I.[Sub - Industry Code] , SS.API_CODE , I.JYM_LEAD_ID , I.LOAN_ACCOUNT_NO, I.[Lead Id]
From EELPD_BSCS_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
--LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = SS.API_CODE AND S.txn_id = SS.Sector_id
LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = SS.sub_sectore_code AND I.[Industry Code] = SS.Sector_CODE
--WHERE isnull(S.API_CODE, '') = ''  Or isnull(SS.API_CODE, '') = '' 
WHERE isnull(I.[Sub - Industry Code], '') != '' AND isnull(SS.API_CODE, '') = '' 

--Select * From Mast_Sector_info Where API_CODE = 'WT'
--Select * From Mast_SubSector_info Where Sector_CODE = 'WT'

	--17 Sub industrys are not under given Industry code
	--79 Sub Industry code are not matching with masters

SELECT Distinct I.[Electricity board company] , E.ElectrictyboardName
From EELPD_BSCS_20250320$ I 
LEFT JOIN Mast_Electricity_Board_Company E ON I.[Electricity board company] = E.ElectrictyboardName
WHERE  E.ElectrictyboardName is null ;
	---[Electricity board company] Field is empty

Select [Salary income], [Other Income], [Net Income] From EELPD_BSCS_20250320$
WHERE [Salary income] like '%+%' Or [Other Income] like '%+%' or  [Net Income] like '%+%'

SELECT PotentialNo, Salary_income, OtherIncome, Net_Income From Mast_BankEEL_PDSaving
WHERE Salary_income like '%+%' Or OtherIncome like '%+%' or  Net_Income like '%+%'

-----------------------Migrating Records From Staging table
Select Count(*) FROM Mast_BankEEL_PDSaving		--pre live 2843
--Backup of Existing records 
	--Select * Into Mast_BankEEL_PDSaving_backup20250904 FROM Mast_BankEEL_PDSaving  
		--(2413 rows affected) Completion time: 2025-08-04T11:36:17.0240269+05:30	--29052025 backup db
		--(2844 rows affected) Completion time: 2025-09-04T15:38:22.8336119+05:30 --pre live EFL 2 Db

	--Alter Table Mast_BankEEL_PDSaving Alter Column Employee_strengh Varchar(Max) NULL ;
	--Alter Table Mast_BankEEL_PDSaving Alter Column Latitude Varchar(Max) NULL ;
		
SELECT Distinct [Nature Of Business] FROM EELPD_BSCS_20250320$ I
	
Select * Into #Mast_BankEEL_PDSaving FROM Mast_BankEEL_PDSaving Where 1 = 2
Select * From #Mast_BankEEL_PDSaving

INSERT INTO #Mast_BankEEL_PDSaving (
--SELECT TOP 2
	PotentialNo, screen_Flag, Narture_of_business, Applicant_qualification, Vintage_experience
	, Previous_employer_name, Salary_credit_date, Retirement_Age, Enter_company_name
	, Total_work_experience, Enter_Electricity_consumer, STATE, Electricity_board_company
	, constitution, Industry , Sub_Industry 
	, Applicant_designation, Applicant_job_profile, Employee_strengh, Salary_mode
	, Employee_Staff, Salary_income, OtherIncome, Deductions, Transportation
	, Other_Expenses, Net_Income, PD_Comment, DATE, Population
	, Latitude
	, UserId, LastModifiedDate, Remarks
--FROM Mast_BankEEL_PDSaving(NOLOCK) EPD
	)
SELECT  I.JYM_LEAD_ID LeadId
	, CASE [Occupation Type] WHEN 'Salaried' THEN 'SA' WHEN 'Self Employeed Non Professional' THEN 'SE' 
		WHEN 'Self Employeed Professional' THEN 'SP' WHEN 'Agriculture' THEN 'AG' WHEN 'Other' THEN 'OT' END screen_Flag
	, CASE [Nature Of Business] WHEN 'Services' THEN '1' WHEN 'Trading' THEN '2' WHEN 'Manufacturing' THEN '3' END Narture_of_business
	, [Applicant's Qualification], [Vintage/Experience with Current Employer]
	, [Previous Employer Name AND Vintage], [Salary Credit Date], [Retirement Age], [Enter company name ]
	, [Total work experience], [Enter Electricity consumer number]
	, ST.TXN_ID STATE, EB.TXN_ID Electricity_board_company, C.TXN_ID constitution, SEC.txn_id Industry, SUB.txn_id Sub_Industry
	, [Applicant's Designation], [Applicant's Job Profile], [Employee strenght at], [Salary mode Cash/ Bank]
	, [Employee / Staff references name]
	, cast([Salary income] as Money), cast([Other Income] as Money), cast([Deductions] as Money), cast([Transportation] as Money)
	, cast([Other Expenses] as Money), Cast([Net Income] as Money), [PD Comments], [Comment Date], [Population]
	, CONCAT (isnull([Latitude *], ''), ' ' , isnull([Longitude *], '')) Latitude
	, 1 UserId, Getdate()
	, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
--Select Count(*)
FROM EELPD_BSCS_20250320$ I
--JOIN LeadInfo L On I.[Lead Id] = L.OldLeadId and I.LOAN_ACCOUNT_NO = L.OldLan
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO ST ON I.STATE = ST.DRO_CODE
LEFT JOIN Mast_Electricity_Board_Company EB ON I.[Electricity board company ] = EB.ElectrictyboardName
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[constitution] = C.API_CODE
LEFT JOIN Mast_Sector_info SEC ON I.[Industry Code] = SEC.API_CODE
--LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.API_CODE AND SEC.txn_id = SUB.Sector_id
LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.sub_sectore_code AND I.[Industry Code] = SUB.Sector_CODE
WHERE JYM_LEAD_ID IS NOT NULL --AND I.JYM_Exist IS NULL

SELECT [Occupation Type], [Occupation Type Code], [Occupation Code]
FROM EELPD_BSCS_20250320$

SELECT * FROM Mast_BankEEL_PDSaving

--(7470 rows affected) Completion time: 2025-08-04T11:55:56.3433045+05:30 --Total records 
--(7461 rows affected) Completion time: 2025-08-04T15:56:19.0837841+05:30 --Only Migrated lead records 
--(7459 rows affected) Completion time: 2025-08-04T16:18:49.0685512+05:30 --After elemination Existing records
--(7461 rows affected) Completion time: 2025-09-04T15:44:53.3424226+05:30	--pre live after delete exist and migrated

---------------------------------EEL PD Bank Salaried and Cash Salaried MetaDat Script

SELECT TOP 1 * FROM EELPD_BSCS_20250320$

SELECT EPD.TxnID, EPD.PotentialNo [Jym Lead ID], L.OldLeadId [Lead Id], '' [Customer ID], L.OldLan [LOAN_ACCOUNT_NO]
	, CASE WHEN EPD.screen_Flag = 'SA' THEN 'Salaried' WHEN EPD.screen_Flag = 'SE' THEN 'Self Employeed Non Professional' 
		WHEN EPD.screen_Flag = 'SP' THEN 'Self Employeed Professional' WHEN EPD.screen_Flag = 'AG' THEN 'Agriculture' 
		WHEN EPD.screen_Flag = 'OT' THEN 'Other' END [Occupation Type]
	, EPD.screen_Flag [Occupation Type Code]
	, CASE EPD.Narture_of_business WHEN '1' THEN 'Service' WHEN '2' THEN 'Trading' WHEN '3' THEN 'Manufacturing' END [Nature Of Business]
	, EPD.Applicant_qualification [Applicant's Qualification], EPD.Vintage_experience [Vintage/Experience with Current Employer]
	, EPD.Previous_employer_name [Previous Employer Name AND Vintage], EPD.Salary_credit_date [Salary Credit Date]
	, EPD.Retirement_Age [Retirement Age], EPD.Enter_company_name [Enter company name ], EPD.Total_work_experience [Total work experience]
	, EPD.Enter_Electricity_consumer [Enter Electricity consumer number], ST.DRO_NAME [STATE] /*Drop Down*/
	, EB.ElectrictyboardName [Electricity board company ] /*Drop Down*/
	, '' [upload Electricity bill photo(Upload)] /*BC&SC not given*/
	, C.NAME [constitution] /*Drop Down*/
	, C.API_CODE [constitution Code] /*Drop Down*/
	, SEC.API_CODE [Industry Code] /*Drop Down*/
	, SUB.API_CODE [Sub - Industry Code] /*Drop Down*/
	, EPD.Applicant_designation [Applicant's Designation], EPD.Applicant_job_profile [Applicant's Job Profile]
	, EPD.Employee_strengh [Employee strenght at], EPD.Salary_mode [Salary mode Cash/ Bank]
	, EPD.Employee_Staff [Employee / Staff references name], EPD.Salary_income [Salary income]
	, cast(EPD.OtherIncome as Money) [Other Income], EPD.Deductions [Deductions], EPD.Transportation [Transportation]
	, EPD.Other_Expenses [Other Expenses], EPD.Net_Income [Net Income], EPD.PD_Comment [PD Comments]
	, EPD.DATE [Comment Date], EPD.Population [Population], EPD.Latitude [Latitude *], EPD.Latitude [Longitude *]
Into EELPD_BSCS_20250320$_metadata20250904
--FROM EELPD_CashBankSalaried
--SELECT EPD.TxnID , EPD.PotentialNo --, *
FROM Mast_BankEEL_PDSaving(NOLOCK) EPD
JOIN LeadInfo L ON EPD.PotentialNo = L.LeadId
LEFT JOIN Mast_Sector_info(NOLOCK) SEC ON CASE WHEN isnumeric(EPD.Industry) = 1 THEN EPD.Industry END = SEC.txn_id
LEFT JOIN Mast_SubSector_info(NOLOCK) SUB ON CASE WHEN isnumeric(EPD.Sub_Industry) = 1 THEN EPD.Sub_Industry END = SUB.txn_id
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO(NOLOCK) ST ON CASE WHEN isnumeric(EPD.STATE) = 1 THEN EPD.STATE END = ST.TXN_ID
LEFT JOIN Mast_Electricity_Board_Company(NOLOCK) EB ON CASE WHEN isnumeric(EPD.Electricity_board_company) = 1 THEN EPD.Electricity_board_company END = EB.TXN_ID
LEFT JOIN MAST_CONSTITUTIONS_INFO(NOLOCK) C ON CASE WHEN isnumeric(EPD.constitution) = 1 THEN EPD.constitution END = C.TXN_ID
WHERE EPD.screen_Flag = 'SA' AND Remarks = 'Migration on 2025-09-04'
ORDER BY EPD.TxnID DESC, EPD.PotentialNo DESC ;

SELECT * FROM Mast_BankEEL_PDSaving  

Select * From EELPD_BSCS_20250320$ Where JYM_LEAD_ID in (2365 , 2365 , 22881)
Select * From EELPD_BSCS_20250320$_metadata20250804 Where [Jym Lead ID] in (2365 , 2365 , 22881) ;
Select * From Mast_BankEEL_PDSaving Where PotentialNo in (2365 , 2365 , 22881)



----------------------------------------PD Business Migration===============================================================================
---------------Validations
Select Count(*) From EELPD_SelfEmployedProfessional_20250320$ -- 108 (51 are only migrating due to rank = 1 uniq data)
Select Count(*) From EELPD_Others_20250320$					  -- 225 (104 are only migrating due to rank = 1 uniq data)
Select Count(*) From EELPD_Agriculture_20250320$			  -- 14	 (7 are only migrating due to rank = 1 uniq data)
															 
															 
SELECT Count([Lead Id]) LeadCnt,  [Lead Id] 
FROM EELPD_Agriculture_20250320$
WHERE [Rank] = 1
GROUP BY [Lead Id] , LOAN_ACCOUNT_NO
HAVING Count([Lead Id]) > 1
		--No Duplicates


SELECT PDB.[Lead Id], PDB.LOAN_ACCOUNT_NO, L.LeadId, L.OldLeadId, L.OldLan, Rank, JYM_LEAD_ID, Sno 
FROM  EELPD_SelfEmployedProfessional_20250320$ PDB
LEFT JOIN LeadInfo L ON PDB.[Lead Id] = L.OldLeadId AND PDB.LOAN_ACCOUNT_NO = L.OldLan
WHERE [Rank] = 1
		--EELPD_SelfEmployedProfessional_20250320$ out Of 108 , 51 only Unic records and having Rank = 1
		--EELPD_Others_20250320$ Out of 225 records only 104 are rank = 1 data
		--EELPD_Agriculture_20250320$ Out of 14 records only 7 are rank = 1 data


----Updated Jym Lead Id 
SELECT I.SNO, I.[Lead Id] , I.LOAN_ACCOUNT_NO , I.JYM_LEAD_ID, L.LeadId --, *
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
--FROM EELPD_Agriculture_20250320$ I 
JOIN LeadInfo L ON I.[Lead Id] = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan

SELECT I.JYM_LEAD_ID , PD.PotentialNo, PD.*
FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
--FROM EELPD_Agriculture_20250320$ I 
JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo
WHERE I.Rank = 1

Select Distinct
--STATE , [Constitution Code], 
		[Industry Code], [Sub - Industry Code], [Electricity board company]
From EELPD_SelfEmployedProfessional_20250320$
--From EELPD_Others_20250320$
--From EELPD_Agriculture_20250320$


SELECT Distinct I.[Constitution Code] , C.API_CODE
FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
--FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[Constitution Code] = C.API_CODE
WHERE C.API_CODE is null ;

SELECT Distinct I.STATE , S.DRO_CODE
--FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO S ON I.STATE = S.DRO_CODE
WHERE S.DRO_CODE is null ;

SELECT Distinct I.[Industry Code] , S.API_CODE
--FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
WHERE S.API_CODE is null ;

SELECT Distinct --I.[Industry Code] ,
	I.[Sub - Industry Code] , SS.API_CODE
--FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = SS.API_CODE
WHERE SS.API_CODE is null ;

SELECT Distinct I.[Industry Code], I.[Sub - Industry Code], S.sectore_code, SUB.sub_sectore_code
--FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
--LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = S.API_CODE AND S.txn_id = SS.Sector_id
LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.sub_sectore_code AND I.[Industry Code] = SUB.Sector_CODE
WHERE isnull(S.API_CODE, '') = ''  Or isnull(SUB.API_CODE, '') = '' 

--Select I.[Industry Code] , I.[Sub - Industry Code], S.sectore_code, SS.sub_sectore_code
--From Mast_SubSector_info  SS
--LEFT Join Mast_Sector_info S ON SS.Sector_id = S.txn_id
--JOIN (SELECT Distinct I.[Industry Code] , S.sectore_code  , I.[Sub - Industry Code] , SS.sub_sectore_code
--	 From EELPD_Agriculture_20250320$ I 
--	 LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
--	 LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = S.API_CODE AND S.txn_id = SS.Sector_id
--	 WHERE isnull(S.API_CODE, '') = ''  Or isnull(SS.API_CODE, '') = '' 
--	) I ON I.[Sub - Industry Code] = SS.sub_sectore_code AND I.[Industry Code] <> S.sectore_code


SELECT Distinct I.[Electricity board company] , E.ElectrictyboardName
FROM EELPD_SelfEmployedProfessional_20250320$ I 
--FROM EELPD_Others_20250320$ I 
--FROM EELPD_Agriculture_20250320$ I 
LEFT JOIN Mast_Electricity_Board_Company E ON I.[Electricity board company] = E.ElectrictyboardName
WHERE  E.ElectrictyboardName is null ;
-----no records in [Electricity board company] Field

Select * From  Mast_Electricity_Board_Company

USE EFL_Live_29052025
---------------------------------=========================================================================
SELECT * INTO Mast_BankEEL_PDSavingBusiness_backup20250904 FROM Mast_BankEEL_PDSavingBusiness
--Select Count(*) From Mast_BankEEL_PDSavingBusiness_backup20250805
	--(2760 rows affected) Completion time: 2025-09-04T15:59:22.7031035+05:30


--Deleting Existing records to match same as Finone data
	SELECT I.JYM_LEAD_ID --, PD.PotentialNo, PD.*
	--DELETE PD
	--FROM EELPD_SelfEmployedProfessional_20250320$ I
	--FROM EELPD_Others_20250320$ I
	FROM EELPD_Agriculture_20250320$ I
	JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo
	WHERE I.Rank = 1 
		--AND PD.screen_Flag = 'SP'
		--AND PD.screen_Flag = 'OT'
		AND PD.screen_Flag = 'AG'


Select * Into #Mast_BankEEL_PDSavingBusiness FROM Mast_BankEEL_PDSavingBusiness Where 1 = 2
Select * From #Mast_BankEEL_PDSavingBusiness

INSERT INTO Mast_BankEEL_PDSavingBusiness (
--SELECT TOP 2
	PotentialNo, screen_Flag, Narture_of_business
	, Servide_Hours_per_day, Purchase_bills_availability, Slack, work_conducted, gross_margin
	, Enter_company_name
	, Udyam_aaddhar, ID_Verificaiton, tota_business_turnover, Enter_Electricity_consumer_number
	, STATE, Electricity_board_company, constitution, Industry, Sub_Industry 
	, Business_premises, Experience_business, previous_experience, Total_business, total_employees
	, Suppliers_reference_name	, Suppliers_reference_number
	, monthly_turnerover, current_stock_value
	, client_reference_name	, Client_reference_number
	, Per_day_footfall, Net_margin, receipts, Rent, Salary, Other_income, Petrol_diesel, Other, Net_Income
	, PD_Comment, Commentdate, Population
	, Latitude, UserId, LastModifiedDate, Remarks
--FROM Mast_BankEEL_PDSavingBusiness(NOLOCK) EPD WHERE screen_Flag = 'SE'
	)
SELECT L.LeadId
	, CASE [Occupation Type] WHEN 'Salaried' THEN 'SA' WHEN 'Self Employed Non Professional' THEN 'SE' 
		WHEN 'Self Employed Professional' THEN 'SP' WHEN 'Agriculture' THEN 'AG' WHEN 'Others' THEN 'OT' END screen_Flag
	, CASE [Nature Of Business] WHEN 'Services' THEN '1' WHEN 'Trading' THEN '2' WHEN 'Manufacturing' THEN '3' END Narture_of_business
	, [Service Hours Per day]
	, CASE [Purchase Bills Availability] WHEN 'Yes' THEN 'Y' WHEN 'No' THEN 'N' ELSE 'S' END Purchase_bills_availability
	, [Slack or lean period of business], [Work conducted is with material or only basis service]
	, Cast([Gross Margin %] as Money) gross_margin
	, [Enter company name ]
	, CASE WHEN len([GST No]) > 4 THEN 'G' WHEN len([UDAYM_AADHAR]) > 4 THEN 'U' ELSE 'S' END Udyam_aaddhar
	, [ID Verificaiton ], Cast([total business turnover ] as Money) tota_business_turnover
	, [Enter Electricity consumer number ]
	, ST.TXN_ID STATE, EB.TXN_ID Electricity_board_company, C.TXN_ID constitution, SEC.txn_id Industry, SUB.txn_id Sub_Industry
	, [Business premises owned / rented (If rented then Rent P#M#)], [Experience of current business], [Previous Experience]
	, [Total Business], [Total Employees]
	, [Suppliers reference name], [Suppliers reference number]
	, cast([Monthly turnerover] as Money) monthly_turnerover, Cast([Current stock value] as Money) current_stock_value
	, [Client reference name], [Client reference number]
	, cast([Per day footfall] as Money) Per_day_footfall, cast([Net Margin %] as Money) Net_margin
	, cast([Receipts] as Money) [Receipts], cast([Rent] as Money) Rent
	, cast([Salary] as Money) Salary, cast([Other] as Money) Other_income, cast([Petrol/ diesel/ travelling/ logisticss] as Money) Petrol_diesel
	, cast([Other] as Money) Other, Cast([Net Income] as Money) Net_Income
	, [PD Comments], Cast([Comment Date] as Date) [Comment Date], [Population]
	, CONCAT (isnull([Latitude *], ''), ' ' , isnull([Longitude *], '')) Latitude
	, 1 UserId, Getdate() LastModifiedDate
	, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
--Select [Occupation Type], [Occupation Type Code], [Occupation Code], [Nature Of Business]
--FROM EELPD_SelfEmployedProfessional_20250320$ I
--FROM EELPD_Others_20250320$ I
FROM EELPD_Agriculture_20250320$ I
JOIN LeadInfo L On I.[Lead Id] = L.OldLeadId and I.LOAN_ACCOUNT_NO = L.OldLan
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO ST ON I.STATE = ST.DRO_CODE
LEFT JOIN Mast_Electricity_Board_Company EB ON I.[Electricity board company] = EB.ElectrictyboardName
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[Constitution Code] = C.API_CODE
LEFT JOIN Mast_Sector_info SEC ON I.[Industry Code] = SEC.API_CODE
LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.API_CODE AND SEC.txn_id = SUB.Sector_id
WHERE [Rank] = 1

--(51 rows affected) Completion time: 2025-08-08T15:50:12.1252791+05:30 --For SP : Self Employed Professional
--(104 rows affected) Completion time: 2025-08-08T15:52:50.2881490+05:30 --For OT : Other
--(7 rows affected) Completion time: 2025-08-06T12:27:10.0170679+05:30  --For AG : Agriculture


Select * From EELPD_Agriculture_20250320$

Select Count(*) FROM EELPD_Business_20250320$ I Where Rank = 1 and JYM_LEAD_ID is not null


------------------Deloit Meta data Check for SP, AG, OT, SE ============================================

SELECT L.OldLeadId [Lead Id], '' [Customer ID], L.OldLan [LOAN_ACCOUNT_NO]
	, CASE WHEN PDB.screen_Flag = 'SA' THEN 'Salaried' WHEN PDB.screen_Flag = 'SE' THEN 'Self Employed Non Professional' 
			WHEN PDB.screen_Flag = 'SP' THEN 'Self Employed Professional' WHEN PDB.screen_Flag = 'AG' THEN 'Agriculture' 
			WHEN PDB.screen_Flag = 'OT' THEN 'Other' END [Occupation Type]
	, CASE PDB.Narture_of_business WHEN '1' THEN 'Service' WHEN '2' THEN 'Trading' WHEN '3' THEN 'Manufacturing' END [Nature Of Business]
	/*Mast Drop Down*/
	, PDB.Servide_Hours_per_day [Service Hours Per day]
	, CASE PDB.Purchase_bills_availability WHEN 'Y' THEN 'YES' WHEN 'N' THEN 'NO' WHEN 'S' THEN 'Select' END [Purchase Bills Availability]
	/*Drop Down YES/No*/
	, PDB.Slack [Slack or lean period of business], PDB.work_conducted [Work conducted is with material or only basis service]
	, PDB.gross_margin [Gross Margin %], PDB.Enter_company_name [Enter company name ]
	, CASE PDB.Udyam_aaddhar WHEN 'G' THEN 'GST' WHEN 'U' THEN 'Udyam aaddhar' WHEN 'S' THEN 'Select' END [GST No/UDAYM_AADHAR]
	/* Selecting GST or UDAYM_AADHAR*/
	, PDB.ID_Verificaiton [ID Verificaiton ], PDB.tota_business_turnover [total business turnover ]
	, PDB.Enter_Electricity_consumer_number [Enter Electricity consumer number], ST.DRO_NAME [STATE] /*Drop Down*/
	, EB.ElectrictyboardName [Electricity board company ] /*Drop Down*/
	, '' [upload Electricity bill photo(Upload)] /*BC&SC not given*/
	, C.NAME [constitution] /*Drop Down*/
	, C.API_CODE [constitution Code] /*Drop Down*/
	, SEC.API_CODE [Industry Code] /*Drop Down*/
	, SUB.API_CODE [Sub - Industry Code] /*Drop Down*/
	, PDB.Business_premises [Business premises owned / rented (If rented then Rent P.M.)], PDB.Experience_business [Experience of current business]
	, PDB.previous_experience [Previous Experience], PDB.Total_business [Total Business], PDB.total_employees [Total Employees]
	, PDB.Suppliers_reference_name [Suppliers reference name]
	, PDB.Suppliers_reference_number [Suppliers reference number]
	, PDB.monthly_turnerover [Monthly turnerover], PDB.current_stock_value [Current stock value]
	, PDB.client_reference_name [Client reference name]
	, PDB.Client_reference_number [Client reference number]
	, PDB.Per_day_footfall [Per day footfall], PDB.Net_margin [Net Margin %]
	, PDB.receipts [Receipts], PDB.Rent [Rent], PDB.Salary [Salary], PDB.Petrol_diesel [Petrol/ diesel/ travelling/ logisticss]
	, PDB.Other_income [Other], PDB.Net_Income [Net Income], PDB.PD_Comment [PD Comments], PDB.Commentdate [Comment Date]
	, PDB.Population [Population], PDB.Latitude [Latitude */ Longitude *]
	, '' [Upload Last 3/6Month salary Slips Grid]
	, PDB.PotentialNo JYM_LEAD_ID
--INTO EELPD_SelfEmployedProfessional_20250320$_metadata20250904
--INTO EELPD_Others_20250320$_metadata20250904
--INTO EELPD_Agriculture_20250320$_metadata20250904
INTO EELPD_Business_20250320$_metadata20250904

FROM Mast_BankEEL_PDSavingBusiness(NOLOCK) PDB
LEFT JOIN LeadInfo L ON PDB.PotentialNo = L.LeadId
LEFT JOIN Mast_Sector_info(NOLOCK) SEC ON CASE WHEN isnumeric(PDB.Industry) = 1 THEN PDB.Industry END = SEC.txn_id
LEFT JOIN Mast_SubSector_info(NOLOCK) SUB ON CASE WHEN isnumeric(PDB.Sub_Industry) = 1 THEN PDB.Sub_Industry END = SUB.txn_id
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO(NOLOCK) ST ON CASE WHEN isnumeric(PDB.STATE) = 1 THEN PDB.STATE END = ST.TXN_ID
LEFT JOIN Mast_Electricity_Board_Company(NOLOCK) EB 
	ON CASE WHEN isnumeric(PDB.Electricity_board_company) = 1 THEN PDB.Electricity_board_company END = EB.TXN_ID
LEFT JOIN MAST_CONSTITUTIONS_INFO(NOLOCK) C ON CASE WHEN isnumeric(PDB.constitution) = 1 THEN PDB.constitution END = C.TXN_ID
--WHERE PDB.screen_Flag = 'SP' AND Remarks = 'Migration on 2025-09-04'
--WHERE PDB.screen_Flag = 'OT' AND Remarks = 'Migration on 2025-09-04'
--WHERE PDB.screen_Flag = 'AG' AND Remarks = 'Migration on 2025-09-04'
WHERE PDB.screen_Flag = 'SE' AND Remarks = 'Migration on 2025-09-04'
ORDER BY PDB.TxnID DESC, PDB.PotentialNo DESC ;


SELECT * FROM Mast_BankEEL_PDSavingBusiness WHERE Remarks is not null ;
SELECT * FROM Mast_BankEEL_PDSavingBusiness  --WHERE PDB.screen_Flag = 'SP' AND AND Remarks = 'Migration on 2025-08-05'



Select * From sys.tables Order by create_date Desc
Select * From EELPD_BSCS_20250320$
Select * From EELPD_BSCS_20250320$_metadata20250804

SELECT * FROM EELPD_SelfEmployedProfessional_20250320$ 
Select * From EELPD_SelfEmployedProfessional_20250320$_metadata20250806

Select * From EELPD_Others_20250320$
Select * From EELPD_Others_20250320$_metadata20250806

Select * From EELPD_Agriculture_20250320$
Select * From EELPD_Agriculture_20250320$_metadata20250806

Select Count(*) From EELPD_Business_20250320$ Where Rank = 1
Select Count(*) From EELPD_Business_20250320$_metadata20250806


---------------------------------EELPD_Business_20250320$=========================================================================

	--Deleting Existing records to match same as Finone data
	SELECT I.JYM_LEAD_ID , PD.PotentialNo, PD.*
	--DELETE PD
	FROM EELPD_Business_20250320$ I
	JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo
	WHERE I.Rank = 1 AND PD.screen_Flag = 'SE'

Select * From EELPD_Business_20250320$		WHERE JYM_LEAD_ID =  35032 AND Rank = 1
Select screen_Flag , * From Mast_BankEEL_PDSavingBusiness	WHERE PotentialNo =  35032


Select Distinct
--STATE , [Constitution Code], 
		[Industry Code], [Sub - Industry Code], [Electricity board company]
From EELPD_Business_20250320$

SELECT Distinct I.[Constitution Code] , C.API_CODE
FROM EELPD_Business_20250320$ I 
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[Constitution Code] = C.API_CODE
WHERE C.API_CODE is null ;

SELECT Distinct I.STATE , S.DRO_CODE
FROM EELPD_Business_20250320$ I 
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO S ON I.STATE = S.DRO_CODE
WHERE S.DRO_CODE is null ;

SELECT Distinct I.[Industry Code] , S.API_CODE
FROM EELPD_Business_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
WHERE S.API_CODE is null ;

SELECT Distinct --I.[Industry Code] ,
	I.[Sub - Industry Code] , SS.API_CODE
FROM EELPD_Business_20250320$ I 
LEFT JOIN Mast_SubSector_info SS ON I.[Sub - Industry Code] = SS.API_CODE
WHERE SS.API_CODE is null ;

SELECT Distinct I.[Industry Code], I.[Sub - Industry Code], S.sectore_code, SUB.sub_sectore_code
FROM EELPD_Business_20250320$ I 
LEFT JOIN Mast_Sector_info S ON I.[Industry Code] = S.API_CODE
LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.sub_sectore_code AND I.[Industry Code] = SUB.Sector_CODE
WHERE isnull(I.[Sub - Industry Code], '') != ''  AND isnull(SUB.API_CODE, '') = '' 


SELECT Distinct I.[Electricity board company] , E.ElectrictyboardName
FROM EELPD_Business_20250320$ I 
LEFT JOIN Mast_Electricity_Board_Company E ON I.[Electricity board company] = E.ElectrictyboardName
WHERE  E.ElectrictyboardName is null ;
-----14 records in [Electricity board company] Field

Select * From  Mast_Electricity_Board_Company


------------------==================
--Alter table Mast_BankEEL_PDSavingBusiness Alter column Latitude nVarchar(max) NULL ;

--Select * Into #Mast_BankEEL_PDSavingBusiness FROM Mast_BankEEL_PDSavingBusiness Where 1 = 2
--Select * From #Mast_BankEEL_PDSavingBusiness

INSERT INTO #Mast_BankEEL_PDSavingBusiness 
	(
--SELECT TOP 2
	PotentialNo, screen_Flag, Narture_of_business
	, Servide_Hours_per_day, Purchase_bills_availability, Slack, work_conducted, gross_margin
	, Enter_company_name
	, Udyam_aaddhar, ID_Verificaiton, tota_business_turnover, Enter_Electricity_consumer_number
	, STATE, Electricity_board_company, constitution, Industry, Sub_Industry 
	, Business_premises, Experience_business, previous_experience, Total_business, total_employees
	, Suppliers_reference_name
	, Suppliers_reference_number, monthly_turnerover, current_stock_value, client_reference_name
	, Client_reference_number, Per_day_footfall, Net_margin, receipts, Rent, Salary, Other_income, Petrol_diesel, Other, Net_Income
	, PD_Comment, Commentdate, Population, Latitude, UserId, LastModifiedDate, Remarks
--FROM Mast_BankEEL_PDSavingBusiness(NOLOCK) EPD WHERE screen_Flag = 'SE'
	)

SELECT L.LeadId
	, CASE [Occupation Type] WHEN 'Salaried' THEN 'SA' WHEN 'Self Employed Non Professional' THEN 'SE' 
		WHEN 'Self Employed Professional' THEN 'SP' WHEN 'Agriculture' THEN 'AG' WHEN 'Others' THEN 'OT' END screen_Flag
	, CASE [Nature Of Business] WHEN 'Services' THEN '1' WHEN 'Trading' THEN '2' WHEN 'Manufacturing' THEN '3' END Narture_of_business
	, Cast([Service Hours Per day] as Varchar(250)) Servide_Hours_per_day
	, CASE [Purchase Bills Availability] WHEN 'Yes' THEN 'Y' WHEN 'No' THEN 'N' ELSE 'S' END Purchase_bills_availability
	, Cast([Slack or lean period of business] as Varchar(250)) Slack
	, Cast([Work conducted is with material or only basis service] as Varchar(250)) work_conducted
	, Cast([Gross Margin %] as Money) gross_margin
	, cast([Enter company name ] as Varchar(250)) Enter_company_name
	, CASE WHEN len([GST No]) > 4 THEN 'G' WHEN len([UDAYM_AADHAR]) > 4 THEN 'U' ELSE 'S' END Udyam_aaddhar
	, cast([ID Verificaiton ] as Varchar(250)) ID_Verificaiton
	, Cast([total business turnover ] as Money) tota_business_turnover
	, cast([Enter Electricity consumer number ] as Varchar(250)) Enter_Electricity_consumer_number
	, ST.TXN_ID STATE, EB.TXN_ID Electricity_board_company, C.TXN_ID constitution, SEC.txn_id Industry, SUB.txn_id Sub_Industry
	, cast([Business premises owned / rented (If rented then Rent P#M#)] as Varchar(250)) Business_premises
	, cast([Experience of current business] as Int) Experience_business
	, cast([Previous Experience] as Int) previous_experience
	, cast([Total Business] as Int) Total_business
	, Cast([Total Employees] as Int) total_employees
	, Cast([Suppliers reference name]	As Varchar(250)) Suppliers_reference_name
	, Cast([Suppliers reference number]	As Varchar(250)) Suppliers_reference_number
	, cast([Monthly turnerover] as Money) monthly_turnerover
	, Cast([Current stock value] as Money) current_stock_value
	, Cast([Client reference name]	As Varchar(250)) client_reference_name
	, Cast([Client reference number] As Varchar(250)) Client_reference_number
	, cast([Per day footfall] as Money) Per_day_footfall, cast([Net Margin %] as Money) Net_margin
	, cast(I.[Receipts] as Money) [Receipts], cast(I.[Rent] as Money) Rent
	, cast(I.[Salary] as Money) Salary, cast(I.[Other] as Money) Other_income
	, cast(I.[Petrol/ diesel/ travelling/ logisticss] as Money) Petrol_diesel
	, cast(I.[Other] as Money) Other, Cast([Net Income] as Money) Net_Income
	, [PD Comments], Cast([Comment Date] as Date) [Comment Date], Cast(I.[Population] as Money) [Population]
	, CONCAT (isnull([Latitude *], ''), ' ' , isnull([Longitude *], '')) Latitude
	, 1 UserId, Getdate() LastModifiedDate
	, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
	--, Sno
--Select [Occupation Type], [Occupation Type Code], [Occupation Code], [Nature Of Business]
FROM EELPD_Business_20250320$ I
JOIN LeadInfo L On I.[Lead Id] = L.OldLeadId and I.LOAN_ACCOUNT_NO = L.OldLan
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO ST ON I.STATE = ST.DRO_CODE
LEFT JOIN Mast_Electricity_Board_Company EB ON I.[Electricity board company] = EB.ElectrictyboardName
LEFT JOIN MAST_CONSTITUTIONS_INFO C ON I.[Constitution Code] = C.API_CODE
LEFT JOIN Mast_Sector_info SEC ON I.[Industry Code] = SEC.API_CODE
LEFT JOIN Mast_SubSector_info SUB ON I.[Sub - Industry Code] = SUB.API_CODE AND SEC.txn_id = SUB.Sector_id
LEFT JOIN Mast_BankEEL_PDSavingBusiness PD ON I.JYM_LEAD_ID = PD.PotentialNo AND PD.screen_Flag = 'SE'
WHERE [Rank] = 1 AND PD.PotentialNo is NULL 

--(7339 rows affected) Completion time: 2025-08-06T14:51:36.7921309+05:30 --For SE : Business
--(7339 rows affected) Completion time: 2025-09-04T18:05:42.4005995+05:30

Select Distinct M.[Comment Date] , S.[Comment Date] 
From EELPD_Business_20250320$ M
JOIN  Schematest_EELPD_Business_20250320$ S ON M.Sno = S.Sno







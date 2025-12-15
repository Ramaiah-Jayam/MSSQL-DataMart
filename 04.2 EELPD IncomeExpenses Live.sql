USE EFL_Live

---Check Stag table  Data Format
SELECT COUNT(*) FROM EEL_Income_Expenses_Screen_20250818$	--50176 (+14 records)

--SELECT * INTO EEL_Income_Expenses_Screen_20250818$_bc20251212 FROM EEL_Income_Expenses_Screen_20250818$

SELECT TOP 4 [Lead ID], [LAN No], [Occupation Type ID], [Occupation Type], [APPLICANT_TYPE], [Customer Name], [CIFNUMBER], [OLD_CIF]
	, [Industry Code], [Sub - Industry Code], [YEARS_IN_OCCUPATION], [MONTHS_IN_OCCUPATION], [NATURE_OF_BUS_PROF_OCC_CODE]
	, [Income], [Other Income], [deduction], [expense], [AssetDetail], [Net Income], [Turnover]
From EEL_Income_Expenses_Screen_20250818$


----Check Server Operation Table Data Format
Select top 1 * From Txn_EEL_income_salaried
Select top 1 * From Txn_EEL_income_self_employed_non_professional
Select top 1 * From Txn_EEL_income_self_employed_professional 
Select top 1 * From Txn_EEL_income_other_info 
Select top 1 * From Txn_EEL_income_agriculture_info 

Select Remarks, * From Txn_EEL_income_salaried
Select remarks2, * From Txn_EEL_income_self_employed_non_professional
Select Remarks3, * From Txn_EEL_income_self_employed_professional 
Select remarks4, * From Txn_EEL_income_other_info 
Select remarks5, * From Txn_EEL_income_agriculture_info 

--Alter Table Txn_EEL_income_salaried							ADD create_date DateTime NULL ;
--Alter Table Txn_EEL_income_self_employed_non_professional	ADD create_date DateTime NULL ;
--Alter Table Txn_EEL_income_self_employed_professional 		ADD create_date DateTime NULL ;
--Alter Table Txn_EEL_income_other_info 						ADD create_date DateTime NULL ;
--Alter Table Txn_EEL_income_agriculture_info 				ADD create_date DateTime NULL ;


---Check For Occupation Wise Count
Select Distinct [Occupation Type] From EEL_Income_Expenses_Screen_20250818$

Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Salaried'							-- 16422
Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'		-- 711
Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Non Professional'	-- 31383
Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Agriculture'						-- 294
Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Others'							-- 1366


-------------Jym lead_ID Update AND Exist member Validation

	SELECT [Lead ID], [LAN No] , I.JYM_LEAD_ID , L.LeadId
	--Update I SET  I.JYM_LEAD_ID = L.LeadId
	FROM EEL_Income_Expenses_Screen_20250818$ I
	JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan
		--WHERE ISNULL(JYM_LEAD_ID, 0) <> ISNULL(L.LeadId, 0)

--(50169 rows affected)
-- Out Of 50176 Records Only 50169 Are in Migration data leads (Select 50176 - 50169 = 7 records are new data)

	---Check For Duplicate Records Occupation Wise for Each Lead

	SELECT CIFNUMBER, Count([CIFNUMBER]) CNT , JYM_LEAD_ID, Count(JYM_LEAD_ID)
	FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Others'							
	Group By CIFNUMBER, JYM_LEAD_ID Having Count(CIFNUMBER)>1
		--No Duplicate Records are Found
	
	SELECT CIFNUMBER, Count([CIFNUMBER]) CNT 
	FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'		
	Group By CIFNUMBER, JYM_LEAD_ID Having Count(CIFNUMBER)>1
		--No Duplicate Records are Found
	
	SELECT CIFNUMBER, Count([CIFNUMBER]) CNT 
	FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Non Professional'	
	Group By CIFNUMBER, JYM_LEAD_ID Having Count(CIFNUMBER)>1
		--No Duplicate Records are Found
	
	SELECT CIFNUMBER, Count([CIFNUMBER]) CNT 
	FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Salaried'							
	Group By CIFNUMBER , JYM_LEAD_ID Having Count(CIFNUMBER)>1
		--No Duplicate Records are Found
	
	SELECT CIFNUMBER, Count([CIFNUMBER]) CNT 
	FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Agriculture'						
	Group By CIFNUMBER, JYM_LEAD_ID Having Count(CIFNUMBER)>1
		--No Duplicate Records are Found


Select top 10 * From EEL_Income_Expenses_Screen_20250818$ ;

SELECT COUNT(JYM_LEAD_ID) Cnt, JYM_LEAD_ID FROM EEL_Income_Expenses_Screen_20250818$ Group By JYM_LEAD_ID ;

-------------CIF NUmber Validation
	SELECT TOP 2 TXN_ID , CUSTOMER_ID , CIF, CIF_Backup, Cif_Migration,  Revise_Status , Revise_Insert 
	FROM Mast_Account_Info


	Select [Lead ID], [LAN No] , CIFNUMBER , OLD_CIF  
	From EEL_Income_Expenses_Screen_20250818$
	WHERE [Lead ID] is null or [LAN No] is null or CIFNUMBER is null or OLD_CIF is null


	--SELECT DISTINCT L.* , Ac.TXN_ID , AC.CIF , Ac.Cif_Migration, Ac.CIF_Backup , I.CIFNUMBER , I.OLD_CIF, I.[Customer Name] , AC.Name
	--		, JYM_CUSTOMER_ID , Ac.TXN_ID
	--	--Update I SET JYM_CUSTOMER_ID = Ac.TXN_ID
	----SELECT Count(*)
	--FROM LeadInfo L
	--JOIN Mast_Management_Info M ON L.LeadId = M.PotentialID
	--JOIN Mast_Account_Info  Ac On M.Customer_Id = Ac.TXN_ID
	--JOIN EEL_Income_Expenses_Screen_20250818$ I ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan AND I.CIFNUMBER = Ac.CIF_Backup 

	--WHERE ISNULL(JYM_CUSTOMER_ID, 0) <> ISNULL(Ac.TXN_ID, 0)
	--WHERE ltrim(rtrim(I.[Customer Name])) <> ltrim(rtrim(AC.Name))

	--Out of 50169 lead_ID Only	50149 Records Matches with Customer ID (Select 50169 - 50149 = 20 Records Customer iD are not match)

	Select top 10 * From EEL_Income_Expenses_Screen_20250818$

	JYM_CUSTOMER_ID_live2
47177
--===========================================================================
	--ALTER TABLE EEL_Income_Expenses_Screen_20250818$	 ADD JYM_LEAD_ID_live INT NULL, JYM_Exist_live INT NULL , JYM_CUSTOMER_ID_live INT NULL ;

	SELECT Count(*)
	--Update I SET  I.JYM_LEAD_ID_live = L.Lead_Id
	FROM EEL_Income_Expenses_Screen_20250818$ I
	JOIN MAST_LEAD_INFO L ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan
	--(OUT OF 50176 Rcords 50169 rows affected)

	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL													--50169
	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL AND [Occupation Type] = 'Salaried'				--16420
	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL AND [Occupation Type] = 'Self Employed Professional'		--711
	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL AND [Occupation Type] = 'Self Employed Non Professional'	--31378
	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL AND [Occupation Type] = 'Agriculture'			--294
	SELECT Count(JYM_LEAD_ID_live) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL AND [Occupation Type] = 'Others'				--1366

	--Alter table EEL_Income_Expenses_Screen_20250818$ ADD JYM_CUSTOMER_ID_live2 INT NULL ;

	SELECT I.JYM_LEAD_ID_live , M.PotentialID,  M.Customer_Id , Ac.TXN_ID, I.CIFNUMBER , Ac.CIF_Backup 
		--Update I SET JYM_CUSTOMER_ID_live2 = Ac.TXN_ID
	FROM MAST_LEAD_INFO L
	JOIN Mast_Management_Info M ON L.LEAD_ID = M.PotentialID
	JOIN Mast_Account_Info Ac On M.Customer_Id = Ac.TXN_ID
	JOIN EEL_Income_Expenses_Screen_20250818$ I ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan AND I.CIFNUMBER = Ac.CIF_Backup 
	WHERE JYM_CUSTOMER_ID_live IS NULL

	USE EFL_Live

	Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID IS  NULL		--50169	+ 7	 null = 50176 TOTAL
	Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID_live IS  NULL	--50143	+ 33 null = 50176 TOTAL
	Select Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID_live2 IS  NULL	--50141	+ 35 null = 50176 TOTAL

----Validations
		SELECT JYM_LEAD_ID_live , JYM_LEAD_ID , JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID,  [Occupation Type], CIFNUMBER
		--Select Distinct CIFNUMBER
		From EEL_Income_Expenses_Screen_20250818$
		--WHERE ISNULL(JYM_LEAD_ID_live, 0) <> ISNULL(JYM_LEAD_ID, 0) OR ISNULL(JYM_CUSTOMER_ID_live, 0) <> ISNULL(JYM_CUSTOMER_ID, 0)
		WHERE ISNULL(JYM_LEAD_ID_live, 0) = ISNULL(JYM_LEAD_ID, 0) AND ISNULL(JYM_CUSTOMER_ID_live, 0) <> ISNULL(JYM_CUSTOMER_ID, 0)
		--[Occupation Type] = 'Salaried' 
		--[Occupation Type] = 'Self Employed Professional'
		--[Occupation Type] = 'Self Employed Non Professional'
		--[Occupation Type] = 'Agriculture'
		--[Occupation Type] = 'Others'

				-- 26 more records customer ID is Null with compare preLive Data 

	SELECT Distinct I.CIFNUMBER , Ac.CIF_Backup , I.[Occupation Type],  Ac.TXN_ID CustomerID, M.Customer_Id Customer_Id_MnTable
		, I.JYM_LEAD_ID, I.JYM_LEAD_ID_live , I.JYM_CUSTOMER_ID,  I.JYM_CUSTOMER_ID_Live , JYM_CUSTOMER_ID_live2
	--Select Count(*)
	FROM EEL_Income_Expenses_Screen_20250818$ I
	JOIN Mast_Account_Info  Ac On I.CIFNUMBER = Ac.CIF_Backup 
	LEFT JOIN Mast_Management_Info M ON Ac.TXN_ID = M.Customer_Id AND I.JYM_LEAD_ID_live = M.PotentialID  
	WHERE ( M.Customer_Id IS NULL OR Ac.TXN_ID IS NULL OR I.CIFNUMBER IS NULL OR Ac.CIF_Backup  IS NULL )
			-- Above 15 Records Customers are not mapped to given lead ID
			-- Above 5 Records Stage Table CIFNUMBER Matched With Customers Table but Those Customer_Id not Mapped With any Loan in Mast_Management_Info Table

--Total Records are = 50176 
--Lead ID Updated Records = 50169 (-7 records from after Migration) 26 + 7 = 33
--Stage Table CIFNUMBER Is Not Matchin Records = - 20
		
		Select * From  Mast_Management_Info WHERE Customer_Id in (171717 , 174222, 175965, 176259, 176499 )
		Select * From  Mast_Management_Info WHERE Customer_Id in (171717 , 174222, 175965, 176259, 176499 )

	Select JYM_LEAD_ID_live, JYM_CUSTOMER_ID_live, CIFNUMBER, * From EEL_Income_Expenses_Screen_20250818$ WHERE CIFNUMBER in ('GLBCUST00000158106' , 'GLBCUST00000077590' )
	Select TXN_ID , CIF, CIF_Backup, Cif_Migration From Mast_Account_Info WHERE CIF_Backup in ('GLBCUST00000158106' , 'GLBCUST00000077590' )
	
	Select * From Mast_Management_Info WHERE Customer_Id IN ( 80356 , 85906 ) order BY PotentialID
	Select * From Mast_Management_Info WHERE PotentialID IN (79123 , 36266)
	
	Select * From Mast_Management_Info WHERE Customer_Id IN ( 80356 , 85906 ) AND PotentialID IN (79123 , 36266) ;
	Select * From Mast_Management_Info WHERE Customer_Id = 80356 AND PotentialID IN (32185 , 36266 , 36267) ;
	Select * From Mast_Management_Info WHERE Customer_Id = 85906 AND PotentialID = 79123 

--========================================================================
	---PreLive Details
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID IS NOT NULL			--50169
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID IS NOT NULL		--50169

SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NOT NULL			--50169
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID_live IS NOT NULL		--50143

SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID IS NULL OR JYM_CUSTOMER_ID IS NULL		--7 in PreLive Not Migrating Leads

SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NULL AND JYM_CUSTOMER_ID_live IS NULL		--7
SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NULL 			--7
SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_CUSTOMER_ID_live IS NULL		--33
SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_LEAD_ID_live IS NULL OR JYM_CUSTOMER_ID_live IS NULL		--33 In Live Not Migrating Leads

-----========================================================================
--Existing Records Count

SELECT I.JYM_LEAD_ID, I.JYM_CUSTOMER_ID, I.JYM_Exist, JYM_Exist_live,  T.*
	--Update I SET JYM_Exist_live = 1
FROM EEL_Income_Expenses_Screen_20250818$ I
--JOIN Txn_EEL_income_salaried T ON I.JYM_LEAD_ID = T.Lead_ID AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Salaried'
JOIN Txn_EEL_income_self_employed_non_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID = T.Customer_id AND [Occupation Type] = 'Self Employed Non Professional'
--JOIN Txn_EEL_income_self_employed_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Self Employed Professional'
--JOIN Txn_EEL_income_other_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Others'
--JOIN Txn_EEL_income_agriculture_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Agriculture'


Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Salaried'						AND JYM_CUSTOMER_ID_live IS NULL --Select 16422 - 7  => 16415 -1 =1641
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Non Professional'AND JYM_CUSTOMER_ID_live IS NULL --Select 31383 - 23 => 31360 -7 =31353
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'	AND JYM_CUSTOMER_ID_live IS NULL --Select 711   - 0  => 711	 -0 =
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Agriculture'					AND JYM_CUSTOMER_ID_live IS NULL --Select 294   - 1  => 293	 -0 =
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Others'						AND JYM_CUSTOMER_ID_live IS NULL --Select 1366  - 2  => 1364 -0 =


SELECT I.JYM_LEAD_ID, I.JYM_CUSTOMER_ID, I.JYM_Exist, JYM_Exist_live,  T.*
--Update I SET JYM_Exist_live = 1
FROM EEL_Income_Expenses_Screen_20250818$ I
--JOIN Txn_EEL_income_salaried T ON I.JYM_LEAD_ID = T.Lead_ID AND I.JYM_CUSTOMER_ID_live =  T.Customer_id AND [Occupation Type] = 'Salaried'
JOIN Txn_EEL_income_self_employed_non_professional T ON I.JYM_LEAD_ID_live = T.Lan_no AND I.JYM_CUSTOMER_ID_live = T.Customer_id AND [Occupation Type] = 'Self Employed Non Professional'
--JOIN Txn_EEL_income_self_employed_professional T ON I.JYM_LEAD_ID_live = T.Lan_no AND I.JYM_CUSTOMER_ID_live =  T.Customer_id AND [Occupation Type] = 'Self Employed Professional'
--JOIN Txn_EEL_income_agriculture_info T ON I.JYM_LEAD_ID_live = T.Lan_no AND I.JYM_CUSTOMER_ID_live =  T.Customer_id AND [Occupation Type] = 'Agriculture'
--JOIN Txn_EEL_income_other_info T ON I.JYM_LEAD_ID_live = T.Lan_no AND I.JYM_CUSTOMER_ID_live =  T.Customer_id AND [Occupation Type] = 'Others'

--------------------Industry AND Sub-Industry Validations-----------------------------------------=========

	SELECT Distinct I.[Industry Code] , SECs.sectore_code Master_sectore_code 
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	WHERE I.[Industry Code] is not null AND SECs.sectore_code is null

	SELECT Distinct I.[Industry Code], I.[Sub - Industry Code], SUBSs.sub_sectore_code Master_sub_sectore_code
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE I.[Sub - Industry Code] is not null AND SUBSs.sub_sectore_code is null
	-- ALL Master Codes are Matched in Table Aftre ' ' are are removed in master


	SELECT I.[Industry Code] , I.[Sub - Industry Code] , Count(I.[Sub - Industry Code])
			--, SECs.sectore_code Master_sectore_code , SUBSs.sub_sectore_code Master_sub_sectore_code
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE ISNULL(I.[Industry Code], '') <> ISNULL(SECs.sectore_code, '') OR ISNULL(I.[Sub - Industry Code], '') <> ISNULL(SUBSs.sub_sectore_code, '')
	GROUP BY I.[Industry Code] , I.[Sub - Industry Code] 
	ORDER bY Count(I.[Sub - Industry Code]) DESC

	--WHERE I.[Industry Code] is not null AND SECs.sectore_code is null 
	--WHERE I.[Sub - Industry Code] is not null AND SUBSs.sub_sectore_code is null

	-- 167 Records 51 Codes are Not Matched With Master Industry and Sub-Industry
		
	-- update EEL_Income_Expenses_Screen_20250818$
	-- set [Industry Code]='IND45'
	-- where [Sub - Industry Code] in (	'Gold/ Silver Artisans','Jewellery Shop','Diamond worker')
 
	-- update Mast_SubSector_info
	-- set Sector_CODE = 'IND45'
	-- where Sector_id = 44
 
---============================ Salaried =======================================================

	SELECT JYM_LEAD_ID , JYM_CUSTOMER_ID, JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID_live2, JYM_Exist, JYM_Exist_live
		--Update I SET JYM_Exist_live = 1
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_salaried T ON I.JYM_LEAD_ID = T.Lead_id AND I.JYM_CUSTOMER_ID_live2 = T.Customer_id
	WHERE [Occupation Type] = 'Salaried'

	Select * From EEL_Income_Expenses_Screen_20250818$ Where JYM_Exist_live = 1

	SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I		--50176
	WHERE [Occupation Type] = 'Salaried'		--16422				
		AND JYM_LEAD_ID_live is not null		--16420			--50169
		AND JYM_CUSTOMER_ID_live2 is not null	--16416				--50143
		--AND JYM_Exist_live is null				--16414				--50135
		AND JYM_LEAD_ID_live <> 22881 AND 	JYM_CUSTOMER_ID_live2 <> 66666		--16414

	SELECT * FROM EEL_Income_Expenses_Screen_20250818$ WHERE JYM_Exist_live = 1 ;

	SELECT * INTO Txn_EEL_income_salaried_backup20251213 FROM Txn_EEL_income_salaried --where 1 = 2
	SELECT * From Txn_EEL_income_salaried_backup20251213 --2852

	SELECT * INTO #Txn_EEL_income_salaried FROM Txn_EEL_income_salaried --where 1 = 2

	SELECT Count(*) FROM Txn_EEL_income_salaried		--==> Select 2852 + 16413  = 19265
	SELECT Count(*) FROM #Txn_EEL_income_salaried		--==> Select 2852 + 16413


	INSERT INTO #Txn_EEL_income_salaried 
		(
		--Select top 2
		Lead_id, Customer_id, GridName, Occupation_Code, Employer_name, Nature_of_business, Industry, Sub_Industry
		, Company_type, Department_name, Designation, Employment_status, Years_in_job, Years_in_month, TWY_in_years, TWY_in_months
		--, Remarks
		, Salary_income, Other_income, Deductions, Transportation, Other_expenses, Outcome, Net_income, offjobadd
		, User_Id , create_date
		--FROM Txn_EEL_income_salaried
		)
	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, Case [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code , '' Employer_name 
		, Case [NATURE_OF_BUS_PROF_OCC_CODE] 
				WHEN 'Manufacturing' Then 1 WHEN 'Services' Then 2 WHEN 'Trading' Then 3 Else 0 END Nature_of_business 
		, cast(SECs.txn_id as Varchar(255)) Industry, cast(SUBSs.txn_id as Varchar(255)) Sub_Industry
		, '' Company_type , '' Department_name, '' Designation , '' Employment_status
		, [YEARS_IN_OCCUPATION] Years_in_job, [MONTHS_IN_OCCUPATION] Years_in_month
		, [YEARS_IN_OCCUPATION] TWY_in_years, [MONTHS_IN_OCCUPATION] TWY_in_months
		--, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
		, [Income] Salary_income, [Other Income] Other_income, [deduction] Deductions, NULL Transportation, [expense] Other_expenses
		, NULL Outcome, [Net Income] Net_income, '' offjobadd
		, 1 User_Id , getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	From EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Salaried'
	AND JYM_LEAD_ID_live is not null 
			--AND JYM_Exist_live is null 
			AND JYM_CUSTOMER_ID_live is not null
			AND JYM_LEAD_ID_live <> 22881 AND 	JYM_CUSTOMER_ID_live2 <> 66666	
	Order by JYM_LEAD_ID, JYM_CUSTOMER_ID

	-- 16414 are Going to Migrat 
	--(16413 rows affected) Completion time: 2025-12-13T15:17:19.4358298+05:30
	
	SELECT Count(Remarks)/2 FROM #Txn_EEL_income_salaried (nolock)  WHERE Remarks = 'Migration on 2025-12-02'

	SELECT * FROM EEL_Income_Expenses_Screen_20250818$ I WHERE [Occupation Type] = 'Salaried'


	---Fetch
	SELECT L.OldLeadId [Lead ID], L.OldLan [LAN No], '' [Occupation Type ID]
		, Case GridName When '1' Then 'Salaried' WHEN '2' Then 'Self Employed Non Professional' 
				WHEN '3' Then 'Self Employed Professional' WHEN '4' THEN 'Others' WHEN '5' THEN 'Agriculture' END [Occupation Type]
		, '' [APPLICANT_TYPE], AC.NAME [Customer Name], AC.CIF [CIFNUMBER], AC.Cif_Migration [OLD_CIF]
		, SECs.sectore_code [Industry Code], SUBSs.sub_sectore_code [Sub - Industry Code]
		, Years_in_job [YEARS_IN_OCCUPATION], Years_in_month [MONTHS_IN_OCCUPATION]
		, Case Nature_of_business When 1 Then 'Manufacturing' When 2 Then 'Services' 
					When 3 Then 'Trading' When 0 Then '' END [NATURE_OF_BUS_PROF_OCC_CODE]
		, Salary_income [Income], Other_income [Other Income], Deductions [deduction], Other_expenses [expense]
		, '' [AssetDetail], Net_income [Net Income], '' [Turnover]
		, A.Lead_id JYM_LEAD_ID, A.Customer_id JYM_CUSTOMER_ID
	INTO EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20251213$
	FROM #Txn_EEL_income_salaried (nolock) A
	JOIN LeadInfo L ON A.Lead_id = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) =A.Industry
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry 
	WHERE GridName = 1 AND Cast(create_date as Date) = '2025-12-13'

		--AND Remarks = 'Migration on 2025-12-02'

Select * From [EFL_Datamart].dbo.EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20251203

------------------------non professional=======================================================
	SELECT   JYM_LEAD_ID , JYM_CUSTOMER_ID, JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID_live2, JYM_Exist, JYM_Exist_live
		--Update I SET JYM_Exist_live = 1
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_self_employed_non_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID_live2 = T.Customer_id
	WHERE [Occupation Type] = 'Self Employed Non Professional'

	Select * From EEL_Income_Expenses_Screen_20250818$ Where JYM_Exist_live = 1


	SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
	WHERE [Occupation Type] = 'Self Employed Non Professional'	--31383
		AND JYM_LEAD_ID_live is not null			--31378
		AND JYM_CUSTOMER_ID_live2 is not null		--31360
		AND JYM_Exist_live is null				--31353

	SELECT * INTO Txn_EEL_income_self_employed_non_professional_backup20251213  FROM Txn_EEL_income_self_employed_non_professional --where 1 = 2
	SELECT Count(*) From Txn_EEL_income_self_employed_non_professional_backup20251213 

	SELECT * INTO #Txn_EEL_income_self_employed_non_professional  FROM Txn_EEL_income_self_employed_non_professional --where 1 = 2
	SELECT * FROM #Txn_EEL_income_self_employed_non_professional	--Select 2870 + 31353 ==> 34223
		SELECT * FROM Txn_EEL_income_self_employed_non_professional	--Select 2870 + 31353 ==> 34223


	INSERT INTO #Txn_EEL_income_self_employed_non_professional 
			(
			--Select 
			Lan_no, Customer_id, GridName, Occupation_Code2, Organization_name2, Constitution2, Nature_of_business2
			, Industry2, Sub_industry2, Years_in_job2, Years_in_month2, TWE_years2, TWE_months2
			--, Remarks2
			--, Monthly_turnover2, Current_stock_value2, Clients_ref_name2, Clients_ref_number2, Per_day_footfall2
			, Net_margin2, Reciepts2, Deductions2, Rent2, Salary2, PDTL2, Other2, Outcome2, Net_income2, offjobadd2
			, User_Id , create_date
			--FROM #Txn_EEL_income_self_employed_non_professional
			)
	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, CASE [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code , '' Organization_name2 , '' Constitution2
		, CASE [NATURE_OF_BUS_PROF_OCC_CODE] 
				WHEN 'Manufacturing' Then 1 WHEN 'Services' Then 2 WHEN 'Trading' Then 3 Else 0 END Nature_of_business 
		, CAST(SECs.txn_id as Varchar(255)) Industry, CAST(SUBSs.txn_id as Varchar(255)) Sub_Industry
		, [YEARS_IN_OCCUPATION] Years_in_job, [MONTHS_IN_OCCUPATION] Years_in_month
		, [YEARS_IN_OCCUPATION] TWY_in_years, [MONTHS_IN_OCCUPATION] TWY_in_months
		--, CONCAT('Migration on ', convert(VARCHAR(50), Cast(Getdate() AS DATE))) Remarks
		, NULL Net_margin2, NULL Reciepts2, [deduction] Deductions, NULL Rent2, [Income] Salary2, NULL PDTL2
		, [Other Income] Other2,  NULL Outcome, [Net Income] Net_income, '' offjobadd
		, 1 User_Id , getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	From EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Self Employed Non Professional'
	AND JYM_LEAD_ID_live is not null AND JYM_Exist_live is null AND JYM_CUSTOMER_ID_live2 is not null
	Order by JYM_LEAD_ID, JYM_CUSTOMER_ID

	--31353 rows  affected

	----Fetch 
	SELECT L.OldLeadId [Lead ID], L.OldLan [LAN No], '' [Occupation Type ID]
		, Case GridName When '1' Then 'Salaried' WHEN '2' Then 'Self Employed Non Professional' 
				WHEN '3' Then 'Self Employed Professional' WHEN '4' THEN 'Others' WHEN '5' THEN 'Agriculture' END [Occupation Type]
		, '' [APPLICANT_TYPE], AC.NAME [Customer Name], AC.CIF [CIFNUMBER], AC.Cif_Migration [OLD_CIF]
		, SECs.sectore_code [Industry Code], SUBSs.sub_sectore_code [Sub - Industry Code]
		, Years_in_job2 [YEARS_IN_OCCUPATION], Years_in_month2 [MONTHS_IN_OCCUPATION]
		, Case Nature_of_business2 When 1 Then 'Manufacturing' When 2 Then 'Services' 
					When 3 Then 'Trading' When 0 Then '' END [NATURE_OF_BUS_PROF_OCC_CODE]
		, Salary2 [Income], Other2 [Other Income], Deductions2 [deduction], NULL [expense]
		, '' [AssetDetail], net_income2 [Net Income], '' [Turnover]
		, A.Lan_no JYM_LEAD_ID, A.Customer_id JYM_CUSTOMER_ID
	Into EEL_Income_Expenses_Screen_20250818$_self_employed_non_professional_MetaData20251213$
	FROM #Txn_EEL_income_self_employed_non_professional (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info (nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry2
	LEFT JOIN Mast_SubSector_info (nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry2 
	WHERE GridName = 2 AND Cast(create_date as Date) = '2025-12-13'
		--AND A.Remarks2 = 'Migration on 2025-12-03'

Select * From EEL_Income_Expenses_Screen_20250818$_self_employed_non_professional_MetaData20251213$


--=========================== Self Employed Professional ============================

	SELECT JYM_LEAD_ID , JYM_CUSTOMER_ID, JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID_live2, JYM_Exist, JYM_Exist_live
		--Update I SET JYM_Exist_live = 1
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_self_employed_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID_live2 = T.Customer_id
	WHERE [Occupation Type] = 'Self Employed Professional'
				-- No existing records

	Select * From EEL_Income_Expenses_Screen_20250818$ Where JYM_Exist_live = 1


	SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
	WHERE [Occupation Type] = 'Self Employed Professional'	--711 --
		AND JYM_LEAD_ID_live is not null					--711 --
		AND JYM_CUSTOMER_ID_live2 is not null				--711 --710
		AND JYM_Exist_live is null							--711 --710

	SELECT * INTO Txn_EEL_income_self_employed_professional_backup20251213 FROM Txn_EEL_income_self_employed_professional --where 1 = 2
	SELECT Count(*) FROM Txn_EEL_income_self_employed_professional_backup20251213		--=> Select 30 + 710 = > 741

	SELECT * INTO #Txn_EEL_income_self_employed_professional FROM Txn_EEL_income_self_employed_professional --where 1 = 2
	SELECT Count(*) FROM #Txn_EEL_income_self_employed_professional		--=> Select 30 + 710 = > 740
	SELECT Count(*) FROM Txn_EEL_income_self_employed_professional		--=> Select 30 + 710 = > 740


	INSERT INTO #Txn_EEL_income_self_employed_professional 
			( Lan_no, Customer_id, GridName, Occupation_Code3, Organization_name3, nature_of_profession3
			--, Other_employeer_name
			, Industry3, Sub_industry3
			--, Years_in_corporation3, Years_in_profession3
			, Years_in_job3, Years_in_months3, TWE_in_years3, TWE_in_months3
			, Remarks3
			--, Monthly_turnover3, Current_stock_value3, Clients_ref_name3, clients_ref_number3, Per_day_footfall3
			, Net_margin3, reciepts3, deductions3, rent3, Salary3, PDTL3, other3, outcome3, net_income3, offjobadd3
			, User_Id, create_date
			)
	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, Case [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code , '' Organization_name2 
		, Case [NATURE_OF_BUS_PROF_OCC_CODE] 
				WHEN 'Architects' Then 1 WHEN 'ComSec' Then 3 WHEN 'Doctors' Then 5 WHEN 'Lawyers' Then 6 WHEN 'Others' Then 7  Else 0 END nature_of_profession3
		, cast(SECs.txn_id as Varchar(255)) Industry3, cast(SUBSs.txn_id as Varchar(255)) Sub_industry3
		, [YEARS_IN_OCCUPATION] Years_in_job3, [MONTHS_IN_OCCUPATION] Years_in_months3
		, [YEARS_IN_OCCUPATION] TWE_in_years3, [MONTHS_IN_OCCUPATION] TWE_in_months3
		, '' Remarks3
		, NULL Net_margin3, NULL reciepts3, [deduction] deductions3, NULL rent3, [Income] Salary3, NULL PDTL3
		, [Other Income] Other3,  NULL Outcome3, [Net Income] Net_income3, '' offjobadd3
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Self Employed Professional'
	AND JYM_LEAD_ID_live is not null AND JYM_Exist_live is null AND JYM_CUSTOMER_ID_live2 is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

----Fetch 
	SELECT L.OldLeadId [Lead ID], L.OldLan [LAN No], '' [Occupation Type ID]
		, Case GridName When '1' Then 'Salaried' WHEN '2' Then 'Self Employed Non Professional' 
				WHEN '3' Then 'Self Employed Professional' WHEN '4' THEN 'Others' WHEN '5' THEN 'Agriculture' END [Occupation Type]
		, '' [APPLICANT_TYPE], AC.NAME [Customer Name], AC.CIF [CIFNUMBER], AC.Cif_Migration [OLD_CIF]
		, SECs.sectore_code [Industry Code], SUBSs.sub_sectore_code [Sub - Industry Code]
		, Years_in_job3 [YEARS_IN_OCCUPATION], Years_in_months3 [MONTHS_IN_OCCUPATION]
		, Case nature_of_profession3 When 1 Then 'Architects' When 3 Then 'ComSec' 
					When 5 Then 'Doctors' When 6 Then 'Lawyers' When 7 Then 'Others' When 0 Then '' END [NATURE_OF_BUS_PROF_OCC_CODE]
		, Salary3 [Income], Other3 [Other Income], Deductions3 [deduction], NULL [expense]
		, '' [AssetDetail], net_income3 [Net Income], '' [Turnover]
		, A.Lan_no JYM_LEAD_ID, A.Customer_id JYM_CUSTOMER_ID
	Into EEL_Income_Expenses_Screen_20250818$_self_employed_professional_MetaData20251213$
	FROM #Txn_EEL_income_self_employed_professional (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info (nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry3
	LEFT JOIN Mast_SubSector_info (nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry3 
	WHERE GridName = 3 AND Cast(create_date as Date) = '2025-12-13'

Select * From EEL_Income_Expenses_Screen_20250818$_self_employed_professional_MetaData20251213$

----===================== Others ==================================	

	SELECT JYM_LEAD_ID , JYM_CUSTOMER_ID, JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID_live2, JYM_Exist, JYM_Exist_live
		--Update I SET JYM_Exist_live = 1
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_other_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID_live2 = T.Customer_id
	WHERE [Occupation Type] = 'Others'				--1366
				-- No existing records

	SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
	WHERE [Occupation Type] = 'Others'				--1366
		AND JYM_LEAD_ID_live is not null			--1366
		AND JYM_CUSTOMER_ID_live is not null		--1364
		AND JYM_Exist_live is null					--1364

	SELECT * INTO Txn_EEL_income_other_info_backup20251213  FROM Txn_EEL_income_other_info --where 1 = 2
	SELECT * FROM Txn_EEL_income_other_info_backup20251213	--=> Select 263 + 1364 ==> 1624
	
	SELECT * INTO #Txn_EEL_income_other_info  FROM Txn_EEL_income_other_info --where 1 = 2
	SELECT * FROM Txn_EEL_income_other_info	--=> Select 260 + 1364 ==> 1627

	INSERT INTO #Txn_EEL_income_other_info 
			( Lan_no, Customer_id, GridName
			, Occupation_Code4, employment_location4, gross_yearly_income4
			, Organization_name4, twe_years4, twe_months4
			--, remarks4
			--, Monthly_turnover4, Current_stock_value4, Client_reference_name4, Client_reference_number4, Per_day_footfall4
			, Net_margin4, txtreceipts4, txtdeductions4, txtrent4, txtsalary4, txtPDTL4, txtother4, txtoutcome4, txtnetincome4, offjobadd4
			, User_Id, create_date
			)
	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, Case [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code4 , '' employment_location4, '' gross_yearly_income4
		, CASE [NATURE_OF_BUS_PROF_OCC_CODE] WHEN 'Commercial'	THEN 1
				WHEN 'Farmer'				THEN 2
				WHEN 'Farmer and Commercial'THEN 3
				WHEN 'Housewife'			THEN 4
				WHEN 'Others'				THEN 5
				WHEN 'Retired'				THEN 6
				WHEN 'Student'				THEN 7 ELSE 0 END Organization_name4
		--, cast(SECs.txn_id as Varchar(255)) Industry3, cast(SUBSs.txn_id as Varchar(255)) Sub_industry3
		--, [YEARS_IN_OCCUPATION] Years_in_job3, [MONTHS_IN_OCCUPATION] Years_in_months3
		, [YEARS_IN_OCCUPATION] twe_years4, [MONTHS_IN_OCCUPATION] twe_months4 --, '' Remarks3
		, NULL Net_margin4, NULL txtreceipts4, [deduction] txtdeductions4, NULL txtrent4, [Income] txtsalary4, NULL txtPDTL4
		, [Other Income] txtother4,  NULL txtoutcome4, [Net Income] txtnetincome4, '' offjobadd4
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Others'
	AND JYM_LEAD_ID_live is not null AND JYM_Exist_live is null AND JYM_CUSTOMER_ID_live is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

	--1364 rows affectes

----Fetch 
	SELECT L.OldLeadId [Lead ID], L.OldLan [LAN No], '' [Occupation Type ID]
		, Case GridName When '1' Then 'Salaried' WHEN '2' Then 'Self Employed Non Professional' 
				WHEN '3' Then 'Self Employed Professional' WHEN '4' THEN 'Others' WHEN '5' THEN 'Agriculture' END [Occupation Type]
		, '' [APPLICANT_TYPE], AC.NAME [Customer Name], AC.CIF [CIFNUMBER], AC.Cif_Migration [OLD_CIF]
		, NULL [Industry Code], NULL [Sub - Industry Code]
		, twe_years4 [YEARS_IN_OCCUPATION], twe_months4 [MONTHS_IN_OCCUPATION]
		, Case Organization_name4 
					WHEN 1 THEN 'Commercial'
					WHEN 2 THEN 'Farmer'				
					WHEN 3 THEN 'Farmer and Commercial'
					WHEN 4 THEN 'Housewife'			
					WHEN 5 THEN 'Others'				
					WHEN 6 THEN 'Retired'				
					WHEN 7 THEN 'Student'				
					When 0 Then '' END [NATURE_OF_BUS_PROF_OCC_CODE]
		, txtsalary4 [Income], txtother4 [Other Income], txtdeductions4 [deduction], NULL [expense]
		, '' [AssetDetail], txtnetincome4 [Net Income], NULL [Turnover]
		, A.Lan_no JYM_LEAD_ID, A.Customer_id JYM_CUSTOMER_ID
	Into  EEL_Income_Expenses_Screen_20250818$_other_MetaData20251213$
	FROM #Txn_EEL_income_other_info (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	--LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry3
	--LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry3 
	WHERE GridName = 4 AND Cast(create_date as Date) = '2025-12-13'


---=======================  Agriculture  ================================

	SELECT JYM_LEAD_ID , JYM_CUSTOMER_ID, JYM_CUSTOMER_ID_live , JYM_CUSTOMER_ID_live2, JYM_Exist, JYM_Exist_live
		--Update I SET JYM_Exist_live = 1
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_agriculture_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID_live2 = T.Customer_id
	WHERE [Occupation Type] = 'Agriculture'		--294

				-- No existing records


	SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
	WHERE [Occupation Type] = 'Agriculture'		--294
		AND JYM_LEAD_ID_live is not null		--294
		AND JYM_CUSTOMER_ID_live2 is not null	--293
		AND JYM_Exist_live is null				--293


		SELECT * INTO Txn_EEL_income_agriculture_info_backup20251213 FROM Txn_EEL_income_agriculture_info --where 1 = 2
		SELECT * FROM Txn_EEL_income_agriculture_info_backup20251213		--==> Select 43 + 293 ==> 336


	SELECT * INTO #Txn_EEL_income_agriculture_info  FROM Txn_EEL_income_agriculture_info --where 1 = 2
	SELECT * FROM Txn_EEL_income_agriculture_info		--==> Select 43 + 293 ==> 336

	INSERT INTO Txn_EEL_income_agriculture_info 
			(
			Lan_no, Customer_id, GridName
			, Occupation_Code5, type_of_farmer5, season5, nature_of_occupation5
			, years_in_occupation5, twe_years5, twe_months5, remarks5
			--, Monthly_turnover5, Current_stock_value5, Clients_ref_name5, clients_ref_number5, Per_day_footfall5
			, Net_margin5, reciepts5, deductions5, rent5, Salary5, PDTL5, other5, outcome5, net_income5, offjobadd5
			, User_Id, create_date
			)
	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, Case [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code5 , '' type_of_farmer5, '' season5
		, Case [NATURE_OF_BUS_PROF_OCC_CODE] WHEN 'Commercial'	THEN 1
							WHEN 'Farmer'				THEN 2
							WHEN 'Farmer and Commercial'THEN 3
							WHEN 'Housewife'			THEN 4
							WHEN 'Others'				THEN 5
							WHEN 'Retired'				THEN 6
							WHEN 'Student'				THEN 7 ELSE 0 END nature_of_occupation5
		--, cast(SECs.txn_id as Varchar(255)) Industry3, cast(SUBSs.txn_id as Varchar(255)) Sub_industry3
		, [YEARS_IN_OCCUPATION] years_in_occupation5	--, [MONTHS_IN_OCCUPATION] Years_in_months3
		, [YEARS_IN_OCCUPATION] twe_years5, [MONTHS_IN_OCCUPATION] twe_months5
		, '' remarks5
		, NULL Net_margin5, NULL reciepts5, [deduction] deductions5, NULL rent5, [Income] Salary5, NULL PDTL5
		, [Other Income] other5,  NULL outcome5, [Net Income] net_income5, '' offjobadd5
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	FROM EEL_Income_Expenses_Screen_20250818$ I
	WHERE [Occupation Type] = 'Agriculture'
	AND JYM_LEAD_ID_live is not null AND JYM_Exist_live is null AND JYM_CUSTOMER_ID_live is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

	--293 are going to Migrate
	--(293 rows affected) Completion time: 2025-12-13T15:52:19.3196588+05:30

----Fetch 
	SELECT L.OldLeadId [Lead ID], L.OldLan [LAN No], '' [Occupation Type ID]
		, Case GridName When '1' Then 'Salaried' WHEN '2' Then 'Self Employed Non Professional' 
				WHEN '3' Then 'Self Employed Professional' WHEN '4' THEN 'Others' WHEN '5' THEN 'Agriculture' END [Occupation Type]
		, '' [APPLICANT_TYPE], AC.NAME [Customer Name], AC.CIF [CIFNUMBER], AC.Cif_Migration [OLD_CIF]
		, NULL [Industry Code], NULL [Sub - Industry Code]
		, twe_years5 [YEARS_IN_OCCUPATION], twe_months5 [MONTHS_IN_OCCUPATION]
		, Case nature_of_occupation5 
					WHEN 1 THEN 'Commercial'
					WHEN 2 THEN 'Farmer'				
					WHEN 3 THEN 'Farmer and Commercial'
					WHEN 4 THEN 'Housewife'			
					WHEN 5 THEN 'Others'				
					WHEN 6 THEN 'Retired'				
					WHEN 7 THEN 'Student'				
					When 0 Then '' END [NATURE_OF_BUS_PROF_OCC_CODE]
		, Salary5 [Income], other5 [Other Income], deductions5 [deduction], NULL [expense]
		, '' [AssetDetail], net_income5 [Net Income], NULL [Turnover]
		, A.Lan_no JYM_LEAD_ID, A.Customer_id JYM_CUSTOMER_ID
	Into EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20251213$
	FROM #Txn_EEL_income_agriculture_info (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	WHERE GridName = 5 AND Cast(create_date as Date) = '2025-12-13'

Select * From EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20251213$




----=======================================================================

USE EFL_Live


update EEL_Income_Expenses_Screen_20250818$
set CIFNUMBER='EFL2025110500000024658'
where CIFNUMBER='GLBCUST00000017203'
and [Lead ID]='APPL00009296'

 
update EEL_Income_Expenses_Screen_20250818$
set JYM_CUSTOMER_ID_live = '189092'
where CIFNUMBER='GLBCUST00000077590'
and [Lead ID]='APPL00090709'

Select * From LeadInfo WHERE OldLeadId = 'APPL00090709'

SELECT Mn.Customer_Id , L.OldAccountID , L.OldLeadId, L.OldLan, Relationship
FROM Mast_Management_Info Mn
JOIN MAST_LEAD_INFO	L ON Mn.PotentialID = L.LEAD_ID 
WHERE OldLeadId = 'APPL00090709'

update EEL_Income_Expenses_Screen_20250818$
set CIFNUMBER='EFL2025102900000024621'
where CIFNUMBER='GLBCUST00000028159'
and [Lead ID]='APPL00120138'


Select * From EEL_Income_Expenses_Screen_20250818$ where CIFNUMBER  in ('GLBCUST00000028159' , 'GLBCUST00000017203' , 'GLBCUST00000028159' )


 SELECT Distinct L.OldAccountID , L.OldLeadId, L.OldLan , Mn.Customer_Id , Relationship
		, Ac.CIF, Ac.CIF_Backup , Ac.Cif_Migration , IE.CIFNUMBER, IE.[Lead ID] , IE.[LAN No]
--Select Count(*)
 FROM EEL_Income_Expenses_Screen_20250818$ IE
 JOIN MAST_LEAD_INFO (Nolock)	L ON IE.JYM_LEAD_ID_live  = L.LEAD_ID 
 JOIN Mast_Management_Info (Nolock) Mn ON   Mn.PotentialID = L.LEAD_ID 
 JOIN Mast_Account_Info Ac ON Mn.Customer_Id = Ac.TXN_ID 
 WHERE L.OldLeadId = IE.[Lead ID] AND  L.OldLan = IE.[LAN No] AND ISNULL(Ac.CIF_Backup, '') <> ISNULL(IE.CIFNUMBER, '')

 WHERE L.OldLeadId = 'APPL00090709'


USE Pre_Live_EFL_2
	--USE EFL_Live_29052025

	--exec USP_FILL_DROPDOWN @FLAG='OCT',@User_ID='0',@DDTEXT=NULL
	--exec USP_FILL_DROPDOWN @FLAG='OCM',@User_ID='0',@DDTEXT=NULL

	SELECT * FROM sys.tables 
	WHERE NAME like '%EEL_Income_Expenses_Screen_20250818$%'
	ORDER BY modify_date Desc ;

	--SELECT * INTO EEL_Income_Expenses_Screen_20250320$ From [EFL_Live_29052025].dbo.EEL_Income_Expenses_Screen_20250320$

	--Select * From EEL_Income_Expenses_Screen_20250320$	--50162 

	SELECT TOP 4 [Lead ID], [LAN No], [Occupation Type ID], [Occupation Type], [APPLICANT_TYPE], [Customer Name], [CIFNUMBER], [OLD_CIF]
		, [Industry Code], [Sub - Industry Code], [YEARS_IN_OCCUPATION], [MONTHS_IN_OCCUPATION], [NATURE_OF_BUS_PROF_OCC_CODE]
		, [Income], [Other Income], [deduction], [expense], [AssetDetail], [Net Income], [Turnover]
	From EEL_Income_Expenses_Screen_20250818$


	Select top 1 * From Txn_EEL_income_salaried
	Select top 1 * From Txn_EEL_income_self_employed_non_professional
	Select top 1 * From Txn_EEL_income_self_employed_professional 
	Select top 1 * From Txn_EEL_income_other_info 
	Select top 1 * From Txn_EEL_income_agriculture_info 

-------------Jym lead_ID Update AND Exist member Validation
	--ALTER TABLE EEL_Income_Expenses_Screen_20250818$ ADD JYM_LEAD_ID INT NULL, JYM_Exist INT NULL , JYM_CUSTOMER_ID INT NULL ;


SELECT [Lead ID], [LAN No] , I.JYM_LEAD_ID , L.LeadId
--Update I SET  I.JYM_LEAD_ID = L.LeadId
FROM EEL_Income_Expenses_Screen_20250818$ I
JOIN LeadInfo L ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan

--(50131 rows affected) Completion time: 2025-08-18T12:33:25.4490890+05:30
--(50169 rows affected)

-------------CIF NUmber Validation
SELECT TOP 2 * FROM Mast_Account_Info

Select [Lead ID], [LAN No] , CIFNUMBER , OLD_CIF  
From EEL_Income_Expenses_Screen_20250818$
WHERE [Lead ID] is null or [LAN No] is null or CIFNUMBER is null or OLD_CIF is null


SELECT DISTINCT L.* , Ac.TXN_ID , AC.CIF , Ac.Cif_Migration, Ac.CIF_Backup , I.CIFNUMBER , I.OLD_CIF, I.[Customer Name] , AC.Name
	--Update I SET JYM_CUSTOMER_ID = Ac.TXN_ID
	SELECT Count(*)
From LeadInfo L
JOIN Mast_Management_Info M ON L.LeadId = M.PotentialID
JOIN Mast_Account_Info  Ac On M.Customer_Id = Ac.TXN_ID
JOIN EEL_Income_Expenses_Screen_20250818$ I ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan AND I.CIFNUMBER = Ac.CIF_Backup 
	--JOIN EEL_Income_Expenses_Screen_20250818$ I ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan AND I.CIFNUMBER = Ac.CIF 
	--Join EEL_Income_Expenses_Screen_20250818$ I ON I.[Lead ID] = L.OldLeadId AND I.[LAN No] = L.OldLan AND I.OLD_CIF = Ac.Cif_Migration 
	--WHERE ltrim(rtrim(I.[Customer Name])) <> ltrim(rtrim(AC.Name))

	--50167 only matching Cif Number
	--(50169 rows affected) Completion time: 2025-08-20T14:20:25.6539963+05:30

Select Count(*) From EEL_Income_Expenses_Screen_20250818$	--50162 (50176)
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ Where JYM_LEAD_ID is not null		--50131	(50169)
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ Where JYM_CUSTOMER_ID is not null --32845	(50169)

-------Existing Records 
SELECT I.JYM_LEAD_ID, I.JYM_CUSTOMER_ID, I.JYM_Exist, T.*
--Update I SET JYM_Exist = 1
FROM EEL_Income_Expenses_Screen_20250818$ I
--JOIN Txn_EEL_income_salaried T ON I.JYM_LEAD_ID = T.Lead_ID AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Salaried'
--JOIN Txn_EEL_income_self_employed_non_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID = T.Customer_id AND [Occupation Type] = 'Self Employed Non Professional'
--JOIN Txn_EEL_income_self_employed_professional T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Self Employed Professional'
--JOIN Txn_EEL_income_other_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Others'
--JOIN Txn_EEL_income_agriculture_info T ON I.JYM_LEAD_ID = T.Lan_no AND I.JYM_CUSTOMER_ID =  T.Customer_id AND [Occupation Type] = 'Agriculture'

--(3 row affected) Completion time: 2025-08-18T12:37:07.9708917+05:30
--USE EFL_Live_29052025

	SELECT Distinct GridName FROM Txn_EEL_income_salaried --WHERE Lead_id = 21364 --AND Customer_id = 63387
	SELECT Distinct GridName FROM Txn_EEL_income_self_employed_non_professional --WHERE Lan_no = 21364 --AND Customer_id = 63387
	SELECT Distinct GridName FROM Txn_EEL_income_self_employed_professional --WHERE Lan_no = 21364 --AND Customer_id = 63387
	SELECT Distinct GridName FROM Txn_EEL_income_other_info --WHERE Lan_no = 21364 --AND Customer_id = 63387
	SELECT Distinct GridName FROM Txn_EEL_income_agriculture_info --WHERE Lan_no = 21364 --AND Customer_id = 63387

	--SELECT * FROM Txn_EEL_income_salaried						  --ADD create_date Datetime Default Getdate() ;
	--SELECT * FROM Txn_EEL_income_self_employed_non_professional --ADD create_date Datetime Default Getdate() ;
	--SELECT * FROM Txn_EEL_income_self_employed_professional 	  --ADD create_date Datetime Default Getdate() ;
	--SELECT * FROM Txn_EEL_income_other_info  					  --ADD create_date Datetime Default Getdate() ;
	--SELECT * FROM Txn_EEL_income_agriculture_info 			  --ADD create_date Datetime Default Getdate() ;

SELECT * FROM Mast_Management_Info Where PotentialID = 2191
SELECT * FROM Mast_account_info Where TXN_ID = 63387

Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Salaried'							--16422
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Non Professional'	--31383
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'		--711
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Others'							--1366
Select Count(*) From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Agriculture'						--294

--------------------Validations-----------------------------------------=========

	SELECT Distinct I.[Industry Code] , I.[Sub - Industry Code], SECs.sectore_code Master_sectore_code , SUBSs.sub_sectore_code Master_sub_sectore_code
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	--WHERE I.[Industry Code] is not null AND SECs.sectore_code is null 
	WHERE I.[Sub - Industry Code] is not null AND SUBSs.sub_sectore_code is null

	--Gems & Jewellery
	--Diamond worker
	--Gold/ Silver Artisans
	--Jewellery Shop

	SELECT * FROM Mast_Sector_info WHERE Sector_name like '%Gems%' ;
	SELECT * FROM Mast_SubSector_info Where Sector_id is null Order by 1 desc ;
	SELECT * FROM Mast_SubSector_info Where Sector_id  = 44 Order by 1 desc ;

	--SELECT * FROM Mast_SubSector_info WHERE sub_sectore_code like '%Diamond worker%' ;
	--SELECT * FROM Mast_SubSector_info WHERE sub_sectore_code like '%Gold/ Silver Artisans%' ;
	SELECT * FROM Mast_SubSector_info Where Sector_id is null Order by 1 desc ;
	SELECT * FROM Mast_SubSector_info Where Sector_id  = 44 Order by 1 desc ;
	SELECT * FROM Mast_SubSector_info Where Sector_id = 45 Order by 1 desc ;
		
	SELECT * FROM Mast_SubSector_info WHERE sub_sectore_code like '%Jewellery Shop%' ;

-----------------Query From EFL Team	
--Need to update in staging(Migration)
SELECT [Industry Code]
--UPDATE I  SET [Industry Code]='IND45' 
FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Industry Code] = 'Gems & Jewellery'
	
select * from Mast_SubSector_info 
WHERE Sector_code='Gems & Jewellery'
and SubSector_name in('Diamond worker','Jewellery Shop','Gold/ Silver Artisans')
and txn_id in (2137 , 2136 , 2135 )
 
--#UPDATE Mast_SubSector_info 
--SET Sector_id=44,Sector_code='IND45' 
--WHERE Sector_code='Gems & Jewellery'
--and SubSector_name in('Diamond worker','Jewellery Shop','Gold/ Silver Artisans')
--and txn_id in (2137 , 2136 , 2135 )


------------------------=======================================================
USE Pre_live_EFL_2

SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Occupation Type] = 'Salaried'	--16422
	AND JYM_LEAD_ID is not null			--16420
	AND JYM_CUSTOMER_ID is not null		--16420
	AND JYM_Exist is null				--16420

SELECT * INTO #Txn_EEL_income_salaried  FROM Txn_EEL_income_salaried where 1 = 2
SELECT * FROM #Txn_EEL_income_salaried

	Select Count(*)
	From EEL_Income_Expenses_Screen_20250818$ I
	JOIN Txn_EEL_income_salaried T ON I.JYM_LEAD_ID = T.Lead_id AND I.JYM_CUSTOMER_ID = T.Customer_id

	INSERT INTO #Txn_EEL_income_salaried 
		(
		--Select top 2
		Lead_id, Customer_id, GridName, Occupation_Code, Employer_name, Nature_of_business, Industry, Sub_Industry
		, Company_type, Department_name, Designation, Employment_status, Years_in_job, Years_in_month, TWY_in_years, TWY_in_months
		, Remarks
		, Salary_income, Other_income, Deductions, Transportation, Other_expenses, Outcome, Net_income, offjobadd
		, User_Id, create_date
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
		, '' Remarks
		, [Income] Salary_income, [Other Income] Other_income, [deduction] Deductions, NULL Transportation, [expense] Other_expenses
		, NULL Outcome, [Net Income] Net_income, '' offjobadd
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	From EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Salaried'
	AND JYM_LEAD_ID is not null AND JYM_Exist is null AND JYM_CUSTOMER_ID is not null
	Order by JYM_LEAD_ID, JYM_CUSTOMER_ID

--(16420 rows affected) Completion time: 2025-08-20T14:39:58.5309471+05:30

	SELECT DISTINCT Nature_of_business FROM Txn_EEL_income_salaried (nolock) A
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
	Into EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820
	FROM #Txn_EEL_income_salaried (nolock) A
	JOIN LeadInfo L ON A.Lead_id = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) =A.Industry
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry 
	WHERE GridName = 1 AND Cast(create_date as Date) = '2025-08-21'

Select * From EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820


USE Pre_Live_EFL_2

------------------------non professional=======================================================
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Occupation Type] = 'Self Employed Non Professional'	--31383
	AND JYM_LEAD_ID is not null			--31378
	AND JYM_CUSTOMER_ID is not null		--31378
	AND JYM_Exist is null				--31378

SELECT * INTO #Txn_EEL_income_self_employed_non_professional  FROM Txn_EEL_income_self_employed_non_professional where 1 = 2
SELECT * FROM #Txn_EEL_income_self_employed_non_professional

	INSERT INTO #Txn_EEL_income_self_employed_non_professional 
			(
			--Select 
			Lan_no, Customer_id, GridName, Occupation_Code2, Organization_name2, Constitution2, Nature_of_business2
			, Industry2, Sub_industry2, Years_in_job2, Years_in_month2, TWE_years2, TWE_months2
			, Remarks2
			--, Monthly_turnover2, Current_stock_value2, Clients_ref_name2, Clients_ref_number2, Per_day_footfall2
			, Net_margin2, Reciepts2, Deductions2, Rent2, Salary2, PDTL2, Other2, Outcome2, Net_income2, offjobadd2
			, User_Id, create_date

			--FROM #Txn_EEL_income_self_employed_non_professional
			
			)
	--Select [Lead ID], [LAN No], [Occupation Type ID], [Occupation Type], [APPLICANT_TYPE], [Customer Name], [CIFNUMBER], [OLD_CIF], [Industry Code], [Sub - Industry Code], [YEARS_IN_OCCUPATION], [MONTHS_IN_OCCUPATION], [NATURE_OF_BUS_PROF_OCC_CODE], [Income], [Other Income], [deduction], [expense], [AssetDetail], [Net Income], [Turnover]
	--From EEL_Income_Expenses_Screen_20250818$ 

	SELECT JYM_LEAD_ID, JYM_CUSTOMER_ID
		, Case [Occupation Type] WHEN 'Salaried' Then '1' WHEN 'Self Employed Non Professional' Then '2' 
				WHEN 'Self Employed Professional' Then '3' WHEN 'Others' Then '4' WHEN 'Agriculture' Then '5' END GridName
		, '' Occupation_Code , '' Organization_name2 , '' Constitution2
		, Case [NATURE_OF_BUS_PROF_OCC_CODE] 
				WHEN 'Manufacturing' Then 1 WHEN 'Services' Then 2 WHEN 'Trading' Then 3 Else 0 END Nature_of_business 
		, cast(SECs.txn_id as Varchar(255)) Industry, cast(SUBSs.txn_id as Varchar(255)) Sub_Industry
		, [YEARS_IN_OCCUPATION] Years_in_job, [MONTHS_IN_OCCUPATION] Years_in_month
		, [YEARS_IN_OCCUPATION] TWY_in_years, [MONTHS_IN_OCCUPATION] TWY_in_months
		, '' Remarks
		, NULL Net_margin2, NULL Reciepts2, [deduction] Deductions, NULL Rent2, [Income] Salary2, NULL PDTL2
		, [Other Income] Other2,  NULL Outcome, [Net Income] Net_income, '' offjobadd
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	From EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Self Employed Non Professional'
	AND JYM_LEAD_ID is not null AND JYM_Exist is null AND JYM_CUSTOMER_ID is not null
	Order by JYM_LEAD_ID, JYM_CUSTOMER_ID

--(31378 rows affected) Completion time: 2025-08-20T15:40:22.8430240+05:30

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
	Into EEL_Income_Expenses_Screen_20250818$_self_employed_non_professional_MetaData20250820
	FROM #Txn_EEL_income_self_employed_non_professional (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry2
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry2 
	WHERE GridName =2 AND Cast(create_date as Date) = '2025-08-21'

Select Distinct	[Occupation Type] FROM EEL_Income_Expenses_Screen_20250818$_self_employed_non_professional_MetaData20250820


	--SELECT A.Txn_Id, Occupation_Code2, Organization_name2,   Constitution2, Nature_of_business2, A.Industry2,A. Sub_industry2,   Years_in_job2, Years_in_month2, 
 --             TWE_years2,TWE_months2, Remarks2,Monthly_turnover2, Current_stock_value2, Clients_ref_name2, Clients_ref_number2,Per_day_footfall2,Net_margin2,
	--		  Reciepts2, Deductions2, Rent2, Salary2, PDTL2, Other2, Outcome2, Net_income2 ,SECs.Sector_name,SUBSs.SubSector_name ,offjobadd2 
	--FROM Txn_EEL_income_self_employed_non_professional  (nolock)A
	--LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry2
 --   LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_industry2
	--WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id  

------------------------=======================================================
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Occupation Type] = 'Self Employed Professional'	--711
	AND JYM_LEAD_ID is not null			--711
	AND JYM_CUSTOMER_ID is not null		--711
	AND JYM_Exist is null				--711

SELECT * INTO #Txn_EEL_income_self_employed_professional FROM Txn_EEL_income_self_employed_professional where 1 = 2
SELECT * FROM #Txn_EEL_income_self_employed_professional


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
	--Select [Lead ID], [LAN No], [Occupation Type ID], [Occupation Type], [APPLICANT_TYPE], [Customer Name], [CIFNUMBER], [OLD_CIF]
	--, [Industry Code], [Sub - Industry Code], [YEARS_IN_OCCUPATION], [MONTHS_IN_OCCUPATION], [NATURE_OF_BUS_PROF_OCC_CODE]
	--, [Income], [Other Income], [deduction], [expense], [AssetDetail], [Net Income], [Turnover]
	--From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'
	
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
	AND JYM_LEAD_ID is not null AND JYM_Exist is null AND JYM_CUSTOMER_ID is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

--(711 rows affected) Completion time: 2025-08-20T16:38:55.6032391+05:30
Select Distinct	nature_of_profession3 FROM Txn_EEL_income_self_employed_professional
Select Distinct [NATURE_OF_BUS_PROF_OCC_CODE] From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Self Employed Professional'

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
	Into EEL_Income_Expenses_Screen_20250818$_self_employed_professional_MetaData20250820
	FROM #Txn_EEL_income_self_employed_professional (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	LEFT JOIN Mast_Sector_info (nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry3
	LEFT JOIN Mast_SubSector_info (nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry3 
	WHERE GridName = 3 AND Cast(create_date as Date) = '2025-08-21'


	--Select Distinct [Occupation Type] From EEL_Income_Expenses_Screen_20250818$_self_employed_professional_MetaData20250820

	----SELECT A.Txn_Id, Occupation_Code3, Organization_name3,   nature_of_profession3, Other_employeer_name
	----		, A.Industry3,A.Sub_industry3,	REPLACE(Convert(varchar(50), cast(Years_in_corporation3 as datetime),106),' ','-') Years_in_corporation3, 
	----		  Years_in_profession3, Years_in_job3, Years_in_months3,TWE_in_years3, TWE_in_months3, Remarks3, Monthly_turnover3, Current_stock_value3, 
	----		  Clients_ref_name3, clients_ref_number3, Per_day_footfall3, Net_margin3,reciepts3, deductions3, rent3, Salary3, PDTL3, other3, outcome3,
	----		  net_income3  ,SECs.Sector_name,SUBSs.SubSector_name ,offjobadd3   
	----FROM Txn_EEL_income_self_employed_professional (nolock)A
	----LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry3
	----LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_industry3
	----WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id

	
--Fallowing Filed Values are not Provided in migration Data 
--1. 'Salaried' : Occupation Code*, Employer_name, Company_type, Department_name, Designation, Employment_status, Remarks, Office/Job Address
--2. 'Self Employed Non Professional' :  Organization Name , Constitution*, Net Margin*, Receipts*, Rent, Salary, Petrol/Diesel/Travelling/Logisticss*, Other*, Outcome*, 
--3. 'Self Employed Professional'
--4. 'Others' :	  	Employment Location, Gross Yearly Income,   	Net Margin* 
--5. 'Agriculture' :   	Type Of Farmer*,  	Season* 

------------------------=======================================================	
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Occupation Type] = 'Others'	--1366
	AND JYM_LEAD_ID is not null			--1366
	AND JYM_CUSTOMER_ID is not null		--1366
	AND JYM_Exist is null				--1366

SELECT * INTO #Txn_EEL_income_other_info  FROM Txn_EEL_income_other_info where 1 = 2
SELECT * FROM #Txn_EEL_income_other_info

	INSERT INTO #Txn_EEL_income_other_info 
			( Lan_no, Customer_id, GridName
			, Occupation_Code4, employment_location4, gross_yearly_income4
			, Organization_name4, twe_years4, twe_months4
			, remarks4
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
		, [YEARS_IN_OCCUPATION] twe_years4, [MONTHS_IN_OCCUPATION] twe_months4, '' Remarks3
		, NULL Net_margin4, NULL txtreceipts4, [deduction] txtdeductions4, NULL txtrent4, [Income] txtsalary4, NULL txtPDTL4
		, [Other Income] txtother4,  NULL txtoutcome4, [Net Income] txtnetincome4, '' offjobadd4
		, 1 User_Id, getdate() create_date
		--, [APPLICANT_TYPE], [Customer Name], [AssetDetail], [Turnover]
	FROM EEL_Income_Expenses_Screen_20250818$ I
	LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Others'
	AND JYM_LEAD_ID is not null AND JYM_Exist is null AND JYM_CUSTOMER_ID is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

	--(1366 rows affected) Completion time: 2025-08-20T18:51:23.0565821+05:30

SELECT DISTINCT	Organization_name4 FROM Txn_EEL_income_other_info
SELECT DISTINCT [NATURE_OF_BUS_PROF_OCC_CODE] FROM EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Others'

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
	Into EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820
	FROM #Txn_EEL_income_other_info (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	--LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry3
	--LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry3 
	WHERE GridName = 4 AND Cast(create_date as Date) = '2025-08-22'


	SELECT * FROM EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820
		--SELECT Txn_Id,Occupation_Code4, Organization_name4,    employment_location4, gross_yearly_income4, twe_years4, twe_months4, remarks4,Monthly_turnover4,
		--	Current_stock_value4, Client_reference_name4, Client_reference_number4,Per_day_footfall4,Net_margin4, txtreceipts4, txtdeductions4, txtrent4,
		--	txtsalary4, txtPDTL4, txtother4, txtoutcome4, txtnetincome4 ,offjobadd4    
		--FROM Txn_EEL_income_other_info
		--WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id	

------------------------=======================================================
SELECT Count(*) FROM EEL_Income_Expenses_Screen_20250818$ I
WHERE [Occupation Type] = 'Agriculture'	--294
	AND JYM_LEAD_ID is not null			--294
	AND JYM_CUSTOMER_ID is not null		--294
	AND JYM_Exist is null				--294

SELECT * INTO #Txn_EEL_income_agriculture_info  FROM Txn_EEL_income_agriculture_info where 1 = 2
SELECT * FROM #Txn_EEL_income_agriculture_info

	INSERT INTO #Txn_EEL_income_agriculture_info 
			( Lan_no, Customer_id, GridName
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
	--LEFT JOIN Mast_Sector_info(nolock) SECs ON I.[Industry Code] = SECs.sectore_code
	--LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON I.[Industry Code] = SUBSs.Sector_CODE AND I.[Sub - Industry Code] = SUBSs.sub_sectore_code
	WHERE [Occupation Type] = 'Agriculture'
	AND JYM_LEAD_ID is not null AND JYM_Exist is null AND JYM_CUSTOMER_ID is not null
	ORDER BY JYM_LEAD_ID, JYM_CUSTOMER_ID

	--(294 rows affected) Completion time: 2025-08-20T19:06:42.2899774+05:30

Select Distinct	nature_of_occupation5 FROM Txn_EEL_income_agriculture_info
Select Distinct [NATURE_OF_BUS_PROF_OCC_CODE] From EEL_Income_Expenses_Screen_20250818$ WHERE [Occupation Type] = 'Agriculture'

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
	Into EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20250820
	FROM #Txn_EEL_income_agriculture_info (nolock) A
	JOIN LeadInfo L ON A.Lan_no = L.LeadId
	JOIN Mast_account_info Ac ON A.Customer_id = Ac.TXN_ID
	--LEFT JOIN Mast_Sector_info(nolock) SECs ON cast(SECs.txn_id as varchar(255)) = A.Industry3
	--LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON cast(SUBSs.txn_id as varchar(255)) = A.Sub_Industry3 
	WHERE GridName = 5 AND Cast(create_date as Date) = '2025-08-21'


		select Txn_Id,Occupation_Code5, type_of_farmer5,nature_of_occupation5, season5, years_in_occupation5, twe_years5,
			  twe_months5, remarks5,Monthly_turnover5, Current_stock_value5, Clients_ref_name5, clients_ref_number5, Per_day_footfall5,
			  Net_margin5, reciepts5, deductions5, rent5,Salary5, PDTL5, other5, outcome5, net_income5 ,offjobadd5 
		from Txn_EEL_income_agriculture_info
		--WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id








------------------------=======================================================
USE Pre_Live_EFL_2 

Select top 10 * From sys.tables Order by Modify_date Desc

-----------------------Sneha Observations=================================================

----Industry Code --12076 missmatched
--select * from EEL_Income_Expenses_Screen_20250818$
--where [LAN No]='LOAN000005000534'
--select * from EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820
--where [LAN No]='LOAN000005000534'

SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a."Industry Code", b."Industry Code"
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
--and a."Industry Code"=b."Industry Code" and a."Sub - Industry Code"=b."Sub - Industry Code"
WHERE isnull(a."Industry Code", '') <> isnull(b."Industry Code", '') 
AND a.[Occupation Type] = 'Salaried' 
AND a.[LAN No] NOT IN ('LOAN000005077324')

----Sub - Industry Code --- 46 missmatcched
SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a."Sub - Industry Code", b."Sub - Industry Code"
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_Salaried_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(a."Sub - Industry Code", '') <> isnull(b."Sub - Industry Code", '') AND a.[Occupation Type] = 'Salaried' AND a.[LAN No] NOT IN ('LOAN000005077324')


SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a.YEARS_IN_OCCUPATION, b.YEARS_IN_OCCUPATION
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(a.YEARS_IN_OCCUPATION, '') <> isnull(b.YEARS_IN_OCCUPATION, '') AND a.[Occupation Type] = 'Others'
----change is Done

----expense --- 377 missmatched please check datatype

SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a.expense, b.expense
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(cast(a.expense AS VARCHAR), '') <> isnull(cast(b.expense AS VARCHAR), '') AND a.[Occupation Type] = 'Others'

---there are no field for expancess in Others screen 

SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a.YEARS_IN_OCCUPATION, b.YEARS_IN_OCCUPATION
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(a.YEARS_IN_OCCUPATION, '') <> isnull(b.YEARS_IN_OCCUPATION, '') AND a.[Occupation Type] = 'Agriculture'


SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a.MONTHS_IN_OCCUPATION, b.MONTHS_IN_OCCUPATION
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(a.MONTHS_IN_OCCUPATION, '') <> isnull(b.MONTHS_IN_OCCUPATION, '') AND a.[Occupation Type] = 'Agriculture'

----change is Done


SELECT a.[LAN No], b.[LAN No], a.CIFNUMBER, b.CIFNUMBER, a.expense, b.expense
FROM EEL_Income_Expenses_Screen_20250818$ a
LEFT JOIN EEL_Income_Expenses_Screen_20250818$_agriculture_MetaData20250820 b ON a.[LAN No] = b.[LAN No] AND a.CIFNUMBER = b.CIFNUMBER
WHERE isnull(cast(a.expense AS VARCHAR), '') <> isnull(cast(b.expense AS VARCHAR), '') AND a.[Occupation Type] = 'Agriculture'

---there are no field for expancess in Others screen 



----Industry Code --15 missmatched aslo check datatype
 
select a.[LAN No],b.[LAN No]
	,a.CIFNUMBER,b.CIFNUMBER
	,a."Industry Code"
	,b."Industry Code"
from EEL_Income_Expenses_Screen_20250818$ a
left join EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b on a.[LAN No]=b.[LAN No] and a.CIFNUMBER=b.CIFNUMBER 
--and a."Industry Code"=b."Industry Code" and a."Sub - Industry Code"=b."Sub - Industry Code"
where isnull(cast(a."Industry Code" as varchar),'')<>isnull(cast(b."Industry Code" as varchar),'')
and a.[Occupation Type]='Others'
----------------------------------------------------------------------------------------------
----Sub - Industry Code --- 14 missmatcched aslo check datatype
 
select a.[LAN No],b.[LAN No]
	,a.CIFNUMBER,b.CIFNUMBER
	,a."Sub - Industry Code"
	,b."Sub - Industry Code"
from EEL_Income_Expenses_Screen_20250818$ a
left join EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b on a.[LAN No]=b.[LAN No] and a.CIFNUMBER=b.CIFNUMBER
where isnull(cast(a."Sub - Industry Code" as varchar),'')<>isnull(cast(b."Sub - Industry Code" as varchar),'')
and a.[Occupation Type]='Others'
-------------------------------------------------------------------------
----YEARS_IN_OCCUPATION---1366 missmatched
 
 
select a.[LAN No],b.[LAN No]
	,a.CIFNUMBER,b.CIFNUMBER
	,a.YEARS_IN_OCCUPATION
	,b.YEARS_IN_OCCUPATION
from EEL_Income_Expenses_Screen_20250818$ a
left join EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b on a.[LAN No]=b.[LAN No] and a.CIFNUMBER=b.CIFNUMBER
where isnull(a.YEARS_IN_OCCUPATION,'')<>isnull(b.YEARS_IN_OCCUPATION,'')
and a.[Occupation Type]='Others'
-----------------------------------------------------------------------------------------
----MONTHS_IN_OCCUPATION --10 missmatched
 
select a.[LAN No],b.[LAN No]
	,a.CIFNUMBER,b.CIFNUMBER
	,a.MONTHS_IN_OCCUPATION
	,b.MONTHS_IN_OCCUPATION
from EEL_Income_Expenses_Screen_20250818$ a
left join EEL_Income_Expenses_Screen_20250818$_other_MetaData20250820 b on a.[LAN No]=b.[LAN No] and a.CIFNUMBER=b.CIFNUMBER
where isnull(a.MONTHS_IN_OCCUPATION,'')<>isnull(b.MONTHS_IN_OCCUPATION,'')
and a.[Occupation Type]='Others'


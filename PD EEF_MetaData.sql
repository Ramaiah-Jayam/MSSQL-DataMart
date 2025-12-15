USE EFL_Live_29052025 ;

Select Distinct screen_Flag From 
(Select top 100 * From Mast_BankEEL_PDSaving order by 1 Desc ) PD

Select Distinct screen_Flag From 
(Select top 100 * From Mast_BankEEL_PDSavingBusiness  order by 1 Desc) PDB


SELECT TOP 100 EPD.TxnID , EPD.PotentialNo [Jym Lead ID]
	, L.OldLeadId [Lead Id]
	, '' [Customer ID]
	, L.OldLan [LOAN_ACCOUNT_NO]
	, Case When EPD.screen_Flag = 'SA' Then 'Salaried' 
			When EPD.screen_Flag = 'SE' Then 'Self Employeed Non Professional' 
			When EPD.screen_Flag = 'SP' Then 'Self Employeed Professional'
			When EPD.screen_Flag = 'AG' Then 'Agriculture'
			When EPD.screen_Flag = 'OT' Then 'Other'			END [Occupation Type]
	, EPD.screen_Flag [Occupation Type Code]
	, CASE EPD.Narture_of_business WHEN '1' THEN 'Service' WHEN '2' THEN 'Trading' WHEN '3' THEN 'Manufacturing' END [Nature Of Business]
	, EPD.Applicant_qualification [Applicant's Qualification]	
	, EPD.Vintage_experience [Vintage/Experience with Current Employer] 
	, EPD.Previous_employer_name [Previous Employer Name AND Vintage] 
	, EPD.Salary_credit_date [Salary Credit Date] 
	, EPD.Retirement_Age [Retirement Age] 
	, EPD.Enter_company_name [Enter company name ]
	, EPD.Total_work_experience [Total work experience]	

	, EPD.Enter_Electricity_consumer [Enter Electricity consumer number]	
	, ST.DRO_NAME [STATE]						/*Drop Down*/
	, EB.ElectrictyboardName [Electricity board company ]	/*Drop Down*/
	, '' [upload Electricity bill photo(Upload)] /*BC&SC not given*/

	, C.NAME [constitution]		/*Drop Down*/
	, C.API_CODE [constitution Code]		/*Drop Down*/
	, SEC.API_CODE [Industry Code]	/*Drop Down*/
	, SUB.API_CODE [Sub - Industry Code]	/*Drop Down*/
	, EPD.Applicant_designation [Applicant's Designation]
	, EPD.Applicant_job_profile [Applicant's Job Profile]
	, EPD.Employee_strengh [Employee strenght at]
	, EPD.Salary_mode [Salary mode Cash/ Bank]
	, EPD.Employee_Staff [Employee / Staff references name]
	, EPD.Salary_income [Salary income]
	, EPD.OtherIncome [Other Income]
	, EPD.Deductions [Deductions]
	, EPD.Transportation [Transportation]
	, EPD.Other_Expenses [Other Expenses]
	, EPD.Net_Income [Net Income]
	, EPD.PD_Comment [PD Comments]
	, EPD.date [Comment Date]
	, EPD.Population [Population]
	, EPD.Latitude [Latitude *]
	, EPD.Latitude [Longitude *]
--FROM EELPD_CashBankSalaried
--SELECT EPD.TxnID , EPD.PotentialNo --, *
FROM Mast_BankEEL_PDSaving(NOLOCK) EPD
JOIN LeadInfo L On EPD.PotentialNo = L.LeadId 
LEFT JOIN Mast_Sector_info(nolock) SEC ON case When isnumeric(EPD.Industry) = 1 Then EPD.Sub_Industry END =  SEC.txn_id
LEFT JOIN Mast_SubSector_info(nolock) SUB ON case When isnumeric(EPD.Sub_Industry) = 1 Then EPD.Sub_Industry END =  SUB.txn_id 
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO(nolock) ST ON case When isnumeric(EPD.State) = 1 Then EPD.State END = ST.TXN_ID
LEFT JOIN Mast_Electricity_Board_Company(nolock) EB 
	ON case When isnumeric(EPD.Electricity_board_company) = 1 Then EPD.Electricity_board_company END = EB.TXN_ID
LEFT JOIN MAST_CONSTITUTIONS_INFO(NOLOCK) C on case When isnumeric(EPD.constitution) = 1 Then EPD.constitution END = C.TXN_ID
WHERE EPD.screen_Flag = 'SA'
ORDER BY EPD.TxnID  Desc, EPD.PotentialNo Desc


	SELECT @constitution = convert(varchar(max),TXN_ID) 
	FROM MAST_CONSTITUTIONS_INFO (NOLOCK) 
	WHERE ISNULL(API_CODE,0) = @constitution


	--[Upload Last 3/6Month salary Slips Grid]
    SELECT Upload_Bank_Cash_Pictures FileName, Upload_Bank_Cash_Pictures_path FilePath 
	FROM Mast_BankEEL_Upload_PDSaving 
	WHERE lead_id = 84053

	Select * FROM Mast_BankEEL_Upload_PDSaving


--EMI Clearance GRID
SELECT Applicant_Name [Applicant Name]
	, Loan_Type [Loan Type]
	, Institution_name [Institution Name]
	, Installment_amount [Installment Amount]
	, Month1 [Month1]
	, Month2 [Month2]
	, Month3 [Month3]
	, Month4 [Month4]
	, Month5 [Month5]
	, Month6 [Month6]
FROM Mast_BankEEL_Addgrid_PDSaving(NOLOCK)
WHERE lead_id= 84053--@PotentialNo 
 AND screen_Flag = 'SA' --@screen_Flag

  Select * From Mast_BankEEL_Addgrid_PDSaving


 

SELECT Industry, Sub_Industry, * FROM Mast_BankEEL_PDSaving WHERE ISNUMERIC(isnull(Industry, 0)) = 0 or ISNUMERIC(isnull(Sub_Industry, 0))= 0
SELECT Industry, Sub_Industry, * FROM Mast_BankEEL_PDSavingBusiness WHERE ISNUMERIC(isnull(Industry, 0)) = 0 or ISNUMERIC(isnull(Sub_Industry, 0))= 0


USE EFL_Live_29052025

    SELECT Upload_Bank_Cash_Pictures,Upload_Bank_Cash_Pictures_path FROM Mast_BankEEL_Upload_PDSaving WHERE lead_id = 84053-- @Lead_id;

SELECT P.TxnID , p.PotentialNo, p.Narture_of_business, p.Applicant_qualification, p.Vintage_experience, p.Previous_employer_name, p.Salary_credit_date
	, p.Retirement_Age, p.Enter_company_name, p.Total_work_experience, p.Enter_Electricity_consumer
	, p.State, ST.DRO_NAME,  p.Electricity_board_company, EB.ElectrictyboardName
	, p.Filename, p.filepath, p.Filenameone, p.filepathone
	, p.constitution
	, p.Industry, SEC.Sector_name, SEC.sectore_code
	, p.sub_industry, SUB.SubSector_name, SUB.sub_sectore_code
	, p.Applicant_designation
	, p.Applicant_job_profile, p.Employee_strengh, p.Salary_mode
	, p.Employee_Staff, p.Salary_income, p.Deductions, p.Transportation, p.Other_Expenses, p.Net_Income, p.PD_Comment, p.Population
	, p.Latitude, p.screen_Flag, p.date, p.OtherIncome
	--, a.Applicant_Name, a.Loan_Type, a.Institution_name, a.Installment_amount
	--, a.Month1, a.Month2, a.Month3, a.Month4, a.Month5, a.Month6
	--, SECs.Sector_name, SUBSs.SubSector_name 
 --SELECT P.TxnID , p.PotentialNo, *
 FROM Mast_BankEEL_PDSaving(NOLOCK) p 
 --LEFT JOIN Mast_BankEEL_Addgrid_PDSaving(NOLOCK) a ON p.PotentialNo = a.lead_id
	LEFT JOIN Mast_Sector_info(nolock) SEC ON case When isnumeric(P.Industry) = 1 Then P.Sub_Industry END =  SEC.txn_id
	LEFT JOIN Mast_SubSector_info(nolock) SUB ON case When isnumeric(P.Sub_Industry) = 1 Then P.Sub_Industry END =  SUB.txn_id 
	LEFT JOIN MAST_DRONGKHANG_MASTER_INFO(nolock) ST ON case When isnumeric(P.State) = 1 Then P.State END = ST.TXN_ID
	LEFT JOIN Mast_Electricity_Board_Company(nolock) EB 
		ON case When isnumeric(P.Electricity_board_company) = 1 Then P.Electricity_board_company END = EB.TXN_ID
	LEFT JOIN MAST_CONSTITUTIONS_INFO(NOLOCK) C on case When isnumeric(P.constitution) = 1 Then P.constitution END = C.TXN_ID
 --WHERE p.PotentialNo = 84053 --@PotentialNo
 ORDER BY p.PotentialNo Desc, P.TxnID Desc
 
 --IF(@FLAG='MIDa')   
 --BEGIN  
 SELECT Applicant_Name, Loan_Type, Institution_name, Installment_amount, Month1, Month2, Month3, Month4, Month5, Month6 
 FROM Mast_BankEEL_Addgrid_PDSaving(NOLOCK) 
 WHERE lead_id=@PotentialNo
 --END 
 --IF(@FLAG='MIDb')   
 --BEGIN  
 SELECT Applicant_Name1,Loan_Type1,Institution_name1,Installment_amount1,Month11,Month21,
 Month31,Month41,Month51,Month61 FROM Mast_BankEEL_Addgrid_PDSavingBusiness(NOLOCK)
 WHERE lead_id=@PotentialNo AND screen_Flag = @screen_Flag
 --END


    select @State=TXN_ID from MAST_DRONGKHANG_MASTER_INFO where DRO_NAME=@State

	SELECT  @subindustry = convert( varchar(max), kk.TXN_ID), @Industry = convert(varchar(max),ll.TXN_ID) 
	FROM MAST_SUB_INDUSTRY_INFO(NOLOCK) kk
	join MAST_INDUSTRY_INFO(nolock) ll on ll.TXN_ID = kk.INDUSTRY_ID
	WHERE kk.API_CODE = @subindustry and ll.API_CODE = @Industry
	
	Declare @Industry varchar(210) = '', @subindustry varchar(210) = 'FMCG (Non-Food)'
	SELECT convert( varchar(max), kk.TXN_ID) subindustry, convert(varchar(max),ll.TXN_ID) Industry
	FROM MAST_SUB_INDUSTRY_INFO(NOLOCK) kk
	join MAST_INDUSTRY_INFO(nolock) ll on ll.TXN_ID = kk.INDUSTRY_ID
	WHERE kk.API_CODE = @subindustry Or ll.API_CODE = @Industry

	SELECT @constitution = convert(varchar(max),TXN_ID) 
	FROM MAST_CONSTITUTIONS_INFO (NOLOCK) 
	WHERE ISNULL(API_CODE,0) = @constitution

	select @Elect_Board = convert(varchar(max),TXN_ID) 
	from Mast_Electricity_Board_Company(nolock) 
	where ElectrictyboardName = @Elect_Board


	Select top 100 * From Sys.tables order by create_date Desc
	Select Count(*) From EELPD_BSCS_20250320$
	
	Select Count(*) From EELPD_SelfEmployedProfessional_20250320$
	Select Count(*) From EELPD_Others_20250320$
	Select Count(*) From EELPD_Business_20250320$
	Select Count(*) From EELPD_Agriculture_20250320$
----------------------------------------------------EEL PD BUsiness =============================================================================

SELECT top 10 TxnID, PotentialNo, LanNo, Narture_of_business, Servide_Hours_per_day, Purchase_bills_availability, Slack, work_conducted, gross_margin, Enter_company_name, Udyam_aaddhar, ID_Verificaiton, tota_business_turnover, Enter_Electricity_consumer_number, State, Electricity_board_company, UserId, LastModifiedDate, Filenametwo, filepathtwo, Filenamethree, filepaththree, constitution, Industry, sub_industry, Business_premises, Experience_business, previous_experience, Total_business, total_employees, Suppliers_reference_name, monthly_turnerover, current_stock_value, client_reference_name, Client_reference_number, Per_day_footfall, Net_margin, receipts, Rent, Salary, Other_income, Petrol_diesel, Other, Net_Income, PD_Comment, Population, Latitude, screen_Flag, Suppliers_reference_number, docName, url, json_string, Remarks, Commentdate
From Mast_BankEEL_PDSavingBusiness

SELECT  [Lead Id], [Customer ID], [LOAN_ACCOUNT_NO], [Occupation Type], [Occupation Type Code], [Occupation Code], [Nature Of Business], [Service Hours Per day], [Purchase Bills Availability], [Slack or lean period of business], [Work conducted is with material or only basis service], [Gross Margin %], [Enter company name ], [GST No], [UDAYM_AADHAR], [ID Verificaiton ], [total business turnover ], [Enter Electricity consumer number ], [State], [Electricity board company], [upload Electricity bill photo(Upload)], [Constitution Code], [Industry Code], [Sub - Industry Code], [Business premises owned / rented (If rented then Rent P#M#)], [Experience of current business], [Previous Experience], [Total Business], [Total Employees], [Suppliers reference name], [Suppliers reference number], [Monthly turnerover], [Current stock value], [Client reference name], [Client reference number], [Per day footfall], [Net Margin %], [Receipts], [Rent], [Salary], [Petrol/ diesel/ travelling/ logisticss], [Other], [Net Income], [PD Comments], [Comment Date], [Population], [Latitude *], [Longitude *], [Upload Last 3/6Month salary Slips Grid], [Rank]
From EELPD_SelfEmployedProfessional_20250320$

Select PDB.[Lead Id], PDB.LOAN_ACCOUNT_NO, L.LeadId, L.OldLeadId, L.OldLan
From  EELPD_SelfEmployedProfessional_20250320$ PDB
LEFT JOIN LeadInfo L ON PDB.[Lead Id] = L.OldLeadId AND PDB.LOAN_ACCOUNT_NO = L.OldLan

Select PDB.[Lead Id], PDB.LOAN_ACCOUNT_NO, PDB.JYM_LEAD_ID 
From  EELPD_SelfEmployedProfessional_20250320$ PDB
LEFT JOIN Mast_BankEEL_PDSavingBusiness PD ON PDB.JYM_LEAD_ID = PD.PotentialNo
----------There are no existing records to this leadID

SELECT L.LeadId [Lead Id]
	, '' [Customer ID]
	, L.OldLan [LOAN_ACCOUNT_NO]
	, Case When PDB.screen_Flag = 'SA' Then 'Salaried' 
			When PDB.screen_Flag = 'SE' Then 'Self Employeed Non Professional' 
			When PDB.screen_Flag = 'SP' Then 'Self Employeed Professional'
			When PDB.screen_Flag = 'AG' Then 'Agriculture'
			When PDB.screen_Flag = 'OT' Then 'Other'			END [Occupation Type]
	, Case When PDB.screen_Flag = 'SA' Then 'Salaried' 
			When PDB.screen_Flag = 'SE' Then 'Self Employeed Non Professional' 
			When PDB.screen_Flag = 'SP' Then 'Self Employeed Professional'
			When PDB.screen_Flag = 'AG' Then 'Agriculture'
			When PDB.screen_Flag = 'OT' Then 'Other'			END  [Occupation Type Code]
	, PDB.screen_Flag [Occupation Code]
	, CASE PDB.Narture_of_business WHEN '1' THEN 'Service' WHEN '2' THEN 'Trading' WHEN '3' THEN 'Manufacturing' END [Nature Of Business] 
	/*Mast Drop Down*/
	, PDB.Servide_Hours_per_day [Service Hours Per day]
	, Case PDB.Purchase_bills_availability When 'Y' THEN 'YES' WHEN 'N' Then 'NO' When 'S' Then 'Select' END [Purchase Bills Availability] 
	/*Drop Down YES/No*/
	, PDB.Slack [Slack or lean period of business] 
	, PDB.work_conducted [Work conducted is with material or only basis service]
	, PDB.gross_margin [Gross Margin %]
	, PDB.Enter_company_name [Enter company name ]
	, Case PDB.Udyam_aaddhar When 'G' THEN 'GST' WHEN 'U' Then 'Udyam aaddhar' When 'S' Then 'Select' END [GST No/UDAYM_AADHAR]		
	/* Selecting GST or UDAYM_AADHAR*/
	, PDB.ID_Verificaiton [ID Verificaiton ]
	, PDB.tota_business_turnover [total business turnover ]

	, PDB.Enter_Electricity_consumer_number [Enter Electricity consumer number]	
	, ST.DRO_NAME [STATE]						/*Drop Down*/
	, EB.ElectrictyboardName [Electricity board company ]	/*Drop Down*/
	, '' [upload Electricity bill photo(Upload)] /*BC&SC not given*/

	, C.NAME [constitution]		/*Drop Down*/
	, C.API_CODE [constitution Code]		/*Drop Down*/
	, SEC.API_CODE [Industry Code]	/*Drop Down*/
	, SUB.API_CODE [Sub - Industry Code]	/*Drop Down*/
	
	, PDB.Business_premises [Business premises owned / rented (If rented then Rent P.M.)]
	, PDB.Experience_business [Experience of current business]
	, PDB.previous_experience [Previous Experience]
	, PDB.Total_business [Total Business]
	, PDB.total_employees [Total Employees]
	, PDB.Suppliers_reference_name [Suppliers reference name]
	, PDB.Client_reference_number [Suppliers reference number]
	, PDB.monthly_turnerover  [Monthly turnerover]
	, PDB.current_stock_value  [Current stock value]
	, PDB.client_reference_name  [Client reference name]
	, PDB.Client_reference_number  [Client reference number]
	, PDB.Per_day_footfall [Per day footfall]
	, PDB.Net_margin [Net Margin %]
	, PDB.receipts [Receipts]
	, PDB.Rent [Rent]
	, PDB.Salary [Salary]
	, PDB.Petrol_diesel [Petrol/ diesel/ travelling/ logisticss]
	, PDB.Other_income [Other]
	, PDB.Net_Income [Net Income]
	, PDB.PD_Comment [PD Comments]
	, PDB.Commentdate [Comment Date]
	, PDB.Population  [Population]
	, PDB.Latitude  [Latitude */ Longitude *]
	--, '' [Upload Last 3/6Month salary Slips Grid]
	--, '' [Rank]
--FROM EELPD_SelfEmployedProfessional_20250320$
--Select PDB.TxnID, PDB.PotentialNo, PDB.screen_Flag
From Mast_BankEEL_PDSavingBusiness(nolock) PDB
LEFT JOIN LeadInfo L On PDB.PotentialNo = L.LeadId 
LEFT JOIN Mast_Sector_info(nolock) SEC ON case When isnumeric(PDB.Industry) = 1 Then PDB.Sub_Industry END =  SEC.txn_id
LEFT JOIN Mast_SubSector_info(nolock) SUB ON case When isnumeric(PDB.Sub_Industry) = 1 Then PDB.Sub_Industry END =  SUB.txn_id 
LEFT JOIN MAST_DRONGKHANG_MASTER_INFO(nolock) ST ON case When isnumeric(PDB.State) = 1 Then PDB.State END = ST.TXN_ID
LEFT JOIN Mast_Electricity_Board_Company(nolock) EB 
	ON case When isnumeric(PDB.Electricity_board_company) = 1 Then PDB.Electricity_board_company END = EB.TXN_ID
LEFT JOIN MAST_CONSTITUTIONS_INFO(NOLOCK) C on case When isnumeric(PDB.constitution) = 1 Then PDB.constitution END = C.TXN_ID
--WHERE PDB.screen_Flag = 'SA'
ORDER BY PDB.TxnID  Desc, PDB.PotentialNo Desc

Select Distinct Udyam_aaddhar From Mast_BankEEL_PDSavingBusiness
Select Distinct [GST No] , UDAYM_AADHAR ,[ID Verificaiton]  From EELPD_SelfEmployedProfessional_20250320$

--EMI Clearance GRID
SELECT Applicant_Name1 [Applicant Name]
	, Loan_Type1 [Loan Type]
	, Institution_name1 [Institution Name]
	, Installment_amount1 [Installment Amount]
	, Month11 [Month1]
	, Month21 [Month2]
	, Month31 [Month3]
	, Month41 [Month4]
	, Month51 [Month5]
	, Month61 [Month6]
FROM Mast_BankEEL_Addgrid_PDSavingBusiness(NOLOCK)
 WHERE lead_id= 84053--@PotentialNo 
 AND screen_Flag != 'SA' --@screen_Flag

Select * From Mast_BankEEL_Addgrid_PDSavingBusiness

SELECT '' [Lead Id], '' [Customer ID], '' [LOAN_ACCOUNT_NO], '' [Occupation Type], '' [Occupation Type Code], '' [Occupation Code], '' [Nature Of Business]
	, '' [Service Hours Per day], '' [Purchase Bills Availability], '' [Slack or lean period of business], '' [Work conducted is with material or only basis service], '' [Gross Margin %], '' [Enter company name ], '' [GST No] --GST / Udyam Aaddhar 
	, '' [UDAYM_AADHAR] --GST / Udyam Aaddhar
	, '' [ID Verificaiton ], '' [total business turnover ], '' [Enter Electricity consumer number ], '' [State], '' [Electricity board company], '' [upload Electricity bill photo(Upload)], '' [Constitution Code], '' [Industry Code], '' [Sub - Industry Code], '' [Business premises owned / rented (If rented then Rent P.M.)], '' [Experience of current business], '' [Previous Experience], '' [Total Business], '' [Total Employees], '' [Suppliers reference name], '' [Suppliers reference number], '' [Monthly turnerover], '' [Current stock value], '' [Client reference name], '' [Client reference number], '' [Per day footfall], '' [Net Margin %], '' [Receipts], '' [Rent], '' [Salary], '' [Petrol/ diesel/ travelling/ logisticss], '' [Other], '' [Net Income], '' [PD Comments], '' [Comment Date], '' [Population], '' [Latitude *], '' [Longitude *], '' [Upload Last 3/6Month salary Slips Grid], '' [Rank]
FROM EELPDbusiness

SELECT '' [Lead Id], '' [Customer ID], '' [LOAN_ACCOUNT_NO], '' [Occupation Type], '' [Occupation Type Code], '' [Occupation Code], '' [Nature Of Business]
	, '' [Service Hours Per day], '' [Purchase Bills Availability], '' [Slack or lean period of business], '' [Work conducted is with material or only basis service], '' [Gross Margin %], '' [Enter company name ], '' [GST No], '' [UDAYM_AADHAR], '' [ID Verificaiton ], '' [total business turnover ], '' [Enter Electricity consumer number ], '' [State], '' [Electricity board company], '' [upload Electricity bill photo(Upload)], '' [Constitution Code], '' [Industry Code], '' [Sub - Industry Code], '' [Business premises owned / rented (If rented then Rent P.M.)], '' [Experience of current business], '' [Previous Experience], '' [Total Business], '' [Total Employees], '' [Suppliers reference name], '' [Suppliers reference number], '' [Monthly turnerover], '' [Current stock value], '' [Client reference name], '' [Client reference number], '' [Per day footfall], '' [Net Margin %], '' [Receipts], '' [Rent], '' [Salary], '' 
	[Petrol/ diesel/ travelling/ logisticss], '' [Other], '' [Net Income], '' [PD Comments], '' [Comment Date], '' [Population], '' [Latitude *], '' [Longitude *], '' [Upload Last 3/6Month salary Slips Grid], '' [Rank]
FROM EFLPDAgriculture

SELECT '' [Lead Id], '' [Customer ID], '' [LOAN_ACCOUNT_NO], '' [Occupation Type], '' [Occupation Type Code], '' [Occupation Code], '' [Nature Of Business]
	, '' [Service Hours Per day], '' [Purchase Bills Availability], '' [Slack or lean period of business], '' [Work conducted is with material or only basis service], '' [Gross Margin %], '' [Enter company name ], '' [GST No], '' [UDAYM_AADHAR], '' [ID Verificaiton ], '' [total business turnover ], '' [Enter Electricity consumer number ], '' [State], '' [Electricity board company], '' [upload Electricity bill photo(Upload)], '' [Constitution Code], '' [Industry Code], '' [Sub - Industry Code], '' [Business premises owned / rented (If rented then Rent P.M.)], '' [Experience of current business], '' [Previous Experience], '' [Total Business], '' [Total Employees], '' [Suppliers reference name], '' [Suppliers reference number], '' [Monthly turnerover], '' [Current stock value], '' [Client reference name], '' [Client reference number], '' [Per day footfall], '' [Net Margin %], '' [Receipts], '' [Rent], '' [Salary], '' 
	[Petrol/ diesel/ travelling/ logisticss], '' [Other], '' [Net Income], '' [PD Comments], '' [Comment Date], '' [Population], '' [Latitude *], '' [Longitude *], '' [Upload Last 3/6Month salary Slips Grid], '' [Rank]
FROM EFLPDOthers


---------------------================================================

SELECT 
 [Occupation Type] = Ltrim(Rtrim([Occupation Type]))
, [Occupation Type Code] = Ltrim(Rtrim([Occupation Type Code]))
, [Occupation Code] = Ltrim(Rtrim([Occupation Code]))
, [Nature Of Business] = Ltrim(Rtrim([Nature Of Business]))
, [Service Hours Per day] = Ltrim(Rtrim([Service Hours Per day]))
, [Purchase Bills Availability] = Ltrim(Rtrim([Purchase Bills Availability]))
, [Slack or lean period of business] = Ltrim(Rtrim([Slack or lean period of business]))
, [Work conducted is with material or only basis service] = Ltrim(Rtrim([Work conducted is with material or only basis service]))
, [Gross Margin %] = Ltrim(Rtrim([Gross Margin %]))
, [Enter company name ] = Ltrim(Rtrim([Enter company name ]))
, [GST No] = Ltrim(Rtrim([GST No]))
, [UDAYM_AADHAR] = Ltrim(Rtrim([UDAYM_AADHAR]))
, [ID Verificaiton ] = Ltrim(Rtrim([ID Verificaiton ]))
, [total business turnover ] = Ltrim(Rtrim([total business turnover ]))
, [Enter Electricity consumer number ] = Ltrim(Rtrim([Enter Electricity consumer number ]))
, [State] = Ltrim(Rtrim([State]))
, [Electricity board company] = Ltrim(Rtrim([Electricity board company]))
, [upload Electricity bill photo(Upload)] = Ltrim(Rtrim([upload Electricity bill photo(Upload)]))
, [Constitution Code] = Ltrim(Rtrim([Constitution Code]))
, [Industry Code] = Ltrim(Rtrim([Industry Code]))
, [Sub - Industry Code] = Ltrim(Rtrim([Sub - Industry Code]))
, [Business premises owned / rented (If rented then Rent P#M#)] = Ltrim(Rtrim([Business premises owned / rented (If rented then Rent P#M#)]))
, [Experience of current business] = Ltrim(Rtrim([Experience of current business]))
, [Previous Experience] = Ltrim(Rtrim([Previous Experience]))
, [Total Business] = Ltrim(Rtrim([Total Business]))
, [Total Employees] = Ltrim(Rtrim([Total Employees]))
, [Suppliers reference name] = Ltrim(Rtrim([Suppliers reference name]))
, [Suppliers reference number] = Ltrim(Rtrim([Suppliers reference number]))
, [Monthly turnerover] = Ltrim(Rtrim([Monthly turnerover]))
, [Current stock value] = Ltrim(Rtrim([Current stock value]))
, [Client reference name] = Ltrim(Rtrim([Client reference name]))
, [Client reference number] = Ltrim(Rtrim([Client reference number]))
, [Per day footfall] = Ltrim(Rtrim([Per day footfall]))
, [Net Margin %] = Ltrim(Rtrim([Net Margin %]))
, [Receipts] = Ltrim(Rtrim([Receipts]))
, [Rent] = Ltrim(Rtrim([Rent]))
, [Salary] = Ltrim(Rtrim([Salary]))
, [Petrol/ diesel/ travelling/ logisticss] = Ltrim(Rtrim([Petrol/ diesel/ travelling/ logisticss]))
, [Other] = Ltrim(Rtrim([Other]))
, [Net Income] = Ltrim(Rtrim([Net Income]))
, [PD Comments] = Ltrim(Rtrim([PD Comments]))
, [Comment Date] = Ltrim(Rtrim([Comment Date]))
, [Population] = Ltrim(Rtrim([Population]))
, [Latitude *] = Ltrim(Rtrim([Latitude *]))
, [Longitude *] = Ltrim(Rtrim([Longitude *]))
FROM EELPD_Business_20250320$

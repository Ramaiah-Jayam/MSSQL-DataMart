USE EFL_Live_29052025 ;

------------------------------------------------------------------========================================================================
--TRUNCATE Table Mast_BankEEL_PDSavingBusiness

--Insert Into Mast_BankEEL_PDSavingBusiness
(
	PotentialNo,Narture_of_business,Servide_Hours_per_day,Purchase_bills_availability,Slack,work_conducted,
	gross_margin,Enter_company_name,Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,
	State,Electricity_board_company,UserId,LastModifiedDate,Filenametwo,filepathtwo,Filenamethree,filepaththree,constitution,
	Industry,sub_industry,Business_premises,Experience_business,previous_experience,Total_business,total_employees,
	Suppliers_reference_name,monthly_turnerover,current_stock_value,client_reference_name,Client_reference_number,
	Per_day_footfall,Net_margin,receipts,Rent,Salary,Other_income,Petrol_diesel,Other,Net_Income,PD_Comment,Population,Latitude,
	screen_Flag,Suppliers_reference_number,docName,url,json_string,Remarks--,Commentdate
)
Select B.LeadId PotentialNo,0 Narture_of_business,A.[Service Hours Per day] Servide_Hours_per_day,A.[Purchase Bills Availability] Purchase_bills_availability,
A.[Slack or lean period of business] Slack,A.[Work conducted is with material or only basis service] work_conducted,
A.[Gross Margin %]	gross_margin,A.[Enter company name ] Enter_company_name,(Case When A.UDAYM_AADHAR='' Then 'S' Else A.UDAYM_AADHAR End) Udyam_aaddhar,
A.[ID Verificaiton ] ID_Verificaiton,A.[total business turnover ] tota_business_turnover,A.[Enter Electricity consumer number ] Enter_Electricity_consumer_number,
C.TXN_ID State,(Case When A.[Electricity board company]='' Then 0 Else D.TXN_ID End) Electricity_board_company,1 UserId,Getdate() LastModifiedDate,
'' Filenametwo,'' filepathtwo,'' Filenamethree,'' filepaththree,E.TXN_ID constitution, F.txn_id	Industry,G.txn_id sub_industry,
A.[Business premises owned / rented (If rented then Rent P#M#)] Business_premises,A.[Experience of current business] Experience_business,
A.[Previous Experience] previous_experience,A.[Total Business] Total_business,A.[Total Employees] total_employees,
A.[Suppliers reference name] Suppliers_reference_name,A.[Monthly turnerover] monthly_turnerover,A.[Current stock value] current_stock_value,
A.[Client reference name] client_reference_name,A.[Client reference number] Client_reference_number,
A.[Per day footfall] Per_day_footfall,A.[Net Margin %] Net_margin,A.Receipts receipts,A.Rent Rent,A.Salary Salary,A.Other Other_income,
A.[Petrol/ diesel/ travelling/ logisticss] Petrol_diesel,A.Other Other,A.[Net Income] Net_Income,A.[PD Comments] PD_Comment,A.Population Population,
A.[Latitude *] Latitude,'OT' screen_Flag,A.[Suppliers reference number] Suppliers_reference_number,Null docName,Null url,Null json_string,'Migration' Remarks
--,(Case When ISDATE(A.[Comment Date])=0 Then Null Else A.[Comment Date] End) Commentdate 
From [EELPD_Others_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join MAST_DRONGKHANG_MASTER_INFO(Nolock) C On A.State=C.API_CODE
Left join Mast_Electricity_Board_Company(Nolock) D On A.[Electricity board company]=D.ElectrictyboardName COLLATE database_default
Left Join MAST_CONSTITUTIONS_INFO(Nolock) E On A.[Constitution Code]=E.API_CODE
Left Join Mast_Sector_info(Nolock) F On A.[Industry Code]=F.API_CODE
Left Join Mast_SubSector_info(Nolock) G On A.[Sub - Industry Code]=G.API_CODE


--Insert Into Mast_BankEEL_PDSavingBusiness
(
	PotentialNo,Narture_of_business,Servide_Hours_per_day,Purchase_bills_availability,Slack,work_conducted,
	gross_margin,Enter_company_name,Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,
	State,Electricity_board_company,UserId,LastModifiedDate,Filenametwo,filepathtwo,Filenamethree,filepaththree,constitution,
	Industry,sub_industry,Business_premises,Experience_business,previous_experience,Total_business,total_employees,
	Suppliers_reference_name,monthly_turnerover,current_stock_value,client_reference_name,Client_reference_number,
	Per_day_footfall,Net_margin,receipts,Rent,Salary,Other_income,Petrol_diesel,Other,Net_Income,PD_Comment,Population,Latitude,
	screen_Flag,Suppliers_reference_number,docName,url,json_string,Remarks--,Commentdate
)
Select B.LeadId PotentialNo,H.TXN_ID Narture_of_business
,A.[Service Hours Per day] Servide_Hours_per_day,A.[Purchase Bills Availability] Purchase_bills_availability,
A.[Slack or lean period of business] Slack,A.[Work conducted is with material or only basis service] work_conducted,
A.[Gross Margin %]	gross_margin,A.[Enter company name ] Enter_company_name,(Case When A.UDAYM_AADHAR='' Then 'S' Else A.UDAYM_AADHAR End) Udyam_aaddhar,
A.[ID Verificaiton ] ID_Verificaiton,A.[total business turnover ] tota_business_turnover,A.[Enter Electricity consumer number ] Enter_Electricity_consumer_number,
C.TXN_ID State,(Case When A.[Electricity board company]='' Then 0 Else D.TXN_ID End) Electricity_board_company,1 UserId,Getdate() LastModifiedDate,
'' Filenametwo,'' filepathtwo,'' Filenamethree,'' filepaththree,E.TXN_ID constitution, F.txn_id	Industry,G.txn_id sub_industry,
A.[Business premises owned / rented (If rented then Rent P#M#)] Business_premises,A.[Experience of current business] Experience_business,
A.[Previous Experience] previous_experience,A.[Total Business] Total_business,A.[Total Employees] total_employees,
A.[Suppliers reference name] Suppliers_reference_name,A.[Monthly turnerover] monthly_turnerover,A.[Current stock value] current_stock_value,
A.[Client reference name] client_reference_name,A.[Client reference number] Client_reference_number,
A.[Per day footfall] Per_day_footfall,A.[Net Margin %] Net_margin,A.Receipts receipts,A.Rent Rent,A.Salary Salary,A.Other Other_income,
A.[Petrol/ diesel/ travelling/ logisticss] Petrol_diesel,A.Other Other,A.[Net Income] Net_Income,A.[PD Comments] PD_Comment,A.Population Population,
A.[Latitude *] Latitude,'BU' screen_Flag,A.[Suppliers reference number] Suppliers_reference_number,Null docName,Null url,Null json_string,'Migration' Remarks
--,(Case When ISDATE(A.[Comment Date])=0 Then Null Else A.[Comment Date] End) Commentdate 
From [EELPD_business_20241227$] A 
Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join MAST_DRONGKHANG_MASTER_INFO(Nolock) C On A.State=C.API_CODE
Left join Mast_Electricity_Board_Company(Nolock) D On A.[Electricity board company]=D.ElectrictyboardName COLLATE database_default
Left Join MAST_CONSTITUTIONS_INFO(Nolock) E On A.[Constitution Code]=E.API_CODE
Left Join Mast_Sector_info(Nolock) F On A.[Industry Code]=F.API_CODE
Left Join Mast_SubSector_info(Nolock) G On A.[Sub - Industry Code]=G.API_CODE
Left Join MAST_NATURE_OF_BUSINESS_INFO(Nolock) H On  A.[Nature Of Business]=H.API_CODE


--Insert Into Mast_BankEEL_PDSavingBusiness
(
	PotentialNo,Narture_of_business,Servide_Hours_per_day,Purchase_bills_availability,Slack,work_conducted,
	gross_margin,Enter_company_name,Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,
	State,Electricity_board_company,UserId,LastModifiedDate,Filenametwo,filepathtwo,Filenamethree,filepaththree,constitution,
	Industry,sub_industry,Business_premises,Experience_business,previous_experience,Total_business,total_employees,
	Suppliers_reference_name,monthly_turnerover,current_stock_value,client_reference_name,Client_reference_number,
	Per_day_footfall,Net_margin,receipts,Rent,Salary,Other_income,Petrol_diesel,Other,Net_Income,PD_Comment,Population,Latitude,
	screen_Flag,Suppliers_reference_number,docName,url,json_string,Remarks--,Commentdate
)
Select B.LeadId PotentialNo,H.TXN_ID Narture_of_business
,A.[Service Hours Per day] Servide_Hours_per_day,A.[Purchase Bills Availability] Purchase_bills_availability,
A.[Slack or lean period of business] Slack,A.[Work conducted is with material or only basis service] work_conducted,
A.[Gross Margin %]	gross_margin,A.[Enter company name ] Enter_company_name,(Case When A.UDAYM_AADHAR='' Then 'S' Else A.UDAYM_AADHAR End) Udyam_aaddhar,
A.[ID Verificaiton ] ID_Verificaiton,A.[total business turnover ] tota_business_turnover,A.[Enter Electricity consumer number ] Enter_Electricity_consumer_number,
C.TXN_ID State
,(Case When A.[Electricity board company]='' Then 0 Else D.TXN_ID End) Electricity_board_company,1 UserId,Getdate() LastModifiedDate,
'' Filenametwo,'' filepathtwo,'' Filenamethree,'' filepaththree,E.TXN_ID constitution, F.txn_id	Industry,G.txn_id sub_industry,
A.[Business premises owned / rented (If rented then Rent P#M#)] Business_premises,A.[Experience of current business] Experience_business,
A.[Previous Experience] previous_experience,A.[Total Business] Total_business,A.[Total Employees] total_employees,
A.[Suppliers reference name] Suppliers_reference_name,A.[Monthly turnerover] monthly_turnerover,A.[Current stock value] current_stock_value,
A.[Client reference name] client_reference_name,A.[Client reference number] Client_reference_number,
A.[Per day footfall] Per_day_footfall,A.[Net Margin %] Net_margin,A.Receipts receipts,A.Rent Rent,A.Salary Salary,A.Other Other_income,
A.[Petrol/ diesel/ travelling/ logisticss] Petrol_diesel,A.Other Other,A.[Net Income] Net_Income,A.[PD Comments] PD_Comment,A.Population Population,
A.[Latitude *] Latitude,'AG' screen_Flag,A.[Suppliers reference number] Suppliers_reference_number,Null docName,Null url,Null json_string,'Migration' Remarks
--,(Case When ISDATE(A.[Comment Date])=0 Then Null Else A.[Comment Date] End) Commentdate 
From [EELPD_Agriculture_20241227$] A Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join MAST_DRONGKHANG_MASTER_INFO(Nolock) C On A.State=C.API_CODE
Left join Mast_Electricity_Board_Company(Nolock) D On A.[Electricity board company]=D.ElectrictyboardName COLLATE database_default
Left Join MAST_CONSTITUTIONS_INFO(Nolock) E On A.[Constitution Code]=E.API_CODE
Left Join Mast_Sector_info(Nolock) F On A.[Industry Code]=F.API_CODE
Left Join Mast_SubSector_info(Nolock) G On A.[Sub - Industry Code]=G.API_CODE
Left Join MAST_NATURE_OF_BUSINESS_INFO(Nolock) H On  A.[Nature Of Business]=H.API_CODE


Insert Into Mast_BankEEL_PDSavingBusiness
(
	PotentialNo,Narture_of_business,Servide_Hours_per_day,Purchase_bills_availability,Slack,work_conducted,
	gross_margin,Enter_company_name,Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,
	State,Electricity_board_company,UserId,LastModifiedDate,Filenametwo,filepathtwo,Filenamethree,filepaththree,constitution,
	Industry,sub_industry,Business_premises,Experience_business,previous_experience,Total_business,total_employees,
	Suppliers_reference_name,monthly_turnerover,current_stock_value,client_reference_name,Client_reference_number,
	Per_day_footfall,Net_margin,receipts,Rent,Salary,Other_income,Petrol_diesel,Other,Net_Income,PD_Comment,Population,Latitude,
	screen_Flag,Suppliers_reference_number,docName,url,json_string,Remarks--,Commentdate
)
Select B.LeadId PotentialNo,H.TXN_ID Narture_of_business
,A.[Service Hours Per day] Servide_Hours_per_day,A.[Purchase Bills Availability] Purchase_bills_availability,
A.[Slack or lean period of business] Slack,A.[Work conducted is with material or only basis service] work_conducted,
A.[Gross Margin %]	gross_margin,A.[Enter company name ] Enter_company_name
,(Case When A.UDAYM_AADHAR='' Then 'S' Else A.UDAYM_AADHAR End) Udyam_aaddhar,
A.[ID Verificaiton ] ID_Verificaiton,A.[total business turnover ] tota_business_turnover,A.[Enter Electricity consumer number ] Enter_Electricity_consumer_number,
C.TXN_ID State
,(Case When A.[Electricity board company]='' Then 0 Else D.TXN_ID End) Electricity_board_company
, 1 UserId, Getdate() LastModifiedDate,
'' Filenametwo,'' filepathtwo,'' Filenamethree,'' filepaththree,E.TXN_ID constitution, F.txn_id	Industry,G.txn_id sub_industry,
A.[Business premises owned / rented (If rented then Rent P#M#)] Business_premises,A.[Experience of current business] Experience_business,
A.[Previous Experience] previous_experience,A.[Total Business] Total_business,A.[Total Employees] total_employees,
A.[Suppliers reference name] Suppliers_reference_name,A.[Monthly turnerover] monthly_turnerover,A.[Current stock value] current_stock_value,
A.[Client reference name] client_reference_name,A.[Client reference number] Client_reference_number,
A.[Per day footfall] Per_day_footfall,A.[Net Margin %] Net_margin,A.Receipts receipts,A.Rent Rent,A.Salary Salary,A.Other Other_income,
A.[Petrol/ diesel/ travelling/ logisticss] Petrol_diesel,A.Other Other,A.[Net Income] Net_Income,A.[PD Comments] PD_Comment,A.Population Population,
A.[Latitude *] Latitude,'SP' screen_Flag,A.[Suppliers reference number] Suppliers_reference_number,Null docName,Null url,Null json_string,'Migration' Remarks
--,(Case When ISDATE(A.[Comment Date])=0 Then Null Else A.[Comment Date] End) Commentdate 
From [EELPD_SelfEmployedProfessional_20241227$] A Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join MAST_DRONGKHANG_MASTER_INFO(Nolock) C On A.State=C.API_CODE
Left join Mast_Electricity_Board_Company(Nolock) D On A.[Electricity board company]=D.ElectrictyboardName COLLATE database_default
Left Join MAST_CONSTITUTIONS_INFO(Nolock) E On A.[Constitution Code]=E.API_CODE
Left Join Mast_Sector_info(Nolock) F On A.[Industry Code]=F.API_CODE
Left Join Mast_SubSector_info(Nolock) G On A.[Sub - Industry Code]=G.API_CODE
Left Join MAST_NATURE_OF_BUSINESS_INFO(Nolock) H On  A.[Nature Of Business]=H.API_CODE



Insert Into Mast_BankEEL_PDSavingBusiness
(
	PotentialNo,Narture_of_business,Servide_Hours_per_day,Purchase_bills_availability,Slack,work_conducted,
	gross_margin,Enter_company_name,Udyam_aaddhar,ID_Verificaiton,tota_business_turnover,Enter_Electricity_consumer_number,
	State,Electricity_board_company,UserId,LastModifiedDate,Filenametwo,filepathtwo,Filenamethree,filepaththree,constitution,
	Industry,sub_industry,Business_premises,Experience_business,previous_experience,Total_business,total_employees,
	Suppliers_reference_name,monthly_turnerover,current_stock_value,client_reference_name,Client_reference_number,
	Per_day_footfall,Net_margin,receipts,Rent,Salary,Other_income,Petrol_diesel,Other,Net_Income,PD_Comment,Population,Latitude,
	screen_Flag,Suppliers_reference_number,docName,url,json_string,Remarks--,Commentdate
)
Select B.LeadId PotentialNo,H.TXN_ID Narture_of_business
, Null Servide_Hours_per_day,Null Purchase_bills_availability, Null Slack,Null work_conducted
, Null gross_margin,A.[Enter company name ] Enter_company_name,'S' Udyam_aaddhar
, Null ID_Verificaiton,Null tota_business_turnover,A.[Enter Electricity consumer number] Enter_Electricity_consumer_number
, C.TXN_ID State
, (Case When A.[Electricity board company ]='' Then 0 Else D.TXN_ID End) Electricity_board_company
, 1 UserId,Getdate() LastModifiedDate,
'' Filenametwo,'' filepathtwo,'' Filenamethree,'' filepaththree,E.TXN_ID constitution, F.txn_id	Industry,G.txn_id sub_industry,
Null Business_premises,Null Experience_business,
Null previous_experience,Null Total_business,Null total_employees,
Null Suppliers_reference_name,Null monthly_turnerover,Null current_stock_value,
Null client_reference_name,Null Client_reference_number,
Null Per_day_footfall,Null Net_margin,Null receipts,Null Rent,Null Salary,Null Other_income,
Null Petrol_diesel,Null Other,A.[Net Income] Net_Income,A.[PD Comments] PD_Comment,A.Population Population,
A.[Latitude *] Latitude,'SA' screen_Flag,Null Suppliers_reference_number,Null docName,Null url,Null json_string,'Migration' Remarks
--,(Case When ISDATE(A.[Comment Date])=0 Then Null Else A.[Comment Date] End) Commentdate 
From [EELPD_B_S&C_S$_20241227] A Join LeadInfo(Nolock) B On A.[Lead Id]=B.OldLeadId
Left Join MAST_DRONGKHANG_MASTER_INFO(Nolock) C On A.State=C.API_CODE
Left join Mast_Electricity_Board_Company(Nolock) D On A.[Electricity board company ]=D.ElectrictyboardName COLLATE database_default
Left Join MAST_CONSTITUTIONS_INFO(Nolock) E On A.constitution=E.API_CODE
Left Join Mast_Sector_info(Nolock) F On A.[Industry Code]=F.API_CODE
Left Join Mast_SubSector_info(Nolock) G On A.[Sub - Industry Code]=G.API_CODE
Left Join MAST_NATURE_OF_BUSINESS_INFO(Nolock) H On  A.[Nature Of Business]=H.API_CODE

------------------------------------------------------------------========================================================================

suse EFL_Live ;

Select * From Sys.databases Where name like '%AFPL%' --192.168.1.59
AFPL_DEV	14
AFPL_LOS2	39


EFL_Migration		36
EFL_Live			57
EFL_Treasury		59
EFL_Treasury_Uat	64
EFL_Uat				66
EFL_Migration_21012025	61
EFL_Migration_22012025	65

Select * From Sys.databases --192.168.1.25 sa #Jayam@123
EFL_Test	7
EFL_Live_16112024	8


--Server ip: 192.168.1.59,2019
--find the DB name: EFL_Live_29052025
EFL_Live_29052025	27
Pre_Live_EFL_2		29


Select * From sys.databases 

SP:Completed	.Net SqlClient Data Provider
0X000000000400000038005B005500530050005F0043004F004C004C00410054004500520041004C0053005F004100440044005F004D00410053005400450052
3872	
57	EFL_Live	10692713	1	JYM-HYD-SYS233			sqldev	0XEBE71DA1A9E96043817A12B9C560F6CA			
1	1671677003	USP_COLLATERALS_ADD_MASTER	8272 - P	0	58	192.168.1.59	sqldev	57	2024-11-15 12:11:16.167	
exec [USP_COLLATERALS_ADD_MASTER] @Flag='CWPPF', @Lead_Id='', @COLLATERAL_CODE=''		0	11	2024-11-15 12:11:16.177	6	s

--FTP Login
Host name: eflsftp2024.jayamvc@eflsftp2024.blob.core.windows.net
User Name: jayamvc
Password: Cdxs7PrqAeCj6ofbPxE49o9MUpgeK+Sd


----================================

Select * From sys.procedures order by Modify_Date Desc ;

Select * From Mast_LoanCategory_Info

Exec Usp_Facility_Create_Api_validations 1139, '99', null
Exec Usp_Deals_Create_Api_validations 1139, '99', null


USP_COLLATERAL_CREATE_API_VALIDATIONS
USP_COLLATERAL_CREATE_API
USP_COLLATERAL_CREATE_API_PROCESS

USP_COLLATERAL_CREATE_API_VALIDATIONS

select * From TXN_API_COLLATERAL_CREATE_JSON_LOG
select * From TXN_API_COLLATERAL_CREATE_JSON_HEADER
select * From TXN_API_COLLATERAL_CREATE_JSON_DETAILS
select * From TXN_API_COLLATERAL_CREATE_JSON_OWNERSHIP
Select LOG_TXNID , REQ_TYPE, MSG_ID, REQ_SYSTEM, USERID From TXN_API_COLLATERAL_CREATE_JSON_HEADER order by LOG_TXNID Desc

SELECT COLLATERAL_TYPE, * From TXN_API_COLLATERAL_CREATE_JSON_DETAILS order by TXN_ID Desc ;
TXN_API_COLLATERAL_CREATE_JSON_DETAILS
select * From TXN_API_COLLATERAL_CREATE_JSON_OWNERSHIP order by TXN_ID Desc 

Select * From Txn_CollInsurance_Details

Select * From MAST_API_COLLATERAL_TYPES
Select * From MAST_PROPERTY_TYPE_INFO

Select * From MASTER_SECURITY_OFFERED_INFO

  Select * From MAST_CGH_MASTR_INFO	--Country
  Select * From MAST_DRONGKHANG_MASTER_INFO --State
  Select * From MAST_GEWOG_MASTER_INFO	--city or district

-----------------------------

Select * From MAST_API_COLLATERAL_TYPES

SELECT @LAND_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='LB';
SELECT @VEHICLE_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='VPM';
SELECT @FD_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='FD';

SELECT @STOCK_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='ST';
SELECT @SHARES_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='SH';
SELECT @PPF_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='PPF';
SELECT @OTHERS_API_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='OTH';
SELECT @BG_ID=ID FROM MAST_API_COLLATERAL_TYPES(NOLOCK) WHERE API_ID='BG';
	

USP_COLLATERAL_CREATE_API_PROCESS
--Insert into MAST_API_COLLATERAL_TYPES (ID, API_ID, COLL_TYPE) Values ('128', 'IN', 'Insurance') ;
Select * From sys.tables Where name like '%COLLATERAL%'
--Select * From Mast_Collateral_Sub_Tye_Info
--Begin Tran
--Insert into Mast_Collateral_Sub_Tye_Info ( Coll_Type_API_Code , 	Coll_Sub_Type_API_Code, 	Coll_Sub_Type_Name, 	Created_by, 	Created_On)
--Values (128, 	129, 	'Insurence', 	1, 	getdate() ) ;
--Commit Tran/RollBack Tran

USP_COLLATERAL_CREATE_API_VALIDATIONS
		--IF(@COLLATERAL_TYPE = '128')
		--BEGIN
		-- set @COLLATERAL_SUB_TYPE= @COLLATERAL_TYPE
		-- If(isnull(@FIELD1, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field1 -Name Of Life Insured should not be empty;'
		-- If(isnull(@FIELD2, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field2 -Insurance company should not be empty;'
		-- If(isnull(@FIELD3, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field3 -Policy No should not be empty;'
		-- If(isnull(@FIELD4, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field4 -Policy Start date should not be empty;'
		-- If(ISDATE(@FIELD4) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field10 -Policy Start date Must be valid date;'
		-- If(isnull(@FIELD5, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field5 -Policy End date should not be empty;'
 --		 If(ISDATE(@FIELD5) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field10 -Policy End date Must be valid date;'
		-- If(isnull(@FIELD6, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field6 -surrender Amt should not be empty;'
 --		 If(ISNUMERIC(@FIELD6) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field4 -surrender Amt Must be Numeric;'
		-- If(isnull(@FIELD7, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field7 -Premium Amt should not be empty;'
		-- If(ISNUMERIC(@FIELD7) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field4 -Premium Amt Must be Numeric;'
		-- If(isnull(@FIELD8, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field8 -Frequency of payment should not be empty;'
 --		 If(ISNUMERIC(@FIELD8) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field8 -Frequency of payment Must be Numeric;'
		-- If(isnull(@FIELD9, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field9 -Sum assured not be empty;'
		-- If(ISNUMERIC(@FIELD9) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field4 -Sum assured Must be Numeric;'
		-- If(isnull(@FIELD10, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field10 -Policy received date should not be empty;'
		-- If(ISDATE(@FIELD10) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field10 -Policy received date Must be valid date;'
		-- If(isnull(@FIELD11, '')='') SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field11 -Policy released date should not be empty;'
 --		 If(ISDATE(@FIELD11) = 0) SET @ERROR_MESSAGE = @ERROR_MESSAGE + +'#/request/data/collateralDetails/field10 -Policy received date Must be valid date;'
		--END
USP_COLLATERAL_CREATE_API_PROCESS
	--ELSE IF(@COLLATERAL_TYPE=@IN_ID)-----Insurence 128
	--BEGIN 
		
	--DECLARE @CIFS128 VARCHAR(MAX), @CO_OWNERS128 INT, @TXN_CUSTS128 INT
	
	--select @CIFS128 = CIF from TXN_API_COLLATERAL_CREATE_JSON_OWNERSHIP(nolock) where LOG_TXNID=@LOG_TXNID

	--select @CO_OWNERS128 = Max(mem.PotentialID), @TXN_IDs=ac.TXN_ID from Mast_Account_Info(nolock) ac 
	--join Mast_Management_Info (nolock) mem on mem.Customer_Id=ac.TXN_ID
	--where ac.CIF=@CIFS127
	--group by ac.TXN_ID

	--select @TXN_CUSTS128 = Customer_Id from Mast_Management_Info(nolock) where PotentialID=@CO_OWNERS127 and Relationship='Borrower'

	--EXEC Usp_Get_UGRO_Collateral_Id @MSG = @COL_CODE_GENERATE OUTPUT, @Collateral_Type='IN'
 
	--INSERT INTO Txn_CollInsurance_Details
	--		( Deal_id, Lead_ID, Coll_ID, MMI_Name, MMI_ID
	--		, Life , Company, Policy_No, Policy_st_date, End_Date, Surrender_Amt, Premium_Amt
	--		, Frequency, Sum_Assured, Policy_Receivedate, Policy_Releasedate
	--		, userid, Modify_date
	--		)
	-- SELECT NUll, @CO_OWNERS128, @COL_CODE_GENERATE , NUll, @TXN_CUSTS128 
	--		, FIELD1 , FIELD2 , FIELD3, FIELD4, FIELD5, FIELD6, FIELD7, FIELD8, FIELD9, FIELD10, FIELD11
	--		, 1, getdate()
	-- FROM TXN_API_COLLATERAL_CREATE_JSON_DETAILS(NOLOCK) 
	-- WHERE LOG_TXNID=@LOG_TXNID
	
	--END
	-------------======================================
	--Profiler Reads

	--Submition
declare @p17 varchar(100)
set @p17='Saved Successfully Collateral Id is 131'
exec USP_COLLATERALS_ADD_MASTER @User_Id=712, @FLAG='IN', @SO_Land_Building=NULL, @SO_Registered_Owner=NULL, @SO_CID_No=NULL, @SO_Loacation=NULL, @SO_Thromde_Gewog=NULL, @SO_Toatal_Area=NULL, @SO_Mortgage_Area=NULL, @SO_Building_Description=NULL, @SO_Thram_No=NULL, @SO_Plat_No=NULL, @SO_Rate=NULL, @SO_Value=NULL, @SO_Type_Of_Security_ID=NULL, @COLLATERAL_CODE='', @MSG=@p17 output, @VPM_Vehicle_Plant_machinary=NULL, @VPM_Registration_No=NULL, @VPM_Registered_Owner=NULL, @VPM_Manufacturer=NULL, @VPM_Present_Value=NULL, @SH_Shares_of_Certification_No=NULL, @SH_Name_Of_the_Com=NULL, @SH_No_of_Shares=NULL, @SH_Face_Value=NULL, @SH_Market_Value=NULL, @SH_Document_Name=NULL, @SH_Document_url=NULL, @FD_Ac_No=NULL, @FD_Name_of_the_Bank=NULL, @FD_Value=NULL, @FD_Document_Name=NULL, @FD_Document_url=NULL, @STO_Type_of_Stock_Id=NULL, @STO_Type_of_Stock_Name=NULL, @STO_Value=NULL, @STO_Location_of_Stock_Id=NULL, @STO_Location_of_Stock_Name=NULL, @STO_Document_Name=NULL, @STO_Document_url=NULL, @PPF_Annuity_AC_No=NULL, @PPF_Name_of_the_Com=NULL, @PPF_Value=NULL, @PPF_Document_Name=NULL, @PPF_Document_Url=NULL, @MAIN_FLAG='I', @SO_Document_Name=NULL, @SO_Document_Path=NULL, @SO_Margin=NULL, @SO_Net_Value=NULL, @SO_Pledge_Amount=NULL, @SO_Type_Of_Charge_Id=NULL, @SO_Security_Flag_Id=NULL, @SO_Status_Id=NULL, @VPM_Pledge_Amount=NULL, @VPM_Type_Of_Charge_Id=NULL, @VPM_Security_Flag_Id=NULL, @VPM_Status_Id=NULL, @SH_Margin=NULL, @SH_Net_Value=NULL, @SH_Pledge_Amount=NULL, @SH_Type_Of_Charge_Id=NULL, @SH_Security_Flag_Id=NULL, @SH_Status_Id=NULL, @FD_Margin=NULL, @FD_Net_Value=NULL, @FD_Pledge_Amount=NULL, @FD_Type_Of_Charge_Id=NULL, @FD_Security_Flag_Id=NULL, @FD_Status_Id=NULL, @STO_Margin=NULL, @STO_Net_Value=NULL, @STO_Pledge_Amount=NULL, @STO_Type_Of_Charge_Id=NULL, @STO_Security_Flag_Id=NULL, @STO_Status_Id=NULL, @PPF_Margin=NULL, @PPF_Net_Value=NULL, @PPF_Pledge_Amount=NULL, @PPF_Type_Of_Charge_Id=NULL, @PPF_Security_Flag_Id=NULL, @PPF_Status_Id=NULL, @SO_CID_Nof_Joint_Owner=NULL, @SO_Insurace_Policy_Number=NULL, @VPM_ID_Cardof_Reg_Owner=NULL, @VPM_Insurence_Policy_Number=NULL, @OTH_Type_Of_Security=NULL, @OTH_Status=NULL, @OTH_Owner=NULL, @OTH_Identification_No=NULL, @OTH_Name=NULL, @OTH_CID_No=NULL, @OTH_Name_of_the_Organization=NULL, @OTH_Letter_No=NULL, @OTH_Letter_Date=NULL, @OTH_Name_ofthe_Othauthor_Signature=NULL, @OTH_IDC=NULL, @OTH_Other_Expences=NULL, @OTH_Work_OrderNo=NULL, @OTH_Date=NULL, @OTH_Department=NULL, @OTH_Validity=NULL, @OTH_Type_of_Charge=NULL, @OTH_Value=NULL, @OTH_Security_Flag=NULL, @OTH_Document_Name=NULL, @OTH_Document_Url=NULL, @SO_CustomerId=NULL, @VPM_CustomerId='4', @SH_CustomerId=NULL, @FD_CustomerId=NULL, @STO_CustomerId=NULL, @PPF_CustomerId=NULL, @SO_OwnerShiptype=NULL, @SO_Loacation_Id=NULL, @VPM_Type_of_Security=NULL, @STO_Insurence_Policy_number=NULL, @SO_Latitude=NULL, @SO_Longitude=NULL, @SO_CID_of_Co_Owner2=NULL, @SO_RateType=NULL, @OTH_IDC_LTV=NULL, @OTH_IDC_Value=NULL, @OTH_Other_Expences_LTV=NULL, @OTH_Other_Expences_value=NULL, @OTH_Furniture_And_Fixture=NULL, @OTH_Eligibility=NULL, @FD_Maturity_Date=NULL, @SO_Expiry_Date=NULL, @VPM_Expiry_Date=NULL, @ST_Expiry_Date=NULL, @COLLATERAL_FOR='LOAN', @vpm_cersaiasset=NULL, @vpm_dateofinvoice=NULL, @vpm_machineserialno=NULL, @vpm_modelno=NULL, @vpm_onvoicetype=NULL, @vpm_make=NULL, @vpm_model=NULL, @vpm_marginmoney=NULL, @vpm_discount=NULL, @vpm_invoiceamount=NULL, @vpm_Multipleassets=NULL, @vpm_purchasecost=NULL, @vpm_Imported_Machinery_Conversion_into_INR=NULL, @SO_Property_Type=NULL, @SO_Property_Address=NULL, @SO_Buildar_Name=NULL, @SO_Moratage_Type=NULL, @SO_Year_Of_Construction=NULL, @SO_Area=NULL, @SO_Valuation_Date=NULL, @SO_Agency_Name=NULL, @SO_Property_Insurance=NULL, @SO_Agent_Name=NULL, @Agency_Id_LB=NULL, @Agent_Id_LB=NULL, @Valuation_Date_LB=NULL, @Valuation_Amount_LB=NULL, @Agency_Id_VPM=NULL, @Agent_Id_VPM=NULL, @Valuation_Date_VPM=NULL, @Valuation_Amount_VPM=NULL, @vpm_old_or_new=NULL, @SO_AddressLine_1=NULL, @SO_AddressLine_2=NULL, @SO_AddressLine_3=NULL, @SO_CERSAI_NO=NULL, @SO_CERSAI_DATE=NULL, @VPM_CERSAI_NO=NULL, @VPM_CERSAI_DATE=NULL, @SH_CERSAI_NO=NULL, @SH_CERSAI_DATE=NULL, @STO_CERSAI_NO=NULL, @STO_CERSAI_DATE=NULL, @FD_CERSAI_NO=NULL, @FD_CERSAI_DATE=NULL, @PPF_CERSAI_NO=NULL, @PPF_CERSAI_DATE=NULL, @OTH_CERSAI_NO=NULL, @OTH_CERSAI_DATE=NULL, @BG_CODE=NULL, @BG_IFSC_CODE=NULL, @BG_BRANCH_NAME=NULL, @BG_BANK_NAME=NULL, @BG_BENEFICIARY_NAME=NULL, @BG_PURPOSE=NULL, @BG_VALUE=NULL, @BG_DATEOFISSUES=NULL, @BG_DATEOFCONFIMATION=NULL, @BG_VALIDATEMONTHS=NULL, @BG_EXPIRY_DATE=NULL, @BG_DATE_OF_RENEWAL=NULL, @BG_TYOFCHARGES=NULL, @BG_CustomerId=NULL, @MGN_ID=NULL, @Mfg_Year=NULL, @Proposed=NULL, @Life='RaJu', @Company='LIC', @Policy_No='LIC123456', @Policy_st_date='2024-11-15 00:00:00', @End_Date='2030-11-22 00:00:00', @Surrender_Amt='15', @Premium_Amt='10500', @Frequency='7', @Sum_Assured='100000', @Policy_Receivedate='2024-11-24 00:00:00', @Policy_Releasedate='2022-11-25 00:00:00', @Deal_Id=0, @Lead_Id=21, @MMI_ID=4, @Total_value_of_Machines=NULL, @Name_of_Life_insured=NULL, @Property_Classification=NULL, @Property_Mortgage_Classification=NULL, @Age_of_property=NULL, @Built_up_area=NULL, @Built_up_value=NULL, @Total_Market_value=NULL, @Land_Value=NULL, @Distance_from_EFL_Core_branch=NULL, @Market_value_as_per_valuer=NULL, @PTODate=NULL
select @p17


 EXEC Usp_Get_UGRO_Collateral_Id @MSG=@COL_CODE_GENERATE OUTPUT, @Collateral_Type='SI'

	 Select * From Txn_CollInsurance_Details order by txn_id Desc ;


--View
exec [USP_COLLATERALS_ADD_MASTER] @Flag='INSU', @MMI_ID='4'

----=================================20241116
USe EFL_Live

exec USP_COLLATERAL_DEDUP_API @FLAG='I', @REQ_TYPE='COLLETRALDEDUPE', @MSG_ID='1234567', @REQ_SYSTEM='UGROLOS', @USERID='12345', @COLLATERAL_TYPE='128', @FIELD_1='137', @FIELD_2='', @FIELD_3='', @FIELD_4='', @FIELD_5='', @FIELD_6='', @FIELD_7='', @FIELD_8='', @FIELD_9='', @FIELD_10='', @JSON_Request='{"request":{"header":{"reqType":"COLLETRALDEDUPE", "msgID":"1234567", "reqSystem":"UGROLOS", "userId":"12345"}, "data":{"collateralDetails":{"field1":"67", "field10":"", "collateralType":"128", "field7":"", "field6":"", "field9":"", "field8":"", "field3":"", "field2":"", "field5":"", "field4":""}}}}' ;

exec USP_COLLATERAL_DEDUP_API @FLAG='I', @REQ_TYPE='COLLETRALDEDUPE', @MSG_ID='1234567', @REQ_SYSTEM='UGROLOS', @USERID='12345', @COLLATERAL_TYPE='128', @FIELD_1='137', @FIELD_2='', @FIELD_3='', @FIELD_4='', @FIELD_5='', @FIELD_6='', @FIELD_7='', @FIELD_8='', @FIELD_9='', @FIELD_10='', @JSON_Request='{"request":{"header":{"reqType":"COLLETRALDEDUPE", "msgID":"1234567", "reqSystem":"UGROLOS", "userId":"12345"}, "data":{"collateralDetails":{"field1":"137", "field10":"", "collateralType":"128", "field7":"", "field6":"", "field9":"", "field8":"", "field3":"", "field2":"", "field5":"", "field4":""}}}}'

exec [USP_COLLATERALS_ADD_MASTER] @Flag='VSO', @CustomerId='0$111'


--========================================================

exec USP_COLLATERAL_CREATE_API 
@FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO=137, @COLLATERAL_SUB_TYPE='129', @NEXT_DEPRECIATION_DATE=NULL, @COLLATERAL_DESC='insurence', @DEPRECIATION_PRCNT=NULL, @DDUP_ID='66', @BRANCH_CODE='1002', @DEPRECIATION_FREQ=NULL, @COLLATERAL_TYPE='128', @NEXT_VALUATION_DATE=NULL, @FIELD1='Venkat', @FIELD2='General 
Ins', @FIELD3='1611202401', @FIELD4='15-Mar-2022', @FIELD5='15-Mar-2025', @FIELD6='1500000', @FIELD7='50000', @FIELD8='12', @FIELD9='15000000', @FIELD10='20-Mar-2025', @FIELD11='25-Mar-2025', @FIELD12=NULL, @FIELD13=NULL, @FIELD14=NULL, @FIELD15=NULL, @FIELD16=NULL, @FIELD17=NULL, @FIELD18=NULL, @FIELD19=NULL, @FIELD20=NULL, @FIELD21=NULL, @FIELD22=NULL, @FIELD23=NULL, @FIELD24=NULL, @FIELD25=NULL, @FIELD26=NULL, @FIELD27=NULL, @FIELD28=NULL, @FIELD29=NULL, @FIELD30=NULL, @FIELD31=NULL, @FIELD32=NULL, @FIELD33=NULL, @FIELD34=NULL, @FIELD35=NULL, @FIELD36=NULL, @FIELD37=NULL, @FIELD38=NULL, @FIELD39=NULL, @FIELD40=NULL, @FIELD41=NULL, @FIELD42=NULL, @FIELD43=NULL, @FIELD44=NULL, @FIELD45=NULL, @FIELD46=NULL, @FIELD47=NULL, @FIELD48=NULL, @FIELD49=NULL, @FIELD50=NULL, @REMARKS=NULL, @OWNERSHIP_TYPE='Individual|', @CIF='032820230228122255|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|', @JSON_Request='{"request":{"header":{"reqType":"COLLETRAL", "msgID":"12345678", "reqSystem":"UGROLOS", "userId":"123456"}, "data":{"collateralDetails":{"collateralRefNo":null, "collateralSubType":"129", "nextDepreciationDate":null, "collateralDesc":null, "depreciationPrcnt":null, "ddupid":"43", "branchCode":"1002", "depreciationFreq":null, "collateralType":"128", "nextValuationDate":null, "ownershipDtls":[{"ownershipType":"Individual", "cif":"032820230228122255", "ownershipToDate":"30-OCT-2030", "ownershipStatus":"CURR", "ownershipFromDate":"30-OCT-2020", "percentageOwned":"100"}], "field1":"Venkat", "field2":"General 
Ins", "field3":"1611202401", "field4":"15-Mar-2022", "field5":"15-Mar-2025", "field6":"1500000", "field7":"50000", "field8":"12", "field9":"15000000", "field10":"20-Mar-2025", "field11":"25-Mar-2025", "field12":null, "field13":null, "field14":null, "field15":null, "field16":null, "field17":null, "field18":null, "field19":null, "field20":null, "field21":null, "field22":null, "field23":null, "field24":null, "field25":null, "field26":null, "field27":null, "field28":null, "field29":null, "field30":null, "field31":null, "field32":null, "field33":null, "field34":null, "field35":null, "field36":null, "field37":null, "field38":null, "field39":null, "field40":null, "field41":null, "field42":null, "field43":null, "field44":null, "field45":null, "field46":null, "field47":null, "field48":null, "field49":null, "field50":null, "remarks":null, "field51":null, "field52":null, "field53":null, "field54":null, "field55":null, "field56":null}}}}', @field51=NULL, @field52=NULL, @field53=NULL, @field54=NULL, @field55=NULL, @field56=NULL ;

EXEC dbo.USP_COLLATERAL_CREATE_API_VALIDATIONS @LOG_TXNID = @LOG_TXNID, @ERROR_CODE = @ERROR_CODE OUTPUT, @ERROR_MESSAGE = @ERROR_MESSAGE OUTPUT ;

EXEC DBO.USP_COLLATERAL_CREATE_API_PROCESS @LOG_TXNID=@LOG_TXNID, @Collateral_Code=@Collateral_Code OUTPUT

Select * From TXN_API_COLLATERAL_CREATE_JSON_LOG order by TXN_ID desc

 Declare @Collateral_Code Varchar(500)=Null, @LOG_TXNID int = 94
EXEC DBO.USP_COLLATERAL_CREATE_API_PROCESS @LOG_TXNID=@LOG_TXNID, @Collateral_Code=@Collateral_Code OUTPUT

------=================================

exec [USP_SUB_MODAL_INFO] @FlterText='%%%', @FLAG='C', @Type='IN '

exec [USP_COLLATERALS_ADD_MASTER] @Flag='INSU', @MMI_ID=''

exec [USP_COLLATERALS_ADD_MASTER] @Flag='INSU', @MMI_ID='157' ;

exec [USP_COLLATERALS_ADD_MASTER] @Flag='INSU', @MMI_ID='157' ;

------=================================
Emailid -Type

GSTNO -Type

UdaymAadhar -Type

sp - USP_GET_CUSTOMER_INFORMATION_QUERY_API

------=================================


	FROM Mast_Scheme_Details(NOLOCK) A
	JOIN MAST_LEAD_INFO(NOLOCK) Lead ON A.PotentialNo = Lead.LEAD_ID
	JOIN Mast_ac
	JOIN mast_LoanProduct_info(NOLOCK) P ON A.PRODUCT = P.Mlp_id

		FROM Mast_Scheme_Details(NOLOCK) A
	JOIN Mast_Management_Info(NOLOCK) B ON A.PotentialNo = B.PotentialID
	JOIN Mast_Account_Info(NOLOCK) C ON B.Customer_Id = C.TXN_ID

	Select * From Mast_Scheme_Details
	Select * From MAST_LEAD_INFO
	Select * From mast_LoanProduct_info
	Select * From Mast_Account_Info
	Select * From Mast_Management_Info
	

		Select MCI.CIF AS CIFID, MCI.PanNo AS PAN, isnull(MCI.EMAIL_ID, MCI.RICB_CON_Email_Address) AS EMAILID, MCI.DOB AS DOB, MCI.AADHAR AS AADHARNO, '' AS FATHERNAME
		, '' AS ZIPCODE, MCI.COMMUNICATION_ADDRESS AS Address, '' AS DISTRICT, '' AS STATE, '' AS GENDER, '' AS APPLICATIONCREATIONDATE, '' AS DATAREFRESHDATE
		, '' AS latitude, '' AS longitude, '' AS USERNAME, '' AS VERTICAL
		, *
		From Mast_Account_Info MCI

		exec Usp_Institution_Details @CUSTOMER_ID='187', @FLAG='FD'
		exec [Usp_Institution_Details] @LEAD_ID=187, @CUSTOMER_ID=187, @FLAG='DV '
		exec [Usp_Institution_Details] @CUSTOMER_ID='187', @Flag='BAD'
		exec [Usp_Institution_Details] @FLAG='MAI', @CUSTOMER_ID='187', @LEAD_ID=''
		exec Usp_Institution_Details @FLAG='MID', @CUSTOMER_ID='187'

		SELECT Bank_ID, IFSCCode, Bank_Name, Branch, AccountNumber, AccountType, IS_PRIMARY, BRANCH_ADDRESS 
 , convert(decimal(18, 0), MinimumBal)MinimumBal, convert(decimal(18, 0), MaximumBal)MaximumBal
	 , convert(decimal(18, 0), AverageBal)AverageBal, NoOfYearsHeld, ChequeReturns, Remarks 
 FROM Customer_Bank_Details(NOLOCK) WHERE Customer_ID=@CUSTOMER_ID 

		Select *
		FROM Mast_User_Privileges(NOLOCK)MUP
		INNER JOIN EMPLOYEE_INDUCTION_DETAILS (NOLOCK)EID ON EID.EII_EMP_ID=MUP.EII_EMP_ID
		INNER JOIN Mast_Branch_Info(NOLOCK)MBI ON MBI.MBRI_ID=EID.MBRI_ID
		INNER JOIN (SELECT MBRI_ID FROM DAY_CLOSE_DETAILS(NOLOCK) WHERE DCD_FLAG='B')DCD ON DCD.MBRI_ID=MBI.MBRI_ID 
 WHERE MUP.Txn_ID=@USERID

	Select * From Customer_Bank_Details
	Select * From TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO
	Select * From MAST_ADDRESS_TYPE_MASTR_INFO

	Select * From Mast_Account_Info
	Select CUSTOMER_ID, * From TXN_CLIENT_MASTER_DETAILS_OF_FAMILY_MEMBERS_INFO
	Select * From Mast_Address_Info order by TxnID Desc
	Select CUSTOMER_ID, * From TXN_CUSTOMER_KYC_DOCUMENTS_INFO
	Select CUSTOMER_ID, * From Customer_Bank_Details
	Select CUSTOMER_ID, * From TXN_Shareholder_Pattern_Details
	Select , * From Mast_Scheme_FeeChargers_Info
	Select CUSTOMER_ID, * From TXN_CUSTOMER_MISC_DETAILS

	Select CUSTOMER_ID, * From Mast_Account_Info Where name ='core'
	Select CUSTOMER_ID, * From Mast_Address_Info --


	IF (@FLAG = 'ST') -- state auto fill 
		Begin
			SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + DRO_NAME+'/'+CAST(DRO_CODE AS VARCHAR(30)) AS [STATE] 
			FROM MAST_DRONGKHANG_MASTER_INFO(NOLOCK) 
			WHERE (TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR DRO_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%') 
		End 
	ELSE
		 IF @FLAG = 'DT' -- district auto fill 
		Begin
			SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + GEW_NAME AS [DISTRICT] 
			FROM MAST_GEWOG_MASTER_INFO(NOLOCK) 
			WHERE ((TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR GEW_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%')) 
				AND DRO_ID = @MSI_Id 
		End
		
		ELSE IF @FLAG = 'VL' -- village auto fill
		Begin
			SELECT CAST(TXN_ID AS VARCHAR(30)) + '/' + VILLAGE_NAME AS [VILLAGE]
				FROM mast_village_info(NOLOCK) 
				WHERE ((TXN_ID LIKE '%' + ISNULL(@KEY_WORD, '') + '%' OR VILLAGE_NAME LIKE '%' + ISNULL(@KEY_WORD, '') + '%')) 
				AND GEWOG_ID = @MDI_Id 
		End
		Select *
		 FROM Mast_IfscBank_Info(NOLOCK) IFSC 
		 JOIN Mast_Bank_MasternewInfo(NOLOCK) BM ON BM.Txn_ID=IFSC.MBI_Name 
		 WHERE IFSC.IFSCCode LIKE'%'+@Prefix+'%' 

------===============================================

exec [USP_COLLATERALS_ADD_MASTER] @Flag='VSO', @CustomerId='0$132'
Select * From MASTER_SECURITY_OFFERED_INFO Where SO_CODE = 132

SO_CODE
132



exec USP_COLLATERAL_CREATE_API 
@FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO='2024110504', @COLLATERAL_SUB_TYPE='106', @NEXT_DEPRECIATION_DATE='', @COLLATERAL_DESC='PROPERTY_Commercial Property-Shop/Office/Hotel', @DEPRECIATION_PRCNT='', @DDUP_ID='3169', @BRANCH_CODE='743', @DEPRECIATION_FREQ='', @COLLATERAL_TYPE='88', @NEXT_VALUATION_DATE='13-MAR-2027', 

@FIELD1='Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501', 
@FIELD2='Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501', 
@FIELD3='', @FIELD4='', @FIELD5='', @FIELD6='', @FIELD7='21', @FIELD8='', @FIELD9='', @FIELD10='', @FIELD11='', 
@FIELD12='410501', @FIELD13='', 
@FIELD14='18.7354242', @FIELD15='73.9192799', 
@FIELD16='', 
@FIELD17='7028', 
@FIELD18='', @FIELD19='', @FIELD20='', @FIELD21='', @FIELD22='', @FIELD23='', @FIELD24='', @FIELD25='', @FIELD26='', @FIELD27='', @FIELD28='', @FIELD29='', @FIELD30='', 
@FIELD31='', @FIELD32='', @FIELD33='', @FIELD34='', @FIELD35='', @FIELD36='', @FIELD37='', @FIELD38='', @FIELD39='', @FIELD40='', @FIELD41='', @FIELD42='', @FIELD43='', 
@FIELD44='', @FIELD45='', @FIELD46='', @FIELD47='', @FIELD48='', @FIELD49='', @FIELD50='', 
@REMARKS='', @OWNERSHIP_TYPE='Individual|', @CIF='067220230213205825|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|'
, @JSON_Request='{"request":{"header":{"reqType":"COLLETRAL", "msgID":"12345678", "reqSystem":"UGROLOS", "userId":"123456"}, "data":{"collateralDetails":{"collateralRefNo":"2024110504", "collateralSubType":"106", "nextDepreciationDate":"", "collateralDesc":"PROPERTY_Commercial 
Property-Shop/Office/Hotel", "depreciationPrcnt":"", "ddupid":"3169", "branchCode":"743", "depreciationFreq":"", "collateralType":"88", "nextValuationDate":"13-MAR-2027", "ownershipDtls":[{"ownershipType":"Individual", "cif":"067220230213205825", "ownershipToDate":"30-OCT-2030", "ownershipStatus":"CURR", "ownershipFromDate":"30-OCT-2020", "percentageOwned":"100"}], 

"field1":"Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501", 
"field2":"Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501", 
"field3":"", 
"field4":"", 
"field5":"", 
"field6":"", 
"field7":"21", 
"field8":"", "field9":"", "field10":"", "field11":"", "field12":"410501", "field13":"", 
"field14":"18.7354242", "field15":"73.9192799", 
"field16":"", 
"field17":"7028", 
"field18":"", "field19":"", "field20":"", "field21":"", "field22":"", "field23":"", "field24":"", "field25":"", "field26":"", "field27":"", "field28":"", "field29":""
, "field30":"", "field31":"", "field32":"", "field33":"", "field34":"", "field35":"", "field36":"", "field37":"", "field38":"", "field39":"", "field40":"", "field41":""
, "field42":"", "field43":"", "field44":"", "field45":"", "field46":"", "field47":"", "field48":"", "field49":"", "field50":"", 
"remarks":"", "field51":null, "field52":null, "field53":null, "field54":null, "field55":null, "field56":null}}}}', @field51=NULL, @field52=NULL, @field53=NULL, @field54=NULL, @field55=NULL, @field56=NULL

Select * From MASTER_SECURITY_OFFERED_INFO order by txn_id Desc ;
Select * From MASTER_SECURITY_OFFERED_INFO Where SO_CODE = 132 ;


exec USP_COLLATERAL_CREATE_API 
@FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO='032820230228124053', @COLLATERAL_SUB_TYPE='128'
, @NEXT_DEPRECIATION_DATE='', @COLLATERAL_DESC='MACHINARY_MACHINARY', @DEPRECIATION_PRCNT='', @DDUP_ID='43', @BRANCH_CODE='1002', @DEPRECIATION_FREQ=''
, @COLLATERAL_TYPE='125', @NEXT_VALUATION_DATE='13-MAR-2027', @FIELD1='A&E', @FIELD2='03282023022812225', @FIELD3='', @FIELD4='', @FIELD5='', @FIELD6='A&E', @FIELD7='Ace 
Designers ltd', @FIELD8='20230228124304', @FIELD9='', @FIELD10='', @FIELD11='', @FIELD12='', @FIELD13='', @FIELD14='', @FIELD15='', @FIELD16='', @FIELD17='', @FIELD18=''
, @FIELD19='Ace Designers 
ltd', @FIELD20='JEBIPA&CO', @FIELD21='FIXED', @FIELD22='JEBIPA&CO', @FIELD23='', @FIELD24='', @FIELD25='', @FIELD26='', @FIELD27='', @FIELD28='', @FIELD29='1758200', @FIELD30='CNC 
Lathe', @FIELD31='A', @FIELD32='', @FIELD33='', @FIELD34='', @FIELD35='', @FIELD36='', @FIELD37='', @FIELD38='', @FIELD39='', @FIELD40='', @FIELD41='', @FIELD42='', @FIELD43='', @FIELD44='', @FIELD45='', @FIELD46='', @FIELD47='', @FIELD48='', @FIELD49='', @FIELD50='', @REMARKS='', @OWNERSHIP_TYPE='Individual|', @CIF='032820230228122255|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|', @JSON_Request='{"request":{"header":{"reqType":"COLLETRAL", "msgID":"12345678", "reqSystem":"UGROLOS", "userId":"123456"}, "data":{"collateralDetails":{"collateralRefNo":"032820230228124053", "collateralSubType":"128", "nextDepreciationDate":"", "collateralDesc":"MACHINARY_MACHINARY", "depreciationPrcnt":"", "ddupid":"43", "branchCode":"1002", "depreciationFreq":"", "collateralType":"125", "nextValuationDate":"13-MAR-2027", "ownershipDtls":[{"ownershipType":"Individual", "cif":"032820230228122255", "ownershipToDate":"30-OCT-2030", "ownershipStatus":"CURR", "ownershipFromDate":"30-OCT-2020", "percentageOwned":"100"}], "field1":"A&E", "field2":"03282023022812225", "field3":"", "field4":"", "field5":"", "field6":"A&E", "field7":"Ace Designers ltd", "field8":"", "field9":"", "field10":"", "field11":"", "field12":"", "field13":"", "field14":"", "field15":"", "field16":"", "field17":"", "field18":"", "field19":"Ace Designers ltd", "field20":"JEBIPA&CO", "field21":"FIXED", "field22":"JEBIPA&CO", "field23":"", "field24":"", "field25":"", "field26":"", "field27":"", "field28":"", "field29":"1758200", "field30":"CNC Lathe", "field31":"A", "field32":"", "field33":"", "field34":"", "field35":"", "field36":"", "field37":"", "field38":"", "field39":"", "field40":"", "field41":"", "field42":"", "field43":"", "field44":"", "field45":"", "field46":"", "field47":"", "field48":"", "field49":"", "field50":"", "remarks":"", "field51":"venkat", "field52":"3", "field53":"2", "field54":"25-May-2024", "field55":"P", "field56":"14785963"}}}}', @field51='venkat', @field52='3', @field53='2', @field54='25-May-2024', @field55='P', @field56='14785963'


--20230228124304

Select @FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO='032820230228124053', @COLLATERAL_SUB_TYPE='128'
, @NEXT_DEPRECIATION_DATE='', @COLLATERAL_DESC='MACHINARY_MACHINARY', @DEPRECIATION_PRCNT='', @DDUP_ID='43', @BRANCH_CODE='1002', @DEPRECIATION_FREQ=''
, @COLLATERAL_TYPE='125', @NEXT_VALUATION_DATE='13-MAR-2027', @FIELD1='A&E', @FIELD2='03282023022812225', @FIELD3='', @FIELD4='', @FIELD5='', @FIELD6='A&E', @FIELD7='Ace 
Designers ltd', @FIELD8='20230228124304', @FIELD9='', @FIELD10='', @FIELD11='', @FIELD12='', @FIELD13='', @FIELD14='', @FIELD15='', @FIELD16='', @FIELD17='', @FIELD18=''
, @FIELD19='Ace Designers 
ltd', @FIELD20='JEBIPA&CO', @FIELD21='FIXED', @FIELD22='JEBIPA&CO', @FIELD23='', @FIELD24='', @FIELD25='', @FIELD26='', @FIELD27='', @FIELD28='', @FIELD29='1758200', @FIELD30='CNC 
Lathe', @FIELD31='A', @FIELD32='', @FIELD33='', @FIELD34='', @FIELD35='', @FIELD36='', @FIELD37='', @FIELD38='', @FIELD39='', @FIELD40='', @FIELD41='', @FIELD42='', @FIELD43='', @FIELD44='', @FIELD45='', @FIELD46='', @FIELD47='', @FIELD48='', @FIELD49='', @FIELD50='', @REMARKS='', @OWNERSHIP_TYPE='Individual|', @CIF='032820230228122255|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|'



exec USP_COLLATERAL_CREATE_API @FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO='032820230228124053', @COLLATERAL_SUB_TYPE='128', @NEXT_DEPRECIATION_DATE='', @COLLATERAL_DESC='Colla desc', @DEPRECIATION_PRCNT='', @DDUP_ID='43', @BRANCH_CODE='1002', @DEPRECIATION_FREQ='', @COLLATERAL_TYPE='125', @NEXT_VALUATION_DATE='13-MAR-2027', @FIELD1='field1', @FIELD2='55', @FIELD3='Reg owner', @FIELD4='Mac Cat 04', @FIELD5='Mac Serial Numb 5', @FIELD6='A&E', @FIELD7='Ace Designers ltd', @FIELD8='2024', @FIELD9='reg city9', @FIELD10='Yes', @FIELD11='11', @FIELD12='field12', @FIELD13='13', @FIELD14='28-11-2024', @FIELD15=NULL, @FIELD16='16', @FIELD17='17', @FIELD18='18', @FIELD19='H', @FIELD20='supplier', @FIELD21='FIXED', @FIELD22='P', @FIELD23='Invoice Num23', @FIELD24='P', @FIELD25='25', @FIELD26='Insu comp name 26', @FIELD27='27', @FIELD28='28-11-2024', @FIELD29='29', @FIELD30='CNC Lathe', @FIELD31='C', @FIELD32='32', @FIELD33='O', @FIELD34='34', @FIELD35='', @FIELD36='', @FIELD37='', @FIELD38='', @FIELD39='', @FIELD40='', @FIELD41='', @FIELD42='', @FIELD43='', @FIELD44='', @FIELD45='', @FIELD46='', @FIELD47='', @FIELD48='', @FIELD49='', @FIELD50='', @REMARKS='', @OWNERSHIP_TYPE='Individual|', @CIF='032820230228122255|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|'
, @JSON_Request='{"request":{"header":{"reqType":"COLLETRAL", "msgID":"12345678", "reqSystem":"UGROLOS", "userId":"123456"}, "data":{"collateralDetails":{"collateralRefNo":"032820230228124053", "collateralSubType":"128", "nextDepreciationDate":"", "collateralDesc":"Colla desc", "depreciationPrcnt":"", "ddupid":"43", "branchCode":"1002", "depreciationFreq":"", "collateralType":"125", "nextValuationDate":"13-MAR-2027", "ownershipDtls":[{"ownershipType":"Individual", "cif":"032820230228122255", "ownershipToDate":"30-OCT-2030", "ownershipStatus":"CURR", "ownershipFromDate":"30-OCT-2020", "percentageOwned":"100"}], "field1":"field1", "field2":"55", "field3":"Reg owner", "field4":"Mac Cat 04", "field5":"Mac Serial Numb 5", "field6":"A&E", "field7":"Ace Designers ltd", "field8":"2024", "field9":"reg city9", "field10":"Yes", "field11":"11", "field12":"field12", "field13":"13", "field14":"14", "field15":null, "field16":"16", "field17":"17", "field18":"18", "field19":"H", "field20":"supplier", "field21":"FIXED", "field22":"P", "field23":"Invoice Num23", "field24":"P", "field25":"25", "field26":"Insu comp name 26", "field27":"27", "field28":"28-11-2024", "field29":"29", "field30":"CNC Lathe", "field31":"C", "field32":"32", "field33":"O", "field34":"34", "field35":"", "field36":"", "field37":"", "field38":"", "field39":"", "field40":"", "field41":"", "field42":"", "field43":"", "field44":"", "field45":"", "field46":"", "field47":"", "field48":"", "field49":"", "field50":"", "remarks":"", "field51":"venkat", "field52":"52", "field53":"53", "field54":"25-05-2024", "field55":"P", "field56":"56"}}}}', @field51='venkat', @field52='52', @field53='53', @field54='25-05-2024', @field55='P', @field56='56' ;



exec USP_COLLATERAL_CREATE_API @FLAG='I', @REQ_TYPE='COLLETRAL', @MSG_ID='12345678', @REQ_SYSTEM='UGROLOS', @USERID='123456', @COLLATERAL_REF_NO='2024110504', @COLLATERAL_SUB_TYPE='106', @NEXT_DEPRECIATION_DATE=''
, @COLLATERAL_DESC='PROPERTY_Commercial Property-Shop/Office/Hotel', @DEPRECIATION_PRCNT='', @DDUP_ID='3169', @BRANCH_CODE='743', @DEPRECIATION_FREQ='', @COLLATERAL_TYPE='88', @NEXT_VALUATION_DATE='13-MAR-2027'
, @FIELD1='Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501'
, @FIELD2='Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, 
Gat No. 298(P), Khed, Pune, District - Pune, 410501', 
@FIELD3='Address Line 3', @FIELD4='Borrower Name', 
@FIELD5='Lead Id', @FIELD6='DEAL ID', @FIELD7='21', @FIELD8='Collateral Type*', @FIELD9='Property Type', @FIELD10='Property Address', @FIELD11='Builder Name', @FIELD12='410501', @FIELD13='Mortgage Type', @FIELD14='18.7354242', @FIELD15='73.9192799', @FIELD16='Year of 
Construction', @FIELD17='7028', @FIELD18='State', @FIELD19='District', @FIELD20='Area Name', @FIELD21='Total Area(SFT)*', @FIELD22='Mortgage Area(SFT)', @FIELD23='Property 
Insurance', @FIELD24='Collateral Description', @FIELD25='Flat No', @FIELD26='Plot No', @FIELD27='Rate', @FIELD28='2024.000', @FIELD29='Type of Charge', @FIELD30='Security 
Flag', @FIELD31='Registration Status', @FIELD32='Ownership Type', @FIELD33='Insurance Policy Number', @FIELD34='Expiry Date', @FIELD35='CERSAI Date', @FIELD36='Property 
Classification*', @FIELD37='Property Mortgage Classification*', @FIELD38='Age of property*', @FIELD39='Built up area*', @FIELD40='', @FIELD41='', @FIELD42='Land Value*', @FIELD43='Distance from EFL 
Core branch*', @FIELD44='Market value as per valuer', @FIELD45='Pin Code', @FIELD46='Region', @FIELD47='Village', @FIELD48='Taluka', @FIELD49='', @FIELD50='', @REMARKS='', @OWNERSHIP_TYPE='Individual|', @CIF='067220230213205825|', @OWNERSHIP_TO_DATE='30-OCT-2030|', @OWNERSHIP_STATUS='CURR|', @OWNERSHIP_FROM_DATE='30-OCT-2020|', @PERCENTAGE_OWNED='100|', @JSON_Request='{"request":{"header":{"reqType":"COLLETRAL", "msgID":"12345678", "reqSystem":"UGROLOS", "userId":"123456"}, "data":{"collateralDetails":{"collateralRefNo":"2024110504", "collateralSubType":"106", "nextDepreciationDate":"", "collateralDesc":"PROPERTY_Commercial 
Property-Shop/Office/Hotel", "depreciationPrcnt":"", "ddupid":"3169", "branchCode":"743", "depreciationFreq":"", "collateralType":"88", "nextValuationDate":"13-MAR-2027", "ownershipDtls":[{"ownershipType":"Individual", "cif":"067220230213205825", "ownershipToDate":"30-OCT-2030", "ownershipStatus":"CURR", "ownershipFromDate":"30-OCT-2020", "percentageOwned":"100"}], "field1":"Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501", "field2":"Commercial Unit, Ground Floor, Village Bhose, Off Chakan Shikrapur Road, Gat No. 298(P), Khed, Pune, District - Pune, 410501", "field3":"Address Line 3", "field4":"Borrower Name", "field5":"Lead Id", "field6":"DEAL ID", "field7":"21", "field8":"Collateral Type*", "field9":"Property Type", "field10":"Property Address", "field11":"Builder Name", "field12":"410501", "field13":"Mortgage Type", "field14":"18.7354242", "field15":"73.9192799", "field16":"Year of Construction", "field17":"7028", "field18":"State", "field19":"District", "field20":"Area Name", "field21":"Total Area(SFT)*", "field22":"Mortgage Area(SFT)", "field23":"Property Insurance", "field24":"Collateral Description", "field25":"Flat No", "field26":"Plot No", "field27":"Rate", "field28":"2024.000", "field29":"Type of Charge", "field30":"Security Flag", "field31":"Registration Status", "field32":"Ownership Type", "field33":"Insurance Policy Number", "field34":"Expiry Date", "field35":"CERSAI Date", "field36":"Property Classification*", "field37":"Property Mortgage Classification*", "field38":"Age of property*", "field39":"Built up area*", "field40":"", "field41":"", "field42":"Land Value*", "field43":"Distance from EFL Core branch*", "field44":"Market value as per valuer", "field45":"Pin Code", "field46":"Region", "field47":"Village", "field48":"Taluka", "field49":"", "field50":"", "remarks":"", "field51":null, "field52":null, "field53":null, "field54":null, "field55":null, "field56":null}}}}', @field51=NULL, @field52=NULL, @field53=NULL, @field54=NULL, @field55=NULL, @field56=NULL ;




---------------------=========================================

declare @p17 varchar(100)
set @p17='Saved Successfully Collateral Id is 270'
exec USP_COLLATERALS_ADD_MASTER @User_Id=1, @FLAG='IVPM', @SO_Land_Building=NULL, @SO_Registered_Owner=NULL, @SO_CID_No=NULL, @SO_Loacation=NULL, @SO_Thromde_Gewog=NULL, @SO_Toatal_Area=NULL, @SO_Mortgage_Area=NULL, @SO_Building_Description=NULL, @SO_Thram_No=NULL, @SO_Plat_No=NULL, @SO_Rate=NULL, @SO_Value=NULL, @SO_Type_Of_Security_ID=NULL, @COLLATERAL_CODE='COLVP0001', @MSG=@p17 output, @VPM_Vehicle_Plant_machinary='1231', @VPM_Registration_No='1235', @VPM_Registered_Owner='Venkat Owner Reg', @VPM_Manufacturer='2', @VPM_Present_Value='1232', @SH_Shares_of_Certification_No=NULL, @SH_Name_Of_the_Com=NULL, @SH_No_of_Shares=NULL, @SH_Face_Value=NULL, @SH_Market_Value=NULL, @SH_Document_Name=NULL, @SH_Document_url=NULL, @FD_Ac_No=NULL, @FD_Name_of_the_Bank=NULL, @FD_Value=NULL, @FD_Document_Name=NULL, @FD_Document_url=NULL, @STO_Type_of_Stock_Id=NULL, @STO_Type_of_Stock_Name=NULL, @STO_Value=NULL, @STO_Location_of_Stock_Id=NULL, @STO_Location_of_Stock_Name=NULL, @STO_Document_Name=NULL, @STO_Document_url=NULL, @PPF_Annuity_AC_No=NULL, @PPF_Name_of_the_Com=NULL, @PPF_Value=NULL, @PPF_Document_Name=NULL, @PPF_Document_Url=NULL, @MAIN_FLAG='I', @SO_Document_Name=NULL, @SO_Document_Path=NULL, @SO_Margin=NULL, @SO_Net_Value=NULL, @SO_Pledge_Amount=NULL, @SO_Type_Of_Charge_Id=NULL, @SO_Security_Flag_Id=NULL, @SO_Status_Id=NULL, @VPM_Pledge_Amount=NULL, @VPM_Type_Of_Charge_Id=1, @VPM_Security_Flag_Id=1, @VPM_Status_Id=2, @SH_Margin=NULL, @SH_Net_Value=NULL, @SH_Pledge_Amount=NULL, @SH_Type_Of_Charge_Id=NULL, @SH_Security_Flag_Id=NULL, @SH_Status_Id=NULL, @FD_Margin=NULL, @FD_Net_Value=NULL, @FD_Pledge_Amount=NULL, @FD_Type_Of_Charge_Id=NULL, @FD_Security_Flag_Id=NULL, @FD_Status_Id=NULL, @STO_Margin=NULL, @STO_Net_Value=NULL, @STO_Pledge_Amount=NULL, @STO_Type_Of_Charge_Id=NULL, @STO_Security_Flag_Id=NULL, @STO_Status_Id=NULL, @PPF_Margin=NULL, @PPF_Net_Value=NULL, @PPF_Pledge_Amount=NULL, @PPF_Type_Of_Charge_Id=NULL, @PPF_Security_Flag_Id=NULL, @PPF_Status_Id=NULL, @SO_CID_Nof_Joint_Owner=NULL, @SO_Insurace_Policy_Number=NULL, @VPM_ID_Cardof_Reg_Owner='1230', @VPM_Insurence_Policy_Number='1233', @OTH_Type_Of_Security=NULL, @OTH_Status=NULL, @OTH_Owner=NULL, @OTH_Identification_No=NULL, @OTH_Name=NULL, @OTH_CID_No=NULL, @OTH_Name_of_the_Organization=NULL, @OTH_Letter_No=NULL, @OTH_Letter_Date=NULL, @OTH_Name_ofthe_Othauthor_Signature=NULL, @OTH_IDC=NULL, @OTH_Other_Expences=NULL, @OTH_Work_OrderNo=NULL, @OTH_Date=NULL, @OTH_Department=NULL, @OTH_Validity=NULL, @OTH_Type_of_Charge=NULL, @OTH_Value=NULL, @OTH_Security_Flag=NULL, @OTH_Document_Name=NULL, @OTH_Document_Url=NULL, @SO_CustomerId=NULL, @VPM_CustomerId='59', @SH_CustomerId=NULL, @FD_CustomerId=NULL, @STO_CustomerId=NULL, @PPF_CustomerId=NULL, @SO_OwnerShiptype=NULL, @SO_Loacation_Id=NULL, @VPM_Type_of_Security='2', @STO_Insurence_Policy_number=NULL, @SO_Latitude=NULL, @SO_Longitude=NULL, @SO_CID_of_Co_Owner2=NULL, @SO_RateType=NULL, @OTH_IDC_LTV=NULL, @OTH_IDC_Value=NULL, @OTH_Other_Expences_LTV=NULL, @OTH_Other_Expences_value=NULL, @OTH_Furniture_And_Fixture=NULL, @OTH_Eligibility=NULL, @Co_Owner_Lead_Id=NULL, @FD_Maturity_Date=NULL, @SO_Expiry_Date=NULL, @VPM_Expiry_Date='26-Nov-2024', @ST_Expiry_Date=NULL, @COLLATERAL_FOR='LOAN', @vpm_nameofsupplier='1', @vpm_invoiceno='1221', @vpm_cersaiasset='1226', @vpm_dateofinvoice='23-Nov-2024', @vpm_machineserialno='1227', @vpm_modelno='1228', @vpm_registrationcity='Guntur', @vpm_insurancecompany='IDFC', @vpm_onvoicetype='PI', @vpm_make='2', @vpm_model='2', @vpm_submodel='1', @vpm_marginmoney='1220', @vpm_discount='1222', @vpm_invoiceamount='1229', @vpm_collateraldescription='Coll Desc 1237', @vpm_Multipleassets='Y', @vpm_purchasecost='1224', @vpm_Imported_Machinery_Conversion_into_INR='1225', @SO_Property_Type=NULL, @SO_Property_Address=NULL, @SO_Buildar_Name=NULL, @SO_Moratage_Type=NULL, @SO_Year_Of_Construction=NULL, @SO_Area=NULL, @SO_Valuation_Date=NULL, @SO_Agency_Name=NULL, @SO_Property_Insurance=NULL, @SO_Agent_Name=NULL, @Agency_Id_LB=NULL, @Agent_Id_LB=NULL, @Valuation_Date_LB=NULL, @Valuation_Amount_LB=NULL, @Agency_Id_VPM=NULL, @Agent_Id_VPM=NULL, @Valuation_Date_VPM=NULL, @Valuation_Amount_VPM=NULL, @vpm_old_or_new='N', @SO_AddressLine_1=NULL, @SO_AddressLine_2=NULL, @SO_AddressLine_3=NULL, @SO_CERSAI_NO=NULL, @SO_CERSAI_DATE=NULL, @VPM_CERSAI_NO='1234', @VPM_CERSAI_DATE='25-Nov-2024', @SH_CERSAI_NO=NULL, @SH_CERSAI_DATE=NULL, @STO_CERSAI_NO=NULL, @STO_CERSAI_DATE=NULL, @FD_CERSAI_NO=NULL, @FD_CERSAI_DATE=NULL, @PPF_CERSAI_NO=NULL, @PPF_CERSAI_DATE=NULL, @OTH_CERSAI_NO=NULL, @OTH_CERSAI_DATE=NULL, @BG_CODE=NULL, @BG_IFSC_CODE=NULL, @BG_BRANCH_NAME=NULL, @BG_BANK_NAME=NULL, @BG_BENEFICIARY_NAME=NULL, @BG_PURPOSE=NULL, @BG_VALUE=NULL, @BG_DATEOFISSUES=NULL, @BG_DATEOFCONFIMATION=NULL, @BG_VALIDATEMONTHS=NULL, @BG_EXPIRY_DATE=NULL, @BG_DATE_OF_RENEWAL=NULL, @BG_TYOFCHARGES=NULL, @BG_CustomerId=NULL, @MGN_ID=NULL, @Mfg_Year='24-Nov-2024', @Proposed='P', @Life=NULL, @Company=NULL, @Policy_No=NULL, @Policy_st_date=NULL, @End_Date=NULL, @Surrender_Amt=NULL, @Premium_Amt=NULL, @Frequency=NULL, @Sum_Assured=NULL, @Policy_Receivedate=NULL, @Policy_Releasedate=NULL, @Deal_Id=NULL, @Lead_Id=NULL, @MMI_ID=59, @Total_value_of_Machines='1223', @Name_of_Life_insured='1236', @Property_Classification=NULL, @Property_Mortgage_Classification=NULL, @Age_of_property=NULL, @Built_up_area=NULL, @Built_up_value=NULL, @Total_Market_value=NULL, @Land_Value=NULL, @Distance_from_EFL_Core_branch=NULL, @Market_value_as_per_valuer=NULL, @PTODate='22-Nov-2024', @SO_address_pincode=NULL, @SO_Region=NULL, @SO_Taluka=NULL, @SO_Village=NULL
select @p17 ;


exec [USP_COLLATERALS_ADD_MASTER] @Flag='CWVPM', @Lead_Id='', @COLLATERAL_CODE='270'


---====================================------------------------
--EFL ->LOS ->Collateral Master -> Vehicle/Plant&Matchin -> Web Screen

declare @p17 varchar(100)
set @p17=NULL
exec USP_COLLATERALS_ADD_MASTER @User_Id=2, @FLAG='IVPM', @SO_Land_Building=NULL, @SO_Registered_Owner=NULL, @SO_CID_No=NULL, @SO_Loacation=NULL, @SO_Thromde_Gewog=NULL, @SO_Toatal_Area=NULL, @SO_Mortgage_Area=NULL, @SO_Building_Description=NULL, @SO_Thram_No=NULL, @SO_Plat_No=NULL, @SO_Rate=NULL, @SO_Value=NULL, @SO_Type_Of_Security_ID=NULL, @COLLATERAL_CODE='COLVP0001', @MSG=@p17 output, @VPM_Vehicle_Plant_machinary='vehicle', @VPM_Registration_No='456123', @VPM_Registered_Owner='Registered Owner', @VPM_Manufacturer='2', @VPM_Present_Value='300000', @SH_Shares_of_Certification_No=NULL, @SH_Name_Of_the_Com=NULL, @SH_No_of_Shares=NULL, @SH_Face_Value=NULL, @SH_Market_Value=NULL, @SH_Document_Name=NULL, @SH_Document_url=NULL, @FD_Ac_No=NULL, @FD_Name_of_the_Bank=NULL, @FD_Value=NULL, @FD_Document_Name=NULL, @FD_Document_url=NULL, @STO_Type_of_Stock_Id=NULL, @STO_Type_of_Stock_Name=NULL, @STO_Value=NULL, @STO_Location_of_Stock_Id=NULL, @STO_Location_of_Stock_Name=NULL, @STO_Document_Name=NULL, @STO_Document_url=NULL, @PPF_Annuity_AC_No=NULL, @PPF_Name_of_the_Com=NULL, @PPF_Value=NULL, @PPF_Document_Name=NULL, @PPF_Document_Url=NULL, @MAIN_FLAG='I', @SO_Document_Name=NULL, @SO_Document_Path=NULL, @SO_Margin=NULL, @SO_Net_Value=NULL, @SO_Pledge_Amount=NULL, @SO_Type_Of_Charge_Id=NULL, @SO_Security_Flag_Id=NULL, @SO_Status_Id=NULL, @VPM_Pledge_Amount=NULL, @VPM_Type_Of_Charge_Id=2, @VPM_Security_Flag_Id=1, @VPM_Status_Id=0, @SH_Margin=NULL, @SH_Net_Value=NULL, @SH_Pledge_Amount=NULL, @SH_Type_Of_Charge_Id=NULL, @SH_Security_Flag_Id=NULL, @SH_Status_Id=NULL, @FD_Margin=NULL, @FD_Net_Value=NULL, @FD_Pledge_Amount=NULL, @FD_Type_Of_Charge_Id=NULL, @FD_Security_Flag_Id=NULL, @FD_Status_Id=NULL, @STO_Margin=NULL, @STO_Net_Value=NULL, @STO_Pledge_Amount=NULL, @STO_Type_Of_Charge_Id=NULL, @STO_Security_Flag_Id=NULL, @STO_Status_Id=NULL, @PPF_Margin=NULL, @PPF_Net_Value=NULL, @PPF_Pledge_Amount=NULL, @PPF_Type_Of_Charge_Id=NULL, @PPF_Security_Flag_Id=NULL, @PPF_Status_Id=NULL, @SO_CID_Nof_Joint_Owner=NULL, @SO_Insurace_Policy_Number=NULL, @VPM_ID_Cardof_Reg_Owner='Lithyam', @VPM_Insurence_Policy_Number='4578A9', @OTH_Type_Of_Security=NULL, @OTH_Status=NULL, @OTH_Owner=NULL, @OTH_Identification_No=NULL, @OTH_Name=NULL, @OTH_CID_No=NULL, @OTH_Name_of_the_Organization=NULL, @OTH_Letter_No=NULL, @OTH_Letter_Date=NULL, @OTH_Name_ofthe_Othauthor_Signature=NULL, @OTH_IDC=NULL, @OTH_Other_Expences=NULL, @OTH_Work_OrderNo=NULL, @OTH_Date=NULL, @OTH_Department=NULL, @OTH_Validity=NULL, @OTH_Type_of_Charge=NULL, @OTH_Value=NULL, @OTH_Security_Flag=NULL, @OTH_Document_Name=NULL, @OTH_Document_Url=NULL, @SO_CustomerId=NULL, @VPM_CustomerId='35', @SH_CustomerId=NULL, @FD_CustomerId=NULL, @STO_CustomerId=NULL, @PPF_CustomerId=NULL, @SO_OwnerShiptype=NULL, @SO_Loacation_Id=NULL, @VPM_Type_of_Security='2', @STO_Insurence_Policy_number=NULL, @SO_Latitude=NULL, @SO_Longitude=NULL, @SO_CID_of_Co_Owner2=NULL, @SO_RateType=NULL, @OTH_IDC_LTV=NULL, @OTH_IDC_Value=NULL, @OTH_Other_Expences_LTV=NULL, @OTH_Other_Expences_value=NULL, @OTH_Furniture_And_Fixture=NULL, @OTH_Eligibility=NULL, @Co_Owner_Lead_Id='132', @OWNER_TYPE='1|', @FD_Maturity_Date=NULL, @SO_Expiry_Date=NULL, @VPM_Expiry_Date='', @ST_Expiry_Date=NULL, @COLLATERAL_FOR='LOAN', @vpm_nameofsupplier='7', @vpm_invoiceno='354678', @vpm_cersaiasset='4321', @vpm_dateofinvoice='', @vpm_machineserialno='45651acd45', @vpm_modelno='9876', @vpm_registrationcity='hyd', @vpm_insurancecompany='LIC', @vpm_onvoicetype='I', @vpm_make='2', @vpm_model='3', @vpm_submodel='4', @vpm_marginmoney='2500000', @vpm_discount='2', @vpm_invoiceamount='3700000', @vpm_collateraldescription='RJ Teat Mech Data', @vpm_Multipleassets='Y', @vpm_purchasecost='3500000', @vpm_Imported_Machinery_Conversion_into_INR='3500000', @SO_Property_Type=NULL, @SO_Property_Address=NULL, @SO_Buildar_Name=NULL, @SO_Moratage_Type=NULL, @SO_Year_Of_Construction=NULL, @SO_Area=NULL, @SO_Valuation_Date=NULL, @SO_Agency_Name=NULL, @SO_Property_Insurance=NULL, @SO_Agent_Name=NULL, @Agency_Id_LB=NULL, @Agent_Id_LB=NULL, @Valuation_Date_LB=NULL, @Valuation_Amount_LB=NULL, @Agency_Id_VPM='5|', @Agent_Id_VPM='6|'
, @Valuation_Date_VPM=null
, @Valuation_Amount_VPM='2500000', @vpm_old_or_new='O', @SO_AddressLine_1=NULL, @SO_AddressLine_2=NULL, @SO_AddressLine_3=NULL, @SO_CERSAI_NO=NULL, @SO_CERSAI_DATE=NULL, @VPM_CERSAI_NO='5479911224', @VPM_CERSAI_DATE='', @SH_CERSAI_NO=NULL, @SH_CERSAI_DATE=NULL, @STO_CERSAI_NO=NULL, @STO_CERSAI_DATE=NULL, @FD_CERSAI_NO=NULL, @FD_CERSAI_DATE=NULL, @PPF_CERSAI_NO=NULL, @PPF_CERSAI_DATE=NULL, @OTH_CERSAI_NO=NULL, @OTH_CERSAI_DATE=NULL, @BG_CODE=NULL, @BG_IFSC_CODE=NULL, @BG_BRANCH_NAME=NULL, @BG_BANK_NAME=NULL, @BG_BENEFICIARY_NAME=NULL, @BG_PURPOSE=NULL, @BG_VALUE=NULL, @BG_DATEOFISSUES=NULL, @BG_DATEOFCONFIMATION=NULL, @BG_VALIDATEMONTHS=NULL, @BG_EXPIRY_DATE=NULL, @BG_DATE_OF_RENEWAL=NULL, @BG_TYOFCHARGES=NULL, @BG_CustomerId=NULL, @MGN_ID=NULL, @Mfg_Year='2022', @Proposed='P', @Life=NULL, @Company=NULL, @Policy_No=NULL, @Policy_st_date=NULL, @End_Date=NULL, @Surrender_Amt=NULL, @Premium_Amt=NULL, @Frequency=NULL, @Sum_Assured=NULL, @Policy_Receivedate=NULL, @Policy_Releasedate=NULL, @Deal_Id=NULL, @Lead_Id=NULL, @MMI_ID=35, @Total_value_of_Machines='240000', @Name_of_Life_insured='A1B2C3', @Property_Classification=NULL, @Property_Mortgage_Classification=NULL, @Age_of_property=NULL, @Built_up_area=NULL, @Built_up_value=NULL, @Total_Market_value=NULL, @Land_Value=NULL, @Distance_from_EFL_Core_branch=NULL, @Market_value_as_per_valuer=NULL, @PTODate='25-11-2024', @SO_address_pincode=NULL, @SO_Region=NULL, @SO_Taluka=NULL, @SO_Village=NULL, @OWNER_TYPE_Per=NULL
select @p17

declare @p17 varchar(100)
--set @p17='The conversion of a varchar data type to a datetime data type resulted in an out-of-range value.AT L'
exec USP_COLLATERALS_ADD_MASTER @User_Id=2, @FLAG='IVPM', @SO_Land_Building=NULL, @SO_Registered_Owner=NULL, @SO_CID_No=NULL, @SO_Loacation=NULL, @SO_Thromde_Gewog=NULL, @SO_Toatal_Area=NULL, @SO_Mortgage_Area=NULL, @SO_Building_Description=NULL, @SO_Thram_No=NULL, @SO_Plat_No=NULL, @SO_Rate=NULL, @SO_Value=NULL, @SO_Type_Of_Security_ID=NULL, @COLLATERAL_CODE='COLVP0001', @MSG=@p17 output, @VPM_Vehicle_Plant_machinary='vehicle', @VPM_Registration_No='456123', @VPM_Registered_Owner='Registered Owner', @VPM_Manufacturer='2', @VPM_Present_Value='300000', @SH_Shares_of_Certification_No=NULL, @SH_Name_Of_the_Com=NULL, @SH_No_of_Shares=NULL, @SH_Face_Value=NULL, @SH_Market_Value=NULL, @SH_Document_Name=NULL, @SH_Document_url=NULL, @FD_Ac_No=NULL, @FD_Name_of_the_Bank=NULL, @FD_Value=NULL, @FD_Document_Name=NULL, @FD_Document_url=NULL, @STO_Type_of_Stock_Id=NULL, @STO_Type_of_Stock_Name=NULL, @STO_Value=NULL, @STO_Location_of_Stock_Id=NULL, @STO_Location_of_Stock_Name=NULL, @STO_Document_Name=NULL, @STO_Document_url=NULL, @PPF_Annuity_AC_No=NULL, @PPF_Name_of_the_Com=NULL, @PPF_Value=NULL, @PPF_Document_Name=NULL, @PPF_Document_Url=NULL, @MAIN_FLAG='I', @SO_Document_Name=NULL, @SO_Document_Path=NULL, @SO_Margin=NULL, @SO_Net_Value=NULL, @SO_Pledge_Amount=NULL, @SO_Type_Of_Charge_Id=NULL, @SO_Security_Flag_Id=NULL, @SO_Status_Id=NULL, @VPM_Pledge_Amount=NULL, @VPM_Type_Of_Charge_Id=2, @VPM_Security_Flag_Id=1, @VPM_Status_Id=0, @SH_Margin=NULL, @SH_Net_Value=NULL, @SH_Pledge_Amount=NULL, @SH_Type_Of_Charge_Id=NULL, @SH_Security_Flag_Id=NULL, @SH_Status_Id=NULL, @FD_Margin=NULL, @FD_Net_Value=NULL, @FD_Pledge_Amount=NULL, @FD_Type_Of_Charge_Id=NULL, @FD_Security_Flag_Id=NULL, @FD_Status_Id=NULL, @STO_Margin=NULL, @STO_Net_Value=NULL, @STO_Pledge_Amount=NULL, @STO_Type_Of_Charge_Id=NULL, @STO_Security_Flag_Id=NULL, @STO_Status_Id=NULL, @PPF_Margin=NULL, @PPF_Net_Value=NULL, @PPF_Pledge_Amount=NULL, @PPF_Type_Of_Charge_Id=NULL, @PPF_Security_Flag_Id=NULL, @PPF_Status_Id=NULL, @SO_CID_Nof_Joint_Owner=NULL, @SO_Insurace_Policy_Number=NULL, @VPM_ID_Cardof_Reg_Owner='Lithyam', @VPM_Insurence_Policy_Number='4578A9', @OTH_Type_Of_Security=NULL, @OTH_Status=NULL, @OTH_Owner=NULL, @OTH_Identification_No=NULL, @OTH_Name=NULL, @OTH_CID_No=NULL, @OTH_Name_of_the_Organization=NULL, @OTH_Letter_No=NULL, @OTH_Letter_Date=NULL, @OTH_Name_ofthe_Othauthor_Signature=NULL, @OTH_IDC=NULL, @OTH_Other_Expences=NULL, @OTH_Work_OrderNo=NULL, @OTH_Date=NULL, @OTH_Department=NULL, @OTH_Validity=NULL, @OTH_Type_of_Charge=NULL, @OTH_Value=NULL, @OTH_Security_Flag=NULL, @OTH_Document_Name=NULL, @OTH_Document_Url=NULL, @SO_CustomerId=NULL, @VPM_CustomerId='35', @SH_CustomerId=NULL, @FD_CustomerId=NULL, @STO_CustomerId=NULL, @PPF_CustomerId=NULL, @SO_OwnerShiptype=NULL, @SO_Loacation_Id=NULL, @VPM_Type_of_Security='2', @STO_Insurence_Policy_number=NULL, @SO_Latitude=NULL, @SO_Longitude=NULL, @SO_CID_of_Co_Owner2=NULL, @SO_RateType=NULL, @OTH_IDC_LTV=NULL, @OTH_IDC_Value=NULL, @OTH_Other_Expences_LTV=NULL, @OTH_Other_Expences_value=NULL, @OTH_Furniture_And_Fixture=NULL, @OTH_Eligibility=NULL, @Co_Owner_Lead_Id='132', @OWNER_TYPE='1|', @FD_Maturity_Date=NULL, @SO_Expiry_Date=NULL, @VPM_Expiry_Date='', @ST_Expiry_Date=NULL, @COLLATERAL_FOR='LOAN', @vpm_nameofsupplier='7', @vpm_invoiceno='354678', @vpm_cersaiasset='4321', @vpm_dateofinvoice='', @vpm_machineserialno='45651acd45', @vpm_modelno='9876', @vpm_registrationcity='hyd', @vpm_insurancecompany='LIC', @vpm_onvoicetype='I', @vpm_make='2', @vpm_model='3', @vpm_submodel='4', @vpm_marginmoney='2500000', @vpm_discount='2', @vpm_invoiceamount='3700000', @vpm_collateraldescription='RJ Teat Mech Data', @vpm_Multipleassets='Y', @vpm_purchasecost='3500000', @vpm_Imported_Machinery_Conversion_into_INR='3500000', @SO_Property_Type=NULL, @SO_Property_Address=NULL, @SO_Buildar_Name=NULL, @SO_Moratage_Type=NULL, @SO_Year_Of_Construction=NULL, @SO_Area=NULL, @SO_Valuation_Date=NULL, @SO_Agency_Name=NULL, @SO_Property_Insurance=NULL, @SO_Agent_Name=NULL, @Agency_Id_LB=NULL, @Agent_Id_LB=NULL, @Valuation_Date_LB=NULL, @Valuation_Amount_LB=NULL, @Agency_Id_VPM='5|4|', @Agent_Id_VPM='6|5|'
, @Valuation_Date_VPM='25-Nov-2024'--'|25-Nov-2024|'
, @Valuation_Amount_VPM='2500000|1000000|', @vpm_old_or_new='O', @SO_AddressLine_1=NULL, @SO_AddressLine_2=NULL, @SO_AddressLine_3=NULL, @SO_CERSAI_NO=NULL, @SO_CERSAI_DATE=NULL, @VPM_CERSAI_NO='5479911224', @VPM_CERSAI_DATE='', @SH_CERSAI_NO=NULL, @SH_CERSAI_DATE=NULL, @STO_CERSAI_NO=NULL, @STO_CERSAI_DATE=NULL, @FD_CERSAI_NO=NULL, @FD_CERSAI_DATE=NULL, @PPF_CERSAI_NO=NULL, @PPF_CERSAI_DATE=NULL, @OTH_CERSAI_NO=NULL, @OTH_CERSAI_DATE=NULL, @BG_CODE=NULL, @BG_IFSC_CODE=NULL, @BG_BRANCH_NAME=NULL, @BG_BANK_NAME=NULL, @BG_BENEFICIARY_NAME=NULL, @BG_PURPOSE=NULL, @BG_VALUE=NULL, @BG_DATEOFISSUES=NULL, @BG_DATEOFCONFIMATION=NULL, @BG_VALIDATEMONTHS=NULL, @BG_EXPIRY_DATE=NULL, @BG_DATE_OF_RENEWAL=NULL, @BG_TYOFCHARGES=NULL, @BG_CustomerId=NULL, @MGN_ID=NULL, @Mfg_Year='2022', @Proposed='P', @Life=NULL, @Company=NULL, @Policy_No=NULL, @Policy_st_date=NULL, @End_Date=NULL, @Surrender_Amt=NULL, @Premium_Amt=NULL, @Frequency=NULL, @Sum_Assured=NULL, @Policy_Receivedate=NULL, @Policy_Releasedate=NULL, @Deal_Id=NULL, @Lead_Id=NULL, @MMI_ID=35, @Total_value_of_Machines='240000', @Name_of_Life_insured='A1B2C3', @Property_Classification=NULL, @Property_Mortgage_Classification=NULL, @Age_of_property=NULL, @Built_up_area=NULL, @Built_up_value=NULL, @Total_Market_value=NULL, @Land_Value=NULL, @Distance_from_EFL_Core_branch=NULL, @Market_value_as_per_valuer=NULL, @PTODate='25-11-2024', @SO_address_pincode=NULL, @SO_Region=NULL, @SO_Taluka=NULL, @SO_Village=NULL, @OWNER_TYPE_Per=NULL
select @p17

---------------------=========================================
--EFL ->LOS ->Collateral Master -> Vehicle/Plant&Matchin -> POST MAN

exec USP_COLLATERAL_CREATE_API 
@FLAG='I',@REQ_TYPE='COLLETRAL',@MSG_ID='12345678',@REQ_SYSTEM='UGROLOS',@USERID='123456',@COLLATERAL_REF_NO='032820230228124053',@COLLATERAL_SUB_TYPE='128',@NEXT_DEPRECIATION_DATE='',@COLLATERAL_DESC='Colla 
desc',@DEPRECIATION_PRCNT='',@DDUP_ID='43',@BRANCH_CODE='1002',@DEPRECIATION_FREQ='',@COLLATERAL_TYPE='125',@NEXT_VALUATION_DATE='13-MAR-2027',@FIELD1='1',@FIELD2='55',@FIELD3='Reg 
owner',@FIELD4='',@FIELD5='45651acd45',@FIELD6='A&E',@FIELD7='Ace Designers ltd',@FIELD8='2024',@FIELD9='reg 
city9',@FIELD10='Y',@FIELD11='3500000',@FIELD12='3500000',@FIELD13='4321',@FIELD14='12-Nov-2024',@FIELD15='I',@FIELD16='Lithyam',@FIELD17='Vehicle',@FIELD18='18',@FIELD19='2',@FIELD20='supplier',@FIELD21='9876',@FIELD22='1',@FIELD23='354678',@FIELD24='2',@FIELD25='4578A9',@FIELD26='LIC',@FIELD27='27',@FIELD28='28-Nov-2024',@FIELD29='3700000',@FIELD30='CNC 
Lathe',@FIELD31='C',@FIELD32='300000',@FIELD33='O',@FIELD34='456123',@FIELD35='Venkat',@FIELD36='132',@FIELD37='25',@FIELD38='',@FIELD39='',@FIELD40='',@FIELD41='',@FIELD42='',@FIELD43='',@FIELD44='',@FIELD45='',@FIELD46='',@FIELD47='',@FIELD48='',@FIELD49='',@FIELD50='',@REMARKS='',@OWNERSHIP_TYPE='Individual|',@CIF='032820230228122255|',@OWNERSHIP_TO_DATE='30-OCT-2030|',@OWNERSHIP_STATUS='CURR|',@OWNERSHIP_FROM_DATE='30-OCT-2020|',@PERCENTAGE_OWNED='100|',@JSON_Request='{"request":{"header":{"reqType":"COLLETRAL","msgID":"12345678","reqSystem":"UGROLOS","userId":"123456"},"data":{"collateralDetails":{"collateralRefNo":"032820230228124053","collateralSubType":"128","nextDepreciationDate":"","collateralDesc":"Colla 
desc","depreciationPrcnt":"","ddupid":"43","branchCode":"1002","depreciationFreq":"","collateralType":"125","nextValuationDate":"13-MAR-2027","ownershipDtls":[{"ownershipType":"Individual","cif":"032820230228122255","ownershipToDate":"30-OCT-2030","ownershipStatus":"CURR","ownershipFromDate":"30-OCT-2020","percentageOwned":"100"}],"field1":"1","field2":"55","field3":"Reg owner","field4":"","field5":"45651acd45","field6":"A&E","field7":"Ace Designers ltd","field8":"2024","field9":"reg city9","field10":"Y","field11":"3500000","field12":"3500000","field13":"4321","field14":"12-Nov-2024","field15":"I","field16":"Lithyam","field17":"Vehicle","field18":"18","field19":"2","field20":"supplier","field21":"9876","field22":"1","field23":"354678","field24":"2","field25":"4578A9","field26":"LIC","field27":"27","field28":"28-Nov-2024","field29":"3700000","field30":"CNC Lathe","field31":"C","field32":"300000","field33":"O","field34":"456123","field35":"Venkat","field36":"132","field37":"25","field38":"","field39":"","field40":"","field41":"","field42":"","field43":"","field44":"","field45":"","field46":"","field47":"","field48":"","field49":"","field50":"","remarks":"","field51":"venkat","field52":"52","field53":"53","field54":"25-May-2024","field55":"P","field56":"56"}}}}',@field51='venkat',@field52='52',@field53='53',@field54='25-May-2024',@field55='P',@field56='56' ;
{
    "response": {
        "header": {
            "msgID": "20241126105808",
            "reqSystem": "UGROLOS",
            "reqType": "COLLETRAL",
            "responseCode": "0000",
            "responseTimeStamp": "26-11-2024 10:58:08",
            "status": "S",
            "responseMessages": {
                "errMessage": []
            }
        },
        "data": {
            "message": "Collateral Created Successfully",
            "successFlag": "S",
            "collateralId": "311"
        }
    }
}

{
    "response": {
        "header": {
            "msgID": "20241126113218",
            "reqSystem": "UGROLOS",
            "reqType": "COLLETRAL",
            "responseCode": "0000",
            "responseTimeStamp": "26-11-2024 11:32:18",
            "status": "S",
            "responseMessages": {
                "errMessage": []
            }
        },
        "data": {
            "message": "Collateral Created Successfully",
            "successFlag": "S",
            "collateralId": "316"
        }
    }
}
  "message": "Collateral Created Successfully",
            "successFlag": "S",
            "collateralId": "320"
declare @p17 varchar(100)
set @p17='318 is Updated Successfully '
exec USP_COLLATERALS_ADD_MASTER @User_Id=2,@FLAG='IVPM', @SO_Land_Building=NULL, @SO_Registered_Owner=NULL, @SO_CID_No=NULL, @SO_Loacation=NULL, @SO_Thromde_Gewog=NULL, @SO_Toatal_Area=NULL, @SO_Mortgage_Area=NULL, @SO_Building_Description=NULL, @SO_Thram_No=NULL, @SO_Plat_No=NULL, @SO_Rate=NULL, @SO_Value=NULL, @SO_Type_Of_Security_ID=NULL, @COLLATERAL_CODE='318', @MSG=@p17 output, @VPM_Vehicle_Plant_machinary='vehicle', @VPM_Registration_No='5646', @VPM_Registered_Owner='owner', @VPM_Manufacturer='2', @VPM_Present_Value='200000', @SH_Shares_of_Certification_No=NULL, @SH_Name_Of_the_Com=NULL, @SH_No_of_Shares=NULL, @SH_Face_Value=NULL, @SH_Market_Value=NULL, @SH_Document_Name=NULL, @SH_Document_url=NULL, @FD_Ac_No=NULL, @FD_Name_of_the_Bank=NULL, @FD_Value=NULL, @FD_Document_Name=NULL, @FD_Document_url=NULL, @STO_Type_of_Stock_Id=NULL, @STO_Type_of_Stock_Name=NULL, @STO_Value=NULL, @STO_Location_of_Stock_Id=NULL, @STO_Location_of_Stock_Name=NULL, @STO_Document_Name=NULL, @STO_Document_url=NULL, @PPF_Annuity_AC_No=NULL, @PPF_Name_of_the_Com=NULL, @PPF_Value=NULL, @PPF_Document_Name=NULL, @PPF_Document_Url=NULL, @MAIN_FLAG='U', @SO_Document_Name=NULL, @SO_Document_Path=NULL, @SO_Margin=NULL, @SO_Net_Value=NULL, @SO_Pledge_Amount=NULL, @SO_Type_Of_Charge_Id=NULL, @SO_Security_Flag_Id=NULL, @SO_Status_Id=NULL, @VPM_Pledge_Amount=NULL, @VPM_Type_Of_Charge_Id=1, @VPM_Security_Flag_Id=1, @VPM_Status_Id=1, @SH_Margin=NULL, @SH_Net_Value=NULL, @SH_Pledge_Amount=NULL, @SH_Type_Of_Charge_Id=NULL, @SH_Security_Flag_Id=NULL, @SH_Status_Id=NULL, @FD_Margin=NULL, @FD_Net_Value=NULL, @FD_Pledge_Amount=NULL, @FD_Type_Of_Charge_Id=NULL, @FD_Security_Flag_Id=NULL, @FD_Status_Id=NULL, @STO_Margin=NULL, @STO_Net_Value=NULL, @STO_Pledge_Amount=NULL, @STO_Type_Of_Charge_Id=NULL, @STO_Security_Flag_Id=NULL, @STO_Status_Id=NULL, @PPF_Margin=NULL, @PPF_Net_Value=NULL, @PPF_Pledge_Amount=NULL, @PPF_Type_Of_Charge_Id=NULL, @PPF_Security_Flag_Id=NULL, @PPF_Status_Id=NULL, @SO_CID_Nof_Joint_Owner=NULL, @SO_Insurace_Policy_Number=NULL, @VPM_ID_Cardof_Reg_Owner='nmae', @VPM_Insurence_Policy_Number='004', @OTH_Type_Of_Security=NULL, @OTH_Status=NULL, @OTH_Owner=NULL, @OTH_Identification_No=NULL, @OTH_Name=NULL, @OTH_CID_No=NULL, @OTH_Name_of_the_Organization=NULL, @OTH_Letter_No=NULL, @OTH_Letter_Date=NULL, @OTH_Name_ofthe_Othauthor_Signature=NULL, @OTH_IDC=NULL, @OTH_Other_Expences=NULL, @OTH_Work_OrderNo=NULL, @OTH_Date=NULL, @OTH_Department=NULL, @OTH_Validity=NULL, @OTH_Type_of_Charge=NULL, @OTH_Value=NULL, @OTH_Security_Flag=NULL, @OTH_Document_Name=NULL, @OTH_Document_Url=NULL, @SO_CustomerId=NULL, @VPM_CustomerId='229', @SH_CustomerId=NULL, @FD_CustomerId=NULL, @STO_CustomerId=NULL, @PPF_CustomerId=NULL, @SO_OwnerShiptype=NULL, @SO_Loacation_Id=NULL, @VPM_Type_of_Security='2', @STO_Insurence_Policy_number=NULL, @SO_Latitude=NULL, @SO_Longitude=NULL, @SO_CID_of_Co_Owner2=NULL, @SO_RateType=NULL, @OTH_IDC_LTV=NULL, @OTH_IDC_Value=NULL, @OTH_Other_Expences_LTV=NULL, @OTH_Other_Expences_value=NULL, @OTH_Furniture_And_Fixture=NULL, @OTH_Eligibility=NULL, @Co_Owner_Lead_Id='323', @OWNER_TYPE='1|', @FD_Maturity_Date=NULL, @SO_Expiry_Date=NULL
, @VPM_Expiry_Date='15-Nov-2024', @ST_Expiry_Date=NULL, @COLLATERAL_FOR='LOAN', @vpm_nameofsupplier='1', @vpm_invoiceno='001', @vpm_cersaiasset='200000'
, @vpm_dateofinvoice='19-Nov-2024', @vpm_machineserialno='002', @vpm_modelno='003', @vpm_registrationcity='city', @vpm_insurancecompany='LIC', @vpm_onvoicetype='I', @vpm_make='1', @vpm_model='1', @vpm_submodel='1', @vpm_marginmoney='200000', @vpm_discount='1', @vpm_invoiceamount='200000', @vpm_collateraldescription='update field', @vpm_Multipleassets='Y', @vpm_purchasecost='200000', @vpm_Imported_Machinery_Conversion_into_INR='200000', @SO_Property_Type=NULL, @SO_Property_Address=NULL, @SO_Buildar_Name=NULL, @SO_Moratage_Type=NULL, @SO_Year_Of_Construction=NULL, @SO_Area=NULL, @SO_Valuation_Date=NULL, @SO_Agency_Name=NULL, @SO_Property_Insurance=NULL, @SO_Agent_Name=NULL, @Agency_Id_LB=NULL, @Agent_Id_LB=NULL, @Valuation_Date_LB=NULL, @Valuation_Amount_LB=NULL, @Agency_Id_VPM=NULL, @Agent_Id_VPM=NULL, @Valuation_Date_VPM=NULL, @Valuation_Amount_VPM=NULL, @vpm_old_or_new='N', @SO_AddressLine_1=NULL, @SO_AddressLine_2=NULL, @SO_AddressLine_3=NULL, @SO_CERSAI_NO=NULL, @SO_CERSAI_DATE=NULL, @VPM_CERSAI_NO='005'
, @VPM_CERSAI_DATE='15-Nov-2024',  @SH_CERSAI_NO=NULL, @SH_CERSAI_DATE=NULL, @STO_CERSAI_NO=NULL, @STO_CERSAI_DATE=NULL, @FD_CERSAI_NO=NULL, @FD_CERSAI_DATE=NULL, @PPF_CERSAI_NO=NULL, @PPF_CERSAI_DATE=NULL, @OTH_CERSAI_NO=NULL, @OTH_CERSAI_DATE=NULL, @BG_CODE=NULL, @BG_IFSC_CODE=NULL, @BG_BRANCH_NAME=NULL, @BG_BANK_NAME=NULL, @BG_BENEFICIARY_NAME=NULL, @BG_PURPOSE=NULL, @BG_VALUE=NULL, @BG_DATEOFISSUES=NULL, @BG_DATEOFCONFIMATION=NULL, @BG_VALIDATEMONTHS=NULL, @BG_EXPIRY_DATE=NULL, @BG_DATE_OF_RENEWAL=NULL, @BG_TYOFCHARGES=NULL, @BG_CustomerId=NULL, @MGN_ID=NULL, @Mfg_Year='06/11/2024 00:00:00', @Proposed='P', @Life=NULL, @Company=NULL, @Policy_No=NULL, @Policy_st_date=NULL, @End_Date=NULL, @Surrender_Amt=NULL, @Premium_Amt=NULL, @Frequency=NULL, @Sum_Assured=NULL, @Policy_Receivedate=NULL, @Policy_Releasedate=NULL, @Deal_Id=NULL, @Lead_Id=NULL, @MMI_ID=229, @Total_value_of_Machines='200000', @Name_of_Life_insured='007', @Property_Classification=NULL, @Property_Mortgage_Classification=NULL, @Age_of_property=NULL, @Built_up_area=NULL, @Built_up_value=NULL, @Total_Market_value=NULL, @Land_Value=NULL, @Distance_from_EFL_Core_branch=NULL, @Market_value_as_per_valuer=NULL, @PTODate='26-Nov-2024', @SO_address_pincode=NULL, @SO_Region=NULL, @SO_Taluka=NULL, @SO_Village=NULL, @OWNER_TYPE_Per=NULL
select @p17



--==============================
exec Usp_Mast_Product_Info @FLAG='SC',@LOAN_TYPE=57
exec [USP_TOTAL_BORR_DETAILS_OF_BORROWING_DATA] @TOT_CUSTOMERS='10295,',@Lead_Id=' 1399'
exec USP_FILL_DROPDOWN @FLAG='RELATION',@User_ID='0',@DDTEXT=NULL

declare @p3 varchar(max)
set @p3='NO'
exec [Usp_Institution_Details] @flag='CEB',@CUSTOMER_ID_EXP='10295,',@Msg=@p3 output
select @p3


exec [Usp_Institution_Details] @LEAD_ID=1399,@CUSTOMER_ID=10295,@FLAG='LBD'

USE EFL_LIVE

declare @p3 varchar(max)
set @p3='Saved Successfully'
exec Usp_Borrowing_details_Save @Flag='I',@MDTI_USERID=708,@Msg=@p3 output,@lead_id=10,@SourceSystem=1,@LiabilityType='Loans', @loantype_new=2, @InstitutionName='88|BANK OF INDIA', @PrincipalOutstanding=1000.0000,@JointLiability='N', @JointLiabilityPercentage=0.0000,@AccountNumber='7898',@SanctionAmount=789.0000, @EMIStartDate=NULL, @MOB='789', @Maturity=NULL,@InstallmentFrequency=1,@Amount=1500.0000,@ROIPercentage=89.0000,@NoofDefaultsint=89,@Considerforobligation='N',@IsBalanceTransfer='N', @ClosureAmount=78999.0000,@EndUseofLoan='NA',@Description='0',@SecurityGiven='0',@ClosureDate=NULL, @Comments='0',@Month='0',@Year='0', @EMIClearanceDateStatus='0', @NoofBouncings='0',@CIBIL=0, @dl6Months=0,@BankName='0',@Customer_id=16,@NewInternal=1, @txn_id = NULL


20087
20141

select @p3



exec [USP_COLLATERALS_ADD_MASTER] @Flag='VSO',@CustomerId='0$0' ;


USE EFL_Live

exec [usp_EEL_income_expenses_View_info] @FLAG='SENP',@LeadId=2246,@Customer_id=20225,@GridName='2'


Select * From Txn_EEL_income_salaried
Select * From Txn_EEL_income_self_employed_non_professional
Select * From Txn_EEL_income_self_employed_professional
Select * From Txn_EEL_income_other_info
Select * From Txn_EEL_income_agriculture_info

		Select CO_OWNER_LEAD_ID LEAD_ID, Total_Market_value Market_value From MASTER_SECURITY_OFFERED_INFO 
		Where CO_OWNER_LEAD_ID = @Lead_ID	--88 LAND&BUILDING
		Union All
		Select CO_OWNER_LEAD_ID, VPM_Present_Value From MASTER_VEHICLE_PLANT_MACHINARY_INFO	
		Where CO_OWNER_LEAD_ID = @Lead_ID	--125	MATCHINE
		Union All
		Select Lead_ID, Sum_Assured From mast_CollInsurance_Details	
		Where Lead_ID = @Lead_ID			--128	Insurance


Select CO_OWNER_LEAD_ID, VPM_Present_Value From MASTER_VEHICLE_PLANT_MACHINARY_INFO			--Total value of machines/Valuation amount(In Old)
Select CO_OWNER_LEAD_ID LEAD_ID, Total_Market_value Market_value From MASTER_SECURITY_OFFERED_INFO		--Property market value 
Select Lead_ID, Surrender_Amt From mast_CollInsurance_Details		--Insurance (Surrender value)


Select OLD_Or_New,* From MASTER_SECURITY_OFFERED_INFO order by 1 Desc	--OLD_Or_New

Select top(10) OLD_Or_New, VPM_Present_Value, Total_value_of_Machines,  * From MASTER_VEHICLE_PLANT_MACHINARY_INFO	oRDER BY txn_id dESC

Select CO_OWNER_LEAD_ID , Case When OLD_Or_New = 'O' THEN VPM_Present_Value ELSE 


declare @p3 varchar(max)
set @p3='Update Successfully'
exec [usp_Customer_Details_update] @flag='F',@Finan_Applicable='',@MSG=@p3 output,@MIIM_AccountID='',@Lead_id=0,@P_FEE_ID='',@P_FEE_DISCRIPTION='',@P_FEE_AMOUNT='',@P_FEE_PARCENTAGE='',@P_TIME_OF_COLLECTION_ID='',@P_BASED_ON_ID='',@User_Id=702,@P_AMORTIZATION='',@P_TENURE='',@P_GST='',@P_GST_AMOUNT='',@P_TDS='',@P_TDS_AMOUNT='',@IRR_Applicable='',@SDAmount='',@SDInstallmentNo='',@SDInterestType='',@Refund='',@SDDiffered_ROI='',@Cashcollamt='878.00|5000|',@Cash_RecptMonth='5||',@Loyalitybonus='78.00|50|',@Cash_Refund='N|N|',@Cash_Type='CC|DB|',@TOccrecptmonth='||',@CashTIME_OF_COLLECTIONID='|DD|'
select @p3

Select * From LOAN_APLLICATION_FEE_DETAILS

declare @p3 varchar(max)
set @p3='Update Successfully'
exec [usp_Customer_Details_update] @flag='F',@Finan_Applicable='',@MSG=@p3 output,@MIIM_AccountID='26',@Lead_id=98,@P_FEE_ID='',@P_FEE_DISCRIPTION='',@P_FEE_AMOUNT='',@P_FEE_PARCENTAGE='',@P_TIME_OF_COLLECTION_ID='',@P_BASED_ON_ID='',@User_Id=708,@P_AMORTIZATION='',@P_TENURE='',@P_GST='',@P_GST_AMOUNT='',@P_TDS='',@P_TDS_AMOUNT='',@IRR_Applicable='',@SDAmount='',@SDInstallmentNo='',@SDInterestType='',@Refund='',@SDDiffered_ROI='',@Cashcollamt='1000|1999|1111|2222|',@Cash_RecptMonth='||||',@Loyalitybonus='79|8|6|7|',@Cash_Refund='N|Y|Y|N|',@Cash_Type='DB|IN|DB|IN|',@TOccrecptmonth='||||',@CashTIME_OF_COLLECTIONID='0|0|BD|BD|'
select @p3


exec USP_EligibleLoanAmount_CalEFL @Lead_ID=421,@LoanAmount=200000.0000,@ROI=12,@Tenure_M=6

Select PotentialID,	Cashcolletral, * From Mast_TermsandConditions_Cashcolletral order by TXN_ID Desc ;


----============2024/12/31


USe EFL_Uat

Select Borrower_Lan_No, EFL_Lanno From Mast_Scheme_Details Where EFL_Lanno = 'LOAN000005024788' ;


Exec USP_EligibleLoanAmount_CalEFL


Exec Usp_CustomerDafaFletch_Info



Usp_StatusJayam_Info

exec [Usp_Mast_SanctionMitigates] @Lead_Id=5,@flag='J'
exec Usp_Mast_SanctionMitigates @Lead_Id='5',@Flag='A'
exec [Usp_Mast_SanctionMitigates] @Lead_Id=5,@flag='J'
exec Usp_Mast_SanctionMitigates @Flag='R'
exec Usp_Mast_SanctionMitigates @Flag='S'

declare @p11 varchar(1000)
set @p11='Case Holded Successfully'
exec [Usp_CoreDecisionForm_info] 
@Lead_ID=5,@Decision_Authority=NULL,@Decision_AuthName=NULL,@Decision_AuthNameOther=NULL,@Approved_Exposure=NULL,@Sanctioned_SIDBI=NULL,@LTV=NULL,@Payment_Terms=NULL,@PropOwner_Proof=NULL,@PropOwner_Copies=NULL,@MSG=@p11 
output,@Flag='H',@EMI_Bank_Name=NULL,@EMI_AcNo=NULL,@GroupTurnover_PerY=NULL,@BankingScore=NULL,@FH_MOS_Score=NULL,@DMS_Score=NULL,@Customer_Score=NULL,@Security_Score=NULL,@Ele_Bill_PerM=NULL,@IRR=NULL,@Sanction_SolarPurch_Expo=NULL,@Sanction_SolarPurch_Fina=NULL,@Sanction_StandMachine_Expo=NULL,@Sanction_StandMachine_Fina=NULL,@Sanction_LAPCapital_Expo=NULL,@Sanction_LAPCapital_Fina=NULL,@Sanction_BLCapital_Expo=NULL,@Sanction_BLCapital_Fina=NULL,@Sanction_Industrial_Expo=NULL,@Sanction_Industrial_Fina=NULL,@Sanction_BalanceTrans_Expo=NULL,@Sanction_BalanceTrans_Fina=NULL,@Oppor_SolarPurch_Expo=NULL,@Oppor_SolarPurch_Type=NULL,@Oppor_SolarPurch_Reason=NULL,@Oppor_StandMachine_Expo=NULL,@Oppor_StandMachine_Type=NULL,@Oppor_StandMachine_Reason=NULL,@Oppor_Industrial_Expo=NULL,@Oppor_Industrial_Type=NULL,@Oppor_Industrial_Reason=NULL,@Oppor_LAPCapital_Exposure=NULL,@Oppor_LAPCapital_Type=NULL,@Oppor_LAPCapital_Reason=NULL,@Oppor_BLCapital_Expo=NULL,@Oppor_BLCapital_Type=NULL,@Oppor_BLCapital_Reason=NULL,@Oppor_DebtConsol_Expo=NULL,@Oppor_DebtConsol_Type=NULL,@Oppor_DebtConsol_Reason=NULL,@Oppor_MachineLoanBT_Expo=NULL,@Oppor_MachineLoanBT_Type=NULL,@Oppor_MachineLoanBT_Reason=NULL,@Oppor_PropLoanBT_Expo=NULL,@Oppor_PropLoanBT_Type=NULL,@Oppor_PropLoanBT_Reason=NULL,@UserId=NULL,@NameOfManufacturer=NULL,@UpFrontMargin=NULL,@DefMargin=NULL,@DefMargin_FromMonth=NULL,@DefMargin_ToMonth=NULL,@NetTenure=NULL,@Payment_DisbursementTerms=NULL,@PersonalGuarantee=NULL,@With1SPDC=NULL,@CorporateGuarantee=NULL,@WithSPDC=NULL,@SPDCNumber=NULL,@SanctionConditions=NULL,@SanctionLetterConditions=NULL,@DisbursementConditions=NULL,@Rejection_Reasons_Basic=NULL,@Rejection_Reasons_Security_Related=NULL,@Rejection_Reasons_Financials_Banking_Related=NULL,@Rejection_Reasons_Business_Related=NULL,@Rejection_Reasons_Others=NULL,@modelid=NULL,@suppilerid=NULL,@TXN_IDS=NULL,@Hold_Remarks='Remarks save'
select @p11

Usp_CustomerDafaFletch_Info


USE EFL_LIVE
Select * From Sys.procedures order by modify_Date Desc ;

Usp_StatusJayam_Info
Usp_CustomerDafaFletch_Info
USP_GET_CUSTOMER_INFORMATION_QUERY_API

Select * From sys.procedures Where name like '%Schedu%' ;

----=================Customer Details Fetch

declare @p23 varchar(max)
set @p23='Customer Id 152686 Updated successfully:'
exec [Usp_Institution_Details] @flag='SU',@Branch_Office_Id=2,@Con_Name=NULL,@Con_Date_of_Birth=NULL,@Con_Occupation=NULL,@Con_Sex=NULL,@Con_Mobile_No=NULL,@Con_Telephone_No=NULL,@Con_Fax_No=NULL,@Con_Email_Address=NULL,@Con_Nationality_Id=0,@Con_Nationality_By_Id=NULL,@Com_Name_of_the_Business='Flow001',@Com_CIT_BIT_No='HCERT8596N',@Com_Licence_No='',@Com_Date_of_Incorporation='21-Jan-2023',@Com_validity='',@Com_Nature_of_Business='1',@Com_Location='9',@Com_Type_of_Business_Id=0,@RICB_Date='17 Jan 2025',@Customer_Type_Id='2',@MSG=@p23 output,@MIIM_AccountID='152686',@Doc_Name='',@Doc_Url='',@Family_Name='dfs|sd|',@Family_Relationship='Reference |Family Member|',@Family_Idcardno='gdf|gfd|',@Family_Contactno='8977897878|9878978878|',@Address_type_Name='Permanent Address|Registered Office|',@Address_type_Id='3|6|',@Address_Mailing='add01|dsads|',@Address_Gewog_Id='341|341|',@Address_Dzongkhag_Id='426|426|',@Address_Drungkhag_Id='17|17|',@Address_Village_Id='||',@Address_Ownership_Type_Name='Rented|Owned|',@Address_Ownership_Type_Id='1|2|',@Document_Id='1|2|',@Document_Remarks='||',@Document_file_name='Current_Schedule_Report@17_Jan_2025_08_50_33_PM.xls$|Migration_link_issues_Updated_13_Jan_25__002___1_@17_Jan_2025_08_50_49_PM.xlsx$|',@Document_file_path='Current_Schedule_Report@17_Jan_2025_08_50_33_PM.xls$|Migration_link_issues_Updated_13_Jan_25__002___1_@17_Jan_2025_08_50_49_PM.xlsx$|',@isPrimary_BANK='Yes|No|',@BRANCH_ADDRES='PBB 
MANGALORE|MIDC IND AREA  MAHAD|',@Bank_ID='1970|1970|',@IFSCCode='SBIN0004164|SBIN0007795|',@Bank_Name='STATE BANK OF INDIA|STATE BANK OF INDIA|',@Branch='PBB MANGALORE|MIDC IND AREA  
MAHAD|',@AccountNumber='8799878977|8977978989|',@AccountType='Current|Saving|',@DOCUMENT_TYPE_ID='1|2|',@Name_Of_Partner='share|share01|',@CID_NO='HCERT8596A|HCERT8596f|',@Share_holding_Percentage='8|8|',@Document_Name='Charge_Master_(3).xlsx|Charge_Master_(3).xlsx|',@Document_Url='~/Documnets/Charge_Master_(3)_1737127119644.xlsx|~/Documnets/Charge_Master_(3)_1737127147690.xlsx|',@Document_Signature_Name='',@Document_Signature_Url='',@Document_Biometric_Name='',@Document_Biometric_url='',@Address_Country_Id='0|0|',@RICB_Com_Organization_Type='16',@Family_Nationality='|Select|',@Employee=NULL,@Board_of_Directors=NULL,@User_Id=970,@RICB_CON_Salutation=NULL,@RICB_COM_Salutation=NULL,@Sh_Nationality_Id='||',@Con_FirstName=NULL,@Con_LastName=NULL,@Con_MiddleName=NULL,@Con_GroupId='1',@Con_FirmName=NULL,@Con_ClientPolitiallyExposed=NULL,@Con_DistanceFromSany=NULL,@Family_Email='7998@gmail.com|879@gmail.com|',@Family_RelationId='1|2|',@Address_Pincode='518004|518005|',@Address_DistanceFromSany='20|30|',@Address_Pan='||',@Sh_Email='asd@gmail.com|ad@gmail.com|',@Sh_Mobile='8978978978|8978978978|',@pan=NULL,@RICB_Adhar_No='87987987987987897897',@UG_Applicant_Type=0,@UG_RelationShip=NULL,@UG_Constitution=16,@UG_Category=NULL,@UG_Nationality=NULL,@UG_TAN='8798789789789798',@UG_Passport_No=NULL,@UG_Passport_Expiry_Date=NULL,@UG_Dr_Licence_No=NULL,@UG_Dr_Loecence_Expiry_Date=NULL,@UG_MotherMaidenName=NULL,@UG_Qualification=NULL,@UG_Marital_Status=NULL,@UG_Customer_Segment=7,@UG_Date_Of_Comencement='07-Jan-2015',@UG_Type_of_Enterprices=1,@UG_Region=5,@UG_Industry=2,@UG_Sub_Industry=1740,@UG_CSC_Type=1,@UG_LOB='',@UG_Udyam_Received='Y',@UG_Udyam_Regi_No='87987987987987897897',@UG_Udyam_Date='08-Jan-2025',@UG_relationship_WithInst='Y',@UG_typeof_relationship=1,@UG_yearsinbusiness='10',@UG_monthsinbusiness='0',@UG_Turnover='900000',@UG_TotalYearlyPurchaseValue='900000',@UG_MgmtExpInYears='2',@UG_MgmtExpInMonths='24',@UG_Scm_ApplicantType='1',@UG_AnchorDealID='87987987987',@Misc_Type='type|type01|',@Misc_Value='type|type01|',@Family_Relationship_New='Co-applicant|Select|',@Family_RelationshipWithInst='Yes|No|',@Address_Mailing_2='add02|fds|',@Address_IsMailingAddress='Yes|No|',@Address_Phoneno='7898978978|7897897898|',@Address_MobileNo='8799878978|7987897897|',@Address_LandMakr='landmark|fsd|',@Address_EmailAddress='789@gmail.com|897@gmail.com|',@Bank_MinimumBal='1000|2000|',@Bank_MaximumBal='1500|15000|',@Bank_AverageBal='||',@Bank_NoOfYearsHeld='9|9|',@Bank_ChequeReturns='9|9|',@Bank_Remarks='9|9 |',@UG_CIN='CIN002258979878979878897',@ProfilerRisk='Low',@CKYC_NO='CKYC00225588',@CKYC_DATE='09-Jan-2025',@Customer_Branch_id=2,@Cifno='',@RICB_Corporate='Y',@Voter_id=NULL,@Ind_hdnbusiness=NULL,@Ind_hdnsector=NULL,@Ind_hdnsubsector=NULL,@New_LEi='',@Required_pan='Y',@rq_pan=NULL,@Applicable_sanction='Y|N|',@Full_Path='E:\Applications\EFL_Migration_1\ScanDoc\CustomerDocuments/Current_Schedule_Report@17_Jan_2025_08_50_33_PM.xls|E:\Applications\EFL_Migration_1\ScanDoc\CustomerDocuments/Migration_link_issues_Updated_13_Jan_25__002___1_@17_Jan_2025_08_50_49_PM.xlsx|',@Address_gst_reg='0|0|',@Com_CompanyVoterid='',@GstNo='26AAAAA0000A1Z1',@GstApp='Y'
select @p23

USE EFL_Migration
exec [Usp_Institution_Details] @CUSTOMER_ID='152686',@Flag='BAD'
exec [Usp_Institution_Details] @FLAG='MAI',@CUSTOMER_ID='152686',@LEAD_ID=''RICB_COM_Nature_of_Business_Name
exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID=152686
exec Usp_Institution_Details @CUSTOMER_ID=152686,@FLAG='FD'
exec Usp_Institution_Details @CUSTOMER_ID=152686,@FLAG='TSH'
exec [Usp_Institution_Details] @LEAD_ID=152686,@CUSTOMER_ID=152686,@FLAG='DV '
exec Usp_Institution_Details @FLAG='MID',@CUSTOMER_ID='152686'		--MISC Type and Values
exec USP_FILL_AUTOCOMPLETE @FLAG='CUSTNAM',@Prefix='saheb',@User_ID=0
exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID=151486

Select RICB_COM_Nature_of_Business, UG_Scm_ApplicantType , UG_Applicant_Type , UG_Customer_Segment, RICB_Corporate From Mast_Account_Info(nolock)

exec USP_FILL_AUTOCOMPLETE @FLAG='CUSTNAM',@Prefix='69742',@User_ID=0		--Custmor search
exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID='69742'			--Customer Details
exec Usp_Institution_Details @CUSTOMER_ID=69742,@FLAG='FD'	--Family Details
exec Usp_Institution_Details @FLAG='MID',@CUSTOMER_ID='69742'	--
exec [Usp_Institution_Details] @CUSTOMER_ID='69742',@Flag='BAD'	--Bank Deatils
exec [Usp_Institution_Details] @LEAD_ID=69742,@CUSTOMER_ID=69742,@FLAG='DV '	--Document
exec [Usp_Institution_Details] @FLAG='MAI',@CUSTOMER_ID='69742',@LEAD_ID=''

exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID=151955			--Customer Details
exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID=15269			--Customer Details

exec USP_FILL_AUTOCOMPLETE @FLAG='CUSTNAM',@Prefix='152691',@User_ID=0		--Custmor search
exec [Usp_Institution_Details] @FLAG='VD',@CUSTOMER_ID='152691'			--Customer Details
exec Usp_Institution_Details @CUSTOMER_ID=152691,@FLAG='FD'	--Family Details
exec Usp_Institution_Details @FLAG='MID',@CUSTOMER_ID='152691'	--
exec [Usp_Institution_Details] @CUSTOMER_ID='15269',@Flag='BAD'	--Bank Deatils
--exec [Usp_Institution_Details] @LEAD_ID=69742,@CUSTOMER_ID=69742,@FLAG='DV '	--Document
exec [Usp_Institution_Details] @FLAG='MAI',@CUSTOMER_ID='152691',@LEAD_ID=''

Select * From Mast_lead_info Where accountID = 152691 ;

-----====TC Screen TC Tab
USe EFL_Migration ;
exec [Usp_Get_DisbTermsandConditionsData] @LEADID=82362	;--terms and Conditions Screen Terms and conditions fetch

SalesEmployee	SalesEmployeeID	DSAEmployee	DSAEmployeeID 
Shubham  Gour	3	Sales 	642
CreditofficerName	CreditofficerID
Aadilkhan Bismillakhan Pathan	1365

declare @p26 varchar(max)
set @p26=NULL
exec [Insert_Management_Details] @OPERATION='I',@RI_CC_Proposal_number='',@RI_Loan_Appliation_Date='05-Jan-2028',@RI_Client_Name='Bussiness008',@RI_Nation_Id_CIT_BIT_No='',@RI_Loan_Type_Id=42,@RI_Loan_Product_Id=40,@RI_Purpose_of_Loan_Id='14',@RI_SECTOR_Id=0,@RI_SUB_SECTOR_Id=0, @RI_Principal_Repayment_Mode='30',@RI_Interest_Repayment_Mode='30',@RI_LOAN_AMOUNT='3000000',@RI_ROI='21.57',@RI_TENOR='24',@RI_CHECK='NO',@Lead_id=' 2632',@CustomerId=NULL,@Mapping_CUSTOMER_ID=NULL,@CustomerName=NULL,@Aadhar_ID=NULL,@PanCard=NULL,@MobileNo=NULL,@LoanrelationID=NULL,@STAKE_HOLDING=NULL, @Msg=@p26 output,@SR_Income_Details=NULL,@SR_Source_Details=NULL,@SR_Amount=NULL,@MF_Means_of_Financing_Id=NULL,@MF_Means_of_Financing=NULL,@MF_Percentage=NULL,@MF_Amount=NULL, @DB_Financial_Institution_Id=NULL,@DB_Financial_Institution=NULL,@DB_Loan_Type_Id=NULL,@DB_Loan_Type=NULL,@DB_Ac_No=NULL,@DB_Loan_Amount=NULL,@DB_Os_Balance=NULL, @DB_Security_Details=NULL,@DB_Status=NULL,@DB_Comments=NULL,@SNAP_Project_Name=NULL,@SNAP_Land=NULL,@SNAP_Factory_Building=NULL,@SNAP_Site_Development=NULL, @SNAP_Pre_Operative=NULL,@SNAP_Contingencies=NULL,@SNAP_Interest_During_Construction=NULL,@Document_Id=NULL,@Document_Remarks=NULL,@Document_file_name=NULL, @Document_file_path=NULL,@DOCUMENT_TYPE_ID=NULL,@P_FEE_ID=NULL,@P_FEE_DISCRIPTION=NULL,@P_FEE_AMOUNT=NULL,@P_FEE_PARCENTAGE=NULL,@P_TIME_OF_COLLECTION_ID=NULL,@P_BASED_ON_ID=NULL,@Bank_ID=NULL,@BANK_BRANCH=NULL,@AccountNumber=NULL,@AccountType=NULL,@IFSCCode=NULL,@Bank_Name=NULL,@MCIR_Code=NULL,@ACCOUNT_HOLDER_NAME=NULL,@IS_MAIN_ACCOUNT=NULL,@P_AMORTIZATION=NULL,@P_TENURE=NULL,@SR_Type=NULL,@SNAP_Furniture_Fixture_equipment=NULL,@SNAP_Power_substation=NULL,@SNAP_PlantAndMachinery=NULL,@SNAP_Document_Name=NULL,@SNAP_Document_Path_url=NULL,@Monthly_Net=NULL,@SR_Document_Name=NULL,@SR_Document_Path_url=NULL,@EX_Exposure_Id=NULL,@EX_Exposure_Name=NULL,@EX_Ac_No=NULL,@EX_Loan_Product_Category_Id=NULL,@EX_Loan_Product_Category_Name=NULL,@EX_Sanction_Amount=NULL,@EX_OS_Amount=NULL,@EX_Date=NULL,@USERID='712',@IDC_VALUE='0',@EX_Status=NULL,@EX_Commitment=NULL,@Expected_EMI=NULL,@EX_AC_HOLDER_NAME=NULL,@DSE_ID=0
,@ASSIGN_TO_ID=10,@LOAN_BRANCH_ID=266
,@DEALER_ID=651,@Machine_BussinessUnit_Id=NULL,@Machine_Machine_Id=NULL,@Machine_NoOfUnits=NULL,@Machine_Cost=NULL,@Machine_LTV=NULL,@Machine_DownPayment=NULL,@Machine_IRR=NULL, @Machine_IncludeGST=NULL,@Machine_FundingAmount=NULL,@Machine_NormalMoratoriumPeriod=NULL,@Machine_ServiceCharges=NULL,@Machine_KLI=NULL,@Machine_Amount=NULL,@P_GST=NULL, @P_GST_AMOUNT=NULL,@P_TDS=NULL,@P_TDS_AMOUNT=NULL,@Machine_GST=NULL,@Machine_TCS=NULL,@Machine_Is_TCS_collect_upfront=NULL,@Machine_Asset_Price=NULL, @Machine_Price_Consider_for_Credit_Sale=NULL,@Machine_Credit_Sale=NULL,@Machine_Premium_Collection_Mode=NULL,@Machine_Total_Credit_Sale_Amount=NULL,@InterestType='2', @Fixed='0',@Loan_PLR_Type=NULL,@IRR='0',@TDSApplicable='0',@Consortium_Flag='0',@SpreadRestFrequent='0',@FlatRate='0',@Trunch='Y',@FeesandCharges='0', @MDI_type_Of_Insurance=NULL,@MDI_insurance_Companies=NULL,@MDI_Policy_Numbert=NULL,@MDI_Coverrage_Type=NULL,@MDI_Premium_Amount=NULL,@MDI_Paid_Amount=NULL, @MDI_Renewal_Premium_Date=NULL,@MDI_Sum_Assured=NULL,@MDI_Tunor=NULL,@MDI_Meturity_Date=NULL,@MDI_Nominee_Name=NULL,@MDI_Nominee_Relation=NULL,@MDI_DOB=NULL, @LEAD_IDS=' 2632',@IRR_Applicable=NULL,@TDS_Yes_No='N',@BRANCH_ADDRES=NULL,@Type_of_Insurance=0,@MSD_MachineCost=3000000.0000,@MSD_Insurance=0.0000,@MSD_ManagementFee=0.0000, @MSD_GrossAmount=3000000.0000,@MSD_DownPayment=0.0000,@MSD_FinanceAmount=3000000.0000,@MSD_Tenure=24,@MSD_Moratorium_Period='0',@MSD_MarginMoney=0.0000, @MSD_SecurityDeposit=0.0000,@MSD_PPR=0.0000,@NetAmount=0.0000,@MSD_Advance_EMIAmount=0.0000,@MSD_NoOf_AdvanceEMI=0,@MSD_DeferredSD=0.0000,@MSD_DeferredSD_Months=0, @MSD_SDInterest=0.0000,@MSD_Deferred_SDInterest=0.0000,@MSD_RefundableSD=0.0000,@MSD_AdjustableSD=0.0000,@MSD_Adjustment_Lastperiod=0,@MSD_AssuredPPR=0.0000, @CreditTenure='0',@SD_GROSS_AMOUNT=',',@SD_NO_OF_CERTIFICATES=',',@SD_RECEIPT_DATE=',',@SD_ROI=',',@SD_INS_IND_ID=',',@SD_INS_IND_TYPE=',',@SD_NOMINEE=',', @SD_NOMINEE_RELATIONSHIP=',',@SD_NOMINEE_DOB=',',@SD_Master_ID=',',@SDDiffered=NULL,@SDInstallmentNo=NULL,@SDInterestType=NULL,@Refund=NULL,@SDDiffered_ROI=NULL, @Cashcollamt=NULL,@Cash_RecptMonth=NULL,@Loyalitybonus=NULL,@Cash_Refund=NULL,@Cash_Type=NULL,@Rate_Flag='E 
',@EMI_TYPE='E',@ROIBased='0',@EXPECTED_DISB_DATE='2025-02-02 00:00:00',@MRI_InterestCapitalisedDate=NULL,@MONTH_END_PAYMENTS='1',@Prin='0',@MORATORIUM_TYPE='N', @PriRepayDATE='01-Apr-2025',@Nearestprecision='1',@TrancheAllowed='Y',@FeeCollectionBaseOn='D',@Prnalcharges='1',@CoLenderType='1',@CoLenderName='0',@CoLenderPerentageofloanamount='0', @CoLenderROI='0'
,@CoLenderCommision='0',@chktsar='0',@chktsarAmount='0',@Ratetypeflag='N',@RestFlag='0',@FixedFor='',@ResetDate='',@Frequency='1',@Remark='',@BorkenPeriod='2',@chkInterest='Y'
,@InterReStDate='01-Apr-2025',@Mlp_If_Morotorium_Allowed='N',@ROUND_OFF='G',@Orderofrecovery='1',@Preclosurepenalty='0',@Flowtype=1,@Loantype=14,@Months=24, @SDAmount=NULL, @MarginMoneyAdjustbleAmount=0.0000
,@OutflowWithPPR=21.5700,@OutflowWithoutPPR=21.5712,@NewFlatRate=12.0000,@Exposure=3000000.0000, @ACIrr=21.5700,@ENPV=4026.0000,@NetExposure=0.0000, @EMI_Schedule='', @DeduactionIMDFee=0.0000
,@FEETotal=0.0000,@Tunor2=24,@PrinStart='1',@Purpose_Description='das',@AdvanceCollectionType='2',@EMIBasedROI=0.0000, @GapDaysUpto='2025-03-01 00:00:00',@GapDays=27,@SDPeriodforregularSD=0,@EMIAmount='',@FromInst='',@ToInst='',@GapDaysInterest=27000.0000,@NatureofBusiness='0', @MSD_RepaymentType='Arreares', @Loaneligibility=0.0000,@LoanFOIR=0.0000,@LoanLTV=2272727.2700,@Subvention=0.0000,@IRRBasedon=2,@IntrType='F',@CustomerIds='20127|20068|', @LoanSPDCID='01|3|', @Connector='1',@ASSIGN_Credit_officer=95,@InterestonSDispayableFor=2,@InterestonSDispayableForAmt=0.0000,@CreditPeriod=0.0000, @InterestPayablesameRate='N', @MorPrin1=0,@cateType='NaN',@FlatROI=12,@KCFIRR=21.57
select @p26

USe EFl_live

Select * From get

Select * From MAST_DOCUMENTS_MASTR_INFO ;


Drop table MAST_DOCUMENTS_MASTR_INFO ;

--USe EFl_Migration
Select * From MAST_DOCUMENTS_MASTR_INFO ;
Select * Into MAST_DOCUMENTS_MASTR_INFO FROM [EFL_Migration].dbo.MAST_DOCUMENTS_MASTR_INFO


Select * From Txn_Document_Configuration

USE EFL_LIVE
select * from EMPLOYEE_INDUCTION_DETAILS where eii_emp_code='12'

select * from Mast_New_DSA_Employee where MNDE_Emp_Code

----
USE EFL_LIVE
Select * From MAST_DOCUMENTS_MASTR_INFO ;
Select * Into MAST_DOCUMENTS_MASTR_INFO_20250203 FROM MAST_DOCUMENTS_MASTR_INFO

DELETE FROM MAST_DOCUMENTS_MASTR_INFO
DBCC Checkident('MAST_DOCUMENTS_MASTR_INFO',Reseed,0)

SET IDENTITY_INSERT MAST_DOCUMENTS_MASTR_INFO ON
INSERT INTO MAST_DOCUMENTS_MASTR_INFO
(
TXN_ID,DOC_CODE,DOC_NAME,CREATED_BY,CREATED_ON,Type

)
SELECT TXN_ID,DOC_CODE,DOC_NAME,CREATED_BY,CREATED_ON,Type
FROM Efl_Migration.dbo.MAST_DOCUMENTS_MASTR_INFO 
SET IDENTITY_INSERT MAST_DOCUMENTS_MASTR_INFO Off


--Client info Add CIF number in search
exec USP_FILL_AUTOCOMPLETE @FLAG='CUSTNAM',@Prefix='%%%',@User_ID=0



exec [USP_COLLATERALS_ADD_MASTER] @Flag='CWVPM',@Lead_Id='62799',@COLLATERAL_CODE='263225'
exec USP_COLLATERALS_ADD_MASTER @Lead_Id='62799',@FLAG='GPD'
exec [USP_SECURITY_SCREEN_DATA] @Flag='INS',@Lead_Id=60081
exec [USP_SECURITY_SCREEN_DATA] @Flag='VPM',@Lead_Id=60081
VPM_Manufacturer_Year
NULL

exec [USP_COLLATERALS_ADD_MASTER] @Flag='CWVPM',@Lead_Id='81905',@COLLATERAL_CODE='263223'
exec USP_COLLATERALS_ADD_MASTER @Lead_Id='81905',@FLAG='GPD'

exec [USP_COLLATERALS_ADD_MASTER] @Flag='VVPM',@CustomerId='81905$0'
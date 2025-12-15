

USE EFL_Live_29052025 ;
USE Pre_live_EFL_2 ;

--Select * From Sys.tables WHERE NAME LIKE '%EELPD_TVR_DEC24%'
	Select Count(*) FROM EELPD_TVR_DEC24_20250806$
	Select Count(*) FROM EELPD_TVR_DEC24_20250806$_MetaData20250807		--EFL_Live_29052025
	Select Count(*) FROM EELPD_TVR_DEC24_20250806$_MetaData20250905		--Pre_live_EFL_2
	
-----------------------------------========================================
	--Select top 100 * From sys.tables WHERE name like '%$%' Order by Create_Date Desc
	--Select * Into EELPD_TVR_DEC24_20250806$ From [EFL_Live_29052025].dbo.EELPD_TVR_DEC24_20250806$

	 SELECT * FROM Mast_TVR_Info
	 SELECT * FROM Txn_TVR_Details 
	 SELECT * FROM leadinfo

	 SELECT A.txn_id, Name, Val_Data 
	 FROM Mast_TVR_Info(nolock)A
	 LEFT JOIN Txn_TVR_Details (nolock)B on B.TVR_ID = A.txn_id
	 ORDER BY lead_id 
 
	 SELECT COUNT(*) FROM EELPD_TVR_DEC24_20250806$	--191040 (Select (191040 - 190860) )
	
	 SELECT APPLICATION_NUMBER, LOAN_ACCOUNT_NO, [CIF Number], CREATION_DATE, Vertical, Attribute, Value, txn_id
	 FROM EELPD_TVR_DEC24_20250806$
 
	 ---checking for duplicate
	 SELECT LOAN_ACCOUNT_NO, Count(LOAN_ACCOUNT_NO) Cnt
	 FROM EELPD_TVR_DEC24_20250806$ 
	 GROUP BY LOAN_ACCOUNT_NO
	 HAVING Count(LOAN_ACCOUNT_NO) > 12
 
	 SELECT DISTINCT Attribute From EELPD_TVR_DEC24_20250806$

	 --ALTER TABLE EELPD_TVR_DEC24_20250806$ ADD JYM_LEAD_ID INT NULL ;
	 --ALTER TABLE EELPD_TVR_DEC24_20250806$ ADD JYM_TVR_ID  INT NULL ;
	 --ALTER TABLE EELPD_TVR_DEC24_20250806$ ADD JYM_Exist  INT NULL ;
	 
	------Update Jym Lead Id to check given data in migrated records or not
	SELECT APPLICATION_NUMBER, LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID , I.JYM_TVR_ID
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELPD_TVR_DEC24_20250806$ I
	JOIN LeadInfo L ON I.APPLICATION_NUMBER = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	--(190860 rows affected) Completion time: 2025-08-07T11:26:45.0166007+05:30
	--(180 records are not in migration list)

	SELECT Distinct APPLICATION_NUMBER, LOAN_ACCOUNT_NO FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID is not NULL
		-- 15 leads of 180 records are from new migration

	-----Checking for Master Matching Records 
	SELECT DISTINCT I.Attribute, I.txn_id, M.txn_id, M.Name--, I.JYM_TVR_ID
	--Update I SET JYM_TVR_ID = M.txn_id
	From EELPD_TVR_DEC24_20250806$ I
	LEFT JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id --WHERE M.txn_id is null
	ORDER BY I.txn_id
	--(191040 rows affected) Completion time: 2025-08-07T12:33:33.5891534+05:30

	--Update EELPD_TVR_DEC24_20250806$ SET JYM_TVR_ID = NULL WHERE JYM_LEAD_ID is NULL AND JYM_TVR_ID IS not Null

	------Checking For Existing Records in TXN table
	SELECT Distinct APPLICATION_NUMBER, LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, T.*
			, T.Lead_id, I.JYM_Exist
			, I.JYM_TVR_ID, I.txn_id , M.txn_id, T.Val_Data, I.Value
	--UPdate I SET JYM_Exist = '1'
	FROM EELPD_TVR_DEC24_20250806$ I
	LEFT JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id
	JOIN Txn_TVR_Details T ON I.JYM_LEAD_ID = T.Lead_id AND I.txn_id = T.TVR_ID
	Order by I.JYM_LEAD_ID, I.txn_id
	----(84 rows affected) Completion time: 2025-09-05T12:25:21.7456962+05:30
	----7 Lead ID records are already exist in data base (77+7=84 Records are exist) 
	
	--------Exist Check in live
	SELECT Distinct Lead_id , * 
	FROM Txn_TVR_Details
	WHERE Lead_id in ('34328' , '33941' , '43499' , '33157' , '38518' , '22881' , '35032')		--77+7 = 84

	SELECT Count(*) FROM EELPD_TVR_DEC24_20250806$			--191040
	
	SELECT Count(*) FROM EELPD_TVR_DEC24_20250806$ 
	WHERE JYM_LEAD_ID is not Null 
		AND JYM_TVR_ID is not null 
		AND JYM_Exist IS NULL		--174878 (pre live 174955 - 84 = 174878)
	
	SELECT * FROM EELPD_TVR_DEC24_20250806$ Where JYM_LEAD_ID = 33941 AND TXN_ID = 13
	SELECT * FROM Txn_TVR_Details Where LEAD_ID = 33941 AND TVR_ID = 13

	--USE EFL_Live_29052025
	----------------------=============================================
	Select * From Sys.tables Where Name like '%Txn_TVR_Details%'

	SELECT * INTO Txn_TVR_Details_backup20250905 FROM Txn_TVR_Details
		--(34344 rows affected) Completion time: 2025-09-05T14:39:42.3865395+05:30
	SELECT * FROM Txn_TVR_Details_backup20250905

	
	--Deleting Existing records to match same as Finone data
	SELECT Distinct I.* --Distinct APPLICATION_NUMBER, LOAN_ACCOUNT_NO, I.JYM_LEAD_ID, T.Lead_id
	--Delete T
	FROM EELPD_TVR_DEC24_20250806$ I
	JOIN Txn_TVR_Details T ON I.JYM_LEAD_ID = T.Lead_id 
	ORDER BY I.JYM_LEAD_ID , txn_id
		----(84 rows affected Which are exist in migration data and Txn table)
	--Take Conformation from Both team

	--SELECT * INTO #Txn_TVR_Details FROM Txn_TVR_Details Where 1 = 2
	--SELECT * FROM Txn_TVR_Details order by 1 Desc

	INSERT INTO Txn_TVR_Details
		(	Lead_id, TVR_ID, Val_Data, userid, Timestamp )
	SELECT I.JYM_LEAD_ID, I.txn_id,  I.Value , 1 userid, getdate() Timestamp
	FROM EELPD_TVR_DEC24_20250806$ I
	--JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id
	WHERE JYM_LEAD_ID is not Null --AND JYM_Exist IS NULL			

	--(190860 rows affected) Completion time: 2025-08-08T19:04:06.4892605+05:30 (After Deleting Existing 84 With TVR_ID 13 )
		--SELECT 190860 - 84 = 190776 has to

	-------Fetch For Validation
		
	SELECT L.OldLeadId APPLICATION_NUMBER, L.OldLan LOAN_ACCOUNT_NO, '' [CIF Number], T.Timestamp CREATION_DATE, '' Vertical
		, Case When T.TVR_ID = 13 Then 'End use Code' ELSE M.Name END Attribute
		, T.Val_Data Value, T.TVR_ID txn_id, T.Lead_id JYM_LEAD_ID
	--INTO EELPD_TVR_DEC24_20250806$_MetaData20250905
	FROM Txn_TVR_Details(nolock) T
	JOIN LeadInfo(nolock) L ON T.Lead_id = L.LeadId
	LEFT JOIN Mast_TVR_Info(nolock) M ON T.TVR_ID = M.txn_id 
	WHERE cast(T.Timestamp as Date)  = '2025-09-05'
	--WHERE T.Lead_id  = 54870
	ORDER BY L.OldLeadId , T.TVR_ID
		
	--(190783 rows affected) Completion time: 2025-08-07T18:41:12.1191094+05:30

	Select TOP 1 * FROM EELPD_TVR_DEC24_20250806$_MetaData20250905 --Pre_Live_EFL_2
	Select TOP 1 * FROM EELPD_TVR_DEC24_20250806$_MetaData20250807 --EFL_Live_29052025
	Select Count(*) FROM Txn_TVR_Details

	--Select 225120 - 190860 = 34260

	SELECT Count(*) FROM Txn_TVR_Details_backup20250905 --34344

	--USE EFL_Live_29052025
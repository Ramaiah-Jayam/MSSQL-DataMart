
USE EFL_Live

	 SELECT * FROM Mast_TVR_Info
	 SELECT * FROM Txn_TVR_Details 
	 SELECT * FROM leadinfo

	 SELECT A.txn_id, Name, Val_Data 
	 FROM Mast_TVR_Info(nolock)A
	 LEFT JOIN Txn_TVR_Details (nolock)B on B.TVR_ID = A.txn_id
	 ORDER BY lead_id 

	 SELECT A.txn_id, Name, Val_Data , B.*
	 FROM Txn_TVR_Details (nolock)B 
	 LEFT JOIN Mast_TVR_Info(nolock)A on B.TVR_ID = A.txn_id
	 WHERE A.txn_id IS NULL
	 ORDER BY lead_id 

	 SELECT COUNT(*) FROM EELPD_TVR_DEC24_20250806$	--191040 (Select 191040 - 190860 => 180 )

	------Update Jym Lead Id to check given data in migrated records or not
	
	SELECT APPLICATION_NUMBER, LOAN_ACCOUNT_NO, L.LeadId , I.JYM_LEAD_ID , I.JYM_TVR_ID
	--UPDATE I SET JYM_LEAD_ID = L.LeadId
	FROM EELPD_TVR_DEC24_20250806$ I
	JOIN LeadInfo L ON I.APPLICATION_NUMBER = L.OldLeadId AND I.LOAN_ACCOUNT_NO = L.OldLan
	WHERE ISNULL(JYM_LEAD_ID, 0) <> ISNULL(L.LeadId, 0)

	--(190860 rows affected) Completion time: 2025-08-07T11:26:45.0166007+05:30
	--(180 records are not in migration list)

	SELECT DISTINCT APPLICATION_NUMBER, LOAN_ACCOUNT_NO FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID is NULL 
	SELECT  APPLICATION_NUMBER, LOAN_ACCOUNT_NO FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID is NULL
		-- 15 leads of 180 records are from new migration

		-- Tatal leads Select 15920 - 15 = 15905  (Migrating leads)
		-- Select 15920 * 12			= 191040 Total records
		-- Select 15905 * 12			= 190860 Migrating leads
		-- Select 191040 / 15920 		= 12 Each lead contain records


	-----Checking for Master Matching Records 
	SELECT I.Attribute, I.txn_id, M.txn_id, M.Name	--, I.JYM_TVR_ID
		--Update I SET JYM_TVR_ID = M.txn_id
	From EELPD_TVR_DEC24_20250806$ I
	JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id 
	--WHERE M.txn_id is null
	--WHERE isnull(I.JYM_TVR_ID, '') <> isnull(M.txn_id, '')
	ORDER BY I.JYM_LEAD_ID , M.txn_id
	--(191040 rows affected) Select 175120 + 15905
		

	SELECT DISTINCT I.Attribute, I.txn_id, M.txn_id, M.Name	--, I.JYM_TVR_ID
	From EELPD_TVR_DEC24_20250806$ I
	LEFT JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id --WHERE M.txn_id is null
	ORDER BY I.txn_id

	SELECT * FROM Mast_TVR_Info

	------Checking For Existing Records in TXN table
	--Alter table EELPD_TVR_DEC24_20250806$ ADD JYM_Exist_live INT NULL ;

	SELECT Distinct JYM_LEAD_ID, JYM_Exist, JYM_Exist_live
		--UPdate I SET JYM_Exist_live = 1
	FROM EELPD_TVR_DEC24_20250806$ I
	--LEFT JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id
	JOIN Txn_TVR_Details T ON I.JYM_LEAD_ID = T.Lead_id AND I.txn_id = T.TVR_ID
	
	SELECT * FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_Exist = 1	--Select 84/12 = 7 leads in PreLive
	SELECT * FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_Exist_live = 1	--Select 120/12 = 10 in Live 

	--------Exist Check in live
	Select * From EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID in ('34328' , '33941' , '43499' , '33157' , '38518' , '22881' , '35032')	
	Select * From EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID in ('38125' , '35057' , '27363' )

	SELECT Lead_id , * FROM Txn_TVR_Details WHERE Lead_id in ('34328' , '33941' , '43499' , '33157' , '38518' , '22881' , '35032')		--77+7 = 84

	SELECT * FROM EELPD_TVR_DEC24_20250806$ WHERE JYM_LEAD_ID in (38125 , 35057 , 27363 )	
	SELECT Lead_id, * FROM Txn_TVR_Details WHERE Lead_id in ( 38125 , 35057 , 27363)		-- 33+3 = 36
	

	SELECT APPLICATION_NUMBER, LOAN_ACCOUNT_NO, I.JYM_LEAD_ID , T.*
			--, T.Lead_id, I.JYM_Exist
			--, I.JYM_TVR_ID, I.txn_id , M.txn_id, T.Val_Data, I.Value
	FROM EELPD_TVR_DEC24_20250806$ I
	LEFT JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id
	JOIN Txn_TVR_Details T ON I.JYM_LEAD_ID = T.Lead_id AND I.txn_id = T.TVR_ID
	Order by I.JYM_LEAD_ID, I.txn_id

	----120 Records are existed in Application
	----10 Lead ID records are already exist in data base (Select 10 * 11 + 10 = 120 Records are exist) 

--=================== Migration
	SELECT Count(*) FROM EELPD_TVR_DEC24_20250806$ 
	WHERE JYM_LEAD_ID is not Null			--190860
		AND txn_id is not null				-- 190860
		--AND JYM_TVR_ID is not null 
		AND JYM_Exist_live IS NULL			--190740 + 120 = 190860


	SELECT * INTO Txn_TVR_Details_backup20251213 FROM Txn_TVR_Details --Where 1 = 2
	SELECT Count(*) FROM Txn_TVR_Details_backup20251213 order by 1 Desc			--=> Select 43680 + 190740 ==> 234420
				
	SELECT * INTO #Txn_TVR_Details FROM Txn_TVR_Details --Where 1 = 2
	SELECT Count(*) FROM #Txn_TVR_Details order by 1 Desc			--=> Select 43680 + 190740 ==> 234420
				
	
	INSERT INTO Txn_TVR_Details
		( Lead_id, TVR_ID, Val_Data, userid, Timestamp )
	SELECT I.JYM_LEAD_ID, I.txn_id,  I.Value , 1 userid, getdate() Timestamp
	FROM EELPD_TVR_DEC24_20250806$ I
	--JOIN Mast_TVR_Info M ON I.txn_id = M.txn_id
	WHERE JYM_LEAD_ID is not Null AND JYM_Exist_live IS NULL			
	
	-- SELECT 190860 - 120 = 190740 records are going to migrate
	-- If We Deleting Existing 84 With TVR_ID 13 then 190860 are going to migrate )

	
--(190740 rows affected) Completion time: 2025-12-13T14:50:58.7940147+05:30

---Fetch For Validation
		
	SELECT L.OldLeadId APPLICATION_NUMBER, L.OldLan LOAN_ACCOUNT_NO, '' [CIF Number], T.Timestamp CREATION_DATE, '' Vertical
		, Case When T.TVR_ID = 13 Then 'End use Code' ELSE M.Name END Attribute
		, T.Val_Data Value, T.TVR_ID txn_id, T.Lead_id JYM_LEAD_ID
	INTO EELPD_TVR_DEC24_20250806$_MetaData20251213$
	FROM Txn_TVR_Details(nolock) T
	JOIN LeadInfo(nolock) L ON T.Lead_id = L.LeadId
	LEFT JOIN Mast_TVR_Info(nolock) M ON T.TVR_ID = M.txn_id 
	WHERE cast(T.Timestamp as Date)  = '2025-12-13'
	--WHERE T.Lead_id  = 54870
	ORDER BY L.OldLeadId , T.TVR_ID


		SELECT Count(*) FROM EELPD_TVR_DEC24_20250806$_MetaData20251213$ WHERE Attribute = 'End use Code'

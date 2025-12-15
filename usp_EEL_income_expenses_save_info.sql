CREATE PROCEDURE [dbo].[usp_EEL_income_expenses_save_info] 
	(
	@Flag CHAR(6) = NULL, @Txn_Id INT = NULL, @Lan_no INT = NULL, @Customer_id INT = NULL, @User_Id INT = NULL, @GridName VARCHAR(255) = NULL, @Occupation_Code VARCHAR(50) = NULL, @Employer_name VARCHAR(255) = NULL, @Nature_of_business INT = NULL, @Industry VARCHAR(255) = NULL, @Sub_Industry VARCHAR(255) = NULL, @Company_type VARCHAR(100) = NULL, @Department_name VARCHAR(255) = NULL, @Designation VARCHAR(255) = NULL, @Employment_status VARCHAR(50) = NULL, @Years_in_job INT = NULL, @Years_in_month INT = NULL, @TWY_in_years INT = NULL, @TWY_in_months INT = NULL, @Remarks VARCHAR(1000) = NULL, @Salary_income VARCHAR(500) = NULL, @Other_income VARCHAR(500) = NULL, @Deductions VARCHAR(500) = NULL, @Transportation VARCHAR(500) = NULL, @Other_expenses NUMERIC(18, 2) = NULL, @Outcome NUMERIC(18, 2) = NULL, @Net_income NUMERIC(18, 2) = NULL, @Occupation_Code2 VARCHAR(50) = NULL, @Organization_name2 VARCHAR(255) = NULL, @Constitution2 INT = NULL, @Nature_of_business2 INT = NULL, @Industry2 VARCHAR(255) = NULL, @Sub_industry2 VARCHAR(255) = NULL, @Years_in_job2 INT = NULL, @Years_in_month2 VARCHAR(255) = NULL, @TWE_years2 INT = NULL, 
	@TWE_months2 INT = NULL, @Remarks2 VARCHAR(50) = NULL, @Monthly_turnover2 NUMERIC(18, 2) = NULL, @Current_stock_value2 NUMERIC(18, 2) = NULL, @Clients_ref_name2 VARCHAR(50) = NULL, @Clients_ref_number2 VARCHAR(1000) = NULL, @Per_day_footfall2 VARCHAR(50) = NULL, @Net_margin2 VARCHAR(50) = NULL, @Reciepts2 VARCHAR(50) = NULL, @Deductions2 VARCHAR(500) = NULL, @Rent2 NUMERIC(18, 2) = NULL, @Salary2 NUMERIC(18, 2) = NULL, @PDTL2 VARCHAR(50) = NULL, @Other2 NUMERIC(18, 2) = NULL, @Outcome2 NUMERIC(18, 2) = NULL, @Net_income2 NUMERIC(18, 2) = NULL, @Occupation_Code3 VARCHAR(50) = NULL, @Organization_name3 VARCHAR(255) = NULL, @nature_of_profession3 INT = NULL, @Other_employeer_name VARCHAR(255) = NULL, @Industry3 VARCHAR(255) = NULL, @Sub_industry3 VARCHAR(255) = NULL, @Years_in_corporation3 VARCHAR(255) = NULL, @Years_in_profession3 INT = NULL, @Years_in_job3 INT = NULL, @Years_in_months3 INT = NULL, @TWE_in_years3 INT = NULL, @TWE_in_months3 INT = NULL, @Remarks3 VARCHAR(50) = NULL, @Monthly_turnover3 NUMERIC(18, 2) = NULL, @Current_stock_value3 NUMERIC(18, 2) = NULL, @Clients_ref_name3 VARCHAR(50) = NULL, 
	@clients_ref_number3 VARCHAR(1000) = NULL, @Per_day_footfall3 VARCHAR(50) = NULL, @Net_margin3 VARCHAR(50) = NULL, @reciepts3 VARCHAR(50) = NULL, @deductions3 VARCHAR(500) = NULL, @rent3 NUMERIC(18, 2) = NULL, @Salary3 NUMERIC(18, 2) = NULL, @PDTL3 VARCHAR(50) = NULL, @other3 NUMERIC(18, 2) = NULL, @outcome3 NUMERIC(18, 2) = NULL, @net_income3 NUMERIC(18, 2) = NULL, @Occupation_Code4 VARCHAR(50) = NULL, @Organization_name4 INT = NULL, @employment_location4 VARCHAR(255) = NULL, @gross_yearly_income4 INT = NULL, @twe_years4 INT = NULL, @twe_months4 INT = NULL, @remarks4 VARCHAR(255) = NULL, @Monthly_turnover4 NUMERIC(18, 2) = NULL, @Current_stock_value4 NUMERIC(18, 2) = NULL, @Client_reference_name4 VARCHAR(50) = NULL, @Client_reference_number4 VARCHAR(1000) = NULL, @Per_day_footfall4 VARCHAR(50) = NULL, @Net_margin4 VARCHAR(50) = NULL, @txtreceipts4 VARCHAR(50) = NULL, @txtdeductions4 VARCHAR(500) = NULL, @txtrent4 NUMERIC(18, 2) = NULL, @txtsalary4 NUMERIC(18, 2) = NULL, @txtPDTL4 VARCHAR(50) = NULL, @txtother4 NUMERIC(18, 2) = NULL, @txtoutcome4 NUMERIC(18, 2) = NULL, @txtnetincome4 NUMERIC(18, 2) = NULL, 
	@Occupation_Code5 VARCHAR(50) = NULL, @type_of_farmer5 INT = NULL, @nature_of_occupation5 INT = NULL, @season5 INT = NULL, @years_in_occupation5 VARCHAR(255) = NULL, @twe_years5 INT = NULL, @twe_months5 INT = NULL, @remarks5 VARCHAR(255) = NULL, @Monthly_turnover5 NUMERIC(18, 2) = NULL, @Current_stock_value5 NUMERIC(18, 2) = NULL, @Clients_ref_name5 VARCHAR(50) = NULL, @clients_ref_number5 VARCHAR(1000) = NULL, @Per_day_footfall5 VARCHAR(50) = NULL, @Net_margin5 VARCHAR(50) = NULL, @reciepts5 VARCHAR(50) = NULL, @deductions5 VARCHAR(500) = NULL, @rent5 NUMERIC(18, 2) = NULL, @Salary5 NUMERIC(18, 2) = NULL, @PDTL5 VARCHAR(50) = NULL, @other5 NUMERIC(18, 2) = NULL, @outcome5 NUMERIC(18, 2) = NULL, @net_income5 NUMERIC(18, 2) = NULL, @MAIN_FLAG VARCHAR(max) = NULL, @Msg VARCHAR(max) OUTPUT, @Txn_Id1 INT = NULL, @Txn_Id3 INT = NULL, @Txn_Id4 INT = NULL, @Txn_Id5 INT = NULL, @offjobadd VARCHAR(max) = NULL, @offjobadd2 VARCHAR(max) = NULL, @offjobadd3 VARCHAR(max) = NULL, @offjobadd4 VARCHAR(max) = NULL, @offjobadd5 VARCHAR(max) = NULL
	)
AS
--IF (@MAIN_FLAG = 'I')            
BEGIN
	IF (@Flag = 'ISO')
	BEGIN
		IF EXISTS ( SELECT 'A' FROM txn_Sanction_Docu_info(NOLOCK) WHERE Lead_ID = @Lan_no )
		BEGIN
			SET @Msg = 'Selected Lead Moved Operation,So Update Not Possible '
			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A' 	FROM Txn_EEL_income_salaried(NOLOCK)
				WHERE Lead_id = @Lan_no AND isnull(@Txn_Id, 0) = 0 AND Customer_id = @Customer_id
				)
		BEGIN
			SET @Msg = 'Please view data and update'

			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A'
				FROM Txn_EEL_income_salaried
				WHERE Txn_Id = @Txn_Id AND Lead_id = @Lan_no AND Customer_id = @Customer_id AND GridName = @GridName
				)
		BEGIN
			--delete from Txn_EEL_income_salaried where Txn_Id=@Txn_Id            
			--GridName = @GridName,          
			UPDATE Txn_EEL_income_salaried
			SET User_Id = @User_Id, Occupation_Code = @Occupation_Code, Employer_name = @Employer_name, Nature_of_business = @Nature_of_business, Industry = @Industry, Sub_Industry = @Sub_Industry, Company_type = @Company_type, Department_name = @Department_name, Designation = @Designation, Employment_status = @Employment_status, Years_in_job = @Years_in_job, Years_in_month = @Years_in_month, TWY_in_years = @TWY_in_years, TWY_in_months = @TWY_in_months, Remarks = @Remarks, Salary_income = @Salary_income, Other_income = @Other_income, Deductions = @Deductions, Transportation = @Transportation, Other_expenses = @Other_expenses, Outcome = @Outcome, Net_income = @Net_income, offjobadd = @offjobadd
			WHERE Txn_Id = @Txn_Id

			SET @Msg = 'Updated Successfully!'
		END
		ELSE
		BEGIN
			INSERT INTO Txn_EEL_income_salaried (Lead_id, Customer_id, User_Id, GridName, Occupation_Code, Employer_name, Nature_of_business, Industry, Sub_Industry, Company_type, Department_name, Designation, Employment_status, Years_in_job, Years_in_month, TWY_in_years, TWY_in_months, Remarks, Salary_income, Other_income, Deductions, Transportation, Other_expenses, Outcome, Net_income, offjobadd)
			VALUES (@Lan_no, @Customer_id, @User_Id, @GridName, @Occupation_Code, @Employer_name, @Nature_of_business, @Industry, @Sub_Industry, @Company_type, @Department_name, @Designation, @Employment_status, @Years_in_job, @Years_in_month, @TWY_in_years, @TWY_in_months, @Remarks, @Salary_income, @Other_income, @Deductions, @Transportation, @Other_expenses, @Outcome, @Net_income, @offjobadd)

			SET @Msg = 'Saved Successfully!'
		END
	END
	ELSE IF (@Flag = 'SENP')
	BEGIN
		IF EXISTS ( SELECT 'A' FROM txn_Sanction_Docu_info(NOLOCK)
				WHERE Lead_ID = @Lan_no
				)
		BEGIN
			SET @Msg = 'Selected Lead Moved Operation,So Update Not Possible '

			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A' FROM Txn_EEL_income_self_employed_non_professional(NOLOCK)
				WHERE Lan_no = @Lan_no AND isnull(@Txn_Id1, 0) = 0 AND Customer_id = @Customer_id
				)
		BEGIN
			SET @Msg = 'Please view data and update'

			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A' FROM Txn_EEL_income_self_employed_non_professional
				WHERE Txn_Id = @Txn_Id1 AND Lan_no = @Lan_no AND Customer_id = @Customer_id AND GridName = @GridName
				)
		BEGIN
			-- GridName = @GridName,          
			UPDATE Txn_EEL_income_self_employed_non_professional
			SET User_Id = @User_Id, Occupation_Code2 = @Occupation_Code2, Organization_name2 = @Organization_name2, Constitution2 = @Constitution2, Nature_of_business2 = @Nature_of_business2, Industry2 = @Industry2, Sub_industry2 = @Sub_industry2, Years_in_job2 = @Years_in_job2, Years_in_month2 = @Years_in_month2, TWE_years2 = @TWE_years2, TWE_months2 = @TWE_months2, Remarks2 = @Remarks2, Monthly_turnover2 = @Monthly_turnover2, Current_stock_value2 = @Current_stock_value2, Clients_ref_name2 = @Clients_ref_name2, Clients_ref_number2 = @Clients_ref_number2, Per_day_footfall2 = @Per_day_footfall2, Net_margin2 = @Net_margin2, Reciepts2 = @Reciepts2, Deductions2 = @Deductions2, Rent2 = @Rent2, Salary2 = @Salary2, PDTL2 = @PDTL2, Other2 = @Other2, Outcome2 = @Outcome2, Net_income2 = @Net_income2, offjobadd2 = @offjobadd2
			WHERE Txn_Id = @Txn_Id1

			SET @Msg = 'Updated Successfully!'
		END
		ELSE
		BEGIN
			INSERT INTO Txn_EEL_income_self_employed_non_professional (Lan_no, Customer_id, User_Id, GridName, Occupation_Code2, Organization_name2, Constitution2, Nature_of_business2, Industry2, Sub_industry2, Years_in_job2, Years_in_month2, TWE_years2, TWE_months2, Remarks2, Monthly_turnover2, Current_stock_value2, Clients_ref_name2, Clients_ref_number2, Per_day_footfall2, Net_margin2, Reciepts2, Deductions2, Rent2, Salary2, PDTL2, Other2, Outcome2, Net_income2, offjobadd2)
			VALUES (@Lan_no, @Customer_id, @User_Id, @GridName, @Occupation_Code2, @Organization_name2, @Constitution2, @Nature_of_business2, @Industry2, @Sub_industry2, @Years_in_job2, @Years_in_month2, @TWE_years2, @TWE_months2, @Remarks2, @Monthly_turnover2, @Current_stock_value2, @Clients_ref_name2, @Clients_ref_number2, @Per_day_footfall2, @Net_margin2, @Reciepts2, @Deductions2, @Rent2, @Salary2, @PDTL2, @Other2, @Outcome2, @Net_income2, @offjobadd2)

			--- delete from Txn_EEL_income_self_employed_non_professional where Txn_Id=@Txn_Id            
			SET @Msg = 'saved Successfully'
		END
	END
	ELSE IF (@Flag = 'SEP')
	BEGIN
		IF EXISTS ( SELECT 'A' FROM txn_Sanction_Docu_info(NOLOCK)
				WHERE Lead_ID = @Lan_no
				)
		BEGIN
			SET @Msg = 'Selected Lead Moved Operation,So Update Not Possible '

			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A' FROM Txn_EEL_income_self_employed_professional(NOLOCK)
				WHERE Lan_no = @Lan_no AND isnull(@Txn_Id3, 0) = 0 AND Customer_id = @Customer_id
				)
		BEGIN
			SET @Msg = 'Please view data and update'

			RETURN
		END

		IF EXISTS ( SELECT TOP (1) 'A' FROM Txn_EEL_income_self_employed_professional
				WHERE Txn_Id = @Txn_Id3 AND Lan_no = @Lan_no AND Customer_id = @Customer_id AND GridName = @GridName
				)
		BEGIN
			-- GridName = @GridName,          
			UPDATE Txn_EEL_income_self_employed_professional
			SET User_Id = @User_Id, Occupation_Code3 = @Occupation_Code3, Organization_name3 = @Organization_name3, nature_of_profession3 = @nature_of_profession3, Other_employeer_name = @Other_employeer_name, Industry3 = @Industry3, Sub_industry3 = @Sub_industry3, Years_in_corporation3 = @Years_in_corporation3, Years_in_profession3 = @Years_in_profession3, Years_in_job3 = @Years_in_job3, Years_in_months3 = @Years_in_months3, TWE_in_years3 = @TWE_in_years3, TWE_in_months3 = @TWE_in_months3, Remarks3 = @Remarks3, Monthly_turnover3 = @Monthly_turnover3, Current_stock_value3 = @Current_stock_value3, Clients_ref_name3 = @Clients_ref_name3, clients_ref_number3 = @clients_ref_number3, Per_day_footfall3 = @Per_day_footfall3, Net_margin3 = @Net_margin3, reciepts3 = @reciepts3, deductions3 = @deductions3, rent3 = @rent3, Salary3 = @Salary3, PDTL3 = @PDTL3, other3 = @other3, outcome3 = @outcome3, net_income3 = @net_income3, offjobadd3 = @offjobadd3
			WHERE Txn_Id = @Txn_Id3

			SET @Msg = 'Updated Successfully!'
		END
		ELSE
		BEGIN
			INSERT INTO Txn_EEL_income_self_employed_professional (Lan_no, Customer_id, User_Id, GridName, Occupation_Code3, Organization_name3, nature_of_profession3, Other_employeer_name, Industry3, Sub_industry3, Years_in_corporation3, Years_in_profession3, Years_in_job3, Years_in_months3, TWE_in_years3, TWE_in_months3, Remarks3, Monthly_turnover3, Current_stock_value3, Clients_ref_name3, clients_ref_number3, Per_day_footfall3, Net_margin3, reciepts3, deductions3, rent3, Salary3, PDTL3, other3, outcome3, net_income3, offjobadd3)
			VALUES (@Lan_no, @Customer_id, @User_Id, @GridName, @Occupation_Code3, @Organization_name3, @nature_of_profession3, @Other_employeer_name, @Industry3, @Sub_industry3, @Years_in_corporation3, @Years_in_profession3, @Years_in_job3, @Years_in_months3, @TWE_in_years3, @TWE_in_months3, @Remarks3, @Monthly_turnover3, @Current_stock_value3, @Clients_ref_name3, @clients_ref_number3, @Per_day_footfall3, @Net_margin3, @reciepts3, @deductions3, @rent3, @Salary3, @PDTL3, @other3, @outcome3, @net_income3, @offjobadd3)

			--delete from Txn_EEL_income_self_employed_professional where Txn_Id=@Txn_Id            
			SET @Msg = 'saved Successfully'
		END
	END
	ELSE IF (@Flag = 'OTH')
	BEGIN
		IF EXISTS (
				SELECT 'A'
				FROM txn_Sanction_Docu_info(NOLOCK)
				WHERE Lead_ID = @Lan_no
				)
		BEGIN
			SET @Msg = 'Selected Lead Moved Operation,So Update Not Possible '

			RETURN
		END

		IF EXISTS (
				SELECT TOP (1) 'A'
				FROM Txn_EEL_income_other_info(NOLOCK)
				WHERE Lan_no = @Lan_no AND isnull(@Txn_Id4, 0) = 0 AND Customer_id = @Customer_id
				)
		BEGIN
			SET @Msg = 'Please view data and update'

			RETURN
		END

		IF EXISTS (
				SELECT TOP (1) 'A'
				FROM Txn_EEL_income_other_info
				WHERE Txn_Id = @Txn_Id4 AND Lan_no = @Lan_no AND Customer_id = @Customer_id AND GridName = @GridName
				)
		BEGIN
			-- GridName = @GridName,          
			UPDATE Txn_EEL_income_other_info
			SET User_Id = @User_Id, Occupation_Code4 = @Occupation_Code4, Organization_name4 = @Organization_name4, employment_location4 = @employment_location4, gross_yearly_income4 = @gross_yearly_income4, twe_years4 = @twe_years4, twe_months4 = @twe_months4, remarks4 = @remarks4, Monthly_turnover4 = @Monthly_turnover4, Current_stock_value4 = @Current_stock_value4, Client_reference_name4 = @Client_reference_name4, Client_reference_number4 = @Client_reference_number4, Per_day_footfall4 = @Per_day_footfall4, Net_margin4 = @Net_margin4, txtreceipts4 = @txtreceipts4, txtdeductions4 = @txtdeductions4, txtrent4 = @txtrent4, txtsalary4 = @txtsalary4, txtPDTL4 = @txtPDTL4, txtother4 = @txtother4, txtoutcome4 = @txtoutcome4, txtnetincome4 = @txtnetincome4, offjobadd4 = @offjobadd4
			WHERE Txn_Id = @Txn_Id4

			SET @Msg = 'Updated Successfully!'
		END
		ELSE
		BEGIN
			INSERT INTO Txn_EEL_income_other_info (Lan_no, Customer_id, User_Id, GridName, Occupation_Code4, Organization_name4, employment_location4, gross_yearly_income4, twe_years4, twe_months4, remarks4, Monthly_turnover4, Current_stock_value4, Client_reference_name4, Client_reference_number4, Per_day_footfall4, Net_margin4, txtreceipts4, txtdeductions4, txtrent4, txtsalary4, txtPDTL4, txtother4, txtoutcome4, txtnetincome4, offjobadd4)
			VALUES (@Lan_no, @Customer_id, @User_Id, @GridName, @Occupation_Code4, @Organization_name4, @employment_location4, @gross_yearly_income4, @twe_years4, @twe_months4, @remarks4, @Monthly_turnover4, @Current_stock_value4, @Client_reference_name4, @Client_reference_number4, @Per_day_footfall4, @Net_margin4, @txtreceipts4, @txtdeductions4, @txtrent4, @txtsalary4, @txtPDTL4, @txtother4, @txtoutcome4, @txtnetincome4, @offjobadd4)

			--  delete from Txn_EEL_income_other_info where Txn_Id=@Txn_Id            
			SET @Msg = 'saved Successfully'
		END
	END
	ELSE IF (@Flag = 'AGR')
	BEGIN
		IF EXISTS (
				SELECT 'A'
				FROM txn_Sanction_Docu_info(NOLOCK)
				WHERE Lead_ID = @Lan_no
				)
		BEGIN
			SET @Msg = 'Selected Lead Moved Operation,So Update Not Possible '

			RETURN
		END

		IF EXISTS (
				SELECT TOP (1) 'A'
				FROM Txn_EEL_income_agriculture_info(NOLOCK)
				WHERE Lan_no = @Lan_no AND isnull(@Txn_Id5, 0) = 0 AND Customer_id = @Customer_id
				)
		BEGIN
			SET @Msg = 'Please view data and update'

			RETURN
		END

		IF EXISTS (
				SELECT TOP (1) 'A'
				FROM Txn_EEL_income_agriculture_info
				WHERE Txn_Id = @Txn_Id5 AND Lan_no = @Lan_no AND Customer_id = @Customer_id AND GridName = @GridName
				)
		BEGIN
			-- GridName = @GridName,          
			UPDATE Txn_EEL_income_agriculture_info
			SET User_Id = @User_Id, Occupation_Code5 = @Occupation_Code5, type_of_farmer5 = @type_of_farmer5, nature_of_occupation5 = @nature_of_occupation5, season5 = @season5, years_in_occupation5 = @years_in_occupation5, twe_years5 = @twe_years5, twe_months5 = @twe_months5, remarks5 = @remarks5, Monthly_turnover5 = @Monthly_turnover5, Current_stock_value5 = @Current_stock_value5, Clients_ref_name5 = @Clients_ref_name5, clients_ref_number5 = @clients_ref_number5, Per_day_footfall5 = @Per_day_footfall5, Net_margin5 = @Net_margin5, reciepts5 = @reciepts5, deductions5 = @deductions5, rent5 = @rent5, Salary5 = @Salary5, PDTL5 = @PDTL5, other5 = @other5, outcome5 = @outcome5, net_income5 = @net_income5, offjobadd5 = @offjobadd5
			WHERE Txn_Id = @Txn_Id5

			SET @Msg = 'Updated Successfully!'
		END
		ELSE
		BEGIN
			INSERT INTO Txn_EEL_income_agriculture_info (Lan_no, Customer_id, User_Id, GridName, Occupation_Code5, type_of_farmer5, nature_of_occupation5, season5, years_in_occupation5, twe_years5, twe_months5, remarks5, Monthly_turnover5, Current_stock_value5, Clients_ref_name5, clients_ref_number5, Per_day_footfall5, Net_margin5, reciepts5, deductions5, rent5, Salary5, PDTL5, other5, outcome5, net_income5, offjobadd5)
			VALUES (@Lan_no, @Customer_id, @User_Id, @GridName, @Occupation_Code5, @type_of_farmer5, @nature_of_occupation5, @season5, @years_in_occupation5, @twe_years5, @twe_months5, @remarks5, @Monthly_turnover5, @Current_stock_value5, @Clients_ref_name5, @clients_ref_number5, @Per_day_footfall5, @Net_margin5, @reciepts5, @deductions5, @rent5, @Salary5, @PDTL5, @other5, @outcome5, @net_income5, @offjobadd5)

			-- delete from Txn_EEL_income_agriculture_info where Txn_Id=@Txn_Id            
			SET @Msg = 'saved Successfully'
		END
	END
END

CREATE PROCEDURE [dbo].[usp_EEL_income_expenses_View_info]
	@Flag char(6)= NULL
	, @LeadId VARCHAR(50) = NULL
	, @GridName VARCHAR(50) = NULL,
	@Customer_id varchar(100) = Null,
	@TXN_ID BIGINT=NULL,
	@MSG VARCHAR(MAX)=NULL OUTPUT,@TXN_ID1 int=null
AS
begin
IF (@Flag = 'ISO')
BEGIn
	SELECT A.Txn_Id, Occupation_Code, Employer_name,
			 Nature_of_business,A. Industry,A. Sub_Industry, Company_type, Department_name,
			 Designation, Employment_status, Years_in_job, Years_in_month, TWY_in_years,
			 TWY_in_months, Remarks, Salary_income, Other_income, Deductions, 
			 Transportation, Other_expenses, Outcome, Net_income ,SECs.Sector_name,SUBSs.SubSector_name ,offjobadd 
	FROM Txn_EEL_income_salaried (nolock) A
  LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry
  LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_Industry
	WHERE Lead_id = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id
end
else IF (@Flag = 'SENP')
  BEGIn 
		SELECT A.Txn_Id, Occupation_Code2, Organization_name2,   Constitution2, Nature_of_business2, A.Industry2,A. Sub_industry2,   Years_in_job2, Years_in_month2, 
              TWE_years2,TWE_months2, Remarks2,Monthly_turnover2, Current_stock_value2, Clients_ref_name2, Clients_ref_number2,Per_day_footfall2,Net_margin2,
			  Reciepts2, Deductions2, Rent2, Salary2,   PDTL2, Other2, Outcome2, Net_income2 ,SECs.Sector_name,SUBSs.SubSector_name ,offjobadd2 
		FROM Txn_EEL_income_self_employed_non_professional  (nolock)A
		 LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry2
         LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_industry2
		WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id  
	END
ELSE IF  (@Flag = 'SEP')
	BEGIN
		SELECT A.Txn_Id, Occupation_Code3, Organization_name3,   nature_of_profession3, Other_employeer_name,A.Industry3,A.Sub_industry3,
		REPLACE(Convert(varchar(50),cast(Years_in_corporation3 as datetime),106),' ','-')
		Years_in_corporation3, 
			  Years_in_profession3, Years_in_job3, Years_in_months3,TWE_in_years3, TWE_in_months3, Remarks3, Monthly_turnover3, Current_stock_value3, 
			  Clients_ref_name3, clients_ref_number3, Per_day_footfall3, Net_margin3,reciepts3, deductions3, rent3, Salary3, PDTL3, other3, outcome3,
			  net_income3  ,SECs.Sector_name,SUBSs.SubSector_name   ,offjobadd3   
		FROM Txn_EEL_income_self_employed_professional (nolock)A
		LEFT JOIN Mast_Sector_info(nolock) SECs ON SECs.txn_id=A.Industry3
        LEFT JOIN Mast_SubSector_info(nolock) SUBSs ON SUBSs.txn_id=A.Sub_industry3
        WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id
     
	 END
ELSE IF  (@Flag = 'OTH')
   BEGIn   
		SELECT Txn_Id,Occupation_Code4, Organization_name4,    employment_location4, gross_yearly_income4, twe_years4, twe_months4, remarks4,Monthly_turnover4,
			Current_stock_value4, Client_reference_name4, Client_reference_number4,Per_day_footfall4,Net_margin4, txtreceipts4, txtdeductions4, txtrent4,
			txtsalary4, txtPDTL4, txtother4, txtoutcome4, txtnetincome4 ,offjobadd4    
		FROM Txn_EEL_income_other_info
		WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id	
     END
ELSE IF (@Flag ='AGR')
   BEGIn
		select Txn_Id,Occupation_Code5, type_of_farmer5,nature_of_occupation5, season5, years_in_occupation5, twe_years5,
			  twe_months5, remarks5,Monthly_turnover5, Current_stock_value5, Clients_ref_name5, clients_ref_number5, Per_day_footfall5,
			  Net_margin5, reciepts5, deductions5, rent5,Salary5, PDTL5, other5, outcome5, net_income5 ,offjobadd5 
		from Txn_EEL_income_agriculture_info
		WHERE Lan_no = @LeadId AND GridName = @GridName and  Customer_id = @Customer_id
  end


 IF @Flag='D'      
  BEGIn         
  DELETE FROM Txn_EEL_income_salaried WHERE Txn_Id=@TXN_ID    
  SET @MSG='DELETED SUCCESSFULLY.'     
  END 

  IF @Flag='E'      
  BEGIN         
  DELETE FROM Txn_EEL_income_self_employed_non_professional WHERE Txn_Id=@TXN_ID  
  SET @MSG='DELETED SUCCESSFULLY.'     
  END 

  IF @Flag='F'      
  BEGIN 
  DELETE FROM Txn_EEL_income_self_employed_professional WHERE Txn_Id=@TXN_ID    
  SET @MSG='DELETED SUCCESSFULLY.'     
  END
  
  IF @Flag='G'      
  BEGIN         
  DELETE FROM Txn_EEL_income_other_info WHERE Txn_Id=@TXN_ID    
  SET @MSG='DELETED SUCCESSFULLY.'  
   ENd

  IF @Flag='H'      
  BEGIN         
  DELETE FROM Txn_EEL_income_agriculture_info WHERE Txn_Id=@TXN_ID    
  SET @MSG='DELETED SUCCESSFULLY.'     
  END 
  
END


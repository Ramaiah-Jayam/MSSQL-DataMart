
USE EFL_Live_29052025

exec Usp_Back_To_LoanBooking_View_info @FlterText='%72316',@FLAG='C',@User_Id=362
exec Usp_Back_To_LoanBooking_View_info @FlterText='%72316',@FLAG='C',@User_Id=362
exec Usp_Mast_Product_Info @Prefix='%',@Flag='LTYS ',@Lead_id=72316

exec Usp_Bank_Analysis_details @Customer_id=146140



Text
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--CREATE Proc [dbo].[Usp_Bank_Analysis_details]
--(
-- @Flag char(1)=null ,@Customer_id INT,@LeadId VARCHAR(100)=NULL
--)
--As

Declare @Customer_id INT = 146140

begin
	declare @id int
	select @id=count(*) from Txn_Bank_Analysis_details(nolock)	where Customer_id=@Customer_id and Average>0
 
SELECT *
FROM (
	SELECT Sno, Months, isnull(Credits_Nos, 0) Credits_Nos, isnull(Credits_Value, 0) Credits_Value, isnull(Chq_Returns, 0) Chq_Returns
		, isnull([1_days], 0) Day1, isnull([5_days], 0) Day5, isnull([10_days], 0) Day10, isnull([15_days], 0) Day15
		, isnull([20_days], 0) Day20, isnull([25_days], 0) Day25, Average, Customer_id, LeadId, IFSCCODE
	FROM Txn_Bank_Analysis_details(NOLOCK)
	WHERE Customer_id = 146140--@Customer_id
	
	UNION ALL
	
	SELECT 13 Sno, 'Totals' Months, sum(Credits_Nos), sum(Credits_Value), sum(Chq_Returns), sum([1_days]), sum([5_days]), sum([10_days]), sum([15_days]), sum([20_days]), sum([25_days]), sum(Average) / IDS, A.Customer_id, LeadId, A.IFSCCODE
	FROM Txn_Bank_Analysis_details(NOLOCK) A
	LEFT JOIN (
		SELECT Customer_id, IFSCCODE, COUNT(*) IDS
		FROM Txn_Bank_Analysis_details(NOLOCK)
		WHERE Customer_id = 72316--@Customer_id 
			AND Average > 0
		GROUP BY Customer_id, IFSCCODE
		) B ON B.Customer_id = A.Customer_id AND A.IFSCCODE = B.IFSCCODE
	WHERE A.Customer_id = 146140--@Customer_id
	GROUP BY A.Customer_id, LeadId, A.IFSCCODE, IDS
	) AA
ORDER BY IFSCCODE, Sno

END




CREATE PROCEDURE [dbo].[USP_Get_Upload_Bank_Cash_Data]
    @Lead_id INT = NULL
AS
BEGIN
    SELECT Upload_Bank_Cash_Pictures,Upload_Bank_Cash_Pictures_path FROM Mast_BankEEL_Upload_PDSaving WHERE lead_id = @Lead_id;
END;


Select * FROM Mast_BankEEL_Upload_PDSaving
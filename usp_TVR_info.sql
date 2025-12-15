USE EFL_Live_29052025 ;

exec usp_Margin_Money_filter_info @FlterText='90394',@Flag='E',@UserID='362' ;
Select * From Mast_User_Privileges Where UserName = '4'

exec [usp_TVR_info] @FLAG='I',@Lead_Id=10086

exec usp_Margin_Money_filter_info @FlterText='% # MAHENDRAKUMAR NARSINHBHAI CHAUHAN',@Flag='E',@UserID='362'
exec usp_Margin_Money_filter_info @FlterText='%33941',@Flag='E',@UserID='362'
exec [usp_TVR_info] @FLAG='I',@Lead_Id=33941
exec [usp_TVR_info] @lead_id=33941,@flag='J'

Select * From Sys.tables Where name like '%End%Use%' 

 select top 4 * from Mast_TVR_Info
 select top 4 * from Txn_TVR_Details 

 select A.txn_id, Name, Val_Data 
 from Mast_TVR_Info(nolock)A
 left join Txn_TVR_Details (nolock)B on B.TVR_ID=A.txn_id
 Order By lead_id 

 --where lead_id=@lead_id

 Select top 10 * From Sys.tables order by create_date Desc ;

Select * From EELPD_TVR_DEC24_20250806$

Select Distinct Attribute From EELPD_TVR_DEC24_20250806$

--------------------==============================

Sp_helptext usp_TVR_info ;

------------------------------------------------------------------------------------------------------
--CREATE proc [dbo].[usp_TVR_info]
(
	@flag char(2)=null,
	@lead_id int=null
)
as
begin
--=============== two wheeler 
if(@FLAG='TW')
	BEGIn
	
	if exists(select 'X' from Txn_TVR_Details(nolock) where lead_id = @lead_id)
		 begin
			 select * from 
				(
				 select A.txn_id,Name,Val_Data from Mast_TWO_Wheeler_TVR_Info(nolock)A
				 left join Txn_TVR_Details (nolock)B on B.TVR_ID=A.txn_id
				 where lead_id=@lead_id
				) AA 
			 order by AA.txn_id 
			-- select * from Mast_TWO_Wheeler_TVR_Info 
		 end
		 else
		 begin
			 select txn_id,Name,''Val_Data from Mast_TWO_Wheeler_TVR_Info(nolock) 
			 order by txn_id
		 end
	END
	
ELSE if(@flag='I')
	begin

		if exists(select 'X' from Txn_TVR_Details(nolock) where lead_id=@lead_id)
		 begin
			 select * from 
			 (
				 select A.txn_id,Name,Val_Data from Mast_TVR_Info(nolock)A
				 left join Txn_TVR_Details (nolock)B on B.TVR_ID=A.txn_id
				 where lead_id=@lead_id
			 )AA 
			 order by AA.txn_id
		 end
		 else
		 begin
			 select txn_id,Name,''Val_Data from Mast_TVR_Info(nolock) 
			 order by txn_id
		 end
	end
	
	if(@FLAG='J')
	begin
	
		select lead_id,Val_Data from Txn_TVR_Details(nolock) where TVR_ID = 13 and lead_id = 33941  @lead_id
		
	end
	
	
end


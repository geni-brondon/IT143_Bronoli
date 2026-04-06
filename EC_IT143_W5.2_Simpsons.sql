/*****************************************************************************************************************
NAME:    Questions - respond 
PURPOSE: My script purpose...

MODIFICATION LOG:
Ver      Date        Author          Description
-----   ----------   -----------     -------------------------------------------------------------------------------
1.0     05/23/2022   Makita_Brondoli       1. Built this script for EC IT440


RUNTIME: 
Xm Xs

NOTES: 
This is where I talk about what this script is, why I built it, and other stuff...
 
******************************************************************************************************************/

--My own question 


--Use Simpsons Database;

--Query ; we are working with two tables dbo.FBS_Viza_Costmo and dbo.Planet_Express
--we would like to see Member_name and category 
--so desplay Member_name and category from dbo.FBS_Viza_Costmo and dbo.Planet_Express 
--where the description is same in both tables


--A1- the query to display Member_name and category 
--from dbo.FBS_Viza_Costmo and dbo.Planet_Express where the description is same in both tables is as follows:

select Member_name, category
from dbo.FBS_Viza_Costmo
join dbo.Planet_Express
on dbo.FBS_Viza_Costmo.Description = dbo.Planet_Express.Description;



       --Q2--our compagny would like to know the total number of member in dbo.FBS_Viza_Costmo table 
       ----so write a query to find the total number of member in dbo.FBS_Viza_Costmo table

       --A2- the query to find the total number of member in dbo.FBS_Viza_Costmo table is as follows:

select count (distinct Member_name) as total_members
from dbo.FBS_Viza_Costmo;




 --
--Q3--Query ; we are working with two tables dbo.FBS_Viza_Costmo and dbo.Planet_Express 
--we would like to see Member_name,Account and Amount so desplay Member_name,Account 
--and Amount from dbo.FBS_Viza_Costmo and dbo.Planet_Express 

--A3- the query to  desplay  Member_name,Account and Amount from dbo.FBS_Viza_Costmo and dbo.Planet_Express is as follow 

select member_name,account,amount
     from FBS_Viza_Costmo 
     join Planet_Express
       on  FBS_Viza_Costmo.Description =  Planet_Express.Description

    

    --Classmate question Author : Ishimwe Kessy

      ---Q4 -What is the total debit amount for Marge Simpson across all transactions? 
      --This helps finance understand household spending using FBS_Viza_Costmo.Debit filtered by Member_Name
       
       select count( Debit) as total_debit_amount ,member_name 
       from FBS_Viza_Costmo
       group by Member_Name
       order by Member_Name

       
 
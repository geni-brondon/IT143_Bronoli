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

--USE MyFC Database;

----Q1:we would like to find the which pl_id has the highest mtd_salary 
--from  tblPlayerFact table write a query to find the pl_id with the highest mtd_salary.


select top 1 max(mtd_salary) as highest_mtd_salary,pl_id
from tblPlayerFact
group by pl_id 
order by highest_mtd_salary desc
 
 --Answer: the pl_id with the highest mtd_salary is pl_id 11 with a mtd_salary of 199768.


-- My own question

-- Q2: we would like to find the l_name,f_name and the mtd_salary of our player
----so write a query to desplay l_name,f_name and mtd_salary use
--------tblPlayerDim and  tblPlayerFact tables .


--ANSWER: the query to display l_name,f_name and mtd_salary is as follows:

select l_name,f_name,mtd_salary 
from tblPlayerDim 
join tblPlayerFact
on tblPlayerDim.pl_id = tblPlayerFact.pl_id;





--Q3---we would like to know the total number of players
----in our database so write a query
------to find the total number of players in tblPlayerDim table

--A3-the query to find the total number of players in tblPlayerDim table is as follows:

select count (distinct pl_id) as total_players
from tblPlayerDim;

--Q4- write a query to desplay each pl_id his l_name, pl_name and his mtd_salary 
--order mtd_salary by desc use two tables tblPlayerDim and tblPlayerFact 

select  pl_name, l_name,mtd_salary 
from tblPlayerDim
join tblPlayerFact 
on tblPlayerDim.pl_id = tblPlayerFact.pl_id
 order by mtd_salary desc




--Classmate question Author : Ishimwe Kessy

--Q5- How many players are in each position across all teams?
--This helps coaches balance rosters by joining tblPlayerDim.p_id with tblPositionDim.p_id

SELECT p_name, COUNT(pl_id) AS num_players
FROM tblPlayerDim
JOIN tblPositionDim
ON tblPlayerDim.p_id = tblPositionDim.p_id
GROUP BY p_name; 





--Use Simpsons Database;

--Query ; we are working with two tables dbo.FBS_Viza_Costmo and dbo.Planet_Express
--we would like to see Member_name and category 
--so desplay Member_name and category from dbo.FBS_Viza_Costmo and dbo.Planet_Express 
--where the description is same in both tables


--A5- the query to display Member_name and category 
--from dbo.FBS_Viza_Costmo and dbo.Planet_Express where the description is same in both tables is as follows:

select Member_name, category
from dbo.FBS_Viza_Costmo
join dbo.Planet_Express
on dbo.FBS_Viza_Costmo.Description = dbo.Planet_Express.Description;



       --Q6--our compagny would like to know the total number of member in dbo.FBS_Viza_Costmo table 
       ----so write a query to find the total number of member in dbo.FBS_Viza_Costmo table

       --A6- the query to find the total number of member in dbo.FBS_Viza_Costmo table is as follows:

select count (distinct Member_name) as total_members
from dbo.FBS_Viza_Costmo;




 --
--Q7--Query ; we are working with two tables dbo.FBS_Viza_Costmo and dbo.Planet_Express 
--we would like to see Member_name,Account and Amount so desplay Member_name,Account 
--and Amount from dbo.FBS_Viza_Costmo and dbo.Planet_Express 

--A7- the query to  desplay  Member_name,Account and Amount from dbo.FBS_Viza_Costmo and dbo.Planet_Express is as follow 

select member_name,account,amount
     from FBS_Viza_Costmo 
     join Planet_Express
       on  FBS_Viza_Costmo.Description =  Planet_Express.Description

    

    --Classmate question Author : Ishimwe Kessy

      ---Q8 -What is the total debit amount for Marge Simpson across all transactions? 
      --This helps finance understand household spending using FBS_Viza_Costmo.Debit filtered by Member_Name
       
       select count( Debit) as total_debit_amount ,member_name 
       from FBS_Viza_Costmo
       group by Member_Name
       order by Member_Name


       
 
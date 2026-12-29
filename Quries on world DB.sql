USE `world`;
show tables;

select * from city;
select * from country;
select * from countrylanguage;

select Name,Continent from country;

select name from city where CountryCode = 'JPN';
select * from country where population > 100000000;
select * from country where population between 100000000 and 500000000;

select * from country order by population desc limit 10;
select * from city where CountryCode = 'CHN' order by population desc;

select sum(population) as total_population from country where Continent = 'Asia';
select avg(population) as avg_population from city where CountryCode = 'USA';

select Continent,count(*) as Country_cnt from country group by Continent;
select Continent, avg(LifeExpectancy) from country group by Continent;

select c.Name as cityname, co.Name as countryname from city c left join country co on
c.CountryCode = co.Code;
SELECT 
    co.Name,
    GROUP_CONCAT(cl.Language SEPARATOR ', ') AS Languages
FROM country co
JOIN countrylanguage cl
    ON co.Code = cl.CountryCode
GROUP BY co.Name;

select co.Name as highest_pop_country from country co join city c 
on co.Code = c.CountryCode where c.Population = (SELECT MAX(Population) FROM city);
select Name as avg_pop_city from city 
 where Population > (SELECT avg(Population) FROM city);
 
 select Name from country where Name like 'A%';
 select Name from city where Name like '%York%';
 
 update city set Population = Population + Population*0.1 where CountryCode = 'JPN';
 update country set Continent = 'Oceania' where Continent = 'Australia';
 
 delete from city where Population < 500;
 -- delete from countrylanguage where 
 

 






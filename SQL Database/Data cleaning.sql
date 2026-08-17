 -- Data Cleaning
 -- Remove Duplicates
with duplicate_cte as(

select *, row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
from layoffs_staging
)

select *
from duplicate_cte
where row_num >1;


select *
from layoffs_staging3
;

SET SQL_SAFE_UPDATES = 0;

delete
from layoffs_staging3
;

SET SQL_SAFE_UPDATES = 1;

-- Standarization
 
 Select company, trim(company)
from layoffs_staging3
;
 
 Update layoffs_staging3
 set company = trim(company)
 ;
 
Select *
from layoffs_staging3
where industry like 'Crypto%'
;
 Update layoffs_staging3
 set industry = 'Crypto'
 where industry like 'Crypto%'
 ;
 
 select distinct country
 from layoffs_staging3
 order by 1;
 
 Select *
from layoffs_staging3
where country like 'United States%'
;

 Update layoffs_staging3
 set country = trim(trailing '.' from country)
 where country like 'United States%'
 ;

 Select *
from layoffs_staging3
;

Update layoffs_staging3
set date = str_to_date(date, '%m/%d/%Y');

alter table layoffs_staging3
modify column date DATE;

 -- Null values or blank
 
 select *
 from layoffs_staging3;
 
 select *
 from layoffs_staging3
 where company LIKE 'Bally%';
 
 
 select t1.industry as t1, t2.industry as t2
 from layoffs_staging3 t1
 join layoffs_staging3 t2
 on t1.company=t2.company and t1.location=t2.location
 where (t1.industry is null or t1.industry='')
 and t2.industry is not null
;

update layoffs_staging3
set industry = null
where industry ='';


update layoffs_staging3 t1
join layoffs_staging3 t2
	on t1.company=t2.company and t1.location=t2.location
set t1.industry = t2.industry
where (t1.industry is null or t1.industry='')
and t2.industry is not null
 ;
 
  -- Remove irrelevant columns or rows
  select *
 from layoffs_staging3
 where total_laid_off is null
 and percentage_laid_off is null;
 
  Delete
 from layoffs_staging3
 where total_laid_off is null
 and percentage_laid_off is null;
 
 alter table layoffs_staging3
 drop column row_num;
 
 -- Remove irrelevant columns
SELECT
    job_title_short as title,
    job_location as location,
	job_posted_date :: DATE as date  -- this :: is used to cast a datatype
FROM
    job_postings_fact;


SELECT
    job_title_short as title,
    job_location as location,
	job_posted_date as date_time
FROM 
    job_postings_fact
LIMIT 5;


SELECT
    job_title_short,
    job_location,
	job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time
    -- AT TIME ZONE converts UTC to specified time zone.
    -- But as here we dont have time zone data we use this code where it makes it UTC then we convert in which we want to.
FROM
    job_postings_fact
LIMIT 10;

SELECT
	job_title_short,
	job_location,
	EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
	EXTRACT(YEAR FROM job_posted_date) AS job_posted_year
FROM
	job_postings_fact
LIMIT 10;

SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT(MONTH FROM job_posted_date) AS job_posted_month
FROM
	job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    job_posted_month
ORDER BY
    job_posted_count DESC;
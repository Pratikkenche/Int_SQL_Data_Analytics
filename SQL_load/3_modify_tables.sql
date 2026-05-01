
COPY company_dim
FROM 'C:\Users\hp\OneDrive\Desktop\Data_Analytics_Course\Data_Analysis\0_Resources\Datasets\company_dim.csv'
DELIMITER ',' CSV HEADER;

COPY job_postings_fact
FROM 'C:\Users\hp\OneDrive\Desktop\Data_Analytics_Course\Data_Analysis\0_Resources\Datasets\job_postings_fact.csv'
DELIMITER ',' CSV HEADER;

COPY skills_dim
FROM 'C:\Users\hp\OneDrive\Desktop\Data_Analytics_Course\Data_Analysis\0_Resources\Datasets\skills_dim.csv'
DELIMITER ',' CSV HEADER;

COPY skills_job_dim
FROM 'C:\Users\hp\OneDrive\Desktop\Data_Analytics_Course\Data_Analysis\0_Resources\Datasets\skills_job_dim.csv'
DELIMITER ',' CSV HEADER;


SELECT * FROM company_dim LIMIT 10
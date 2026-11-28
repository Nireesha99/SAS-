libname project ".";

proc sql;
Create table patient_demographics (
    patient_id int,
    age int,
    gender char(1),
    race varchar(20),
    ethnicity varchar(20)
);

/* Insert sample data into the patient_demographics table one row at a time */
insert into patient_demographics values (1, 45, 'M', 'White', 'Hispanic');
insert into patient_demographics values (2, 32, 'F', 'Asian', 'Non-Hispanic');
insert into patient_demographics values (3, 67, 'M', 'Black', 'Hispanic');
insert into patient_demographics values (4, 24, 'F', 'White', 'Non-Hispanic');
insert into patient_demographics values (5, 58, 'M', 'Asian', 'Hispanic');
quit;

/* Generate a report of patient demographics */
proc sql;
select * from patient_demographics;
/* Summarize patient age by gender */
select gender, avg(age) as average_age, min(age) as min_age, max(age) as max_age
from patient_demographics
group by gender;
quit;

/* Perform a complex join between patient_demographics and treatment_details tables */

/* Import the CSV data into the treatment_details table */
data work.treatment_details;
    infile datalines dlm=',' dsd truncover;
    length patient_id $5 treatment_type $19 response $30;
    format start_date end_date mmddyy10.;
    input
        patient_id 
        treatment_type
        start_date : mmddyy10.
        end_date : mmddyy10.
        response;
datalines;
00001,Chemotherapy,01/01/2023,03/31/2023,Partial Response
00002,Immunotherapy,02/15/2023,05/15/2023,Complete Response
00003,TargetedTherapy,03/01/2023,06/30/2023,Stable Disease
00004,Chemotherapy,04/10/2023,07/10/2023,Progressive Disease
00005,Immunotherapy,05/20/2023,08/20/2023,Partial Response
00006,Chemotherapy,06/01/2023,09/30/2023,Complete Response
00007,TargetedTherapy,07/15/2023,10/15/2023,Stable Disease
00008,Chemotherapy,08/10/2023,11/10/2023,Progressive Disease
00009,Immunotherapy,09/20/2023,12/20/2023,Partial Response
00010,TargetedTherapy,10/01/2023,01/31/2024,Complete Response
;
run;

proc sql;
    select p.patient_id, p.age, p.gender, t.treatment_type, t.response
    from patient_demographics as p
    inner join work.treatment_details as t
    on p.patient_id = input(t.patient_id, 8.);
quit;

/* 1. Data Retrieval and Filtering */

/*-- Retrieve patient demographics for patients aged 50 or older*/
proc sql;
select * from patient_demographics
where age >= 50;
quit;
/*Filter treatment details for patients who received chemotherapy*/
proc sql;
select * from treatment_details
where treatment_type = 'Chemotherapy';
quit;

/* Process data conditionally based on treatment type */
data project.treatment_details;
set project.treatment_details;
if treatment_type = "Chemotherapy" then duration = end_date - start_date + 1;
else if treatment_type = "Immunotherapy" then duration = 2 * (end_date - start_date) + 1;
else if treatment_type = "Targeted Therapy" then duration = 3 * (end_date - start_date) + 1;
run;

/* Concatenate patient_demographics and treatment_details datasets vertically */
data combined_data;
set project.patient_demographics project.treatment_details;
run;

/* Merge patient_demographics and tumor_characteristics datasets by patient_id */
data merged_data;
merge project.patient_demographics project.tumor_characteristics;
by patient_id;
run;


/* Generate a summary report of patient demographics using PROC REPORT */
proc report data=project.patient_demographics;
    column gender race ethnicity age;
    define gender;
    define race;
    define ethnicity;
    define age;
run;

/* Generate a summary report of treatment outcomes using PROC TABULATE */
proc tabulate data=project.treatment_details;
class treatment_type response;
tables treatment_type, response;
run;

/* Generate a bar chart of patient age distribution */
proc sgplot data=project.patient_demographics;
vbar age;
run;











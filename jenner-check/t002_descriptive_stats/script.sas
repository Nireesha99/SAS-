/*Descriptive Statistics*/

libname project ".";

/* Generate descriptive statistics for patient age in patient_demographics dataset */
proc means data= project.patient_demographics;
var age;
run;

/* Generate descriptive statistics for treatment duration by treatment type in treatment_details dataset */
proc means data= project.treatment_details;
class treatment_type;
var duration;
run;

/* Generate descriptive statistics for tumor grade by tumor type in tumor_characteristics dataset */
proc means data= project.tumor_characteristics;
class tumor_type;
var grade;
run;

/* Summarize patient demographics by gender and age group */
proc tabulate data=project.patient_demographics;
class gender age_group;
tables gender, age_group;
run;

/* Summarize treatment outcomes by treatment type and response */
proc tabulate data=project.treatment_details;
class treatment_type response;
tables treatment_type, response;
run;

/* Summarize tumor characteristics by tumor type, stage, and grade */
proc tabulate data=project.tumor_characteristics;
class tumor_type stage grade;
tables tumor_type, stage, grade;
run;

/* Create a histogram of patient age in patient_demographics dataset */
proc sgplot data=project.patient_demographics;
histogram age;
run;

/* Create a box plot of treatment duration by treatment type in treatment_details dataset */
proc sgplot data=project.treatment_details;
vbox duration / group=treatment_type;
run;

/* Create a bar chart of tumor grade distribution by tumor type in tumor_characteristics dataset */
proc sgplot data=project.tumor_characteristics;
vbar grade / group=tumor_type;
run;

/* Sequence observations by patient age in patient_demographics dataset */
proc print data=project.patient_demographics;
by age;
run;

/* Group observations by gender and summarize age in patient_demographics dataset */
proc means data= project.patient_demographics;
class gender;
var age;
run;

/* Identify observations with missing values in treatment_details dataset */
proc print data=project.treatment_details;
where missing(treatment_type) or missing(start_date) or missing(end_date) or missing(response);
run;

/* Customize report appearance with titles and column headers */
proc print data=project.patient_demographics;
title "Patient Demographics Report";
label age="Patient Age" gender="Gender" race="Race" ethnicity="Ethnicity";
run;

/* Format data values with appropriate formats */
proc print data=project.treatment_details;
format start_date end_date mmddyy10.;
run;

/* Create an HTML report with customized styles */
ods html style=journal;
proc print data=project.tumor_characteristics;
title "Tumor Characteristics Report";
run;
ods html close;

/* Examine data errors using PROC FREQ */
proc freq data=project.treatment_details;
tables treatment_type start_date end_date response / missing;
run;


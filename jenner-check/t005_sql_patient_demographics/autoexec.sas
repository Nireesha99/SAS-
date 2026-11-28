/* cap input rows for the captured run */
options obs=100;

/* sample data standing in for the author's SAS OnDemand library */
libname project ".";

data project.patient_demographics;
    infile datalines dsd;
    length gender $1 race $20 ethnicity $20 age_group $5;
    input patient_id age gender $ race $ ethnicity $ age_group $;
    datalines;
1,24,F,White,Non-Hispanic,18-29
2,32,F,Asian,Non-Hispanic,30-39
3,39,F,Black,Hispanic,30-39
4,45,M,White,Hispanic,40-49
5,52,M,White,Non-Hispanic,50-59
6,58,M,Asian,Hispanic,50-59
7,67,M,Black,Hispanic,60-69
8,71,F,White,Non-Hispanic,70+
;
run;

data project.treatment_details;
    infile datalines dsd;
    length treatment_type $20 response $30;
    input patient_id treatment_type $ start_date :mmddyy10. end_date :mmddyy10. response $ duration;
    format start_date end_date mmddyy10.;
    datalines;
1,Chemotherapy,01/01/2023,03/31/2023,Partial Response,90
2,Immunotherapy,02/15/2023,05/15/2023,Complete Response,90
3,Targeted Therapy,03/01/2023,06/30/2023,Stable Disease,122
4,Chemotherapy,04/10/2023,07/10/2023,Progressive Disease,92
5,Immunotherapy,05/20/2023,08/20/2023,Partial Response,93
6,Chemotherapy,06/01/2023,09/30/2023,Complete Response,122
;
run;

data project.tumor_characteristics;
    infile datalines dsd;
    length tumor_type $20 stage $4;
    input patient_id tumor_type $ stage $ grade;
    datalines;
1,Lung Cancer,IIIA,2
2,Breast Cancer,IIB,1
3,Prostate Cancer,IV,3
4,Colon Cancer,IIIB,2
5,Melanoma,IA,1
6,Lung Cancer,IIB,2
7,Breast Cancer,IIIA,3
8,Lung Cancer,IV,3
;
run;

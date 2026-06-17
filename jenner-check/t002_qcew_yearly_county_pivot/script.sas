/*========================================================================*/
/*  Adapted from 02.03.bls-yearly-county-files-enb-archive.sas            */
/*  Original Author:  Melissa Bjelland (Cornell University),              */
/*  maintained by Lars Vilhuber (Cornell University).                     */
/*                                                                        */
/*  Reads in annual county data from the BLS Covered Employment & Wages   */
/*  (CEW/QCEW) ENB files. The fixed-width column read-in, the county      */
/*  recode and the per-quarter pivot that turns one wide annual record    */
/*  into four quarterly observations are kept exactly as written.         */
/*                                                                        */
/*  In the original pipeline config.sas points the QCEW library at on-disk*/
/*  archives unzipped from the BLS FTP server; here a small bundled sample */
/*  in BLS ENB yearly layout (lrecl 449) is read inline so the read-in    */
/*  runs in isolation.                                                    */
/*========================================================================*/

%let yr=2018;

data bls_us_county_&yr.recent (drop=employ_: total_wage_q: n_q: );

    length state $2 county $3 year 4 quarter 3
	    emp_month1 emp_month3 8 total_wage 8
           aggregation_level $2 ownership_code $1
           status_disclosure $ 1;

  infile datalines lrecl=449 pad;

input
        state                $ 4-5
        county               $ 6-8
        ownership_code       $ 11-11
        industry_code        $ 12-17
        year                   18-21
        aggregation_level    $ 22-23
        status_disclosure    $ 24-24
        n_q1                   25-32
        employ_jan             33-41
        employ_mar             51-59
        total_wage_q1          60-74
        n_q2                   112-119
        employ_apr             120-128
        employ_jun             138-146
        total_wage_q2          147-161
        n_q3                   199-206
        employ_jul             207-215
        employ_sep             225-233
        total_wage_q3          234-248
        n_q4                   286-293
        employ_oct             294-302
        employ_dec             312-320
        total_wage_q4          321-335;

 label  state              = "State FIPS Code                    ";
 label  county             = "County FIPS Code                   ";
 label  ownership_code     = "Ownership Code                     ";
 label  industry_code      = "Industry Code                      ";
 label  quarter            = "Quarter                            ";
 label  year               = "Year                               ";
 label  aggregation_level  = "Aggregation Level                  ";
 label  emp_month1         = "Employment, Month 1                ";
 label  emp_month3         = "Employment, Month 3                ";
 label  total_wage         = "Total Quarterly Wages              ";
 label  status_disclosure  = "Status/Disclosure Code";
 label  n               = "Quarterly Number of Establishments";

/* Recode county for consistency with LEHD files, as well as
   for consistency across years of the ES-202 data. */
 if county eq "999" then county = "ZZZ";

/* Select out month 1 / month 3 employment and total wage for each quarter. */
 %macro pivot;
 %do q=1 %to 4;
     quarter=&q;
     if quarter=1 then do;
         n = n_q1; emp_month1=employ_jan; emp_month3=employ_mar;
	 total_wage=total_wage_q1; output;
     end;
     else if quarter=2 then do;
         n = n_q2; emp_month1=employ_apr; emp_month3=employ_jun;
	 total_wage=total_wage_q2; output;
     end;
     else if quarter=3 then do;
         n = n_q3; emp_month1=employ_jul; emp_month3=employ_sep;
	 total_wage=total_wage_q3; output;
     end;
     else if quarter=4 then do;
         n = n_q4; emp_month1=employ_oct; emp_month3=employ_dec;
	 total_wage=total_wage_q4; output;
     end;
 %end;
 %mend pivot;
 %pivot;

datalines;
   36361  0000001201874      120     1500              1520        9000001                                          121     1530              1540        9100002                                          122     1550              1560        9200003                                          123     1570              1580        9300004                                                                                                                  
   36005  0102000201874       80      900               910        4000001                                           81      920               930        4100002                                           82      940               950        4200003                                           83      960               970        4300004                                                                                                                  
   36999  5102000201874       10      100               110         500001                                           11      120               130         510002                                           12      140               150         520003                                           13      160               170         530004                                                                                                                  
   06037  0000001201874      200     2500              2520        9999001                                          201     2530              2540        9999002                                          202     2550              2560        9999003                                          203     2570              2580        9999004                                                                                                                  
;
run;

proc sort data=bls_us_county_&yr.recent;
    by year state county aggregation_level quarter;
run;

proc freq data=bls_us_county_&yr.recent;
    table quarter;
run;

proc contents data=bls_us_county_&yr.recent;
run;

/*========================================================================*/
/*  Adapted from 02.02.bls-last-year-county-files-enb.sas                 */
/*  Original Author:  Melissa Bjelland (Cornell University),              */
/*  maintained by Lars Vilhuber (Cornell University).                     */
/*                                                                        */
/*  Reads in the most-recent-year quarterly county data from the BLS      */
/*  Covered Employment & Wages (CEW/QCEW) ".end" files. The fixed-width   */
/*  column read-in (lrecl 111), the variable labels and the county recode */
/*  are kept exactly as in the original program.                          */
/*                                                                        */
/*  The original unzips a per-state ".end" member out of a yearly ZIP via */
/*  a pipe; here a small bundled sample in the ".end" layout is read       */
/*  inline so the read-in runs in isolation.                              */
/*========================================================================*/

%let year=2020;
%let yr=%substr(&year,3,2);

data bls_us_county_&year. (drop=emp_month2);

    length state $2 county $3 year 4 quarter 3 datatype $1
	    emp_month1 emp_month3 8 total_wage 8
           aggregation_level $2 ownership_code $1
           status_disclosure $ 1;

  /* see http://www.bls.gov/cew/doc/layouts/end_layout.csv */
  infile datalines lrecl=111 pad;

input
        state                $ 4-5
        county		     $ 6-8
	datatype             $ 9-9
	size                 $ 10-10
        ownership_code       $ 11-11
        industry_code        $ 12-17
        year                   18-21
        quarter                22-22
        aggregation_level    $ 23-24
        status_disclosure    $ 25-25
        n                      26-33
        emp_month1             34-42
        emp_month2             43-51
        emp_month3             52-60
        total_wage             61-75
	tx_total_wage          76-90
	;

 label  state              = "State FIPS Code                    ";
 label  county             = "County FIPS Code                   ";
 label  size               = "Size Code                          ";
 label  ownership_code     = "Ownership Code                     ";
 label  industry_code      = "Industry Code                      ";
 label  quarter            = "Quarter                            ";
 label  year               = "Year                               ";
 label  aggregation_level  = "Aggregation Level                  ";
 label  total_wage	   = "Total Quarterly Wages              ";
 label  tx_total_wage      = "Taxable Total Quarterly Wages   ";
 label  emp_month1         = "Employment, Month 1                ";
 label  emp_month3         = "Employment, Month 3                ";
 label  n               = "Quarterly Number of Establishments";
 label  status_disclosure  = "Status/Disclosure Code";

/* Recode county for consistency with LEHD files, as well as
   for consistency across years of the ES-202 data. */
 if county eq "999" then county = "ZZZ";

datalines;
   363611000000012020174      120     1500     1510     1520        9000001        8500001                     
   360051001020002020174       80      900      905      910        4000001        3800001                     
   369991051020002020174       10      100      105      110         500001         450001                     
   060371000000012020174      200     2500     2510     2520        9999001        9100001                     
;
run;

/* Sort the data. */
proc sort data=bls_us_county_&year.;
    by year state county aggregation_level quarter;
run;

proc freq data=bls_us_county_&year.;
    table quarter;
run;

proc contents data=bls_us_county_&year.;
run;

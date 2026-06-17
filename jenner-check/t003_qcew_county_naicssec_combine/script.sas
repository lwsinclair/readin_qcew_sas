/*========================================================================*/
/*  Adapted from 02.04.bls_county_combine.sas                             */
/*  Original Author:  Melissa Bjelland / Lars Vilhuber (Cornell)          */
/*                                                                        */
/*  Concatenates the per-year bls_us_county_YYYY files into a single      */
/*  county x NAICS-sector file, keeping only the all-industry aggregation */
/*  level ('74'), derives the naicssec variable, then sorts the result.   */
/*  The combine, naicssec derivation and sort are unchanged.              */
/*========================================================================*/

%let bls_start_year=2017;
%let bls_end_year=2018;

/*===== now create the county x naicssec file =====*/

%macro make_county_x_naicssec;

data bls_us_county_naicssec;
     set
%do year=&bls_start_year. %to &bls_end_year.;
       bls_us_county_&year.(where=(aggregation_level='74'))
%end;
     ;
     naicssec=all_naics;
     label naicssec = "NAICS Sector (naicssec)";
run;

proc sort data=bls_us_county_naicssec;
    by year quarter state county aggregation_level all_naics ownership_code;
run;
%mend;
%make_county_x_naicssec;

proc contents data=bls_us_county_naicssec;
title "County x NAICSSEC file";
run;

proc freq data=bls_us_county_naicssec;
    tables year*naicssec / list;
run;

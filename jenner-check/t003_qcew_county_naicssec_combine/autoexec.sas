options obs=100;
options nocenter ls=80;
options macrogen symbolgen mprint mlogic;

/* In the original pipeline, programs 02.02/02.03 write bls_us_county_&year.
   into the QCEW library after the industry recode produces all_naics.
   Here two small yearly datasets are staged in WORK in that post-recode
   shape so the combine/aggregation logic in 02.04 runs in isolation.     */
data bls_us_county_2017;
  length state $2 county $3 aggregation_level $2 all_naics $6 ownership_code $1;
  input state $ county $ year quarter aggregation_level $ all_naics $ ownership_code $ total_wage;
datalines;
36 361 2017 1 74 000001 0 9000001
36 005 2017 1 74 102000 0 4000001
06 037 2017 1 74 000001 0 9999001
36 361 2017 1 50 000001 0 1000000
;
run;

data bls_us_county_2018;
  length state $2 county $3 aggregation_level $2 all_naics $6 ownership_code $1;
  input state $ county $ year quarter aggregation_level $ all_naics $ ownership_code $ total_wage;
datalines;
36 361 2018 1 74 000001 0 9100001
36 005 2018 1 74 102000 0 4100001
06 037 2018 1 74 000001 0 9199001
06 037 2018 1 50 000001 0 1200000
;
run;

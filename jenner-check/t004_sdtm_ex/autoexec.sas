/* autoexec.sas — EX bundle setup
 *
 * Original ex.sas reads end.dra (drug administration records) and
 * end.dem (demographics for treatment-arm planned dose). Both staged
 * here as small fixtures matching the columns ex.sas reads.
 */
options obs=100;

/* end.dra — drug administration records */
data end.dra;
  length prot $7 batch 8 pno 8 da_reap1 $28 da_date $9 da_end $9;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno da_reap1 $ da_date $ da_end $;
  datalines;
CYT001|1001|101||15JAN2011|20DEC2011
CYT001|1001|102|Adverse event|22JAN2011|10NOV2011
CYT001|1002|201||01FEB2011|30NOV2011
CYT001|1002|202||05FEB2011|25DEC2011
;
run;

/* end.dem — for extrt / planned dose (extracts arm string like "CYT001 3 mg") */
data end.dem;
  length prot $7 batch 8 pno 8 anagrpc $20 starttrd $9;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno anagrpc $ starttrd $;
  datalines;
CYT001|1001|101|CYT001 3 mg|15JAN2011
CYT001|1001|102|CYT001 10 mg|22JAN2011
CYT001|1002|201|PLACEBO|01FEB2011
CYT001|1002|202|CYT001 3 mg|05FEB2011
;
run;

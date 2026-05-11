/* autoexec.sas — DM bundle setup
 *
 * Original dm.sas reads end.dem (raw demographics) and end.crt (country lookup)
 * from a SAS data library on the author's local disk. Those bytes aren't in
 * the repo, so this autoexec stands them up as small in-memory datasets with
 * the same column shape and types dm.sas reads. The DM-creation logic in
 * script.sas runs unchanged against this fixture.
 */
options obs=100;

/* end.dem — raw demographics, fields read by dm.sas */
data end_dem;
  length prot $7 batch 8 pno 8 starttrd $9 endtrd $9 scr_dt $9 lvis_dt $9
         deacau $20 dea_dd $9 age $4 sex $1 racetxt $25 anagrp 8 anagrpc $20;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno starttrd $ endtrd $ scr_dt $ lvis_dt $
        deacau $ dea_dd $ age $ sex $ racetxt $ anagrp anagrpc $;
  datalines;
CYT001|1001|101|15JAN2011|20DEC2011|01JAN2011|25DEC2011||||52|1|01Caucasian/white|2|CYT001 3 mg
CYT001|1001|102|22JAN2011|10NOV2011|10JAN2011|15NOV2011|Cardiac arrest|05NOV2011|48|2|02Black|3|CYT001 10 mg
CYT001|1002|201|01FEB2011|30NOV2011|20JAN2011|02DEC2011||||67|1|03Asian|1|PLACEBO
CYT001|1002|202|05FEB2011|25DEC2011|25JAN2011|30DEC2011||||45|2|04Hispanic|2|CYT001 3 mg
CYT001|1003|301||||||||35|1|01Caucasian/white||
;
run;

/* end.crt — site-to-country lookup, fields read by dm.sas */
data end_crt;
  length batch 8 country $3;
  infile datalines dsd dlm='|' truncover;
  input batch country $;
  datalines;
1001|USA
1002|GBR
1003|DEU
;
run;

/* Stage end.dem and end.crt directly in WORK under their two-part names so
 * the SET statements in script.sas resolve without needing a libname alias.
 */
data end.dem; set end_dem; run;
data end.crt; set end_crt; run;

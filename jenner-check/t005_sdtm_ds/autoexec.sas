/* autoexec.sas — DS bundle setup
 *
 * Original ds.sas reads end.disp (disposition records) and end.bsl
 * (baseline randomization dates), plus sdtm.dm (already built by dm.sas).
 * All three staged here as small in-memory fixtures.
 */
options obs=100;

/* end.disp — disposition / study-completion records */
data end.disp;
  length studyid $17 batch 8 pno 8 term_yn $1 term_rea $60 deacau $20
         v_dt $9 sc_wdt $9 dea_dat $9;
  infile datalines dsd dlm='|' truncover;
  input studyid $ batch pno term_yn $ term_rea $ deacau $ v_dt $ sc_wdt $ dea_dat $;
  datalines;
CYT001-302|1001|101|Y|COMPLETED||20DEC2011||
CYT001-302|1001|102|N|Death|Cardiac arrest|05NOV2011||05NOV2011
CYT001-302|1002|201|Y|COMPLETED||30NOV2011||
CYT001-302|1002|202|N|Lost to follow-up||15OCT2011|15OCT2011|
CYT001-302|1003|301|N|Administrative reason|||10AUG2011|
;
run;

/* end.bsl — randomization (RANDOMIZED protocol milestone) */
data end.bsl;
  length prot $7 batch 8 pno 8 pah_dt $9;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno pah_dt $;
  datalines;
CYT001|1001|101|15JAN2011
CYT001|1001|102|22JAN2011
CYT001|1002|201|01FEB2011
CYT001|1002|202|05FEB2011
CYT001|1003|301|10MAR2011
;
run;

/* sdtm.dm — minimal demographics from dm.sas */
data sdtm.dm;
  length studyid $17 usubjid $24 rfstdtc $10 domain $2;
  infile datalines dsd dlm='|' truncover;
  input studyid $ usubjid $ rfstdtc $ domain $;
  datalines;
CYT001-302|CYT001-302-1001-101|2011-01-15|DM
CYT001-302|CYT001-302-1001-102|2011-01-22|DM
CYT001-302|CYT001-302-1002-201|2011-02-01|DM
CYT001-302|CYT001-302-1002-202|2011-02-05|DM
CYT001-302|CYT001-302-1003-301|2011-03-10|DM
;
run;

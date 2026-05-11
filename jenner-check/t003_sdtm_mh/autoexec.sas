/* autoexec.sas — MH bundle setup
 *
 * Original mh.sas reads end.odi (other diagnoses) and end.bsl (baseline
 * pulmonary hypertension diagnosis) from a SAS data library on the
 * author's local disk. Both staged here as small in-memory fixtures.
 */
options obs=100;

/* end.odi — other diagnoses / medical history per subject */
data end.odi;
  length prot $7 batch 8 pno 8 od_diag $60 od_type $8;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno od_diag $ od_type $;
  datalines;
CYT001|1001|101|Hypertension|CURRENT
CYT001|1001|101|Diabetes mellitus type 2|CURRENT
CYT001|1001|102|Asthma|PAST
CYT001|1002|201|Hyperlipidemia|CURRENT
CYT001|1002|201|Migraine|PAST
;
run;

/* end.bsl — baseline PAH diagnosis records */
data end.bsl;
  length prot $7 batch 8 pno 8 pah_dt $9;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno pah_dt $;
  datalines;
CYT001|1001|101|20DEC2010
CYT001|1001|102|15NOV2010
CYT001|1002|201|01JAN2011
;
run;

/* autoexec.sas — TLF demographics-summary setup
 *
 * Original "14.1.2.1 tlf.sas" reads adams.adsl (ADSL) for age/sex/race
 * plus adams.adbl (baseline vitals) for height/weight/creatinine. We
 * stage adams.adsl directly with the safety-flag/treatment subset the
 * script filters on. Then run the statistical core of the script
 * (PROC SUMMARY, PROC FREQ, PROC TRANSPOSE) against it.
 */
options obs=100;

/* adams.adsl — analysis subject-level dataset with safety flag and treatments */
data adams.adsl;
  length studyid $15 usubjid $30 saffl $1 sex $1 race $30
         age 8 trt01pn 8;
  infile datalines dsd dlm='|' truncover;
  input studyid $ usubjid $ saffl $ sex $ race $ age trt01pn;
  datalines;
CYT001-302|CYT001-1001-101|Y|M|WHITE|52|1
CYT001-302|CYT001-1001-102|Y|F|BLACK OR AFRICAN AMERICAN|48|2
CYT001-302|CYT001-1001-103|Y|M|WHITE|62|1
CYT001-302|CYT001-1001-104|Y|F|WHITE|55|2
CYT001-302|CYT001-1002-201|Y|M|ASIAN|67|3
CYT001-302|CYT001-1002-202|Y|F|WHITE|45|1
CYT001-302|CYT001-1002-203|Y|M|WHITE|71|3
CYT001-302|CYT001-1002-204|Y|F|ASIAN|39|2
CYT001-302|CYT001-1003-301|Y|M|WHITE|35|1
CYT001-302|CYT001-1003-302|Y|F|WHITE|58|3
CYT001-302|CYT001-1003-303|N|M|WHITE|44|.
;
run;

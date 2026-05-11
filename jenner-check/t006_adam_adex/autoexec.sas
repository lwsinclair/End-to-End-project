/* autoexec.sas — ADEX bundle setup
 *
 * Original adex.sas reads adam.adsl (output of adsl.sas). adsl.sas itself
 * reads 8+ SDTM domains from the author's local disk, so reproducing
 * adsl.sas end-to-end inside one bundle is impractical. Instead, this
 * autoexec stages adam.adsl directly with just the columns adex.sas
 * touches: STUDYID, USUBJID, SUBJID, SITEID, SITEGR1, SITEGR1N, AGE,
 * RACE, SEX, SEXN, RACEGR1, RACEGR1N, AGEGR1, AGEGR1N, CCGR1, CCGR1N,
 * INDGR1, INDGR1N, TRT01P, TRT01PN, TRT01A, TRT01AN, TR01SDT, TR01EDT.
 */
options obs=100;

data adam.adsl;
  length studyid $15 usubjid $30 subjid $20 siteid $8
         sitegr1 $42 sitegr1n 8 age 8 race $50 sex $1 sexn 8
         racegr1 $5 racegr1n 8 agegr1 $7 agegr1n 8
         ccgr1 $70 ccgr1n 8 indgr1 $22 indgr1n 8
         trt01p $17 trt01pn 8 trt01a $17 trt01an 8
         tr01sdt 8 tr01edt 8;
  format tr01sdt tr01edt yymmdd10.;
  infile datalines dsd dlm='|' truncover;
  input studyid $ usubjid $ subjid $ siteid $
        sitegr1 $ sitegr1n age race $ sex $ sexn
        racegr1 $ racegr1n agegr1 $ agegr1n
        ccgr1 $ ccgr1n indgr1 $ indgr1n
        trt01p $ trt01pn trt01a $ trt01an
        tr01sdt :yymmdd10. tr01edt :yymmdd10.;
  datalines;
CYT001-302|CYT001-1001-101|101|1001|North America|1|52|Caucasian/White|M|1|White|1|18 - 64|2|No renal impairment|1|PAH|1|Cyt001 3 mg|1|Cyt001 3 mg|1|2011-01-15|2011-12-20
CYT001-302|CYT001-1001-102|102|1001|North America|1|48|Black|F|2|Other|3|18 - 64|2|No renal impairment|1|PAH|1|Cyt001 10 mg|2|Cyt001 10 mg|2|2011-01-22|2011-11-10
CYT001-302|CYT001-1002-201|201|1002|Western Europe|2|67|Asian|M|1|Asian|2|>=65|3|No renal impairment|1|PAH|1|Placebo|3|Placebo|3|2011-02-01|2011-11-30
CYT001-302|CYT001-1002-202|202|1002|Western Europe|2|45|Caucasian/White|F|2|White|1|18 - 64|2|Mild renal impairment|2|PAH|1|Cyt001 3 mg|1|Cyt001 3 mg|1|2011-02-05|2011-12-25
CYT001-302|CYT001-1003-301|301|1003|Western Europe|2|35|Caucasian/White|M|1|White|1|18 - 64|2|No renal impairment|1|PAH|1|Cyt001 10 mg|2|Cyt001 10 mg|2|2011-03-10|2012-04-25
;
run;

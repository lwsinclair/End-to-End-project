/* autoexec.sas — AE bundle setup
 *
 * Original ae.sas reads end.aes_new (raw adverse events) from a SAS data
 * library on the author's local disk. The script also reads sdtm.dm
 * (already built by dm.sas). Here we stage both as small in-memory
 * fixtures with the column shape ae.sas reads.
 */
options obs=100;

/* end.aes_new — raw adverse events */
data end.aes_new;
  length prot $7 batch 8 pno 8 ae_symp $36 aepref1 $32 ae_sev $8
         serious 8 ae_tda $16 ae_rel $16 ae_out $26 ae_hsn 8
         ae_date $9 ae_end $9;
  infile datalines dsd dlm='|' truncover;
  input prot $ batch pno ae_symp $ aepref1 $ ae_sev $
        serious ae_tda $ ae_rel $ ae_out $ ae_hsn ae_date $ ae_end $;
  datalines;
CYT001|1001|101|Headache|Headache|MILD|0|DOSE NOT CHANGED|UNRELATED|RECOVERED/RESOLVED|0|02FEB2011|03FEB2011
CYT001|1001|101|Nausea|Nausea|MODERATE|0|DOSE NOT CHANGED|POSSIBLY RELATED|RECOVERED/RESOLVED|0|10FEB2011|12FEB2011
CYT001|1001|102|Fatigue|Fatigue|MILD|0|DOSE NOT CHANGED|UNRELATED|RECOVERING/RESOLVING|0|05MAR2011|10MAR2011
CYT001|1001|102|Chest pain|Chest pain|SEVERE|1|DRUG WITHDRAWN|PROBABLY RELATED|death|1|01NOV2011|05NOV2011
CYT001|1002|201|Dizziness|Dizziness|MILD|0|DOSE NOT CHANGED|UNRELATED|RECOVERED/RESOLVED|0|15FEB2011|16FEB2011
;
run;

/* sdtm.dm — minimal demographics matching the upstream output of dm.sas */
data sdtm.dm;
  length usubjid $24 studyid $17 rfstdtc $10;
  infile datalines dsd dlm='|' truncover;
  input usubjid $ studyid $ rfstdtc $;
  datalines;
CYT001-1001-101|CYT001-302|2011-01-15
CYT001-1001-102|CYT001-302|2011-01-22
CYT001-1002-201|CYT001-302|2011-02-01
;
run;

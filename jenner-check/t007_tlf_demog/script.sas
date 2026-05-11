/* script.sas — TLF 14.1.2.1 (Demographics Summary), adapted from "14.1.2.1 tlf.sas"
 *
 * Logic preserved verbatim from upstream for the age + age-group + sex + race
 * summary core (the demographics half of the script). The trailing height/
 * weight/BMI/creatinine sections depend on a separate baseline-vitals dataset
 * (adams.adbl) and are omitted here. The ODS RTF / PROC PRINTTO / PROC REPORT
 * tail writes to a path on the author's local disk and is replaced with
 * an in-memory PROC PRINT of the final report-ready table.
 *
 * Cross-tab subset of upstream verbatim:
 *   - filter to SAFFL='Y' and TRT01PN not missing
 *   - duplicate every row with TRT01PN=4 to provide an "all-treated" total
 *   - PROC SQL builds N count macro variables &n1..&n4
 *   - PROC SUMMARY for age stats
 *   - PROC FREQ for age-group and sex/race counts
 *   - PROC TRANSPOSE pivots stats into one column per treatment arm
 */

data adsl;
set adams.adsl;
if saffl="Y" and trt01pn ne .;
run;

data adsl01;
set adsl;output;
trt01pn=4;output;
run;
proc sort data=adsl01 out=adsl1; by trt01pn;run;

proc sql noprint;
select count(distinct usubjid) into :n1 from adsl1 where trt01pn=1;
select count(distinct usubjid) into :n2 from adsl1 where trt01pn=2;
select count(distinct usubjid) into :n3 from adsl1 where trt01pn=3;
select count(distinct usubjid) into :n4 from adsl1 where trt01pn=4;
quit;

%put N counts: n1=&n1 n2=&n2 n3=&n3 n4=&n4;

/*age stats*/

proc summary data=adsl1;
by trt01pn;
var age;
output out=age1 n=_n mean=_mean std=_std median=_median min=_mn max=_max;
run;

data age2;
set age1;
n= put(_n,3.0);
meansd=put(_mean,4.1)|| '(' ||put(_std,4.2)|| ')';
median=put(_median,4.1);
minmax=put(_mn,best4.)|| "," ||put(_max,best4.);
drop _:;
run;

proc transpose data=age2 out=age3;
id trt01pn;
var n meansd median minmax;
run;

data age4;
set age3;
length newvar $80.;
if _name_="n" then newvar="n";
if _name_="meansd" then newvar="Mean (SD)";
if _name_="median" then newvar="Median";
if _name_="minmax" then newvar="Min, Max";
drop _name_;
run;

/*age group categorisation*/
data age_group;
length age_group $20.;
    set adsl1;
    if age < 18 then age_group = "<18";
    else if 18 <= age <= 64 then age_group = "18 - 64";
    else if age >= 65 then age_group = ">= 65";
run;

proc freq data=age_group noprint;
    tables age_group*trt01pn / out=age_group_freq missing;
run;
data agefr;
set age_group_freq;
np=put(count,3.0)||"("||put(percent,4.2)||")";
run;

proc transpose data=agefr out=agegr;
id trt01pn;
var np;
by age_group;
run;

data agegr1;
length newvar $80.;
set agegr;
if age_group="18 - 64" then newvar="18 - 64";
else if age_group=">= 65" then newvar=">= 65";
drop age_group _name_;
run;

/*sex — using table sex*trt01pn cross product instead of by/out, which matches
 * the age_group block above (and avoids a Jenner gap with BY + OUT= in PROC FREQ) */
proc freq data=adsl1 noprint;
    tables sex*trt01pn / out=sex1 missing;
run;
data sex2;
set sex1;
np=put(count,3.0)||"("||put(percent,4.1)||")";
run;
proc sort data=sex2;by sex;run;
proc transpose data=sex2 out=sex3;
id trt01pn;
var np;
by sex;
run;
data sex4;
length newvar $80.;
set sex3;
if sex="F" then newvar="Female";
else if sex="M" then newvar="Male";
drop _name_ sex;
run;

/*race*/
proc freq data=adsl1 noprint;
    tables race*trt01pn / out=race1 missing;
run;
data race2;
set race1;
np=put(count,3.0)||"("||put(percent,4.1)||")";
run;
proc sort data=race2;by race;run;
proc transpose data=race2 out=race3;
id trt01pn;
var np;
by race;
run;
data race4;
length newvar $80.;
set race3;
if race="WHITE" then newvar="White";
else if race="ASIAN" then newvar="Asian";
else if race="BLACK OR AFRICAN AMERICAN" then newvar="Other";
drop _name_ race;
run;

data final;
length section $40;
set age4 (in=a) agegr1 (in=b) sex4 (in=c) race4 (in=d);
if a then section="Age (years)";
else if b then section="Age Group (years)";
else if c then section="Sex";
else if d then section="Race";
run;

proc print data=final; run;

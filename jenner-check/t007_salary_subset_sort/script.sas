/* Adapted from "Prog 9 Conditional Data selection and manipulation1.sas"
   (the SALARY subsetting exercise): originally an INFILE against a
   hardcoded UNC classroom path ('\\Client\C:\...\salary.dat'); here the
   same shape (sex $12, rank $12, year, degree-year, salary) is supplied
   inline via DATALINES so the bundle is self-contained. The subsetting
   IF logic, PROC SORT (ascending then descending), and PROC FREQ are
   unchanged from the source file. */

data salary;
informat rk $12. dg $12.;
input sex $ rk $ yr dg $ yd salary;
datalines;
male assistant 3 phd 1 42000
female assistant 2 phd 1 41500
male associate 7 phd 5 51200
female associate 6 phd 4 50800
male full 15 phd 12 71000
female full 12 phd 10 69500
male assistant 1 phd 0 40500
female full 20 phd 18 75200
male associate 4 phd 2 49900
female assistant 3 phd 2 42800
;
run;

proc freq data=salary;
tables sex;
quit;

data males;
set salary;
if sex ='male' ;
run;

data females;
set salary;
if UPCASE(sex) in: ('FE') ;  /* keep observations where SEX starts with FE, case-insensitive */
run;

proc print data=females;
quit;

proc freq data=salary;
tables rk;
quit;

proc sort data=salary;
by rk salary;
quit;

proc print data=salary;
by rk;
quit;

proc sort data=salary;
by rk descending salary;
quit;

proc print data=salary;
by rk;
quit;

data full;
set salary;
if rk = 'associate' or rk = 'assistant' then delete;
run;

proc print data=full;
quit;

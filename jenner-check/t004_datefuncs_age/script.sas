/* Adapted from "Prog 10 SAS functions at work1.sas" (AGE / INTF exercises):
   MDY(), INTCK(), INTNX() and date-literal arithmetic. TODAY()-based columns
   from the source are dropped since they are non-reproducible; the source's
   MDY(8, 6, 18) call is written here with a 4-digit year (2018) for the
   same as-of date so the bundle's pinned output is stable; everything else
   (values, INTCK/INTNX interval names) is unchanged. */

data age;
 input name $ dob MMDDYY8.;
 birthday=dob;
 age2= int((MDY(8, 6, 2018)-dob)/365.25);  /* MDY lets us fix an as-of date */
datalines;
Cody 10/21/50
Smith 01/23/66
Ymith 08/23/66
;
run;

proc print data=age;
format birthday worddate.;
quit;

data intf;
 num_qtr = INTCK ('QTR', '15JUL02'd, '31DEC03'd);
 num_DAYS = INTCK ('DAYS', '15JUL02'd, '31DEC03'd);
 num_MO = INTCK ('MONTHS', '15JUL02'd, '31DEC03'd);
 num_WK = INTCK ('WEEKS', '15JUL02'd, '31DEC03'd);
 date3rd = INTNX ('WEEKS', '28JUN06'd, 1);
 format date3rd MMDDYY8.;
run;

proc print data=intf;
title "Quarters/days/months/weeks between 15JUL2002 and 31DEC2003";
quit;
title;

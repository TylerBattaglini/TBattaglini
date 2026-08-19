/* Adapted from "Prog 10 SAS functions at work1.sas" (RETAIN exercise):
   contrasts an incorrect running counter (reset to missing each
   iteration) against a correct one built with RETAIN. Logic and
   DATALINES values are unchanged from the source file. */

data incorrect;
 subject=subject+1;
 input exam1 exam2;
datalines;
65 80
90 75
88 91
;
run;

proc print data=incorrect;
Title "Subject was created in a wrong way";
quit;
title;

data correct;
 retain subject 0;
 subject=subject+1;
 input exam1 exam2;
datalines;
65 80
90 75
88 91
;
run;

proc print data=correct;
Title "Subject was created in a correct way";
quit;
title;

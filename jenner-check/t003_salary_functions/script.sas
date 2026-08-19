/* Adapted from "Prog 10 SAS functions at work1.sas" (SALARY exercise):
   ROUND() and SUM() vs. the "+" operator over a column that contains
   missing values. Logic and cards values are unchanged from the source
   file's SALARY data step. */

data salary;
infile cards missover;
  input S X E M;
cards;
13876 1 1 1
11608 1 3 0
18701 1 3 1
11283 1 2 0
11767 1 3 0
20872 2 2 1
11772 2 2 0
10535 2 1 0
12195 2 3 0
12313 3 2 0
14975 3 1 1
21371 3 2 1
19800 3 3 .
11417 4 1 0
20263 4 3 1
13231 4 3 0
12884 4 . 0
13245 5 2 0
13677 5 3 0
15965 5 1 1
12336 . 1 0
;
run;

data salary;
set salary;

M_tens = round(M, 0.1);
M_int = round(M,1);

SsumX = sum(S,X);   /* SUM() totals and treats missing as 0 */
SsumX2 = S+X;       /* "+" propagates missing to a missing total */

run;

proc print data=salary;
quit;

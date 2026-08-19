/* Adapted from "Prog 10 SAS functions at work1.sas" (SELECT statement +
   PROC FORMAT exercises): SELECT/WHEN grade branching, a custom
   PROC FORMAT value range applied with PUT(), and PUT()/INPUT() round
   tripping a numeric score through a formatted character value. Logic
   and DATALINES values are unchanged from the source file. */

data grade;
  input subject  gender $  exam1  exam2;
datalines;
10 M 80 84
 4 F 90 86
;
run;

data final;
 set grade;
 final=sum(exam1, exam2)/2;
 select;
      when (0  <= final < 65) grade = 'F';
      when (65 <= final < 75) grade = 'C';
      when (75 <= final < 85) grade = 'B';
      when      (final >= 85) grade = 'A';
 end;
run;

proc print data=final;
quit;

proc format;
 value scorefmt
 0-<65 ='F' 65-< 75 ='C' 75-< 85 ='B' 85-high ='A';
quit;

data scored;
 set final;
 letter = put(final, scorefmt.);
run;

proc print data=scored;
quit;

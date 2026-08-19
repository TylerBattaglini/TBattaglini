/* Adapted from "Prog8 SAS Functions intro and Missing Values issues1.sas"
   (nested IF-THEN/ELSE grade categorization using SUM() to skip missing
   exam scores). Logic and DATALINES values are unchanged from the source
   file; nothing external is referenced. */

data grade;
  input subject  gender $  exam1  exam2 hwgrade $;
  final=sum(exam1, exam2)/2;  /* SUM ignores missing values */
  final2 = (exam1 + exam2)/2; /* any missing value propagates to a missing final2 */
  if 0 <=final < 65 then grade = 'F';
    else if  65 <=final < 75 then grade = 'C';
    else if  75 <=final < 85 then grade = 'B';
    else grade = 'A';
datalines;
10 M 80 84 A
 7 M 85 89 A
 4 F 90 86 B
 6 F 40 74 D
 5 M  85 . A
 1 F  . .  D
2  M 94 25 .
;
run;

proc print data=grade;
quit;

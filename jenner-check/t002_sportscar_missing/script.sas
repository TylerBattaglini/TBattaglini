/* Adapted from "Prog8 SAS Functions intro and Missing Values issues1.sas"
   (numeric missing-value comparison semantics: a missing YEAR sorts below
   every real year unless explicitly excluded with "ne ."). Logic and
   DATALINES values are unchanged from the source file. */

data sportscar;
  input model $ year make $ seat;
  if (year < 1975) and (year ne .) then status='classic';
  if model='Corvette' or model='Camaro' then make='Chevy';
  if model='Miata' then do;
        make = 'Mazda';
        seat = 2;
   end;
datalines;
Corvette 1955 .      2
Mustang  1966 Ford   4
Miata    2002 .      .
Camaro   1990 .      4
Pinto      .  Ford   3
;
run;

proc print data=sportscar;
title 'My collection of used sports cars';
quit;

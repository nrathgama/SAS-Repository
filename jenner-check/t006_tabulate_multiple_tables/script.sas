/* sample rows standing in for the xlsx/libname data the original reads */
libname score ".";
data score.scoredata1;
  length name $10 gender $1 class $1;
  input name $ gender $ class $ score1 score2 score3;
  AverageScore = mean(score1, score2, score3);
  datalines;
Amy f a 85 90 78
Ben m a 72 65 80
Cara f a 91 88 95
Dev m b 55 62 70
Eli m b 68 74 71
Fay f b 83 79 88
Gus m c 94 97 90
Hana f c 61 58 66
Ian m c 77 81 73
Jo f a 88 92 85
;
run;

/*Producing Multiple Tables in a Single PROC TABULATE Step
You can produce multiple tables in a single PROC TABULATE step.
However, you cannot change how a variable is used or defined in the middle of the step.
In other words, the variables in the CLASS or VAR statements are defined only once for all TABLE statements
in the PROC TABULATE step.
If you need to change how a variable is used or defined
for different TABLE statements, then you must place the TABLE statements, and define the variables,
in multiple PROC TABULATE steps. */

libname score ".";
libname myfmts "." ;
options fmtsearch=(myfmts);

Proc tabulate data =score.scoredata1;
title 'multiple tables in one Proc tabulate';
class class GENDER ; /*categorical data*/
var score1 score2 score3; /*score variables are analysis variables*/
table class, score1*mean;
table gender, score2*mean;
table class, gender, score3*mean;
run;

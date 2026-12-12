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

/*Defining Labels
You can add your own labels to a summary table or remove headings from a summary table
by assigning labels to variables in the TABLE statement.
Simply follow the variable with an equal sign (=) followed by either the desired label
or by a blank space in quotation marks.
A blank space in quotation marks removes the heading from the summary table. */

libname score ".";
libname myfmts "." ;
options fmtsearch=(myfmts);

Proc tabulate data =score.scoredata1;
class Class GENDER ;
var AverageScore;
table class*gender ALL, AverageScore* (mean*format = 4.1 N Max Min) ;
run; /*for comparision*/

Proc tabulate data =score.scoredata1;
class Class GENDER ;
var AverageScore;
table class = 'student class' *gender ALL = 'Summary',

AverageScore = 'Score information' *
(mean = 'Average Score' *format = 4.1
 N = 'Num of Students'
Max = 'Maxim of Student Average Score' *format = 4.1
Min = 'Minum of Student Average Score' *format = 4.1) ;
run;

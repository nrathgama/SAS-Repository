/* sample rows standing in for the xlsx/libname data the original reads */
data FR0;
  length name $12 stu_id $6 gender $1 class $1;
  input name $ stu_id $ gender $ class $ grade fund;
  datalines;
Amy A101 f a 4 12.5
Ben A102 m a 4 8
Cara A103 f a 4 15.25
Dev A104 m a 4 10
Eli A105 m a 4 6.5
Fay A106 f a 4 9
Gus B201 m b 4 11
Hana B202 f b 4 14.5
Ian B203 m b 4 7
Jo B204 f b 4 13
Kai B205 m b 4 5.5
Lia B206 f b 4 10.75
Max C301 m c 4 9.5
Nia C302 f c 4 12
Oz C303 m c 4 8.25
Pia C304 f c 4 16
Quin C305 m c 4 7.75
Ria C306 f c 4 11.5
;
run;

/*Creating Enhanced Reports
using additional statements and options that enhance the reports*/

/*Add the SUM statement to compute subtotals and totals for the numeric variables;
Specify formats for variables by adding the FORMAT statement*/
proc print data = FR0 noobs; /*noobs-to eliminate observation number column*/
var name stu_id gender class fund;
sum fund; /*compute totals and sub-total values for the numeric variable*/
format fund dollar5.1; /*display the values for the format variable*/
run;

/*Computing Group Subtotals*/
/*before the proc print prcedure the data has to be sorted hence the proc sort data stmt*/
proc sort data = fr0;
by class;
run;
proc print data = FR0 noobs;
var name stu_id gender class fund;
sum fund;
by class;/*class variable in by stmt proc print procedure will give report by group;
this gives 4 tables*/
run;

/*Labeling Subtotals and the Grand Total
The previous example uses the default labels for the subtotal and the grand total labels.
The subtotal default label is the BY variable, and the grand total default label is no label.
You can use the SUMLABEL= option to replace the default subtotal label
and the GRANDTOTAL_LABEL= option to replace a blank grand total label.*/
proc print data = FR0 noobs sumlabel="Total Fund Raised" grandtotal_label="Grand Total Fund Raised";
title 'Fund Raised by Class';
var name stu_id gender class fund;
sum fund;
by class;
run;

/*Identifying Group Subtotals
You can use both the BY and ID statements in the PROC PRINT step to modify the appearance of your report.
When you specify the same variables in both the BY and ID statements,
the PRINT procedure uses the ID variable to identify the start of the BY group.*/
proc print data = FR0 noobs sumlabel="Total Fund Raised" grandtotal_label="Grand Total Fund Raised";
title 'Fund Raised by Class with diff appearance';
var name stu_id gender class fund;
sum fund;
by class;
id class;
run;

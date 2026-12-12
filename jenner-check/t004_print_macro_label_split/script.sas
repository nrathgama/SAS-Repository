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

/*Making Your Reports Easy to Change using SAS Macro
The macro facility enables you to create macro variables to substitute text in SAS programs.
One of the major advantages of using macro variables is that it enables you to change
the value of a variable in one place in your program and then have the change appear in multiple
references throughout your program.

For detailed infromation on SAS Macro, Please refer to the section of 'SAS Macro Introduction' in
my course 'SAS programming for beginners' */

proc sort data = fr0;
by class;
run;

%let data = fr0; /*use and refer user-defined macro var in programs to easily change program*/

proc print data = &data noobs label split='/'
sumlabel="Total Fund Raised" grandtotal_label="Grand Total Fund Raised";
var name stu_id gender /*class*/ fund;
sum fund;
by class;
id class;
label 	class = 'student / class'
		stu_id = 'student id'
		name = 'student / name'
		gender = 'student / gender'
		fund = 'fund / raised';
title1 '4th Grade Fund Raised by Class';
title2 "Produced on &SYSDATE9"; /*use automatic macro var to provide date on which the currrent SAS session started*/
footnote1 'CCS Fun Run';
footnote2 'SCHOOL CONFIDENTIAL INFORMATION';
run;

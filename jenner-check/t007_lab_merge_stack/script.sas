/**********************************************/
/************* Biostatistics II ***************/
/**************** Spring 2025 *****************/
/************ Combining Data Sets *************/
/* (Jenner compatibility bundle: local "combine" libname replaced with     */
/*  small inline data1/data2/data3/north/south datasets, same column       */
/*  layout as the lab exercise)                                            */
/**********************************************/

/*@@@@@@@ SAS Exercise 1) Understanding Code for Merging and Stacking Multiple Data Sets@@@@@@@*/

/*** Merging Multiple Data Sets***/

data data1;
	input id age;
	datalines;
1 25
2 34
3 41
4 29
5 55
;
run;

data data2;
	input id sex $;
	datalines;
1 M
2 F
3 F
4 M
5 F
;
run;

data data3;
	input id score;
	datalines;
1 88
2 92
3 75
4 81
5 69
;
run;

* Check data structure (observations and variables);
proc print data=data1; run;
proc print data=data2; run;
proc print data=data3; run;

* Merge data sets ==> Add more variables for the same observations;
* Two data sets;
data merge1;
merge data1 data2;
by id;
run;
* Three data sets;
data merge2;
merge data1 data2 data3;
by id;
run;

* Check merged data sets;
proc print data=merge1; run;
proc print data=merge2; run;

* Sort each data set by "id" variable;
proc sort data=data1; by id; run;
proc sort data=data2; by id; run;
proc sort data=data3; by id; run;

* Merge again using sorted data sets;
* Two data sets;
data merge1;
merge data1 data2;
by id;
run;
* Three data sets;
data merge2;
merge data1 data2 data3;
by id;
run;

* Check again merged data sets;
proc print data=merge1; run;
proc print data=merge2; run;


/*** Stacking Multiple Data Sets***/

data north;
	input id region $ sales;
	datalines;
1 North 1200
2 North 1500
3 North 980
;
run;

data south;
	input id region $ sales;
	datalines;
6 South 1100
7 South 1350
8 South 990
;
run;

* Check data structure (observations and variables);
proc print data=north; run;
proc print data=south; run;

* Stack data sets ==> Add more observations (different variables are fine);
data stack1;
	set north south;
run;

* Check a stacked data set;
proc print data=stack1; run;

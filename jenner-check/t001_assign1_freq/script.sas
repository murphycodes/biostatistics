*********************************
*********************************
**                             **
**  PUBH 532 SAS Assignment 1  **
**  (Jenner compatibility bundle: YRBS/BRFSS libnames replaced   **
**   with small inline mock datasets matching the same columns) **
**                             **
*********************************
*********************************

* Question 1;

data assign1_yrbs2023;
	input Q8 Q25;
	datalines;
1 2
2 1
3 3
1 1
4 2
2 2
1 4
3 1
2 3
1 2
4 1
2 2
3 3
1 1
2 4
;
run;

proc contents data = assign1_yrbs2023;
run;

* Question 2;

proc freq data = assign1_yrbs2023;
table Q8;
run;

*Question 3;

proc freq data = assign1_yrbs2023;
table Q25;
run;

* Question 4;

data BRFSS2023;
	input CVDINFR4 _HLTHPL1;
	datalines;
2 1
1 1
2 2
2 1
1 1
2 1
2 2
1 1
2 1
2 1
7 2
2 1
1 1
2 1
9 1
;
run;

proc contents data = BRFSS2023;
run;

* Question 5;

proc freq data = BRFSS2023;
table CVDINFR4/missing;
run;

* Question 6 - Insurance, var = _HLTHPL1;

proc freq data = BRFSS2023;
table _HLTHPL1/missing;
run;

/* SAS Assignment 7 */
/* (Jenner compatibility bundle: local libname replaced with a small inline */
/*  mock assignData dataset carrying the same columns)                      */

data assignData;
	input binge male race_eth grade sad c_evp _stratum _PSU p_weight;
	datalines;
1 1 0 9 1 0 1 1 120.5
0 0 1 10 0 0 1 1 98.2
1 1 2 11 1 1 2 2 150.0
0 1 0 9 0 0 2 2 110.3
1 0 3 12 1 0 3 3 200.1
0 1 1 10 0 1 3 3 175.4
1 0 0 9 1 0 1 4 130.7
0 0 2 11 0 0 1 4 95.6
1 1 3 12 1 1 2 5 140.2
0 1 0 10 0 0 2 5 105.9
1 0 1 9 1 0 3 6 160.3
0 1 2 11 0 1 3 6 125.8
1 0 0 12 1 0 1 7 145.0
0 1 3 10 0 0 1 7 115.6
1 1 1 9 1 1 2 8 135.9
;
run;

data assignData; set assignData;
	if binge = . | male = . | race_eth = . | grade = . | sad = . | c_evp = . then delete;
run;

proc freq data = assignData;
	table binge male race_eth grade sad c_evp;
run;

proc reg data = assignData;
	model binge = sad male race_eth grade c_evp  / clb stb ;
run;

ods graphics on;
proc corr data = assignData plots = matrix(histogram);
run;

/* Q1 */

proc freq data = assignData;
	table sad * binge / relrisk nocol;
run;

/* Q2 */

proc surveylogistic data = assignData nomcar varmethod = TAYLOR;
	class male (ref = "1") race_eth (ref = "0") grade (ref = "9") sad (ref = "0") c_evp (ref = "0") / param = ref;
	strata _stratum;
	cluster _PSU;
	weight p_weight;
	model binge (event = "1") = sad male race_eth grade c_evp;
run;

/* Q4 */

proc surveylogistic data = assignData nomcar varmethod = TAYLOR;
	class male (ref = "1") race_eth (ref = "0") grade (ref = "9") sad (ref = "0") c_evp (ref = "0") / param = ref;
	strata _stratum;
	cluster _PSU;
	weight p_weight;
	model binge (event = "1") = sad male race_eth grade;
	where c_evp = 0;
run;

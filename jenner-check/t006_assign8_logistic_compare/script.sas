/* SAS Assignment 8 */
/* (Jenner compatibility bundle: local libname replaced with a small inline */
/*  mock assignData dataset carrying the same columns)                      */

data assignData;
	input c_ecig mh_nogood ph_nogood race_eth bmi_c male;
	datalines;
1 5 2 0 0 1
0 0 0 1 1 0
1 10 8 2 2 1
0 2 1 0 0 0
1 20 15 3 1 1
0 0 3 1 0 0
1 7 6 0 2 1
0 1 0 2 1 0
1 15 10 3 0 1
0 3 2 0 1 0
1 25 18 1 2 1
0 0 0 2 0 0
1 8 5 0 1 1
0 4 3 3 0 0
1 12 9 1 2 1
;
run;

* Test 1: Model 1 vs. Model 2;
proc logistic data = assignData;
	model c_ecig (event = "1") = mh_nogood;
run;

proc logistic data = assignData;
	model c_ecig (event = "1") = ph_nogood;
run;

* Test 2: Model 1 vs. Model 3;
proc logistic data = assignData;
	model c_ecig (event = "1") = mh_nogood ph_nogood;
run;

* Test 3: Model 3 vs. Model 4;
proc logistic data = assignData;
	class race_eth (ref = "0") / param = ref;
	model c_ecig (event = "1") = mh_nogood ph_nogood race_eth;
run;

* Test 4: Model 4 vs. Model 5;
proc logistic data = assignData;
	class bmi_c (ref = "0") / param = ref;
	model c_ecig (event = "1") = mh_nogood ph_nogood bmi_c;
run;

* Test 5: Model 5 vs. Model 6;
proc logistic data = assignData;
	class bmi_c (ref = "0") race_eth (ref = "0") / param = ref;
	model c_ecig (event = "1") = mh_nogood ph_nogood bmi_c race_eth;
run;

* Test 6: Model 6 vs. Model 7;
proc logistic data = assignData;
	class bmi_c (ref = "0") race_eth (ref = "0") male (ref = "0") / param = ref;
	model c_ecig (event = "1") = mh_nogood ph_nogood bmi_c race_eth male;
run;

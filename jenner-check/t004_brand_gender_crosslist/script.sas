*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
This file uses the following analytic dataset to test several research
questions about water taste.

Dataset Name: lunsford_analytic_file created in external file
STAT6250-01_w17-team-8_project2_data_preparation.sas, which is assumed to be
in the same directory
See included file for dataset propertiess
;

* JENNER-CHECK: the upstream script %includes the sibling data-preparation
file to build lunsford_combined_sorted and the $First_fmt format. Jenner
bundles run standalone with no filesystem outside the bundle, so this block
inlines a real excerpt of lunsford.xls + lunsford2.xls (OBS/Gender/First) and
the $First_fmt format exactly as defined in the data-preparation file. The
research-question analysis below (proc freq with crosslist) is exactly as
authored.;

proc format;
  value $First_fmt
    'A'='Aquafina'
    'B'='Deer Park'
    'C'='Paree'
    'D'='Dasani'
    'F'='Fiji'
    'S'='Sam';
run;

data lunsford_combined_sorted;
    length Gender $1 First $1;
    infile datalines dsd dlm='09'x missover;
    input OBS Gender $ First $;
    datalines;
1	F	C
2	F	C
4	F	C
5	M	C
7	F	C
8	F	B
9	M	B
10	F	C
16	F	D
18	F	C
19	F	C
22	F	B
32	M	B
33	F	C
57	M	C
61	F	B
87	F	D
110	F	A
111	F	F
113	F	F
116	F	F
119	F	F
122	F	A
125	M	F
126	M	F
;
run;


*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;
title1
"Research Question 2: What is the most favorite brand for female & male?"
;
title2
"Rationale:This question is showing difference between female& male preference"
;
footnote1
"Aquafina is a favorite brand and Followed by Fiji for both gender. 5.85 % differance for female and 1.95% for male"
;
footnote2
"As we can see most attendence was from female so need to separate the favourite men taste as well"
;
footnote3
"Next analysis can show if the second favourite taste for women and men are close or not"
;
*
Note: This compares the column "FavBotWatBrand” from the dataset of lunsford &
to the column “Gender” from lunsford and lunsford2.
Methodology:
Proc Freq will help me to see the ratio of barnds and with crosslist I can
combine it to the  gender, with this code I can even compare the preferance
base on the gender and the difference may show the difference taste for men
and women so I will compare the second fav. in next question.
;

proc freq data=lunsford_combined_sorted;
   tables Gender*First/ crosslist;
   format First $First_fmt.;
run;

title;
footnote;

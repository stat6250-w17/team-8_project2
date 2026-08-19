*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
This file uses the following analytic dataset to address several research
questions if the water taste test is a far test based on some criteria

Dataset Name: lunsford_analytic_file created in external file
STAT6250-01_w17-team-8_project2_data_preparation.sas, which is assumed to be
in the same directory as this file
See included file for dataset properties
;

* JENNER-CHECK: the upstream script %includes the sibling data-preparation
file to build lunsford_analytic_file and the $UsuallyDrink format. Jenner
bundles run standalone with no filesystem outside the bundle, so this block
inlines a real excerpt of lunsford.xls (OBS/Age/UsuallyDrink) and the
$UsuallyDrink format exactly as defined in the data-preparation file. The
research-question analysis below (proc freq) is exactly as authored, other
than dropping the proc template customization (Jenner bundles ship no ODS
template store) so the cross-tab prints with its default headers.;

proc format;
  value $UsuallyDrink
		'B' = 'Bottled'
		'F' = 'Filtered'
        'T' = 'Tap';
run;

data lunsford_analytic_file;
    length UsuallyDrink $1;
    infile datalines dsd dlm='09'x missover;
    input OBS Age UsuallyDrink $;
    datalines;
1	18	F
2	18	T
4	18	T
7	19	T
8	40	B
10	35	T
13	19	B
16	19	T
18	21	T
19	19	B
20	19	B
22	21	B
23	19	B
24	19	B
25	19	B
26	18	T
30	18	B
33	21	B
41	19	T
42	19	T
43	21	T
45	20	B
49	21	B
50	21	B
54	19	B
66	19	T
71	21	B
76	20	B
79	19	B
91	19	F
95	20	B
96	21	B
100	19	B
107	19	T
;
run;


*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;

title1 justify=left
"Research Question 1: What is the frequently consumed water type - bottled, tap or filtered for students in sample survey?"
;

title2 justify=left
"Rationale: This helps to further analyze the cost and sustainability of bottle water consumption by the lunsford analytics."
;

footnote1 justify=left
"Majority of students prefer to drink bottled water, followed by filtered water and tap water."
;

footnote2 justify=left
"If university plans to set Green Goals, then it should look into discouraging bottle water consumption and perhaps set up water fountains for tap water."
;

footnote3 justify=left
"The distribution among age is relatively uniform, except for 20 year old age group which may be a result of data collection errors."
;
*
Note: Initial frequency was performed for all ages as there were some ages of 2,9,
17 & ages above 22. We believe those ages were a data entry error and as such
these ages were omitted from PROC FREQ display. We do not beieve omitting these
ages made any statistical impact since the sample participants were college
students and the order of frequency for each water type was the same for
including and excluding ages.

Methodology: The file lunsford_analytic was created by horizontally combining
lunsford_combined table with Water_PH_Dataset table based on FavBotWatBrand column.
We use PROC FREQ method to create a table by age and usually consumed water.
We use PROC FORMAT to change the display of variables in UsuallyDrink column so that
the frequency table is easy to interpret, which is included in data preparation file.
;

proc freq data=lunsford_analytic_file ;
	where Age IN (18,19,20,21);
	tables Age * UsuallyDrink / nocol norow nopercent;
	format UsuallyDrink $UsuallyDrink.;
	label Age='Age'
		UsuallyDrink='Water Type';
	title3 height=10pt
		color=red "Table 1: Usually Consumed Water Type by Age Group";
run;

title;
footnote;

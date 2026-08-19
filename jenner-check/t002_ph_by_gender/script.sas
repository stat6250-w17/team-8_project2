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
file over an OS-dependent path (SAS_EXECFILEPATH on Windows, a hardcoded
~/team-8_project2/ on Unix) to build lunsford_analytic_file. Jenner bundles
run standalone with no filesystem outside the bundle, so this block inlines
the same merge this team wrote -- combining a real excerpt of lunsford.xls
and Water_PH_Dataset.xls by FavBotWatBrand -- to rebuild lunsford_analytic_file
locally. The research-question analysis below (proc means / proc sort /
proc print) is exactly as authored.;

data lunsford_analytic_file;
    length Gender $1 FavBotWatBrand $20 Water_Type $10;
    infile datalines dsd dlm='09'x missover;
    input OBS Gender $ Age FavBotWatBrand $ pH Water_Type $;
    datalines;
1	F	18	DEER PARK	6.3	Regular
2	F	18	NONE	.	.
4	F	18	AQUAFINA	5.0	Acidic
10	F	35	FIJI	7.0	Regular
17	F	22	KIRKLAND	7.5	Alkaline
32	M	22	FIJI	7.0	Regular
57	M	18	NESTLES	6.5	Regular
61	F	48	DASANI	4.5	Acidic
87	F	40	PERRIER WATER	5.5	Acidic
96	F	21	KIRKLAND	7.5	Alkaline
110	F	9	AQUAFINA	5.0	Acidic
119	F	21	DASANI	4.5	Acidic
125	M	21	DEER PARK	6.3	Regular
126	M	52	AQUAFINA	5.0	Acidic
133	M	21	DEER PARK	6.3	Regular
136	M	18	NONE	.	.
;
run;


*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;


title1
"Research Question: What is the average favor drinking water pH level of the students for the test for female and male respectively?"
;

title2
"Rationale: If the research finds that the pH level is about 7 for both male and female group, we can assume that the test is the fair test so that the test is somehow reasonable."
;

title3
"Table of pH Level"
;

footnote1
"We can find that the average pH level for male is 6.05, where pH level for female is 5.88."
;

footnote2
"The ideal pH average result should be about 7, so we can tell that the test groups are not fairly selected."
;

footnote3
"Furthermore, the test group profile is skewed where the testers have 102 female and 22 male, further investigation should be performed for the skewed profile and the bias group selection."
;

*
Note: This compares the column "FavBotWatBrand" from the dataset of lunsford
to the column "Brand" from Water_PH_Dataset.

Methodology:

When combining lunsford with Water_PH_Dataset during data preparation, the
Match-merging jointed these two dataset by the FavBotWatBrand, so the pH info
will be avaible in the now joined table.  We will get the average values from
the variable pH.  If the value is 7 +/- 0.5 range, we can say the test is fair,
otherwise, we can assume the test is bias.
;

proc means
    mean
    noprint
        data=lunsford_analytic_file maxdec=2
    ;
    class Gender;
    var pH;
    where pH is not missing;
    output out=lunsford_analytic_file_temp;
run;

proc sort
        data=lunsford_analytic_file_temp(where=(_STAT_="MEAN"))
    ;
    by descending pH;
run;

proc print
        data=lunsford_analytic_file_temp label
    ;
    id Gender _FREQ_ ;
    var pH;
    format pH 4.2;
    where Gender is not Null;
    label _FREQ_ = 'Frequency';
run;


title;
footnote;

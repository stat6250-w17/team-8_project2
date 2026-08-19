*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
[Dataset 1 Name] lunsford

[Dataset Description] Results from a Double-Blind Water Taste Test

[Experimental Unit Description] Longwood University Student

[Number of Observations] 109

[Number of Features] 11

[Data Source]
https://github.com/ptabatabaeitabrizi-stat6250/Hello-world/blob/master/lunsford.xls (sheet1)

[Data Dictionary]
https://github.com/ptabatabaeitabrizi-stat6250/Hello-world/blob/master/lunsford.xls (sheet2)

[Unique ID Schema] OBS

--

[Dataset 2 Name] lunsford2

[Dataset Description] Results from a Deceptive Water Taste Test

[Experimental Unit Description] Longwood University Student

[Number of Observations] 104

[Number of Features] 10

[Data Source]
https://github.com/ptabatabaeitabrizi-stat6250/Hello-world/blob/master/lunsford2.xls
(sheet1)was downloaded and edited to addd OBS as an Unique ID

[Data Dictionary]
https://github.com/ptabatabaeitabrizi-stat6250/Hello-world/blob/master/lunsford2.xls (sheet2)

[Unique ID Schema] OBS

--

[Dataset 3 Name] Water PH data set

[Dataset Description] Water PH level data from Bottled Water

[Experimental Unit Description] Bottled water from different brand

[Number of Observations] 113

[Number of Features] 11

[Data Source]
http://filebin.ca/3C6MDo9ISFSP/Water_PH_Dataset.xlsx(sheet1)

[Data Dictionary]http://filebin.ca/3C6MDo9ISFSP/Water_PH_Dataset.xlsx(sheet2)

[Unique ID Schema] Water_OBS

--

* JENNER-CHECK: the upstream script fetches lunsford.xls / lunsford2.xls /
Water_PH_Dataset.xls over HTTP via proc http + proc import (dbms=xls). Jenner
bundles run isolated with no outbound network, so this block replaces the
%loadDataIfNotAlreadyAvailable macro + proc http/proc import calls with a
small excerpt of the same three published datasets, loaded from local
datalines. Row counts are trimmed but the columns, brand names, and value
codings are taken verbatim from the real files so the merge/sort/format logic
below is exercised unchanged.;

data lunsford_raw;
    infile datalines dsd dlm='09'x missover;
    input OBS Gender $ Age Class $ UsuallyDrink $ FavBotWatBrand $ Preference $
          First $ Second $ Third $ Fourth $;
    datalines;
1	F	18	F	F	DEER PARK	CABD	C	A	B	D
2	F	18	F	T	NONE	CABD	C	A	B	D
4	F	18	F	T	AQUAFINA	CBDA	C	B	D	A
10	F	35	O	T	FIJI	CABD	C	A	B	D
17	F	22	O	B	KIRKLAND	CABD	C	A	B	D
32	M	22	SR	F	FIJI	BCAD	B	C	A	D
57	M	18	F	B	NESTLES	CDBA	C	D	B	A
61	F	48	O	B	DASANI	BACD	B	A	C	D
87	F	40	O	B	PERRIER	DACB	D	A	C	B
96	F	21	SR	B	KIRKLAND	ADBC	A	D	B	C
;
run;

data lunsford2_raw;
    infile datalines dsd dlm='09'x missover;
    input OBS Gender $ Age Class $ UsuallyDrink $ FavBotWatBrand $ Preference $
          First $ Second $ Third $;
    datalines;
110	F	9	O	B	AQUAFINA	AFS	A	F	S
113	F	19	SO	F	DEER PARK	FSA	F	S	A
116	F	21	J	B	NESTLE	FSA	F	S	A
119	F	21	SR	T	DASANI	FAS	F	A	S
122	F	21	SR	F	DASANI	AFS	A	F	S
125	M	21	SR	B	DEER PARK	FAS	F	A	S
;
run;

data Water_PH_Dataset_raw;
    length Brand $30 Description $80 Water_Type $10 Ideal_pH_level $1
           Factory_Location $20 Water_Type_2 $20 Stored_In_Plastic $4;
    infile datalines dsd dlm='09'x missover;
    input Water_OBS Brand $ Description $ pH Water_Type $ Ideal_pH_level $
          ORP Fluoride_Content Factory_Location $ Water_Type_2 $
          Stored_In_Plastic $;
    datalines;
3	AQUAFINA	Filtered Municipal Water	5.0	Acidic	n	430	0.01	Municipal	Filtered Water	Yes
8	DASANI	Purified Tap Water	4.5	Acidic	n	378	0.09		Purified Water	No
9	DEER PARK	Spring water, bottled by Nestle	6.3	Regular	y	450		Michigan	Spring Water	No
16	FIJI	Fiji Spring Water	7.0	Regular	y	274	0.1	Fiji Island	Spring Water	Yes
29	PERRIER WATER	Sparkling Water Made by Nestle	5.5	Acidic	n	400		France	Spring Waterpark	No
32	NESTLE	Purified water and minerals	6.5	Regular	y			Michigan	Purified Water	No
116	KIRKLAND	Warehouse-brand spring water	7.5	Alkaline	y			Michigan	Spring Water	No
;
run;

* sort and check raw datasets for duplicates with respect to their unique ids,
removing blank rows, if needed;
proc sort
        nodupkey
        data=lunsford_raw
        dupout=lunsford_raw_dups
        out=lunsford_raw_sorted(where=(not(missing(Second))))
    ;
    by
        OBS
    ;
run;

proc sort
        nodupkey
        data=lunsford2_raw
        dupout=lunsford2_raw_dups
        out=lunsford2_raw_sorted(where=(not(missing(Second))))
    ;
    by
        OBS
    ;
run;

proc sort
        nodupkey
        data=Water_PH_Dataset_raw
        dupout=Water_PH_Dataset_raw_dups
        out=Water_PH_Dataset_raw_sorted(where=(not(missing(pH))))
    ;
    by
        Brand
    ;
run;

* combine lunsford and lunsford2 data vertically;
data lunsford_combined;
    retain
        OBS
        Gender
        Age
        Class
        UsuallyDrink
        FavBotWatBrand
        First
        Second
    ;
    set
        lunsford_raw_sorted
        lunsford2_raw_sorted
    ;
run;

proc sort

        data=lunsford_combined

        out=lunsford_combined_sorted
    ;
    by
        FavBotWatBrand
    ;
run;

* build analytic dataset from raw datasets with the least number of columns and
minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;
data lunsford_analytic_tmp;
    retain
	OBS
        Gender
        Age
        Class
        UsuallyDrink
        FavBotWatBrand
        First
        Second
        pH
        Water_Type
        Ideal_pH_level
        ORP
        Water_Type_2
    ;
    keep
	OBS
        Gender
        Age
        Class
        UsuallyDrink
        FavBotWatBrand
        First
        Second
        pH
        Water_Type
        Ideal_pH_level
        ORP
        Water_Type_2
    ;
    merge lunsford_combined_sorted (in=lun)
          Water_PH_Dataset_raw_sorted (rename=(Brand=FavBotWatBrand)in=wph )
    ;
    by
          FavBotWatBrand
    ;

run;

proc sort
    data=lunsford_analytic_tmp
    out=lunsford_analytic_file
    ;
    by
        FavBotWatBrand
    ;
    where OBS is not null;
run;

* create copy of analytic file sorted by OBS for use in data analysis;
proc sort
    data=lunsford_analytic_file
    out=lunsford_analytic_file_OBS_sort
    ;
    by
        OBS
    ;
 run;

* create formats for data analysis;
proc format;
  value $First_fmt
    'A'='Aquafina'
    'B'='Deer Park'
    'C'='Paree'
    'D'='Dasani'
    'F'='Fiji'
    'S'='Sam';
  value $Second_fmt
    'A'='Aquafina'
    'B'='Deer Park'
    'C'='Paree'
    'D'='Dasani'
    'F'='Fiji'
    'S'='Sam'
    ;


  value $UsuallyDrink
		'B' = 'Bottled'
		'F' = 'Filtered'
        'T' = 'Tap';

  value $First
		'A' = "Acquafina"
		'F' = "Fiji"
        'S' = "Sam's Choice";

  value $Fourth
		'A' = "Sam's Choice"
		'B' = "Aquafina"
        'C' = "Fiji"
		'D' = "Tap Water";

run;

proc print data=lunsford_analytic_file_OBS_sort label;
    title "lunsford_analytic_file (jenner-check excerpt)";
run;

cd "\\Client\C$\Users\divakarooriah\Downloads"

******************************************************
//CAD data cleaning //
******************************************************

import delimited "CPI_MONTHLY.csv", clear
drop if _n <= 20
rename v1 date
rename v2 totalcpi
rename v3 totalcpi_sa
drop v4 v5 v6 v7 v8 v9 v10
drop in 1
gen numeric_date = date(date, "YMD")
format numeric_date %td
order numeric_date totalcpi
order date numeric_date
destring totalcpi, replace
destring totalcpi_sa, replace
keep if year(numeric_date) >= 2012 & year(numeric_date) <= 2023
save "CPI_MONTHLY.dta", replace

**unemp rate Data Cleaning**

import delimited "unemp.csv", clear
gen numeric_date = date(date, "YMD")
format numeric_date %td
drop date
rename lrunttttcam156s unemprate
order numeric_date unemprate
keep if year(numeric_date) >= 2012 & year(numeric_date) <= 2023

save "unemp.dta", replace

**Canadian Interest rate overnight lending ** **not seasonally adjusted

import delimited "canadianinterest.csv", clear
gen numeric_date = date(date, "YMD")
format numeric_date %td
rename irstcb01cam156n interest
drop date
order numeric_date interest
keep if year(numeric_date) >= 2012 & year(numeric_date) <= 2023

save "canadianinterest.dta", replace


***GSCP Data Cleaning*****

import excel "GSCP.xls", sheet("GSCPI Monthly Data") cellrange(A1:B320) firstrow clear
drop if _n <= 4
gen numeric_date = date(Date, "DMY")
gen monthlydate= mofd(numeric_date)
format monthlydate %tm
keep if year(numeric_date) >= 2012 & year(numeric_date) <= 2023
drop Date
save "GSCP.dta", replace


****GDP Data Cleaning****
import delimited "CAD_GDP2.csv", clear
rename v1 date
rename v2 CAD_GDP
drop in 1
gen numeric_date = date(date, "YMD")
drop date
format numeric_date %td
keep if year(numeric_date) >= 2012 & year(numeric_date) <= 2023
destring CAD_GDP, ignore(",") replace
save "CAD_GDP2.dta", replace





******PRE-MERGE*****

use "unemp.dta", clear
gen monthlydate = mofd(numeric_date)

*******MERGES******
merge 1:1 numeric_date using "CPI_MONTHLY.dta"
drop _merge
merge 1:1 numeric_date using "canadianinterest.dta"
drop _merge 
merge 1:1 numeric_date using "CAD_GDP2.dta"
drop _merge
order date numeric_date
merge 1:1 monthlydate using "GSCP.dta"
drop _merge
drop monthlydate
gen lowdummy = 1 if year(numeric_date) >= 2013 & year(numeric_date) <= 2015
replace lowdummy = 0 if year(numeric_date) < 2013 | year(numeric_date) > 2015
gen hidummy = 1 if year(numeric_date) >= 2021
replace hidummy = 0 if year(numeric_date) < 2021
save "CAD_merged.dta", replace
*******MERGES********




** Start Project **
use "CAD_merged.dta", clear
gen monthlydate = mofd(numeric_date)
format monthlydate %tm
tsset monthlydate
order date numeric_date monthlydate 




******************************************************
// US data cleaning //
******************************************************

** US Interest rate Data Cleaning**
import delimited "US_int2.csv", clear
gen numeric_date = date(date, "YMD")
format numeric_date %td
rename fedfunds US_int
order numeric_date US_int
order date numeric_date
keep if year(numeric_date) >= 2008 & year(numeric_date) <= 2023
save "US_int2.dta", replace

***US GDP Data Cleaning**

import excel "US_GDP.xlsx", sheet("Data") clear
rename A date
rename B nominalGDP
rename C realGDP
drop in 1 
drop D E
destring nominalGDP, replace
destring realGDP, replace
gen numeric_date = date(date + " - 01", "YMD")
format numeric_date %td
order numeric_date nominalGDP
keep if year(numeric_date) >= 2008 & year(numeric_date) <= 2023
save "US_GDP.dta", replace

** US Unemp Data Cleaning**
import delimited "US_unemp.csv", clear
gen numeric_date = date(date, "YMD")
format numeric_date %td
rename unrate US_unemp
order numeric_date US_unemp
order date numeric_date 
drop date
keep if year(numeric_date) >= 2008 & year(numeric_date) <= 2023
save "US_unemp.dta", replace


** CPI Data Cleaning**
import delimited "US_CPI.csv", clear
rename cpiaucsl US_CPI
gen numeric_date = date(date, "YMD")
format numeric_date %td
order numeric_date US_CPI
drop date
keep if year(numeric_date) >= 2008 & year(numeric_date) <= 2023
save "US_CPI.dta", replace

*******MERGES******
use "US_CPI.dta", clear
gen monthlydate = mofd(numeric_date)

merge 1:1 numeric_date using "US_GDP.dta"
drop _merge
merge 1:1 numeric_date using "US_unemp.dta"
drop _merge
merge 1:1 numeric_date using "US_int2.dta"
drop _merge
order date numeric_date
merge 1:1 monthlydate using "GSCP.dta"
drop _merge
drop monthlydate
*******MERGES******

gen lowdummy = 1 if year(numeric_date) >= 2013 & year(numeric_date) <= 2015
replace lowdummy = 0 if year(numeric_date) < 2013 | year(numeric_date) > 2015
gen hidummy = 1 if year(numeric_date) >= 2021
replace hidummy = 0 if year(numeric_date) < 2021

save "US_merged.dta", replace

**Project Start**

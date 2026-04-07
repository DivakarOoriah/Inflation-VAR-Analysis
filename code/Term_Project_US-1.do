cd "\\Client\C$\Users\divakarooriah\Downloads"

//unit root test

use "US_merged.dta", clear
gen monthlydate = mofd(numeric_date)
tsset monthlydate
format monthlydate %tm
drop GSCPI
gen dint = d.US_int
ssc install estout

keep if year(numeric_date) >= 2013 & year(numeric_date) <= 2023



** Dfuller Test**

dfuller nominalGDP
dfuller d.nominalGDP //I(1)
dfuller US_CPI
dfuller d.US_CPI // I(1)
dfuller realGDP
dfuller d.realGDP // I(1)
dfuller US_unemp
dfuller d.US_unemp // I(1) in 2008-2018
dfuller US_int // IS I(0) in 2008 to 2018,
dfuller d.US_int // I(1) in 2013 to 2023

**
gen lcpi = log(US_CPI)
gen lgdp = log(realGDP)
gen lint = log(US_int)
gen lunemp = log(US_unemp)

gen pccpi = d.lcpi*100
label variable pccpi "% change of cpi"
gen pcgdp = d.lgdp*100
label variable pcgdp "% change of Real GDP"
gen pcint = d.lint*100
label variable pcint "% change of interest rate"
gen pcunemp = d.lunemp*100
label variable pcunemp "% change of unemp"
//made variable into %change same effect of d.variable when checking for dfuller
drop lcpi lgdp lint lunemp
label variable US_CPI "change of CPI"
label variable US_int "change of interest rate"


dfuller pccpi
dfuller pcgdp
dfuller dint
dfuller pcunemp

//Summary Statistics

eststo clear
estpost tabstat pccpi pcgdp dint pcunemp, c(stat) stat(mean sd min max n)

#delimit ;
esttab using "sumtab2023.tex", replace
cells("mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2)) count(fmt(2))")
nonumber
nomtitle
noobs
title("Summary Statistics (2013-2023)\label{tab1}")
collabels("Mean" "SD" "Min" "Max" "N")
;



//Visual for graph to see trend over time
line pccpi pcgdp d.US_int pcunemp monthlydate


varsoc pccpi pcgdp d.US_int pcunemp
//we choose to run 2 lags,
vecrank  pccpi pcgdp d.US_int pcunemp, lag(3)
//no cointegration

//Estimate the model
var pccpi pcgdp dint pcunemp, lags(1/3)

//report result


vargranger

varstable
var pccpi pcgdp dint pcunemp, lags(1/3)

predict error, residual
sum error

tsline error, yline(-5.02e-10)
//visual check for residuals

dfuller error


varlmar, mlag(3)
//unfortunately, we have some autocorrelation at lag 2 as the p value is 0.02 <


 
varbasic pccpi pcgdp dint pcunemp, lags(1/3) step(4)
 
 
 * Estimate VAR model using varbasic command
 
varbasic pccpi pcgdp pcint pcunemp, lags(1/3)

* Compute forecast error variance decomposition (FEVD)
irf tab fevd, noci
//success



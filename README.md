# Inflation & Unemployment: A VAR Analysis (ECO475 Term Paper)

**Authors:** Divakar Ooriah & Fares Abdelatif  
**Course:** ECO475 — University of Toronto  
**Date:** April 2024

---

## Overview

This paper uses monthly US data from 2008–2023 to study two relationships: (1) the short-term tradeoff between unemployment and inflation, and (2) the persistence of inflation across different inflationary environments. A four-variable Vector Autoregression (VAR) model is estimated separately for a low-inflation period (2008–2018) and a high-inflation period (2013–2023).

**Key findings:**
- No statistically significant short-term tradeoff between unemployment and inflation in either period — consistent with the literature on short-run Phillips Curve dynamics
- Inflation is more persistent in the high-inflation environment, supported by a higher number of significant lagged inflation coefficients and a 20-percentage-point improvement in FEVD predictability

---

## Research Questions

1. Does the unemployment–inflation tradeoff strengthen in a low-inflation environment?
2. Does past inflation better predict current inflation during high-inflation periods?

---

## Data

All data covers **2008–2023** at a monthly frequency (131 observations per period).

| Variable | Source | Transformation |
|---|---|---|
| CPI | FRED (CPIAUCSL) | Percent change (monthly) |
| Real GDP | S&P Global Monthly GDP Index | Percent change (monthly) |
| Interest Rate | NY Federal Reserve (Fed Funds Rate) | First difference |
| Unemployment | US Bureau of Labor Statistics | Percent change (monthly) |

**Time periods:**
- Low inflation: 2008–2018 (mean CPI change: 0.13%)
- High inflation: 2013–2023 (mean CPI change: 0.22%)

The six-year overlap is intentional — it controls for structural differences across time periods without adding extra variables.

---

## Methodology

- **Model:** Reduced-form VAR (Stock & Watson 2001 framework), four variables
- **Stationarity:** Augmented Dickey-Fuller tests — all variables confirmed stationary after transformation (see logs)
- **Lag selection:** Akaike Information Criterion (AIC) — 4 lags for 2008–2018, 3 lags for 2013–2023
- **Diagnostics:** Eigenvalue stability, Granger Causality (Wald test), Lagrange Multiplier autocorrelation test, residual unit root tests
- **Persistence analysis:** Forecast Error Variance Decomposition (FEVD) of CPI on itself across both periods

---

## Stata Output Logs

### Us2023.log — High Inflation Period (2013–2023)

Full Stata log for the 2013–2023 VAR estimation. Key outputs confirmed:

**Dickey-Fuller Unit Root Tests** — all variables stationary after transformation:

| Variable | ADF Statistic | p-value | Stationary |
|---|---|---|---|
| pccpi (% change CPI) | -6.062 | 0.000 | Yes |
| pcgdp (% change Real GDP) | -9.585 | 0.000 | Yes |
| dint (first diff interest rate) | -5.300 | 0.000 | Yes |
| pcunemp (% change unemployment) | -10.076 | 0.000 | Yes |

**Lag Selection (varsoc):** AIC selected 3 lags (sample: 2013m6–2023m12, N=127)

**VAR Model:** `var pccpi pcgdp dint pcunemp, lags(1/3)` — N=128, Log-likelihood = -412.67

**Significant CPI coefficients:**
- L1.pccpi = 0.556 (p<0.001) — a 1% increase in last month's CPI is associated with a 0.556% increase in current CPI
- L3.pccpi = 0.273 (p=0.002) — statistically significant three-month persistence

**Granger Causality:** No significant Granger causality between unemployment and CPI in either direction (p=0.366 and p=0.650)

**Eigenvalue Stability:** All eigenvalues within the unit circle — VAR is stable

**Lagrange Multiplier (autocorrelation):**
- Lag 1: p=0.080 (borderline)
- Lag 2: p=0.004 (significant)
- Lag 3: p=0.044 (significant)

**Residual Dickey-Fuller:** p=0.000 — residuals are stationary, zero mean confirmed

**FEVD of CPI on itself (2013–2023):**

| Step | FEVD |
|---|---|
| 1 | 1.000 |
| 2 | 0.975 |
| 4 | 0.936 |
| 6 | 0.919 |
| 8 | 0.913 |

---

### Us2018.log — Low Inflation Period (2008–2018)

The 2018 log encountered a working directory error on first run (`US_merged.dta not found`) due to an incorrect `cd` path. The analysis was re-run successfully after correcting the path. The data cleaning log (`term_project_data_clean2.log`) confirms all source datasets were correctly cleaned and merged before estimation.

---

## Key Results Comparison

| Period | Significant Inflation Lags on CPI | FEVD at Step 8 |
|---|---|---|
| 2008–2018 (Low Inflation) | 1 (L1: 0.390) | 0.71 |
| 2013–2023 (High Inflation) | 2 (L1: 0.556, L3: 0.273) | 0.91 |

No statistically significant coefficients were found linking unemployment lags to inflation, or vice versa, in either period.

---

## File Structure

```
├── data/
│   ├── MERGE2023.csv              # Merged dataset (CSV)
│   ├── MERGE2023.DTA              # Merged dataset (Stata)
│   ├── MERGE2023.xlsx             # Merged dataset (Excel)
│   ├── US_CPI.dta                 # Cleaned CPI data
│   ├── US_GDP.dta                 # Cleaned GDP data
│   ├── US_int2.dta                # Cleaned interest rate data
│   ├── US_unemp.dta               # Cleaned unemployment data
│   └── US_merged.dta              # Final merged dataset
│
├── code/
│   ├── Term_Project_data_clean2.do    # Data cleaning script
│   ├── Term_Project_US-1.do           # Main analysis (period 1)
│   ├── Term_Project_US-2023.do        # Main analysis (period 2)
│   ├── Term_project_US2018.do         # 2018 period regressions
│   └── Term_Project_US2023do          # 2023 period regressions
│
├── output/
│   ├── sumtab2018.tex             # Summary statistics table (2008-2018)
│   ├── sumtab2023.tex             # Summary statistics table (2013-2023)
│   ├── _varbasic.irf              # Impulse Response Function output
│   ├── term_project_data_clean2.log   # Data cleaning Stata log
│   ├── Us2018.log                 # Stata log: 2008-2018 VAR estimation
│   └── Us2023.log                 # Stata log: 2013-2023 VAR estimation
│
├── Term_Project_Doc.pdf           # Final paper
├── Authorship_Statement_.docx     # Authorship and AI use declaration
└── README.md                      # This file
```

---

## Requirements

- **Stata** (data cleaning and VAR estimation)
- **Overleaf / LaTeX** (for `.tex` summary statistic tables)

---

## References

Key literature informing this paper includes Akerlof (2002), Phillips (1958), Friedman (1968), Ball & Mankiw (2002), Cogley, Primiceri & Sargent (2010), and Kiley (2023). Full references are in the paper.

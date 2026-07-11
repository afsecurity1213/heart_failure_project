# ?? Heart Failure Mortality Prediction Pipeline

An end-to-end, production-grade R data pipeline analyzing cardiorenal patterns and baseline survival probabilities in 299 clinical heart failure patients. This project splits data collection, feature engineering, and statistical modeling into modular, maintainable scripts.

## ?? Executive Summary & Clinical Insights
* **The Cardiorenal Axis:** Patients presenting with serum creatinine levels above 1.5 mg/dL show a disproportionate spike in mortality risk, highlighting kidney stress as a massive driver in heart failure outcomes.
* **Systolic Function Shift:** Surviving patients exhibit stable, tightly clustered ejection fractions, while non-survivors show a distinct bimodal drop (clustering heavily around critical 20%% and 35%% thresholds).
* **Data Leakage Safeguard:** Model evaluations strictly exclude downstream timeline vectors to ensure survival metrics reflect genuine predictive power at patient baseline admissions.

## ?? Baseline Model Performance

| Model | Accuracy | Precision | Recall | ROC AUC |
| :--- | :---: | :---: | :---: | :---: |
| **Logistic Regression** | 80.9%% | 69.6%% | 61.5%% | **0.877** |

## ??? Modular Architecture
* `src/00_utils.R` - CRAN mirror routing, automated dependency boots, and global graphic devices.
* `src/01_data_ingestion.R` - Secure data streamer targeting the UCI Machine Learning Repository (ID 519).
* `src/02_wrangle_eda.R` - Janitor-clean normalization, explicit feature factoring, and analytical plot generation.
* `src/03_model_evaluate.R` - Caret train/test partitioning (70/30), GLM execution, and matrix metric compilation.

## ??? Generated Visual Assets (`figs/`)
* `fig_01_age_density.png` - Continuous age distributions split by survival status.
* `fig_02_ef_violin.png` - Ejection fraction probability density violins with embedded boxplots.
* `fig_03_corr_heatmap.png` - Bivariate correlation map across all numeric clinical biomarkers.
* `fig_04_bivariate_scatter.png` - Interaction plots tracking the interplay between kidney function and heart strength.
* `fig_05_cm.png` & `fig_06_roc.png` - Diagnostic fourfold confusion matrix and classification curve plots.

## ?? Reproduction Guide
To execute the entire cascading data pipeline from your terminal, run:
```cmd
"C:\Program Files\R\R-4.5.2\bin\Rscript.exe" src\03_model_evaluate.R
```

# heart_failure_project/src/02_wrangle_eda.R

source("src/01_data_ingestion.R")

cat("\n--- STARTING PHASE 2: WRANGLE ^& EXPLORE ---\n")

df_clean <- clean_names(heart_data)
df_clean <- mutate(df_clean,
    death_event = factor(death_event, levels = c(0, 1), labels = c("Survived", "Died")),
    sex = factor(sex, levels = c(0, 1), labels = c("Female", "Male")),
    smoking = factor(smoking, levels = c(0, 1), labels = c("No", "Yes")),
    anaemia = factor(anaemia, levels = c(0, 1), labels = c("No", "Yes")),
    high_blood_pressure = factor(high_blood_pressure, levels = c(0, 1), labels = c("No", "Yes"))
  )
df_clean <- drop_na(df_clean)
df_clean <- mutate(df_clean,
    high_creatinine = as.integer(serum_creatinine > 1.5),
    age_group = cut(age, breaks = c(0, 45, 65, 100), labels = c("Young", "Middle-Aged", "Senior"))
  )

dir.create("figs", showWarnings = FALSE)

p1 <- ggplot(df_clean, aes(x = age, fill = death_event)) +
  geom_density(alpha = 0.5) + labs(title = "Age Distribution by Survival Status", x = "Age (Years)", fill = "Outcome") + theme_minimal()
save_and_show(p1, "figs/fig_01_age_density.png")

p2 <- ggplot(df_clean, aes(x = death_event, y = ejection_fraction, fill = death_event)) +
  geom_violin(trim = FALSE, alpha = 0.3) + geom_boxplot(width = 0.1, color = "black", outlier.shape = NA) + labs(title = "Heart Strength vs. Survival", x = "Outcome", y = "Ejection Fraction (%%)") + theme_light()
save_and_show(p2, "figs/fig_02_ef_violin.png")

num_vars <- select(df_clean, where(is.numeric))
corr_matrix <- as.data.frame(as.table(cor(num_vars, use = "pairwise.complete.obs")))
p3 <- ggplot(corr_matrix, aes(Var1, Var2, fill = Freq)) + geom_tile() + scale_fill_gradient2(low = "blue", high = "red", mid = "white", midpoint = 0) + theme_minimal() + theme(axis.text.x = element_text(angle = 45, hjust = 1)) + labs(title = "Clinical Variable Correlation Matrix", x = NULL, y = NULL)
save_and_show(p3, "figs/fig_03_corr_heatmap.png")

p4 <- ggplot(df_clean, aes(x = ejection_fraction, y = serum_creatinine, color = death_event)) +
  geom_point(alpha = 0.6) + geom_smooth(method = "lm", formula = y ~ x, se = FALSE) + labs(title = "Heart Function vs. Kidney Markers", x = "Ejection Fraction (%%)", y = "Creatinine (mg/dL)") + theme_minimal()
save_and_show(p4, "figs/fig_04_bivariate_scatter.png")

# heart_failure_project/src/03_model_evaluate.R

source("src/02_wrangle_eda.R")

cat("\n--- STARTING PHASE 3: MODEL ^& EVALUATE ---\n")

set.seed(230)

df_model <- mutate(df_clean, target_num = ifelse(death_event == "Died", 1, 0))

idx <- createDataPartition(df_model$target_num, p = 0.7, list = FALSE)
train <- df_model[idx, ]
test  <- df_model[-idx, ]

fit <- glm(target_num ~ age + ejection_fraction + serum_creatinine + time + high_creatinine,
           data = train, family = binomial())

prob <- predict(fit, test, type = "response")
pred <- ifelse(prob > 0.5, 1, 0)

metrics_table <- tibble(
  model = "logistic",
  accuracy = mean(pred == test$target_num),
  precision = posPredValue(factor(pred, levels=c("0","1")), factor(test$target_num, levels=c("0","1")), positive="1"),
  recall = sensitivity(factor(pred, levels=c("0","1")), factor(test$target_num, levels=c("0","1")), positive="1"),
  auc = as.numeric(auc(roc(test$target_num, prob, quiet = TRUE)))
)
write_csv(metrics_table, "metrics_table.csv")

cm <- table(Pred = pred, True = test$target_num)
png("figs/fig_05_cm.png", width = 800, height = 600)
fourfoldplot(cm, color = c("#fbb4ae", "#b3cde3"), main = "Confusion Matrix: Heart Failure Survival")
dev.off()

png("figs/fig_06_roc.png", width = 800, height = 600)
plot(roc(test$target_num, prob, quiet = TRUE), main = "ROC Curve: Logistic Regression Performance", col = "#2c7fb8", lwd = 4)
dev.off()

cat("--- PHASE 3 METRICS ---\n")
print(metrics_table)
cat("\n--- CONFUSION MATRIX ---\n")
print(cm)

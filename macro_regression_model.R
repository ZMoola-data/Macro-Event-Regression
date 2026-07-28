library(DBI)
library(RPostgres)
library(ggplot2)
library(dplyr)


con <- dbConnect(RPostgres::Postgres(),
                 dbname = "macro_model_db",
                 host = "localhost",
                 port = 5432,
                 user = "postgres",
                 password = "Dummy_Passowrd")


query <- "
    SELECT geopolitical_risk_score, sentiment_score, federal_rate_change_flag, economic_news_flag, volatility_range 
    FROM macro_economic_features;
"
macro_data <- dbGetQuery(con, query)


predictive_model <- lm(volatility_range ~ geopolitical_risk_score + sentiment_score + 
                         as.factor(federal_rate_change_flag) + as.factor(economic_news_flag), 
                       data = macro_data)

summary(predictive_model)


ggplot(macro_data, aes(x = geopolitical_risk_score, y = volatility_range, colour = as.factor(federal_rate_change_flag))) +
  geom_point(alpha = 0.2, size = 1) +
  geom_smooth(method = "lm", colour = "black", linewidth = 1) +
  facet_wrap(~ federal_rate_change_flag, labeller = as_labeller(c(`0` = "No Federal Rate Change", `1` = "Federal Rate Change Enacted"))) +
  scale_colour_manual(values = c("steelblue", "firebrick")) +
  labs(
    title = "Predictive Market Volatility Modelling",
    subtitle = "Regression analysis of Geopolitical Risk impact, faceted by Central Bank Policy",
    x = "Geopolitical Risk Score (0-100)",
    y = "Intraday Volatility Range",
    caption = "Linear regression highlights the statistical increase in volatility."
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    legend.position = "none",
    strip.text = element_text(face = "bold", size = 11)
  )


dbDisconnect(con)
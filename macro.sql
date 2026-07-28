CREATE TABLE staging_macro_data (
    trade_date DATE,
    open_price NUMERIC,
    close_price NUMERIC,
    high_price NUMERIC,
    low_price NUMERIC,
    volume BIGINT,
    daily_return_pct NUMERIC,
    volatility_range NUMERIC,
    vix_close NUMERIC,
    economic_news_flag INT,
    sentiment_score NUMERIC,
    federal_rate_change_flag INT,
    geopolitical_risk_score NUMERIC,
    currency_index NUMERIC
);


COPY staging_macro_data(trade_date, open_price, close_price, high_price, low_price, volume, daily_return_pct, volatility_range, vix_close, economic_news_flag, sentiment_score, federal_rate_change_flag, geopolitical_risk_score, currency_index)
FROM 'C:\Users\Public\SQL stuff\Market_Trend_External.csv'
DELIMITER ','
CSV HEADER;


CREATE TABLE macro_economic_features AS
SELECT 
    trade_date,
    volatility_range,
    vix_close,
    geopolitical_risk_score,
    sentiment_score,
    federal_rate_change_flag,
    economic_news_flag,
    CASE 
        WHEN geopolitical_risk_score > 75 THEN 'High Tension'
        WHEN geopolitical_risk_score BETWEEN 40 AND 75 THEN 'Elevated Tension'
        ELSE 'Stable'
    END AS geopolitical_tier,
    CASE 
        WHEN sentiment_score > 0.5 THEN 'Highly Bullish'
        WHEN sentiment_score < -0.5 THEN 'Highly Bearish'
        ELSE 'Neutral'
    END AS sentiment_tier
FROM staging_macro_data;


DROP TABLE staging_macro_data;
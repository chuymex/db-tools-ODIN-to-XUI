TRUNCATE TABLE xui.bouquets;
INSERT INTO xui.bouquets (id, bouquet_name, bouquet_channels, bouquet_series)
SELECT id, bouquet_name, bouquet_channels, bouquet_series
FROM xtream_iptvpro.bouquets;
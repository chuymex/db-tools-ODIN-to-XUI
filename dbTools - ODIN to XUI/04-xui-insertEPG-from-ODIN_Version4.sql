TRUNCATE TABLE xui.epg;
INSERT INTO xui.epg (id, epg_name, epg_file, last_updated, days_keep, `data`)
SELECT id, epg_name, epg_file, last_updated, days_keep, `data`
FROM xtream_iptvpro.epg;
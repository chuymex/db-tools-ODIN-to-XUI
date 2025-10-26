TRUNCATE TABLE xui.streams_episodes;
INSERT INTO xui.streams_episodes (id, season_num, series_id, stream_id, episode_num)
SELECT id, season_num, series_id, stream_id, `sort` AS episode_num
FROM xtream_iptvpro.series_episodes;
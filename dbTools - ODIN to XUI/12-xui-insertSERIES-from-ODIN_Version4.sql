TRUNCATE TABLE xui.streams_series;
INSERT INTO xui.streams_series (
  id, title, category_id, cover, cover_big, genre, plot, `cast`, rating,
  director, release_date, last_modified, tmdb_id, seasons, episode_run_time,
  backdrop_path, youtube_trailer
)
SELECT
  id, title, category_id, cover, IFNULL(cover_big, ''), IFNULL(genre, ''), IFNULL(plot, ''),
  IFNULL(`cast`, ''), rating, IFNULL(director, ''), IFNULL(releaseDate, ''), last_modified,
  IFNULL(tmdb_id, 0), seasons, episode_run_time, backdrop_path, IFNULL(youtube_trailer, '')
FROM xtream_iptvpro.series;
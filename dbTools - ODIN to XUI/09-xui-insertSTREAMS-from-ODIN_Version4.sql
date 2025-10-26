TRUNCATE TABLE xui.streams;
INSERT INTO xui.streams (
  id, `type`, category_id, stream_display_name, stream_source, stream_icon, notes,
  created_channel_location, enable_transcode, transcode_attributes, custom_ffmpeg,
  movie_properties, movie_subtitles, read_native, target_container, stream_all,
  remove_subtitles, custom_sid, epg_id, channel_id, epg_lang, auto_restart,
  transcode_profile_id, pids_create_channel, cchannel_rsources, gen_timestamps,
  added, series_no, direct_source, tv_archive_duration, tv_archive_server_id,
  tv_archive_pid, movie_symlink, redirect_stream, rtmp_output, `number`,
  allow_record, probesize_ondemand, custom_map, external_push, delay_minutes
)
SELECT
  id, `type`, category_id, stream_display_name, stream_source, IFNULL(stream_icon, ''), IFNULL(notes, ''),
  0 AS created_channel_location,
  enable_transcode, IFNULL(transcode_attributes, ''), IFNULL(custom_ffmpeg, ''),
  movie_propeties, IFNULL(movie_subtitles, ''), read_native, target_container, stream_all,
  remove_subtitles, custom_sid, epg_id, channel_id, epg_lang, IFNULL(auto_restart, ''),
  transcode_profile_id, '' AS pids_create_channel, '' AS cchannel_rsources, gen_timestamps,
  added, series_no, direct_source, tv_archive_duration, tv_archive_server_id,
  tv_archive_pid, 0 AS movie_symlink, 0 AS redirect_stream, rtmp_output, 0 AS `number`,
  allow_record, probesize_ondemand, IFNULL(custom_map, ''), IFNULL(external_push, ''), delay_minutes
FROM xtream_iptvpro.streams;
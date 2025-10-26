TRUNCATE TABLE xui.streams_servers;
INSERT INTO xui.streams_servers (
  server_stream_id, stream_id, server_id, parent_id, pid, to_analyze, stream_status,
  stream_started, stream_info, monitor_pid, current_source, bitrate, progress_info,
  on_demand, delay_pid, delay_available_at
)
SELECT
  server_stream_id, stream_id, server_id, parent_id, pid, to_analyze, stream_status,
  stream_started, stream_info, monitor_pid, current_source, bitrate, progress_info,
  on_demand, delay_pid, delay_available_at
FROM xtream_iptvpro.streams_sys;
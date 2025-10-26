TRUNCATE TABLE xui.streams_options;
INSERT INTO xui.streams_options (id, stream_id, argument_id, `value`)
SELECT id, stream_id, argument_id, `value`
FROM xtream_iptvpro.streams_options;
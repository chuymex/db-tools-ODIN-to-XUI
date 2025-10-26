TRUNCATE TABLE xui.servers;
INSERT INTO xui.servers (id, server_name, server_ip)
SELECT id, server_name, server_ip
FROM xtream_iptvpro.streaming_servers;
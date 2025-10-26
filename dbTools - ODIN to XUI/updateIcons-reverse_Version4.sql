UPDATE
  xui.streams t1
JOIN
  xtream_iptvpro.streams t2
ON t2.id = t1.id
SET t1.stream_icon = t2.stream_icon;
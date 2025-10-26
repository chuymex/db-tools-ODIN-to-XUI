TRUNCATE TABLE xui.streams_categories;
INSERT INTO xui.streams_categories (id, category_type, category_name, parent_id, cat_order)
SELECT id, category_type, category_name, parent_id, cat_order
FROM xtream_iptvpro.stream_categories;
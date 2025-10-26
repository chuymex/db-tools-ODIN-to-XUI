TRUNCATE TABLE xui.users;
INSERT INTO xui.users (
  id, username, `password`, email, ip, date_registered, last_login,
  member_group_id, credits, notes, `status`, reseller_dns, owner_id, default_lang
)
SELECT
  id,
  username,
  `password`,
  IFNULL(email, ''),
  ip,
  date_registered,
  last_login,
  member_group_id,
  IFNULL(credits, 0),
  IFNULL(notes, ''),
  `status`,
  IFNULL(reseller_dns, ''),
  owner_id,
  '' AS default_lang
FROM xtream_iptvpro.reg_users;

-- Ajuste de prefijo de hash: ODIN -> XUI
UPDATE xui.users
SET `password` = REPLACE(`password`, '$6$rounds=20000$xtreamcodes$', '$6$rounds=20000$xui$')
WHERE `password` LIKE '$6$rounds=20000$xtreamcodes$%';
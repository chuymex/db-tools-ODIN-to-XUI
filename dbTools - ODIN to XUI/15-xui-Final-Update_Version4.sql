-- Ajuste de hashes (ODIN -> XUI)
UPDATE xui.users
SET `password` = REPLACE(`password`, '$6$rounds=20000$xtreamcodes$', '$6$rounds=20000$xui$')
WHERE `password` LIKE '$6$rounds=20000$xtreamcodes$%';
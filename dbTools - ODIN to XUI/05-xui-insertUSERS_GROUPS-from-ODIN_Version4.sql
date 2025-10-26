TRUNCATE TABLE xui.users_groups;
INSERT INTO xui.users_groups (
  group_id, group_name, group_color, is_banned, is_admin, is_reseller,
  total_allowed_gen_trials, total_allowed_gen_in, delete_users, allowed_pages,
  can_delete, reseller_force_server, create_sub_resellers_price, create_sub_resellers,
  alter_packages_ids, alter_packages_prices, reseller_client_connection_logs,
  reseller_assign_pass, allow_change_password, allow_import, allow_export,
  reseller_trial_credit_allow, edit_mac, edit_isplock, reset_stb_data,
  reseller_bonus_package_inc, allow_download
)
SELECT
  group_id,
  group_name,
  '' AS group_color,
  IFNULL(is_banned, 0),
  IFNULL(is_admin, 0),
  IFNULL(is_reseller, 0),
  IFNULL(total_allowed_gen_trials, 0),
  IFNULL(total_allowed_gen_in, 0),
  IFNULL(delete_users, 0),
  IFNULL(allowed_pages, ''),
  IFNULL(can_delete, 0),
  IFNULL(reseller_force_server, 0),
  IFNULL(create_sub_resellers_price, 0),
  IFNULL(create_sub_resellers, 0),
  IFNULL(alter_packages_ids, 0),
  IFNULL(alter_packages_prices, 0),
  IFNULL(reseller_client_connection_logs, 0),
  0 AS reseller_assign_pass,
  IFNULL(allow_change_pass, 0),      -- ODIN → XUI: allow_change_pass -> allow_change_password
  IFNULL(allow_import, 0),
  IFNULL(allow_export, 0),
  IFNULL(reseller_trial_credit_allow, 0),
  IFNULL(edit_mac, 0),
  IFNULL(edit_isplock, 0),
  IFNULL(reset_stb_data, 0),
  IFNULL(reseller_bonus_package_inc, 0),
  IFNULL(allow_download, 0)
FROM xtream_iptvpro.member_groups;
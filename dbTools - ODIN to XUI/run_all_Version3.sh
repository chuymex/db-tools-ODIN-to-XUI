#!/usr/bin/env bash
set -euo pipefail

MYSQL="${MYSQL:-mysql}"
HOST_OPTS="${HOST_OPTS:--u root -p}"

run() {
  file="$1"
  echo "==> Running $file"
  $MYSQL $HOST_OPTS < "$file"
}

run 01-xui-insertBOUQUETS-from-ODIN.sql
run 02-xui-insertCATEGORIES-from-ODIN.sql
run 03-xui-insertPACKAGES-from-ODIN.sql
run 04-xui-insertEPG-from-ODIN.sql
run 05-xui-insertUSERS_GROUPS-from-ODIN.sql
run 06-xui-insertUSERS-from-ODIN.sql
run 07-xui-insertLINES-from-ODIN.sql
run 08-xui-insertMAG_DEVICES-from-ODIN.sql
run 09-xui-insertSTREAMS-from-ODIN.sql
run 10-xui-insertSTREAMS_SERVERS-from-ODIN.sql
run 11-xui-insertSTREAMS_OPTIONS-from-ODIN.sql
run 12-xui-insertSERIES-from-ODIN.sql
run 13-xui-insertSERIES_EPISODES-from-ODIN.sql
run 14-xui-insertSERVERS-from-ODIN.sql
run 15-xui-Final-Update.sql
run 16-xui-Reset-Admin.sql

echo "All done."
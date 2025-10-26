# ODIN → XUI Converter (MySQL)

Origen: `xtream_iptvpro` (ODIN) → destino: `xui` (XUI)

Convierte tus datos de ODIN a XUI invirtiendo los scripts XUI → ODIN. Incluye:
- Inserciones por tabla en orden 01 → 16
- Ajustes de hashes (prefix xtreamcodes → xui)
- Decodificación MAC en MAG (FROM_BASE64)
- Normalización de containers VOD (opcional)
- Script de ejecución masiva (run_all.sh)

## Requisitos

- MySQL/MariaDB con privilegios suficientes
- MySQL Workbench / Navicat / CLI
- Esquema `xui` creado con sus tablas (puedes restaurar un dump base de XUI)

## Paso a paso

1) Respaldos
- ODIN:
  - mysqldump xtream_iptvpro > odin_backup.sql
- XUI (si tiene datos previos):
  - mysqldump xui > xui_backup.sql

2) Crear esquema XUI y estructura base
- CREATE SCHEMA IF NOT EXISTS xui DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
- Importa tu estructura base XUI si la tienes:
  - mysql -u root -p xui < /root/xui_base.sql

3) Ejecutar scripts ODIN → XUI
- En orden:
  - 01 → 16
- Opcionales:
  - updateIcons-reverse.sql
  - updateVOD-reverse.sql

4) Verificación y mantenimiento
- mysqlcheck -u root -p --check --all-databases
- mysqlcheck -u root -p --analyze --all-databases
- mysqlcheck -u root -p --optimize --all-databases

## Notas

- Cada script hace TRUNCATE de la tabla destino (xui.*).
- Contraseñas:
  - Ajuste de prefijo de hash de `$6$rounds=20000$xtreamcodes$` → `$6$rounds=20000$xui$` en `xui.users`.
- Diferencias de nombres:
  - ODIN usa `movie_propeties` (typo). XUI usa `movie_properties`. Ya está mapeado.
- Si tu variante tiene columnas extra/faltantes, ajusta los SELECT/IFNULL o usa valores constantes.

## Ejecución rápida con Bash (opcional)
- Exporta variables si deseas:
  - export MYSQL="mysql"
  - export HOST_OPTS="-u root -p"
- ./run_all.sh

## Soporte
- Si necesitas adaptar más tablas o columnas, abre un issue y adjunta `SHOW CREATE TABLE` de ambas.
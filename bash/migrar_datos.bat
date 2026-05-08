@echo off
title Migracion SQL a MongoDB

echo ==========================================
echo MIGRACION DE DATOS
echo ==========================================
echo.

echo Exportando usuarios...

docker exec mysql_monolith mysql -u root -proot123 -D ecommerce_db -e "SELECT * FROM usuarios"

echo.
echo Exportando productos...

docker exec mysql_monolith mysql -u root -proot123 -D ecommerce_db -e "SELECT * FROM productos"

echo.
echo ==========================================
echo EXPORTACION FINALIZADA
echo ==========================================

pause
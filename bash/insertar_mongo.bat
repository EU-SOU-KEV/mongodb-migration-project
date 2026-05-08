@echo off
title Migracion a MongoDB

echo ==========================================
echo INSERTANDO DATOS EN MONGODB
echo ==========================================
echo.

echo Insertando usuarios...

docker cp ..\mongo\usuarios.json mongo1:/usuarios.json

docker exec mongo1 mongoimport ^
--db ecommerce ^
--collection usuarios ^
--file /usuarios.json ^
--jsonArray

echo.
echo Insertando pedidos...

docker cp ..\mongo\pedidos.json mongo1:/pedidos.json

docker exec mongo1 mongoimport ^
--db ecommerce ^
--collection pedidos ^
--file /pedidos.json ^
--jsonArray

echo.
echo ==========================================
echo MIGRACION COMPLETADA
echo ==========================================

pause
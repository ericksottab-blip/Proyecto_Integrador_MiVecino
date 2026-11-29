
USE master;
GO

-- CAPÍTULO III - SEGURIDAD
-- RESPALDO COMPLETO DE EL AHORRITO

BACKUP DATABASE mi_vecino
TO DISK = 'C:\Respaldos\mi_vecino_full.bak'
WITH
    INIT,
    CHECKSUM,
    NAME = 'Respaldo completo de Mi vecino',
    STATS = 10;
GO



USE master;
GO

RESTORE VERIFYONLY
FROM DISK = 'C:\Respaldos\mi_vecino_full.bak'
WITH CHECKSUM;
GO


USE master;
GO


-- IDENTIFICACIÓN DE ARCHIVOS PARA RESTAURACIÓN

RESTORE FILELISTONLY
FROM DISK = 'C:\Respaldos\mi_vecino_full.bak';
GO



USE master;
GO

-- RESTAURACIÓN DE BASE DE DATOS
-- No modifica la base original mi_vecino.

-- 1. Obtener rutas predeterminadas de SQL Server
DECLARE @RutaDatos NVARCHAR(4000);
DECLARE @RutaLog NVARCHAR(4000);
DECLARE @SQL NVARCHAR(MAX);

SET @RutaDatos =
    CAST(SERVERPROPERTY('InstanceDefaultDataPath') AS NVARCHAR(4000));

SET @RutaLog =
    CAST(SERVERPROPERTY('InstanceDefaultLogPath') AS NVARCHAR(4000));

-- 2. Verificar que las rutas estén disponibles
IF @RutaDatos IS NULL OR @RutaLog IS NULL
    THROW 50001, 'No se pudieron obtener las rutas de SQL Server.', 1;

-- 3. Evitar sobrescribir una base existente
IF DB_ID(N'mi_vecino_prueba') IS NOT NULL
    THROW 50002, 'mi_vecino_prueba ya existe. No se sobrescribirá.', 1;

-- 4. Construir RESTORE con archivos independientes
SET @SQL = N'
RESTORE DATABASE mi_vecino_prueba
FROM DISK = N''C:\Respaldos\mi_vecino_full.bak''
WITH
    MOVE N''mi_vecino''
        TO N''' + REPLACE(
            @RutaDatos + N'mi_vecino_prueba.mdf',
            '''', ''''''
        ) + N''',
    MOVE N''mi_vecino_log''
        TO N''' + REPLACE(
            @RutaLog + N'mi_vecino_prueba_log.ldf',
            '''', ''''''
        ) + N''',
    RECOVERY,
    CHECKSUM,
    STATS = 10;
';

-- 5. Ejecutar restauración
EXEC sys.sp_executesql @SQL;
GO

-- 6. Verificar la base restaurada
SELECT
    name AS BaseDatos,
    state_desc AS Estado
FROM sys.databases
WHERE name IN ('mi_vecino', 'mi_vecino_prueba');
GO

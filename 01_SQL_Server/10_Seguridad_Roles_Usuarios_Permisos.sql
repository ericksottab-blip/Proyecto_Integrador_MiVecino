
USE mi_vecino;
GO

-- 1. CREACIÓN DE ROLES
IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = N'rol_administrador' AND type = 'R'
)
    CREATE ROLE rol_administrador;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = N'rol_cajero' AND type = 'R'
)
    CREATE ROLE rol_cajero;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.database_principals
    WHERE name = N'rol_consulta' AND type = 'R'
)
    CREATE ROLE rol_consulta;
GO

-- 2. PERMISOS DEL ADMINISTRADOR
-- Control de las operaciones de datos del esquema.
-- No otorga control del servidor ni de los respaldos.
GRANT SELECT, INSERT, UPDATE, DELETE
ON SCHEMA::dbo TO rol_administrador;
GO

-- 3. PERMISOS DEL CAJERO
GRANT SELECT ON dbo.PRODUCTO TO rol_cajero;
GRANT SELECT ON dbo.CLIENTE TO rol_cajero;
GRANT INSERT ON dbo.CLIENTE TO rol_cajero;

GRANT SELECT, INSERT
ON dbo.VENTA TO rol_cajero;

GRANT SELECT, INSERT
ON dbo.DETALLE_VENTA TO rol_cajero;
GO

-- 4. PERMISOS DEL PERSONAL DE CONSULTA
GRANT SELECT ON dbo.PRODUCTO TO rol_consulta;
GRANT SELECT ON dbo.CATEGORIA TO rol_consulta;
GO

-- 5. VERIFICAR ROLES Y PERMISOS
SELECT
    r.name AS Rol,
    p.permission_name AS Permiso,
    p.state_desc AS Estado,
    OBJECT_SCHEMA_NAME(p.major_id) AS EsquemaObjeto,
    OBJECT_NAME(p.major_id) AS Objeto
FROM sys.database_principals AS r
LEFT JOIN sys.database_permissions AS p
    ON p.grantee_principal_id = r.principal_id
WHERE r.name IN (
    'rol_administrador',
    'rol_cajero',
    'rol_consulta'
)
ORDER BY r.name, p.permission_name;
GO

--CONSULTA DEL ROL DEL ADMINISTRADOR 

USE mi_vecino;
GO

SELECT
    r.name AS Rol,
    p.permission_name AS Permiso,
    p.state_desc AS Estado,
    p.class_desc AS TipoPermiso,
    CASE
        WHEN p.class = 3
            THEN SCHEMA_NAME(p.major_id)
        WHEN p.class = 1
            THEN OBJECT_SCHEMA_NAME(p.major_id)
        ELSE NULL
    END AS Esquema,
    CASE
        WHEN p.class = 3
            THEN '(Todo el esquema)'
        WHEN p.class = 1
            THEN OBJECT_NAME(p.major_id)
        ELSE '(Otro ámbito)'
    END AS Objeto
FROM sys.database_principals r
INNER JOIN sys.database_permissions p
    ON r.principal_id = p.grantee_principal_id
WHERE r.name IN (
    'rol_administrador',
    'rol_cajero',
    'rol_consulta'
)
ORDER BY r.name, p.permission_name;


--CREACION USUARIOS DE PRUEBA 

USE mi_vecino_prueba;
GO

-- CAPÍTULO III - MI VECINO
-- PRUEBAS DE SEGURIDAD DE ROLES

-- 1. CREAR USUARIO CAJERO
IF USER_ID('usuario_cajero_prueba') IS NULL
BEGIN
    CREATE USER usuario_cajero_prueba
    WITHOUT LOGIN;
END;
GO

-- 2. CREAR USUARIO DE CONSULTA
IF USER_ID('usuario_consulta_prueba') IS NULL
BEGIN
    CREATE USER usuario_consulta_prueba
    WITHOUT LOGIN;
END;
GO

-- 3. ASIGNAR ROL DE CAJERO
IF IS_ROLEMEMBER(
    'rol_cajero',
    'usuario_cajero_prueba'
) <> 1
BEGIN
    ALTER ROLE rol_cajero
    ADD MEMBER usuario_cajero_prueba;
END;
GO

-- 4. ASIGNAR ROL DE CONSULTA
IF IS_ROLEMEMBER(
    'rol_consulta',
    'usuario_consulta_prueba'
) <> 1
BEGIN
    ALTER ROLE rol_consulta
    ADD MEMBER usuario_consulta_prueba;
END;
GO

-- 5. VERIFICAR ASIGNACIÓN DE ROLES
SELECT
    r.name AS Rol,
    u.name AS Usuario
FROM sys.database_role_members AS rm
INNER JOIN sys.database_principals AS r
    ON rm.role_principal_id = r.principal_id
INNER JOIN sys.database_principals AS u
    ON rm.member_principal_id = u.principal_id
WHERE r.name IN (
    'rol_cajero',
    'rol_consulta'
)
ORDER BY r.name;
GO


--COMPROBAR LOS PERMISOS

USE mi_vecino_prueba;
GO

-- PRUEBA 01: PERMISOS DEL CAJERO

EXECUTE AS USER = 'usuario_cajero_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME(
        'dbo.PRODUCTO', 'OBJECT', 'SELECT'
    ) AS PuedeConsultar,
    HAS_PERMS_BY_NAME(
        'dbo.PRODUCTO', 'OBJECT', 'DELETE'
    ) AS PuedeEliminar;

REVERT;
GO

-- PRUEBA 02: PERMISOS DE CONSULTA

EXECUTE AS USER = 'usuario_consulta_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME(
        'dbo.PRODUCTO', 'OBJECT', 'SELECT'
    ) AS PuedeConsultar,
    HAS_PERMS_BY_NAME(
        'dbo.PRODUCTO', 'OBJECT', 'UPDATE'
    ) AS PuedeModificar;

REVERT;
GO

--01TRIGGER DE AUDITORIA 

USE mi_vecino;
GO

-- 1. Crear tabla de auditoría
IF OBJECT_ID('dbo.AUDITORIA_PRECIOS', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.AUDITORIA_PRECIOS (
        id_auditoria INT IDENTITY(1,1) PRIMARY KEY,
        id_producto INT NOT NULL,
        precio_anterior DECIMAL(10,2),
        precio_nuevo DECIMAL(10,2),
        fecha_modificacion DATETIME2
            DEFAULT SYSDATETIME()
    );
END;
GO

-- 2. Crear trigger
CREATE OR ALTER TRIGGER trg_AuditoriaPrecios
ON dbo.PRODUCTO
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AUDITORIA_PRECIOS (
        id_producto,
        precio_anterior,
        precio_nuevo
    )
    SELECT
        i.id_producto,
        d.precio,
        i.precio
    FROM inserted i
    INNER JOIN deleted d
        ON i.id_producto = d.id_producto
    WHERE i.precio <> d.precio;
END;
GO

-- 3. Verificar creación del trigger
SELECT
    name AS NombreTrigger,
    is_disabled AS Deshabilitado
FROM sys.triggers
WHERE name = 'trg_AuditoriaPrecios';

--PRUEBA DE FUNCIONAMIENTO 

USE mi_vecino;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    -- Cambiar temporalmente el precio
    UPDATE dbo.PRODUCTO
    SET precio = precio + 1.00
    WHERE id_producto = 1;

    -- Verificar auditoría generada
    SELECT
        a.id_producto,
        p.nombre,
        a.precio_anterior,
        a.precio_nuevo,
        a.fecha_modificacion
    FROM dbo.AUDITORIA_PRECIOS a
    INNER JOIN dbo.PRODUCTO p
        ON a.id_producto = p.id_producto
    WHERE a.id_producto = 1
    ORDER BY a.id_auditoria DESC;

    -- Revertir la prueba
    ROLLBACK TRANSACTION;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS Error;
END CATCH;
GO
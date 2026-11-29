--TRIGGER DE VALIDACION 

USE mi_vecino;
GO

CREATE OR ALTER TRIGGER dbo.trg_ValidarDetalleVenta
ON dbo.DETALLE_VENTA
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE Cantidad <= 0
           OR precio_unitario <= 0
           OR subtotal <> Cantidad * precio_unitario
    )
    BEGIN
        THROW 50001,
        'Error: cantidad, precio o subtotal invalido.',
        1;
    END;
END;
GO

-- Verificar que el trigger fue creado
SELECT
    name AS NombreTrigger,
    is_disabled AS Deshabilitado
FROM sys.triggers
WHERE name = 'trg_ValidarDetalleVenta';

--PRUEBA DE FUNCIONAMIENTO 

USE mi_vecino;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Intentar colocar una cantidad inválida
    UPDATE dbo.DETALLE_VENTA
    SET Cantidad = -5
    WHERE PRODUCTO_id_producto = 1
      AND VENTA_id_venta = 1;

    -- Si no se rechaza, revertir igualmente
    ROLLBACK TRANSACTION;

    SELECT 'ERROR: no se rechazo la cantidad'
        AS Resultado;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_MESSAGE() AS MensajeError,
        'Operacion rechazada correctamente'
            AS Resultado;

END CATCH;
GO

-- Verificar que la cantidad original se conserva
SELECT
    PRODUCTO_id_producto,
    VENTA_id_venta,
    Cantidad,
    precio_unitario,
    subtotal
FROM dbo.DETALLE_VENTA
WHERE PRODUCTO_id_producto = 1
  AND VENTA_id_venta = 1;
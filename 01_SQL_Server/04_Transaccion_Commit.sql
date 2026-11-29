--TRANSACCION CON COMMIT 

USE mi_vecino;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Consultar precio original
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    WHERE id_producto = 2;

    -- 2. Actualizar precio del producto
    UPDATE dbo.PRODUCTO
    SET precio = 4.50
    WHERE id_producto = 2;

    -- 3. Confirmar los cambios
    COMMIT TRANSACTION;

    -- 4. Verificar precio actualizado
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    WHERE id_producto = 2;

    PRINT 'COMMIT ejecutado correctamente';

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS MensajeError;
END CATCH;
GO
--TRANSACCION CON ROLLBACK 

USE mi_vecino;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Consultar precio original
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    WHERE id_producto = 1;

    -- 2. Modificar temporalmente el precio
    UPDATE dbo.PRODUCTO
    SET precio = precio + 5.00
    WHERE id_producto = 1;

    -- 3. Mostrar precio modificado
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    WHERE id_producto = 1;

    -- 4. Revertir los cambios
    ROLLBACK TRANSACTION;

    -- 5. Comprobar precio restaurado
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    WHERE id_producto = 1;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS MensajeError;
END CATCH;
GO
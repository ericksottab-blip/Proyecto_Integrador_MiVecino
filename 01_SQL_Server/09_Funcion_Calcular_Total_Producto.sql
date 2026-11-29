USE mi_vecino;
GO

CREATE OR ALTER FUNCTION dbo.fn_CalcularTotalProducto
(
    @IdProducto INT,
    @Cantidad INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Precio DECIMAL(10,2);
    DECLARE @Total DECIMAL(12,2);

    -- Validar cantidad
    IF @Cantidad IS NULL OR @Cantidad <= 0
        RETURN NULL;

    -- Obtener precio del producto
    SELECT @Precio = precio
    FROM dbo.PRODUCTO
    WHERE id_producto = @IdProducto;

    -- Validar existencia del producto
    IF @Precio IS NULL
        RETURN NULL;

    -- Calcular importe
    SET @Total = @Precio * @Cantidad;

    RETURN @Total;
END;
GO

-- Verificar que la funcion existe
SELECT
    name AS NombreFuncion,
    type_desc AS Tipo
FROM sys.objects
WHERE object_id =
    OBJECT_ID('dbo.fn_CalcularTotalProducto');
GO

--PRIMERA RUEBA 
USE mi_vecino;
GO

SELECT
    nombre AS Producto,
    precio AS PrecioUnitario,
    5 AS Cantidad,
    dbo.fn_CalcularTotalProducto(
        id_producto, 5
    ) AS TotalCalculado
FROM dbo.PRODUCTO
WHERE id_producto = 1;
GO

--SEGUNDA PRUEBA 
USE mi_vecino;
GO

SELECT
    dbo.fn_CalcularTotalProducto(1, -5)
    AS Resultado;
GO
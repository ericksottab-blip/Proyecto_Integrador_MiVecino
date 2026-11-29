--IMPLEMENTACION DE CURSORES 

USE mi_vecino;
GO

-- Variables para almacenar los datos
DECLARE @IdProducto INT;
DECLARE @Nombre NVARCHAR(45);
DECLARE @Precio DECIMAL(10,2);
DECLARE @Total DECIMAL(12,2) = 0;
DECLARE @Cantidad INT = 0;

-- Crear cursor de productos
DECLARE CursorProductos CURSOR LOCAL FAST_FORWARD
FOR
    SELECT id_producto, nombre, precio
    FROM dbo.PRODUCTO
    ORDER BY id_producto;

-- Abrir cursor
OPEN CursorProductos;

-- Obtener primer producto
FETCH NEXT FROM CursorProductos
INTO @IdProducto, @Nombre, @Precio;

-- Tabla temporal para mostrar resultados
DECLARE @Resultados TABLE (
    id_producto INT,
    nombre NVARCHAR(45),
    precio DECIMAL(10,2)
);

-- Recorrer los productos
WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT INTO @Resultados
    VALUES (@IdProducto, @Nombre, @Precio);

    SET @Total = @Total + @Precio;
    SET @Cantidad = @Cantidad + 1;

    FETCH NEXT FROM CursorProductos
    INTO @IdProducto, @Nombre, @Precio;
END;

-- Cerrar y liberar cursor
CLOSE CursorProductos;
DEALLOCATE CursorProductos;

-- Mostrar productos procesados
SELECT *
FROM @Resultados
ORDER BY id_producto;

-- Mostrar resumen
SELECT
    @Cantidad AS ProductosProcesados,
    @Total AS SumaPrecios;
GO


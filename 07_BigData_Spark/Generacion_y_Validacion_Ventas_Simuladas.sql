--GENERAMOS LOS 100 000 REGISTROS
SET NOCOUNT ON;
SET XACT_ABORT ON;

-- Verificar que la tabla simulada este vacia
IF EXISTS (SELECT 1 FROM dbo.FactVentasSimuladas)
    THROW 50001, 'La tabla simulada debe estar vacia.', 1;

IF NOT EXISTS (SELECT 1 FROM dbo.DimFechaSimulada)
    THROW 50002, 'El calendario simulado esta vacio.', 1;

IF NOT EXISTS (SELECT 1 FROM dbo.DimCliente)
    THROW 50003, 'No existen clientes.', 1;

DECLARE @i INT = 1;
DECLARE @Anio INT;
DECLARE @FechaKey INT;
DECLARE @ProductoKey INT;
DECLARE @ClienteKey INT;
DECLARE @Cantidad INT;
DECLARE @PrecioUnitario DECIMAL(10,2);
DECLARE @ImporteVenta DECIMAL(12,2);
DECLARE @Mes INT;
DECLARE @Categoria VARCHAR(100);
DECLARE @Probabilidad INT;

BEGIN TRANSACTION;

WHILE @i <= 100000
BEGIN

    -- Distribucion anual variable
    SET @Anio = CASE
        WHEN @i <= 18450 THEN 2023
        WHEN @i <= 42230 THEN 2024
        WHEN @i <= 69350 THEN 2025
        ELSE 2026
    END;

    -- Seleccionar fecha con variacion estacional
    SELECT TOP (1)
        @FechaKey = FechaKey,
        @Mes = Mes
    FROM dbo.DimFechaSimulada
    WHERE Anio = @Anio
    ORDER BY
        -LOG(
            (ABS(CONVERT(BIGINT, CHECKSUM(NEWID()))) + 1.0)
            / 2147483649.0
        ) /
        CASE
            WHEN Mes IN (1, 2) THEN 1.15
            WHEN Mes = 3 THEN 1.20
            WHEN Mes = 7 THEN 1.30
            WHEN Mes = 11 THEN 1.20
            WHEN Mes = 12 THEN 1.50
            ELSE 1.00
        END;

    -- Probabilidad de compra por categoria
    SET @Probabilidad = 
        ABS(CONVERT(BIGINT, CHECKSUM(NEWID()))) % 100;

    SET @Categoria = CASE
        WHEN @Probabilidad < 35 THEN 'Abarrotes'
        WHEN @Probabilidad < 63 THEN 'Bebidas'
        WHEN @Probabilidad < 85 THEN 'Snacks'
        WHEN @Probabilidad < 95 THEN N'Lácteos'
        ELSE 'Limpieza'
    END;

    -- Mayor demanda de bebidas durante verano
    IF @Mes IN (1, 2, 3) AND @Probabilidad < 40
        SET @Categoria = 'Bebidas';

    -- Seleccionar producto y precio
    SET @ProductoKey = NULL;

    SELECT TOP (1)
        @ProductoKey = ProductoKey,
        @PrecioUnitario = PrecioActual
    FROM dbo.DimProducto
    WHERE NombreCategoria = @Categoria
      AND PrecioActual > 0
    ORDER BY NEWID();

    -- Alternativa si no existe la categoria
    IF @ProductoKey IS NULL
    BEGIN
        SELECT TOP (1)
            @ProductoKey = ProductoKey,
            @PrecioUnitario = PrecioActual
        FROM dbo.DimProducto
        WHERE PrecioActual > 0
        ORDER BY NEWID();
    END;

    -- Seleccionar cliente
    SELECT TOP (1)
        @ClienteKey = ClienteKey
    FROM dbo.DimCliente
    ORDER BY NEWID();

    -- Cantidades de compra variables
    SET @Probabilidad =
        ABS(CONVERT(BIGINT, CHECKSUM(NEWID()))) % 100;

    SET @Cantidad = CASE
        WHEN @Probabilidad < 45 THEN 1
        WHEN @Probabilidad < 70 THEN 2
        WHEN @Probabilidad < 85 THEN 3
        WHEN @Probabilidad < 95 THEN 4
        ELSE 5 + 
            ABS(CONVERT(BIGINT, CHECKSUM(NEWID()))) % 6
    END;

    -- Variacion historica simulada de precios
    SET @PrecioUnitario = ROUND(
        @PrecioUnitario *
        CASE @Anio
            WHEN 2023 THEN 0.90
            WHEN 2024 THEN 0.94
            WHEN 2025 THEN 0.97
            ELSE 1.00
        END, 2
    );

    -- Calcular importe de venta
    SET @ImporteVenta = @Cantidad * @PrecioUnitario;

    -- Insertar registro simulado
    INSERT INTO dbo.FactVentasSimuladas (
        ProductoKey,
        ClienteKey,
        FechaKey,
        Cantidad,
        PrecioUnitario,
        ImporteVenta
    )
    VALUES (
        @ProductoKey,
        @ClienteKey,
        @FechaKey,
        @Cantidad,
        @PrecioUnitario,
        @ImporteVenta
    );

    SET @i = @i + 1;
END;

COMMIT TRANSACTION;

PRINT '100000 registros simulados generados correctamente';
GO


--VALIDAR RESULTADOS 
SELECT
    D.Anio,
    COUNT(*) AS TotalRegistros,
    SUM(F.Cantidad) AS UnidadesVendidas,
    SUM(F.ImporteVenta) AS IngresosTotales
FROM dbo.FactVentasSimuladas AS F
INNER JOIN dbo.DimFechaSimulada AS D
    ON F.FechaKey = D.FechaKey
GROUP BY D.Anio
ORDER BY D.Anio;
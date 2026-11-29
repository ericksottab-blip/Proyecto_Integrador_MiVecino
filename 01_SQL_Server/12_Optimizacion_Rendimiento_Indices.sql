USE mi_vecino_prueba;
GO

-- Crear tabla para la simulación
CREATE TABLE dbo.PRODUCTO_SIMULACION
(
    id_producto INT NOT NULL PRIMARY KEY,
    nombre NVARCHAR(150) NOT NULL,
    categoria NVARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);
GO

-- Generar 100 000 registros ficticios
;WITH Numeros AS
(
    SELECT TOP (100000)
        ROW_NUMBER() OVER (ORDER BY a.object_id, b.object_id) AS n
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO dbo.PRODUCTO_SIMULACION
    (id_producto, nombre, categoria, precio, stock)
SELECT
    CAST(n AS INT),

    CASE n % 12
        WHEN 0 THEN N'Arroz Costeño Extra 5 kg'
        WHEN 1 THEN N'Azúcar Rubia Cartavio 1 kg'
        WHEN 2 THEN N'Leche Gloria Evaporada 400 g'
        WHEN 3 THEN N'Aceite Primor Vegetal 1 L'
        WHEN 4 THEN N'Fideos Don Vittorio Spaghetti 500 g'
        WHEN 5 THEN N'Gaseosa Inca Kola 1.5 L'
        WHEN 6 THEN N'Gaseosa Coca-Cola 500 ml'
        WHEN 7 THEN N'Detergente Ariel 900 g'
        WHEN 8 THEN N'Atún Florida en Aceite 170 g'
        WHEN 9 THEN N'Galletas Oreo 108 g'
        WHEN 10 THEN N'Café Altomayo 200 g'
        ELSE N'Papel Higiénico Elite 4 rollos'
    END
    + N' - Lote ' + RIGHT('000000' + CAST(n AS VARCHAR(6)), 6),

    CASE n % 12
        WHEN 0 THEN N'Abarrotes'
        WHEN 1 THEN N'Abarrotes'
        WHEN 2 THEN N'Lácteos'
        WHEN 3 THEN N'Abarrotes'
        WHEN 4 THEN N'Abarrotes'
        WHEN 5 THEN N'Bebidas'
        WHEN 6 THEN N'Bebidas'
        WHEN 7 THEN N'Limpieza'
        WHEN 8 THEN N'Conservas'
        WHEN 9 THEN N'Golosinas'
        WHEN 10 THEN N'Abarrotes'
        ELSE N'Higiene'
    END,

    CAST(1 + (n % 5000) / 100.0 AS DECIMAL(10,2)),
    CAST(n % 250 AS INT)

FROM Numeros;
GO

-- Verificar cantidad de registros
SELECT COUNT(*) AS TotalProductos
FROM dbo.PRODUCTO_SIMULACION;

-- Visualizar ejemplos
SELECT TOP (15) *
FROM dbo.PRODUCTO_SIMULACION
ORDER BY id_producto;
GO



-- Prueba sin indice 
USE mi_vecino_prueba;
GO

-- Activar estadísticas de rendimiento
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

-- Buscar un producto específico
SELECT id_producto, nombre, categoria, precio, stock
FROM dbo.PRODUCTO_SIMULACION
WHERE nombre = N'Gaseosa Inca Kola 1.5 L - Lote 099989';
GO

-- Desactivar estadísticas
SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO


--crear un indice 
USE mi_vecino_prueba;
GO

CREATE NONCLUSTERED INDEX IX_PRODUCTO_SIMULACION_NOMBRE
ON dbo.PRODUCTO_SIMULACION(nombre)
INCLUDE (categoria, precio, stock);
GO

-- Verificar que se creó correctamente
SELECT
    name AS NombreIndice,
    type_desc AS TipoIndice
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.PRODUCTO_SIMULACION');
GO


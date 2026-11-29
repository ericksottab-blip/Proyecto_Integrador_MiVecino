-- VERIFICAR REGISTROS DEL DATA WAREHOUSE
USE DW_MiVecino;
GO

SELECT 'DimProducto' AS Tabla,
       COUNT(*) AS Registros
FROM dbo.DimProducto

UNION ALL

SELECT 'DimCliente', COUNT(*)
FROM dbo.DimCliente

UNION ALL

SELECT 'DimFecha', COUNT(*)
FROM dbo.DimFecha

UNION ALL

SELECT 'FactVentas', COUNT(*)
FROM dbo.FactVentas;
GO

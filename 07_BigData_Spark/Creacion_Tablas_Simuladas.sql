USE DW_MiVecino;
GO

CREATE TABLE dbo.FactVentasSimuladas (
    VentaDetalleKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductoKey INT NOT NULL,
    ClienteKey INT NOT NULL,
    FechaKey INT NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,
    ImporteVenta DECIMAL(12,2) NOT NULL
);
GO




CREATE TABLE dbo.DimFechaSimulada (
    FechaKey INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    Dia INT NOT NULL,
    Mes INT NOT NULL,
    Trimestre INT NOT NULL,
    Anio INT NOT NULL
);
GO
USE master;
GO

IF DB_ID('DW_MiVecino') IS NULL
BEGIN
    CREATE DATABASE DW_MiVecino;
END;
GO

-- Verificar que se creó correctamente
SELECT
    name AS BaseDeDatos,
    state_desc AS Estado
FROM sys.databases
WHERE name = 'DW_MiVecino';
GO


--CREACION DE LA TABLA DE DIMENSIONES Y LA TABLA DE HECHOS 

USE DW_MiVecino;
GO

-- 1. DIMENSIÓN PRODUCTO
IF OBJECT_ID('dbo.DimProducto', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimProducto (
        ProductoKey INT IDENTITY(1,1) PRIMARY KEY,
        IdProductoOrigen INT NOT NULL UNIQUE,
        NombreProducto NVARCHAR(200) NOT NULL,
        NombreCategoria NVARCHAR(150) NOT NULL,
        PrecioActual DECIMAL(18,2) NOT NULL
    );
END;
GO

-- 2. DIMENSIÓN CLIENTE
IF OBJECT_ID('dbo.DimCliente', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimCliente (
        ClienteKey INT IDENTITY(1,1) PRIMARY KEY,
        IdClienteOrigen INT NOT NULL UNIQUE,
        NombreCliente NVARCHAR(200) NOT NULL
    );
END;
GO

-- 3. DIMENSIÓN FECHA
IF OBJECT_ID('dbo.DimFecha', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimFecha (
        FechaKey INT PRIMARY KEY,
        Fecha DATE NOT NULL UNIQUE,
        Dia INT NOT NULL,
        Mes INT NOT NULL,
        Trimestre INT NOT NULL,
        Anio INT NOT NULL
    );
END;
GO

-- 4. TABLA DE HECHOS
IF OBJECT_ID('dbo.FactVentas', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FactVentas (
        VentaDetalleKey INT IDENTITY(1,1) PRIMARY KEY,
        IdVentaOrigen INT NOT NULL,

        ProductoKey INT NOT NULL,
        ClienteKey INT NOT NULL,
        FechaKey INT NOT NULL,

        Cantidad INT NOT NULL,
        PrecioUnitario DECIMAL(18,2) NOT NULL,
        ImporteVenta DECIMAL(18,2) NOT NULL,

        CONSTRAINT FK_Fact_Producto
            FOREIGN KEY (ProductoKey)
            REFERENCES dbo.DimProducto(ProductoKey),

        CONSTRAINT FK_Fact_Cliente
            FOREIGN KEY (ClienteKey)
            REFERENCES dbo.DimCliente(ClienteKey),

        CONSTRAINT FK_Fact_Fecha
            FOREIGN KEY (FechaKey)
            REFERENCES dbo.DimFecha(FechaKey)
    );
END;
GO

-- VERIFICACIÓN
SELECT name AS TablaCreada
FROM sys.tables
ORDER BY name;
GO

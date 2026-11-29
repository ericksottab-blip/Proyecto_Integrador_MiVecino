USE mi_vecino;
GO

CREATE OR ALTER PROCEDURE dbo.sp_ConsultarProductoPorNombre
    @Nombre NVARCHAR(45)
AS
BEGIN
    SET NOCOUNT ON;

    -- Validar el nombre ingresado
    IF @Nombre IS NULL
       OR LTRIM(RTRIM(@Nombre)) = ''
    BEGIN
        THROW 50011,
        'Error: debe ingresar un nombre de producto.',
        1;
    END;

    -- Consultar productos coincidentes
    SELECT
        id_producto,
        nombre,
        precio
    FROM dbo.PRODUCTO
    WHERE nombre LIKE
        N'%' + LTRIM(RTRIM(@Nombre)) + N'%'
    ORDER BY nombre;
END;
GO

-- Verificar que el procedimiento existe
SELECT
    name AS Procedimiento,
    type_desc AS Tipo
FROM sys.objects
WHERE object_id =
    OBJECT_ID('dbo.sp_ConsultarProductoPorNombre');
GO

--VERIFICAMOS CON EL SIGUIENTE SCRIPT 
USE mi_vecino;
GO

EXEC dbo.sp_ConsultarProductoPorNombre
    @Nombre = N'Arroz';
GO

EXEC dbo.sp_ConsultarProductoPorNombre
    @Nombre = N'';
GO


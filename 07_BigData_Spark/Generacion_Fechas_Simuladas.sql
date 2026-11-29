-- GENERAMOS LAS FECHAS HISTORICAS
;WITH Calendario AS (
    SELECT CAST('2023-01-01' AS DATE) AS Fecha

    UNION ALL

    SELECT DATEADD(DAY, 1, Fecha)
    FROM Calendario
    WHERE Fecha < '2026-11-28'
)
INSERT INTO dbo.DimFechaSimulada (
    FechaKey,
    Fecha,
    Dia,
    Mes,
    Trimestre,
    Anio
)
SELECT
    CONVERT(INT, CONVERT(CHAR(8), Fecha, 112)),
    Fecha,
    DAY(Fecha),
    MONTH(Fecha),
    DATEPART(QUARTER, Fecha),
    YEAR(Fecha)
FROM Calendario
OPTION (MAXRECURSION 0);
GO 

USE Earthquake;
GO
-- Ham tabloya dokunmadan temiz tabloyu (yeniden) oluşturur
DROP TABLE IF EXISTS dbo.EarthquakeClean;

SELECT
    TRY_CONVERT(int, EventID)            AS EventID,
    TRY_CONVERT(datetime2(0), [Date])    AS EventDate,
    TRY_CONVERT(decimal(8,5), Longitude) AS Longitude,
    TRY_CONVERT(decimal(8,5), Latitude)  AS Latitude,
    TRY_CONVERT(decimal(6,2), Depth)     AS Depth,
    TRY_CONVERT(decimal(5,2), Rms)       AS Rms,
    [Type]                               AS MagType,
    TRY_CONVERT(decimal(3,1), Magnitude) AS Magnitude,
    Location
INTO dbo.EarthquakeClean
FROM dbo.TblEarthquake;
GO

CREATE OR ALTER VIEW dbo.vDeprem AS
SELECT *,
    CASE WHEN Location LIKE '%(%)%'
         THEN SUBSTRING(Location, CHARINDEX('(', Location) + 1,
              CHARINDEX(')', Location, CHARINDEX('(', Location))
              - CHARINDEX('(', Location) - 1)
         ELSE Location END AS Il
FROM dbo.EarthquakeClean;
GO
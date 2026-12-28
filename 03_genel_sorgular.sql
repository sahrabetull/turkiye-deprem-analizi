-- Yıllara göre deprem sayısı ve o yılın en büyük deprem değeri
SELECT YEAR(EventDate) AS Yil, COUNT(*) AS DepremSayisi, MAX(Magnitude) AS EnBuyuk
FROM vDeprem GROUP BY YEAR(EventDate) ORDER BY Yil;

-- Her yılın en çok deprem olan ili
WITH Sayim AS ( --
    SELECT YEAR(EventDate) AS Yil, Il, COUNT(*) AS Adet,
           RANK() OVER (PARTITION BY YEAR(EventDate) -- sıralamayı her yıl için sıfırdan başlatır !
                        ORDER BY COUNT(*) DESC) AS Sira
    FROM vDeprem GROUP BY YEAR(EventDate), Il
)
SELECT Yil, Il, Adet FROM Sayim WHERE Sira = 1 ORDER BY Yil

-- 4 ve üzeri depremlerin en çok görüldüğü iller
SELECT TOP 10 Il, COUNT(*) AS Adet, MAX(Magnitude) AS EnBuyuk
FROM vDeprem
WHERE Magnitude >= 4
GROUP BY Il
ORDER BY Adet DESC;

-- İllere göre depremin ortalama derinliğini hesaplama ve deprem sayısı 
SELECT Il, COUNT(*) AS Adet,
       CAST(AVG(Depth) AS decimal(6,2)) AS OrtDerinlik
FROM vDeprem
GROUP BY Il
HAVING COUNT(*) >= 100
ORDER BY OrtDerinlik;

-- 5. Marmara çevresi (yaklaşık bir dikdörtgen alan)
SELECT YEAR(EventDate) AS Yil, COUNT(*) AS Adet, MAX(Magnitude) AS EnBuyuk
FROM vDeprem
WHERE Latitude BETWEEN 40.3 AND 41.3
  AND Longitude BETWEEN 27.0 AND 30.5
GROUP BY YEAR(EventDate)
ORDER BY Yil;
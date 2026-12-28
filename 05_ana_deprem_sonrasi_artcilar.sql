/* 6 ve üzeri depremlerden sonra yakın çevrede sarsıntılar ne kadar sürdü?

Çözmek için;
- WITH: önce 6+ depremleri ayrı bir listeye aldım (AnaDepremler).
- LEFT JOIN: her birine sonraki 7 günde olanları eşleştirdim.
  Hiç eşleşme olmasa da ana deprem listede kalır.
- geography::Point: enlem ve boylamdan harita noktası oluşturur.
- STDistance: iki nokta arası mesafeyi metre verir (50000 = 50 km).
- DATEADD: tarihe 7 gün eklememi sağlar.
- COUNT: eşleşen sarsıntıları sayar.

Notlarım: gün ve 50 km benim seçtiğim sınırlar.
Sayılan her sarsıntının artçı olduğu kesin değildir. Göz önünde bulundur.
*/

WITH AnaDepremler AS ( -- gecici bir anadepremler tablosu 
    SELECT EventID   AS AnaID,
           EventDate AS AnaTarih,
           Location  AS AnaKonum,
           Magnitude AS AnaBuyukluk,
           geography::Point(Latitude, Longitude, 4326) AS AnaNokta
    FROM vDeprem
    WHERE Magnitude >= 6
)
SELECT AnaTarih, AnaKonum, AnaBuyukluk,
       COUNT(EventID) AS SonrakiSayi,
       MAX(Magnitude) AS EnBuyukSonraki
FROM AnaDepremler
LEFT JOIN vDeprem 
  ON EventDate > AnaTarih
 AND EventDate <= DATEADD(DAY, 7, AnaTarih)
 AND AnaNokta.STDistance(geography::Point(Latitude, Longitude, 4326)) <= 50000
GROUP BY AnaID, AnaTarih, AnaKonum, AnaBuyukluk
ORDER BY AnaTarih;

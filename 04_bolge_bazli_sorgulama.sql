--İlleri 7 coğrafi bölgelerle eşleştirip buna göre hangi bölgede daha çok deprem oluyor sıralaması yaparsak;
CREATE OR ALTER VIEW vDepremBolge AS
SELECT *,
  CASE
    WHEN Il IN (N'Balıkesir',N'Bilecik',N'Bursa',N'Çanakkale',N'Edirne',N'İstanbul',N'Kırklareli',N'Kocaeli',N'Sakarya',N'Tekirdağ',N'Yalova')
      THEN N'Marmara'
    WHEN Il IN (N'Afyonkarahisar',N'Aydın',N'Denizli',N'İzmir',N'Kütahya',N'Manisa',N'Muğla',N'Uşak')
      THEN N'Ege'
    WHEN Il IN (N'Adana',N'Antalya',N'Burdur',N'Hatay',N'Isparta',N'Mersin',N'Kahramanmaraş',N'Osmaniye')
      THEN N'Akdeniz'
    WHEN Il IN (N'Aksaray',N'Ankara',N'Çankırı',N'Eskişehir',N'Karaman',N'Kayseri',N'Kırıkkale',N'Kırşehir',N'Konya',N'Nevşehir',N'Niğde',N'Sivas',N'Yozgat')
      THEN N'İç Anadolu'
    WHEN Il IN (N'Amasya',N'Artvin',N'Bartın',N'Bayburt',N'Bolu',N'Çorum',N'Düzce',N'Giresun',N'Gümüşhane',N'Karabük',N'Kastamonu',N'Ordu',N'Rize',N'Samsun',N'Sinop',N'Tokat',N'Trabzon',N'Zonguldak')
      THEN N'Karadeniz'
    WHEN Il IN (N'Ağrı',N'Ardahan',N'Bingöl',N'Bitlis',N'Elazığ',N'Erzincan',N'Erzurum',N'Hakkari',N'Hakkâri',N'Iğdır',N'Kars',N'Malatya',N'Muş',N'Tunceli',N'Van')
      THEN N'Doğu Anadolu'
    WHEN Il IN (N'Adıyaman',N'Batman',N'Diyarbakır',N'Gaziantep',N'Kilis',N'Mardin',N'Siirt',N'Şanlıurfa',N'Şırnak')
      THEN N'Güneydoğu Anadolu'
    ELSE N'Diğer / eşleşmeyen' -- hata vermemesi için (denizde vs olanları eşleştirmedik)
  END AS Bolge
FROM vDeprem;
GO

SELECT Bolge,
       COUNT(*) AS Adet,
       MAX(Magnitude) AS EnBuyuk
FROM vDepremBolge
GROUP BY Bolge
ORDER BY Adet DESC;
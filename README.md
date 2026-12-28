# Türkiye Deprem Verisi Analizi (1990-2026)

AFAD deprem verileriyle SQL Server ve Python kullanılarak yapılan analiz.
Kapsam: büyüklüğü 3.0 ve üzeri kayıtlar.

## Ana Soru
Büyük bir depremden (M ≥ 6) sonra bölgedeki sarsıntı sayısı
ne kadar sürede olağan düzeye yaklaşıyor?

## Veri Kaynağı
AFAD Deprem Kataloğu: https://deprem.afad.gov.tr/event-catalog

## Dosyalar
- 01-05 SQL dosyaları: temizleme, kontrol ve analiz sorguları
- deprem.py: grafik, harita ve normale dönüş analizi
- normale_donus.csv: analiz sonucu

## Grafik ve Harita
![Yıllara göre deprem sayısı](yillik_deprem.png)

![5 ve üzeri depremler](harita.png)

## Bulgular
"Normale dönüş": 50 km içindeki 30 günlük sarsıntı sayısının, önceki yıl
ortalamasının en çok 2 katına (en az 1 kayıt) ilk kez inmesi.

- İncelenen 21 depremde medyan süre 90 gün.
- En uzun süreler: 2023 Kahramanmaraş/Elbistan depremi (690 gün) ve 2020 Elazığ/Sivrice depremi (540 gün).
- Büyüklük tek başına süreyi açıklamıyor.

## Sınırlamalar
- Önceki yılı hareketli olan yerlerde süre kısa görünebilir.
- Sonuçlar 50 km ve 30 günlük sınırlara bağlıdır.
- Bu çalışma deprem tahmini yapmaz.

## Araçlar
SQL Server, Python (pandas, NumPy, SQLAlchemy, matplotlib, folium)

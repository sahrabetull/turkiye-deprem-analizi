# Türkiye Deprem Verisi Analizi (1990-2026)

AFAD deprem verileriyle SQL Server üzerinde yapılan analiz.
Deprem büyüklüğü 3.0 ve üzeri kayıtları kapsar.

## Sorular
- Deprem kayıtları yıllara, illere ve bölgelere göre nasıl dağılıyor?
- En büyük depremler hangileri?
- 6+ depremlerden sonraki 7 günde yakın çevrede ne kadar sarsıntı oldu?

## Dosyalar 
- 01_veri_temizleme: veri tiplerinin dönüştürülmesi
- 02_veri_kontrol: tekrar ve eksik değer kontrolü
- 03_genel_sorgular: yıl ve il analizleri
- 04_bolge_bazli_sorgulama: coğrafi bölge analizi
- 05_ana_deprem_sonrasi_artcilar: 6+ deprem sonrası sarsıntılar

## Notlar
- Bir bölgeye eşleşmeyen kayıtlar "Diğer" grubundadır.
- 7 gün / 50 km sınırındaki her sarsıntı kesin artçı değildir.

## Grafik ve Harita
![Yıllara göre deprem sayısı](yillik_deprem.png)

![5 ve üzeri depremler haritası](harita.png)

## Kullanılan Araçlar
SQL Server, Python (pandas, SQLAlchemy, matplotlib, folium)

## Bulgular
- (grafikten bir gözlem)
- (haritadan bir gözlem)
- (bölge sorgusundan bir gözlem)

## Sonraki Adım
Fay hattı analizi.

## Veri Kaynağı
- Kaynak: AFAD (Afet ve Acil Durum Yönetimi Başkanlığı), Deprem Dairesi Başkanlığı
- Deprem kataloğu: https://deprem.afad.gov.tr/event-catalog
- Tarih aralığı: 1990-2026
- Filtre: büyüklük 3.0 ve üzeri
- İndirme tarihi:27.12.2026 

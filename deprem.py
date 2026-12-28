import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

engine = create_engine(
    r"mssql+pyodbc://@.\SQLEXPRESS/Earthquake"
    "?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes"
)

df = pd.read_sql("SELECT * FROM vDepremBolge", engine)

print(df.shape)    # satır ve sütun sayısı
print(df.head())   # ilk 5 satır

df["EventDate"] = pd.to_datetime(df["EventDate"])
yillik = df.groupby(df["EventDate"].dt.year).size()

yillik.plot(kind="bar", figsize=(14, 5))
plt.title("Yıllara Göre Deprem Sayısı (M ≥ 3.0)")
plt.xlabel("Yıl")
plt.ylabel("Kayıt sayısı")
plt.tight_layout()
plt.savefig("yillik_deprem.png", dpi=150)
plt.show()

import folium

harita = folium.Map(location=[39, 35], zoom_start=6)

buyukler = df.dropna(subset=["Latitude", "Longitude", "Magnitude"])
buyukler = buyukler[buyukler["Magnitude"] >= 5]

for i, satir in buyukler.iterrows():
    folium.CircleMarker(
        location=[satir["Latitude"], satir["Longitude"]],
        radius=(satir["Magnitude"] - 4) * 4,
        color="darkred" if satir["Magnitude"] >= 6 else "orange",
        fill=True,
        popup=f'{satir["EventDate"]:%d.%m.%Y} - {satir["Location"]} - M{satir["Magnitude"]}'
    ).add_to(harita)

harita.save("deprem_haritasi.html")
print("Harita hazır:", len(buyukler), "deprem")
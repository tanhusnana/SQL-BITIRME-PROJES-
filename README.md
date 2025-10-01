# SQL-BITIRME-PROJES-
## ER Diyagramı
```mermaid
erDiagram
  Musteri  ||--o{ Siparis        : "musteri_id"
  Siparis  ||--o{ Siparis_Detay  : "siparis_id"
  Urun     ||--o{ Siparis_Detay  : "urun_id"
  Kategori ||--o{ Urun           : "kategori_id"
  Satici   ||--o{ Urun           : "satici_id"  ```

Projeyi çok basit düşünerek tasarladım.Kısaca ilişkiler şöyle: bir müşteri birden çok sipariş verebilir, bir siparişin birden çok detayı olur, her detay bir ürüne bakar; ürünler de bir satıcıya ve bir kategoriye bağlıdır. Bu yapı sayesinde join yaparak listeler ve toplamlar kolayca alınabiliyor.Çalışırken birkaç sorunla karşılaştım. Önce “TOP 5” yazmama rağmen 5 kişi yerine 4 kişi geliyordu; meğerse INNER JOIN sadece siparişi olan müşterileri getiriyormuş, yani veri tarafında gerçekten 4 kişi sipariş vermiş. Bunu anlayınca “hepsi görünsün” dediğim yerlerde LEFT JOIN kullanıp siparişi olmayanları da sıfırla listeledim. Bir ara deneme yaparken TRUNCATE TABLE Siparis çalıştırdığım için raporlar boş dönmeye başladı; sebebin bu olduğunu fark edince o satırı kaldırdım. Ayrıca ürün fiyatını güncelleyince geçmiş raporların değiştiğini gördüm; bunun çözümü olarak satış anındaki fiyatı Siparis_Detay.fiyat alanında tutup toplamları adet * fiyat üzerinden hesapladım. Son olarak sorgular uzayınca okunması zor oldu; bu noktada yapay zekadan biraz yardım alarak tablo kısaltmaları (alias) kullandım ve yabancı anahtar kolonlarına basit indeksler ekleyerek hem daha anlaşılır hem de daha hızlı hale getirdim.


CREATE DATABASE BitirmeProjesi_2;



USE BitirmeProjesi_2;


-- 3) Ýliþkilere dikkat ederek Tablolarý oluþtur 
CREATE TABLE Musteri (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(50),
    soyad VARCHAR(50),
    email VARCHAR(100),
    sehir VARCHAR(50),
    kayit_tarihi DATE DEFAULT GETDATE());

CREATE TABLE Satici (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(100),
    adres VARCHAR(MAX));

CREATE TABLE Kategori (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(100));

CREATE TABLE Urun (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(100),
    fiyat DECIMAL(10,2),
    stok INT,
    kategori_id INT,
    satici_id INT,
    FOREIGN KEY (kategori_id) REFERENCES Kategori(id),
    FOREIGN KEY (satici_id) REFERENCES Satici(id));

CREATE TABLE Siparis (
    id INT PRIMARY KEY IDENTITY(1,1),
    musteri_id INT,
    tarih DATE DEFAULT GETDATE(),
    toplam_tutar DECIMAL(10,2),
    odeme_turu VARCHAR(50),
    FOREIGN KEY (musteri_id) REFERENCES Musteri(id));

CREATE TABLE Siparis_Detay (
    id INT PRIMARY KEY IDENTITY(1,1),
    siparis_id INT,
    urun_id INT,
    adet INT,
    fiyat DECIMAL(10,2),
    FOREIGN KEY (siparis_id) REFERENCES Siparis(id),
    FOREIGN KEY (urun_id) REFERENCES Urun(id)
);


-- 4)  (referans tablolar önce)
INSERT INTO Musteri (ad, soyad, email, sehir, kayit_tarihi) VALUES
('Hüsna', 'Caldastan', 'husna@mail.com', 'Ýstanbul', '2024-01-15'),
('Feyza', 'Temiz', 'fft@mail.com', 'Ankara', '2023-02-20'),
('Sude', 'Yaman', 'sude@mail.com', 'Ýzmir', '2022-03-10'),
('Zehra', 'Yenel', 'zehra@mail.com', 'Bursa', '2021-01-25'),
('Þehmus', 'Hazer', 'hazer@mail.com', 'Adýyaman', '2020-07-05');

INSERT INTO Satici (ad, adres) VALUES
('Farmasi', 'Ýstanbul, Merter'),
('BeeBeauty', 'Ankara, Çankaya'),
('Maybelline', 'Ýzmir, Karþýyaka'),
('NYX', 'Kars, Merkez'),
('Flormar', 'Eskiþehir, Topaðacý');

INSERT INTO Kategori (ad) VALUES
('Ruj & Dudak'),
('Yüz Bakým'),
('Göz Makyajý'),
('Pudra & Fondoten'),
('Sabitleyici & Sprey');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Ruj', 25.47, 15, 1, 1),
('Oje', 69.35, 8, 1, 1),
('Kapatýcý', 45.00, 30, 2, 2),
('Aydýnlatýcý', 12.50, 50, 2, 2),
('Göz kalemi', 37.00, 20, 3, 3),
('Eyeliner', 15.23, 40, 3, 3),
('Pudra', 99.99, 25, 4, 4),
('Sabitleyici', 20.81, 35, 5, 5);

INSERT INTO Siparis (musteri_id, tarih, toplam_tutar, odeme_turu) VALUES
(1, '2024-09-01', 25.50, 'Kredi Kartý'),
(2, '2024-09-02', 70.50, 'Kapýda Ödeme'),
(3, '2024-09-03', 51.89, 'Temassýz'),
(1, '2024-09-04', 45.84, 'Havale'),
(4, '2024-09-05', 45.07, 'Kredi Kartý');


INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 25.47),
(1, 4, 1, 12.50),
(2, 4, 1, 12.50),
(2, 7, 1, 99.99),
(2, 8, 2, 20.81),
(3, 5, 1, 37.00),
(4, 8, 1, 20.81),
(5, 3, 1, 45.00);

-- Müþteri bilgisi güncelleme
UPDATE Musteri SET sehir = 'Ýstanbul' WHERE id = 2;

-- Ürün fiyatý güncelleme 
UPDATE Urun SET fiyat = 130.00 WHERE ad = 'Ruj';

-- Sipariþ detayýný silme
DELETE FROM Siparis_Detay WHERE siparis_id = 4 AND urun_id = 8;

-- Tüm sipariþleri temizle
TRUNCATE TABLE Siparis;

--Manuel bir þekilde stok güncelleme
UPDATE Urun SET stok = stok - 3 WHERE ad = 'Ruj';

-- Stok  kontrol etme
SELECT ad, stok FROM Urun WHERE ad = 'Ruj';

SELECT TOP 5 
    m.id, m.ad, m.soyad, 
    COUNT(s.id) AS siparis_sayisi
FROM Musteri m
LEFT JOIN Siparis s 
    ON m.id = s.musteri_id
GROUP BY m.id, m.ad, m.soyad
ORDER BY COUNT(s.id) DESC;   -- veya  DESC



--En çok satýlan urunler 
SELECT 
    u.ad AS urun_adi, 
    SUM(sd.adet) AS toplam_satis
FROM Siparis_Detay sd
JOIN Urun u ON sd.urun_id = u.id --müþterilerin sadece sipariþi olanlarýný getiriyor
GROUP BY u.ad
ORDER BY toplam_satis DESC;

--  Þehirlere göre müþteri sayýsý
SELECT sehir, COUNT(*) AS musteri_sayisi
FROM Musteri
GROUP BY sehir
ORDER BY musteri_sayisi DESC, sehir;

-- Aylara göre sipariþ sayýsý
SELECT
    YEAR(tarih)  AS yil,
    MONTH(tarih) AS ay,
    COUNT(*)     AS siparis_sayisi
FROM Siparis
GROUP BY YEAR(tarih), MONTH(tarih)
ORDER BY yil, ay;

-- Hiç satýlmamýþ ürünler
SELECT u.id, u.ad, u.stok
FROM Urun u
LEFT JOIN Siparis_Detay sd ON sd.urun_id = u.id
WHERE sd.id IS NULL
ORDER BY u.id

--Hiç sipariþ vermemiþ müþteriler
SELECT m.id, m.ad, m.soyad, m.sehir
FROM Musteri m
LEFT JOIN Siparis s ON s.musteri_id = m.id
WHERE s.id IS NULL
ORDER BY m.id;
--Sipariþlerde müþteri bilgisi + ürün bilgisi + satýcý bilgisi.
SELECT
    s.id AS siparis_id,
    s.tarih,
    CONCAT(m.ad, ' ', m.soyad) AS musteri,
    u.ad AS urun,
    sa.ad AS satici,
    sd.adet,
    sd.fiyat,
    (sd.adet * sd.fiyat) AS satir_tutari
FROM Siparis AS s
INNER JOIN Musteri AS m      ON m.id = s.musteri_id
INNER JOIN Siparis_Detay AS sd ON sd.siparis_id = s.id
INNER JOIN Urun AS u         ON u.id = sd.urun_id
INNER JOIN Satici AS sa      ON sa.id = u.satici_id
ORDER BY s.id, u.id;

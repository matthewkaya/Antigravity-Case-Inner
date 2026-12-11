# Antigravity A1 · VEVOR YF-4636 baskı paketi

Bu paket **460 × 360 × 130 mm** olarak listelenen YF-4636 için hazırlanmıştır. Dört taban birleştiğinde **452 × 352 mm** yer kaplar ve dış köşe yarıçapı **20 mm** olur. Tabanın en dar yerini sünger çıkarıldıktan sonra ölç. Plastik parçalar, elektronikler ve kapak ilk montajda fiziksel olarak kontrol edilmeli.

## Altı baskı parçası

| Dosya | Ölçü (mm) | İşlev |
|---|---:|---|
| `01-arka-sol.stl` | 206 × 181 × 33,1 | Sol drone desteğinin tabanı, yedek pil ve aksesuarlar |
| `02-arka-sag-ugreen.stl` | 245 × 181 × 33,1 | Sağ drone desteğinin tabanı, UGREEN powerbank, yedek pil ve kablo kanalı |
| `03-on-sol-gozluk-grip.stl` | 183,5 × 170 × 23,2 | Vision gözlük ve Grip kumanda |
| `04-on-sag-hub-kumanda.stl` | 267,5 × 170 × 22,2 | Üç pilli hub, iki çubuklu kumanda ve Vision pili |
| `05-kapak-sol.stl` | 174 × 148 × 3,6 | 01'in üzerine oturan sol drone desteği |
| `06-kapak-sag.stl` | 168 × 148 × 3,6 | 02'nin üzerine oturan sağ drone desteği |

## Snapmaker Luban

STL'leri %100 ölçekte içe aktar. Geniş, düz yüzleri tablaya bakacak şekilde yerleştir. PLA ile ilk dilimleme için **0,24 mm katman, 1,2 mm duvar, %15 dolgu, destek kapalı ve dış brim** kullan. Nozul ve tabla sıcaklığını filament makarasının aralığına göre seç. G-code önizlemesinde her parçanın tabana oturduğunu ve brim'in baskı alanına sığdığını kontrol et.

`01`–`04` için dört ayrı tabla işi planla. `05` ve `06`yı aynı tablaya koymak için her ikisinin de **148 mm** kenarını tabla genişliğine hizala ve aralarında yaklaşık **10 mm** bırak. Brim dahil önizleme sığıyorsa toplam **5 tabla işi** yeterli. Kapaklar ayrı basılırsa toplam **6 tabla işi** olur.

`04` ön sağ tepsisini basmadan önce hub'ı taşıma konumunda ölç. Önde iki, arkada bir pil ve kablo takılıyken yaklaşık **138 × 117 mm** taban alanı ve **115 mm** net yükseklik ayrılmıştır. USB-C tarafında tepsi ağzı açıktır. Ölçü değişikliği gerekiyorsa `a1-ince-kutu.scad` dosyasındaki `hub_inner` ve `hub_cable_opening` değerleri düzenlenebilir. `part` değerleri `1`–`6` ile STL, `7` ile montaj ve `8` ile patlatılmış görünüm seçilir.

## Montaj ve kablolar

1. Menteşeler arkada kalacak şekilde, `01` ve `02` arkaya, `03` ve `04` öne yerleşir. `montaj.png` parçaların konumunu gösterir.
2. `05` ve `06`yı yerlerine oturt. Dört M3 × 8 mm havşa başlı vida ve dört M3 ısı ile gömülen insert gerekir. Mevcut insert yuvası **4,5 mm çapında ve 5,5 mm derinliğindedir**. Drone'un gövdesini ince EVA pedlerle destekle ve lenslerle koruyucu halkalara sert plastik baskısı gelmediğini kontrol et.
3. UGREEN PB721'i ekranı üstte ve portlu kısa yüzü öne bakacak şekilde `02`ye koy. Portların önünde fiş ve kablo dönüşü için **30 mm** cep var. Kabloları tabandaki açık kanaldan geçir ve kablo rotalarını kayışlarla sabitle.
4. Powerbank'in **USB-C1** portunu hub'a, **USB-C2** portunu Vision piline ayır. **USB-A → USB-C** kablosuyla bir kumandayı şarj et, sonra diğerine geç. Powerbank'i doldururken **C1** girişini kullan. Şarj ederken kutunun kapağını açık tut.

- [VEVOR YF-4636](https://www.vevor.ca/waterproof-hard-case-c_11853/vevor-ip67-waterproof-hard-case-15-17-hard-carrying-case-customizable-foam-p_010130117157)
- [UGREEN Nexode PB721](https://us.ugreen.com/products/ugreen-nexode-power-bank-20000mah-130w)

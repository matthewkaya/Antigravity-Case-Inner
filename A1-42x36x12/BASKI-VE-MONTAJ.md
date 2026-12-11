# Antigravity A1 · 42 × 36 × 12 cm modüler baskılar

AliExpress 1005012086329875 numaralı çantanın 42 × 36 × 12 cm varyantı için nominal iç sınır **385 × 310 × 107 mm**. Kalıp, çantanın tabanına ayrı ayrı yerleşen PLA parçalarından oluşuyor. Gözlük, kumandalar ve piller ince EVA ile yastıklanıyor ve 15 mm dokuma cırtla tutuluyor. Böylece her yuva tek başına taşınıp ayarlanabiliyor. Ölçülerin kaynağı ve varsayımlar [ölçü notlarında](OLCU-KAYNAKLARI.md).

## Baskı sırası

`01-vision-pili.stl` Snapmaker 2.0 A350 için Luban'da hızlı PLA ayarıyla başlatılan ilk kullanım parçası. Dilimleyici **53 dk ve 8,8 g** gösterdi. Profilde 0,24 mm katman, 60 mm/s, 205 °C nozul, 70 °C tabla, brim ve desteksiz baskı seçiliydi.

| STL | Adet | Kullanım |
| --- | --- | --- |
| 01 Vision pili | 1 | 87,3 × 45,7 × 34,5 mm pil, iki ucu açık. Cırtı düz geçir ve bağlantı ucunu açık bırak. |
| 02 Drone destekleri | 2 | İki düz PLA taşıyıcı aynı STL'de. Üstlerine 1 mm EVA yerleştir. Yerlerini çantada kaydırarak rijit taşıma yüzeylerine denk getir. Lensler, pervaneler ve ince koruyucu teller etrafında boşluk bırak. |
| 03 Vision gözlük | 1 | Katlı gözlüğü yastıkla ve cırtı sağlam dış kabuktan geçir. Lense ve antenlere temas etme. |
| 04 Grip | 1 | Dar yüzü üzerinde taşınır. Destek ve cırt, tetiğe veya çubuklara yük bindirmeyecek konuma kaydırılır. |
| 05 İki çubuklu kumanda | 1 | Köprü kullanılacaksa kumandanın çubuklarını çıkar ve tepsiye koy. Kumandanın kayışı düz kapanmalı. |
| 06 UGREEN PB721 | 1 | Kısa yüzdeki C1, C2 ve USB-A serbest. Kısa uç için 20 mm boşluk ancak fiş denemesinden sonra kesinleşir. Ekran yüzü yukarı bakar. |
| 07 Hub 2 + 1 | 1 | Tahmini 137 × 60 mm yüklü üstten ölçüye göre açık yuva. Alt sıradaki USB-C portuna iki uçtan da erişilir. Üç pil takılı yükseklik ayrıca doğrulanır. |
| 08 Yedek piller | 1 | İki ayrı uçuş pili aynı baskı parçasında. Her pil kendi cırtıyla tutulur. A düzeninde 01 ve 10 yerine köprünün üstüne konabilen isteğe bağlı düzen. |
| 09 Kumanda üstü köprü | 1 | Ayakları kumandanın iki yanındaki tabana iner. STL baskı yönüne çevrilmiştir. Kurulumda ayaklar aşağıya bakar. Yük, kumandanın düğmelerine ya da üstüne binmemeli. |
| 10 Aksesuar tepsisi | 1 | 80 × 34 mm iç alan. Birkaç yedek pervane, tornavida, sökülen çubuklar ve sarılmış ip için. Üstü 15 mm cırtla tutulur. |
| 11 Dörtlü kablo tarağı | 1 | Dört kablo için 4,8 mm açık oluk. Fiş gövdeleri ve kablo dönüşleri modüllerin açık kısa uçlarında kalır. |

Pakette **11 STL ve 12 basılı parça** var. Aynı tablaya uygun aralıkla yerleştirilerek birleştirilebilirler. Köprüyü düşük hızda ve en az dört duvarla bas. Modülleri STL'deki yönlerinde dilimle. Cırtın altından geçtiği yerlerde yapışkan bant kullanma. Yedek pil terminalleri için mevcut koruyucu kapakları kullan.

## Çantadaki yerleşimler

OpenSCAD'de `part = 12` A düzenini, `part = 13` B düzenini açar. STL'ler tek tek `part = 1` ile `part = 11` arasından üretilebilir.

- **A düzeni.** Drone, Vision gözlük, Grip ve iki çubuklu kumanda tabanda. Çubuklar sökülünce Vision pili ve aksesuar tepsisi kumandanın üstündeki köprüye gelir. Köprünün üzerinde ince ped ve kayış kullanıldığında kapak payı yaklaşık 3 mm. İsteğe bağlı iki yedek pil, Vision pili ve alet tepsisinin alanını kullanır. Hub ve powerbank için A düzeninde yer bulunamadı.
- **B düzeni.** Drone, Vision gözlük, Grip, 2 + 1 pil takılı hub ve UGREEN tabanda. İki çubuklu kumanda ve köprü için B düzeninde yer bulunamadı.

İki düzen nominal dikdörtgen taban ve üretici ölçüleriyle modellendi. Seçili çantada tüm ekipmanın birlikte taşınabildiği bir düzen henüz doğrulanmadı. Koruyucuların nominal uzunluk payı iki uçta **1,1 mm**. Çanta tabanındaki gerçek iç kavis, daralma ve kapak çıkıntıları ölçülmedi. Parçaları sabitlemeden önce boş çantayı bastırmadan kapatıp açık uçlarda fişle birlikte yerleşimi kontrol et.

## USB-C kabloları

Kablolar yuvaların açık uçlarından ve cihazlara yük bindirmeyen taban boşluklarından ilerler. Açık dört kanallı tarak kabloları bir arada tutar. Hub'ın USB-C portu dar yüzün alt bölümünde. UGREEN'in aynı kısa yüzde **USB-C1 giriş/çıkış, USB-C2 çıkış ve USB-A çıkış** portları var. Hub, Grip, iki çubuklu kumanda ve Vision pili için dört kablo ayrılabilir. Powerbank üç cihazı bir seferde besleyebilir.

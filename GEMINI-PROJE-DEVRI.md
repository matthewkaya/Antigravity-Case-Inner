# Antigravity A1 çanta içi kalıp · Gemini için proje devri

11 Aralık 2026 itibarıyla amaç, koruyucuları ve lens kapağı takılı katlanmış A1’i, gözlüğü, **iki kumandayı** ve tüm şarj ekipmanını tek, ince bir sert çantada taşımak. Kullanıcı ikinci kumandayı sipariş ettiğini ve çantanın siparişini verdiğini belirtti. İkinci kumanda üretici ölçüsüyle modellendi. Çantanın fiziksel teslimi ve tüm setin kapak kapalı provası henüz doğrulanmadı.

**Güncel tasarım kapak cepli düzendir.** Alt modüllerin bir bölümü için baskı dosyaları mevcut. Kapak panelinin bağlantıları, ceplerin gerçek kalınlıkları ve Vision pili rafının yük taşıyan ayakları fiziksel doğrulama bekliyor. Depodaki 11 STL’nin tamamını basmak, son tasarımı tek başına tamamlamaz.

![Güncel taban ve kapak yerleşimi](work/a1-ali-42x36x12/kapak-cepli.png)

## Kullanıcının öncelikleri

- Pervane koruyucuları her taşımadan önce sökülmeden drone yerine konabilmeli. Kamera lenslerine, ince koruyucu tellere ve kumanda çubuklarına yük binmemeli.
- Grip ile iki çubuklu kumanda aynı seyahatte taşınacak. Hub’da ön yüzde iki, arka yüzde bir pil takılı kalacak. Ek iki uçuş pili için de yer isteniyor.
- Gözlük pili, yedek pervaneler, tornavida, ip ve küçük aksesuarlar ayrı tutulacak. UGREEN çantadan çıkarılmadan erişilebilir olmalı.
- Yazıcı Snapmaker 2.0 A350, malzeme PLA, dilimleyici Snapmaker Luban. Kullanıcı gereksiz prova baskılarını azaltmak istiyor.

## Çanta ve ekipman ölçüleri

Tüm ölçüler mm. Cihaz dış ölçüsü, baskı parçasının dış ölçüsünden farklı olabilir. Yönler çantaya yerleştirme sırasında değişebilir.

| Öğe | Ölçü | Dayanak ve tasarıma etkisi |
|---|---|---|
| AliExpress 1005012086329875, 42 × 36 × 12 cm varyantı | Dış 420 × 360 × 120, iç 385 × 310 × 107 | Satıcının varyant çizimi. Taban daralması, radyüsler, menteşeler, kapak kaburgaları ve sünger ayrı ölçülmedi. |
| Katlı A1, tam koruyucular ve lens kapağı | 382,8 × 167,3 × 87,5 | Üretici. İki yuvarlak koruyucu grubunun arasında gövde var. 87,5 tüm cihazın yüksekliği, tek koruyucunun yüksekliği ayrıca gerekli. |
| Vision gözlük | 174 × 106 × 92 | Üretici, antenler katlı. |
| Grip hareket kumandası | 143 × 45 × 72,5 | Üretici. Dar yüzü tabana gelecek şekilde sağ kenarda. |
| İki çubuklu kumanda | 152 × 117 × 64,5, çubuklar sökülünce yükseklik 56,5 | Üretici. Kapak düzeni çubukların çıkarıldığını varsayıyor. |
| Hub | Boş 133,3 × 36,8 × 93; üç pille taban yaklaşık 137 × 60 | Boş ölçü üreticiden, yüklü taban cetvelli fotoğraftan. Üç pilli yükseklik bilinmiyor. CAD’de kullanılan 93 mm geçici değer. USB-C dar uçta, tabana yakın. |
| Uçuş pili | Her biri 89,6 × 50,8 × 27,2 | Üretici. Hub’daki üç pilin dışında iki yedek için sağ kapakta ayrı cepler var. |
| UGREEN PB721, 20.000 mAh | 131 × 54 × 50,8 | Üretici. Üç port aynı kısa yüzde. |
| Vision pili | 87,3 × 45,7 × 34,5 | Üretici gövde ölçüsü. Kullanıcı fotoğrafı askı halkasının basılan yuvanın açık ucundan taştığını gösteriyor. Askı halkası ve USB-C **aynı uçta**. |
| Küçük aksesuarlar | 38 × 84 × 12 ayrıldı | Tasarım bütçesi. Tüm aksesuarların birlikte ölçülmüş dış zarfı henüz yok. |

[Çanta ilanı](https://www.aliexpress.com/item/1005012086329875.html) · [Koruyuculu A1 üretici ölçüsü, PDF s. 81](https://static.antigravity.tech/assets/f7595c3746aa34ff80718aca4c2d9fde/Antigravity_FollowMe_User%20Manual_EN_V1.0.pdf#page=81) · [Vision pili, port ve askı çizimi, PDF s. 13](https://static.antigravity.tech/assets/d1d79257292b869f719111e2b3069264/Antigravity_A1_User%20Manual_EN_V2.0_20261106.pdf#page=13) · [Diğer ürün belgeleri ve ölçü kaynakları](work/a1-ali-42x36x12/final/OLCU-KAYNAKLARI.md)

## Güncel yerleşim ve kullanım

**Taban.** Sap kullanıcıya, menteşe arkaya bakar. Drone uzun ekseni menteşeye paralel olarak arkaya yerleşir. 02 numaralı iki ayrı taban desteğinin EVA yüzü yukarı gelir. İşaretlenen konumlar deneme noktalarıdır. Gerçek rijit temas yüzeyleri kontrol edilmeden yapıştırılmaz. Önde solda üç pilli hub, onun arkasında UGREEN, ön ortada Vision gözlük, sağ kenarda Grip yer alır.

**Vision pili rafı.** 01 numaralı yuva UGREEN üzerindeki ayrı rafa oturur. Rafın yükü çanta tabanına aktarılmalı, UGREEN ekranı serbest kalmalı. Pilin askı halkası ve USB-C çantanın orta boşluğuna bakar. İkisi birlikte takılıyken kullanılmak üzere aynı uçta 30 mm rezerv çizildi. Bu rezerv, kullanıcının toka ve kablosunun ölçülmüş boyu değildir. 15 mm cırt kayış yuvanın ortasındaki iki dar yarıktan geçirilir.

**Kapak.** Sol kapak cebinde iki çubuklu kumanda, sağda iki yedek pil ve alet cebi bulunur. Krokinin sağ paneli, kapak kapalıyken ceplerin tabandaki izdüşümüdür. Yükü taşıyan kapak panelinin bağlantıları, fermuar/toka çıkıntıları ve gerçek cihazlarla menteşenin kapanma hareketi henüz çözülmesi gereken mekanik ayrıntılardır.

**Şarj.** UGREEN USB-C1 giriş/çıkış, USB-C2 çıkış, USB-A çıkış. C1 hub’a, C2 Vision piline, USB-A bir kumandaya ayrılabilir. Dört hedef cihaz için üç port bulunduğundan iki kumanda sırayla bağlanır. Powerbank kendi şarjını C1 üzerinden alır. Kapaktaki kumandanın kablosu için menteşe hareket payı gerekir. Taban altı kanal güzergâhı ve fiş dönüşleri kesinleşmedi. Tasarım çanta açıkken şarjı öngörüyor.

## Kapanma hesabı ve fiziksel doğrulama

| Kontrol | Hesap | Sonuç |
|---|---|---|
| Drone’un iki ucundaki nominal pay | (385 − 382,8) / 2 | Her uçta yalnızca **1,1 mm**. Önce kalıpsız, koruyucu ve lens kapağı takılı deneme gerekli. |
| Sol koruyucunun izin verilen üst kotu | 107 − 2 arka astar − 56,5 kumanda − 1 cep yüzü − 2 serbest boşluk | **45,5 mm**, çıplak çanta tabanından ölçülür ve drone altındaki ped dahildir. |
| Sağ koruyucunun izin verilen üst kotu | 107 − 2 − 27,2 yedek pil − 1 − 2 | **74,8 mm**. |
| Hub’ın üç pille azami yüksekliği | 107 − 3 alt destek − 2 kapak payı | **102 mm**. Takılı fiş ayrıca kontrol edilmeli. |

Bu eşikler gerçek ölçüm değildir. Örneğin kapak paneli veya dolu cep öngörülenden 3 mm fazla yer kaplarsa sol sınır 42,5 mm’ye iner. Daha eski raf taslağında da 42,5 mm görülür, ancak o taslak 3 mm sert raf ve farklı bir katman hesabı kullanıyordu. OpenSCAD kontrolleri verilen sayılarla eşitsizlikleri doğrular; cihaz teması, sarkma, taşıma sırasında tutuş ve kapak dönüşü için fiziksel prova gerekir.

## Baskılar ve üretim durumu

| STL | İşlev | Güncel durum |
|---|---|---|
| 01 | Vision pili yuvası | Basıldı. Pilin yuvadaki fiziksel fotoğrafları görüldü. Luban tahmini 53 dk, 8,8 g PLA. |
| 02 | İki drone desteği | İki parça tek STL’de. Luban hızlı profil tahmini toplam 36 dk, 6,2 g. Baskının tamamlandığı ayrıca teyit edilmedi. |
| 03 / 04 | Gözlük / Grip yuvası | Taban düzeni için aday. Gerçek köşeler ve pedlerle oturma kontrol edilecek. |
| 05 | İki çubuklu kumanda taban yuvası | Önceki iki kumandalı düzene ait. Güncel tasarımda kumanda kapak cebinde. |
| 06 / 07 | UGREEN / 2+1 pilli hub yuvası | Açık kısa uçlar fiş erişimi sağlar. Kablo ve üç pilli hub ile prova bekliyor. |
| 08 | İki ek uçuş pili yuvası | Eski sert raf alternatifi. Güncel düzen sağ kapakta iki ayrı cep kullanır. |
| 09 | Kumanda üstü sert köprü | Önceki A düzenine ait. Güncel kapak tasarımında basılması gerekmiyor. |
| 10 / 11 | Aksesuar tepsisi / dört kanallı kablo tarağı | Önceki modüler setin parçaları. Kapak cebinin yerine tepsi kullanımı ve kablo tarağının yeri ayrıca doğrulanmalı. |

İlk baskı Snapmaker 2.0 A350’ye Wi-Fi ile Luban’dan gönderildi. Kullanılan hızlı PLA profili 0,24 mm katman, 60 mm/s, 205 °C nozul, 70 °C tabla, brim ve desteksiz baskıydı. Süre ve gramaj değerleri dilimleyici tahminleridir. Modüler sette 11 STL, 02’nin iki gövdesiyle toplam 12 fiziksel parça bulunur. Önceki dışa aktarmada STL’ler kapalı hacim ve yazıcı tablasına sığma açısından kontrol edildi. Üretim doğrulaması için tek başına bu kontrol yeterli değildir.

## Tasarımın geçmişi ve repo haritası

1. İlk eskizler ve geniş kasa baskı denemeleri [yerleşim karşılaştırmasında](work/a1-canta-yerlesimleri.html), [ilk Snapmaker paketinde](work/a1-snapmaker/) ve [arşivde](oldworks/) bulunuyor. [VEVOR YF-4636 çalışması](work/a1-vevor-yf-4636/) 460 × 360 × 130 mm iç hacme göre üretildi. Sonradan daha ince AliExpress kasası seçildi.
2. [İlk AliExpress çalışması](work/a1-ali-42x36x12/OLCU-VE-YERLESIM.md) ekipmanları dikdörtgen hacimlerle karşılaştırdı. [Fotoğraflı çalışma](work/a1-ali-42x36x12/FOTOGRAF-OLCULERI.md) iki yuvarlak koruyucunun dış hatlarını ve üç pilli hub’ın daha dar tabanını modele aldı.
3. [Modüler STL paketi](A1-42x36x12/) ve [ZIP](a1-42x36x12-baski-paketi.zip) önceki A/B düzenlerini içerir. A iki kumandayı, B ise hub ve powerbank’i önceliklendirdi. Kullanıcı bütün ekipmanı birlikte taşımak istediğini netleştirdi. Kök ZIP ve adı `final` olan alt klasör bu eski paketleme aşamasına aittir.
4. [İlk tek çanta taslağı](work/a1-ali-42x36x12/tek-canta-yerlesimi.scad) üst taşıyıcıları sert raf olarak denedi. Eski görsellerde veya CAD’de askı halkası ve fiş iki farklı uca işlenmiş olabilir. Güncel tasarım ikisini aynı uçta toplar.
5. **Devam edilecek dosyalar:** [kapak-cepli.scad](work/a1-ali-42x36x12/kapak-cepli.scad), [ölçekli yerleşim görseli](work/a1-ali-42x36x12/kapak-cepli.png) ve [montaj notları](work/a1-ali-42x36x12/KAPAK-CEPLI-MONTAJ.md). Modelde `explode = 0` kapalı konumu, pozitif değer ise kapak ceplerini yükseltilmiş olarak gösterir. Modeldeki kutular ayrılan cihaz hacimleridir.

## Gemini ile görüşmeye başlangıç

> Bu projede 42 × 36 × 12 cm dış ölçülü çanta ve koruyucular takılı A1 sabit kalsın. İki kumanda, gözlük, Vision pili, üç pil takılı hub, UGREEN, iki ek pil ve aksesuarların hepsini aynı çantada taşımak istiyorum. Önce kapak cepli yerleşimin kapanma hesabını ve montaj yapılabilirliğini incele. Özellikle sol koruyucunun üzerindeki kumandayı, Vision pili rafının ayaklarını, aynı uçtaki askı ve USB-C’yi, cep sarkmasını ve dört cihaza giden kabloları değerlendir. Önerdiğin her değişiklikte kazanılan veya kaybedilen milimetreyi belirt. Fiziksel ölçü gerektiren yerleri ayrı göster. Var olan 01 baskısını mümkünse koru.

Çanta geldiğinde en değerli veriler tabanın en dar iç eni ve boyu, köşelerde kullanılabilir alan, kapanmış kapağın yerel net yüksekliği, destek üzerindeki iki koruyucunun üst kotları ve üç pilli hub’ın fiş takılı dış ölçüleridir. Bu bilgilerle raf, kapak bağlantısı ve kablo kanalları üretilebilir parçalara dönüştürülebilir.

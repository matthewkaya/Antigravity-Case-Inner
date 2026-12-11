# A1 · 42 × 36 × 12 cm çanta

Fotoğraflara göre güncellenen ölçüler ve yerleşimler [FOTOGRAF-OLCULERI.md](FOTOGRAF-OLCULERI.md) dosyasında. Bu sayfa ilk, dikdörtgen ölçü zarfı taslağını açıklıyor.

AliExpress ürün numarası 1005012086329875. Seçilen varyant `42x36x12cm`. Satıcının görselindeki iç ölçü **385 × 310 × 107 mm**. Plastik tabanın en dar yeri, iç köşe yarıçapları ve kapak kapalıyken süngerle birlikte kalan yükseklik henüz ölçülmedi.

## Tasarım durumu

`yerlesim.scad`, ekipmanın dış ölçülerini ve çanta sınırını karşılaştıran düzenlenebilir bir ön tasarımdır. Yerleşimdeki kutular cihazların ölçü zarflarıdır. Montaj yüzeyleri henüz oluşturulmadı. `yerlesim.png` aynı yerleşimi üstten gösterir.

| Ekipman | Yerleşim ve ölçü durumu |
|---|---|
| Koruyuculu A1, lens kapağı takılı | **382,8 × 167,3 × 87,5 mm**. Kavisler ve kasa duvarının daralması hariç uzunlamasına **1,1 mm/uç** kalıyor. Uçlara sert çerçeve ve ped eklemeye yetecek pay yok. Gerçek kontur uyarsa sağlam gövde temaslarına alçak, ayrı EVA destekler yerleştir. Lensler ve halkalar çevresinde boşluk bırak. |
| Vision gözlük | **174 × 106 × 92 mm**. Antenler katlı, lens tarafı korunacak. 107 mm iç yüksekliğe göre üst ve alt destekler toplamda en çok 15 mm kullanabilir. Çizimde 2 mm alt destek ve 5 mm kapak pedi varsayılmıştır. |
| İki çubuklu kumanda | **152 × 117 × 64,5 mm**. Ön şeritte gözlükle yan yana. USB-C fişi için yan duvarda açık pencere veya üstten kablo güzergâhı gerekir. |
| Grip kumanda | **143 × 45 × 72,5 mm**. Ön şeridin nominal derinliği **142,7 mm** ve gözlük, kumanda ile powerbank takılıyken doğrulanmış yer yok. İlk bakılacak bölge drone gövdesi yanındaki gerçek boşluk. |
| UGREEN PB721 | **131 × 54 × 50,8 mm**. Ön şeritte yan yatırılarak gövde gösterildi. Portlar öne bakıyor. Gövdenin ötesinde, nominal çanta duvarına kadar **7,5 mm** kalıyor. Düz fiş ve kablo dönüşü için ayrılan **30 mm**, kasayı **22,5 mm** aşıyor. C1 hem giriş hem çıkış; C2 ve USB-A çıkış. Düşük profilli fiş ancak fiziksel ölçümle modele alınabilir. |
| Üç pilli hub | Boş gövde **133,3 × 36,8 × 93 mm**. Önceki tasarımın **138 × 117 × 115 mm** bütçesi bu çantaya aktarılamaz. Üç pil ve fiş takılıyken gerçek ölçüler ve devrilmeden taşınabileceği yön gerekli. |
| Vision pili | Yuva ve fiş alanı için fiziksel ölçü gerekli. Kaynakta yaklaşık hacmi ayrı gösterildi. |
| İki isteğe bağlı yedek uçuş pili | Her pil **89,6 × 50,8 × 27,2 mm**. Her pil için kayışlı ayrı tutuş hedeflenir. Üst üste iki pil gövdesi toplamda **54,4 mm**; araya konacak ayırıcı ve çıkarma mesafesi ayrıca gerekir. |
| Yedek pervaneler, ip ve tornavida | İnce kapak cebi aday. Cep yerini çizmeden önce gözlük ve drone üstündeki boşluk ölçülmeli. Çizilen poşet alanı yaklaşık. |

## Tam kalıp için gereken ölçüler

1. Katlı A1, koruyucular ve lens kapağı takılı hâlde cetvelle birlikte tam üstten ve mümkünse yandan fotoğraflanmalı. Üst görüntüde halkaların arasındaki boşluğu, yanda da altta kullanılabilecek yüksekliği kontrol et.
2. Hub'ı iki ön ve bir arka pil takılı hâlde ölç. USB-C fişini tak ve taşımak istediğin yönde üç dış ölçüyü al. Vision pilini ve kullanacağın powerbank fişlerinin takılıyken port yüzünden ne kadar çıktığını ölç.
3. Çanta varsa süngeri çıkarıp tabanın en dar boyunu ve enini ölç. Kapak temaslarını düşük sıkıştırmalı bir işaretleyiciyle kontrol et. Koruyuculu drone'u önce **kalıpsız ve baskı uygulamadan** içine yerleştirerek kapağın kapanmasını dene.

Küçük kasada kalın bir ortak taban yerine üç bölge düşünülüyor: alçak drone destekleri, ayrılabilir gözlük/kumanda tutucuları ve yan taraftan erişilen şarj bölümü. Ölçüler gelene kadar bu bölümler ön yerleşim olarak kalır. Önceki 452 × 352 mm set bu çantanın içine yerleşmez.

## Kaynaklar

- [AliExpress çanta ve satıcının iç ölçü çizimi](https://www.aliexpress.com/item/1005012086329875.html)
- [Antigravity Follow Me kılavuzu, koruyuculu drone](https://static.antigravity.tech/assets/f7595c3746aa34ff80718aca4c2d9fde/Antigravity_FollowMe_User%20Manual_EN_V1.0.pdf#page=81)
- [Antigravity A1 özellikleri](https://www.antigravity.tech/us/drone/antigravity-a1/specs)
- [Antigravity çift çubuklu kumanda](https://www.antigravity.tech/ca/accessories/a1-remote-controller/buy)
- [Antigravity hub](https://www.antigravity.tech/us/accessories/a1-charging-hub/buy)
- [UGREEN PB721](https://us.ugreen.com/products/ugreen-nexode-power-bank-20000mah-130w)

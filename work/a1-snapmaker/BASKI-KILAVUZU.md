# Antigravity A1 için ince kutu kalıbı

Bu ön tasarım VEVOR YF-4636 kutusunun **460 × 360 × 130 mm** olarak listelenen iç ölçülerini ve UGREEN Nexode 130 W **PB721 / 35524** powerbank’i kullanır. Kalıbın dış planı **452 × 352 mm** ve dış köşe yarıçapı 20 mm’dir. Kutu tabanındaki daralma ve köşeler, drone’un alt temas noktaları ve üç pil takılı hub’ın dış ölçüleri fiziksel olarak doğrulanmalıdır.

## Baskı sayısı

Tam set **6 parça**. Prova ile **7 parça**. İki kapağı 90° döndürerek 148 mm’lik kenarlarını tabla genişliği boyunca yan yana koyarsan arada 7 mm boşlukla **303 mm** yer kaplarlar. Brim payı da sığıyorsa tam seti **5 tabla işinde** basabilirsin. Prova ayrı bir iş.

| STL | Adet | Dış ölçü, mm | İşlev |
|---|---:|---|---|
| `00-prova-pil-ve-usb.stl` | 1, prova | 280 × 121 × 18,2 | Yedek pil, powerbank’in port yüzü, fiş payı ve hub sınırı |
| `01-arka-sol.stl` | 1 | 206 × 181 × 33,1 | Sol destek tabanı, yedek pil ve aksesuar yuvası |
| `02-arka-sag-ugreen.stl` | 1 | 245 × 181 × 33,1 | Sağ destek tabanı, UGREEN, yedek pil ve kablo çıkışı |
| `03-on-sol-gozluk-grip.stl` | 1 | 183,5 × 170 × 23,2 | Vision gözlük ve Grip kumanda |
| `04-on-sag-hub-kumanda.stl` | 1 | 267,5 × 170 × 22,2 | İki çubuklu kumanda, Vision pili ve üç pilli hub |
| `05-kapak-sol.stl` | 1 | 174 × 148 × 3,6 | Sol destek kapağı |
| `06-kapak-sag.stl` | 1 | 168 × 148 × 3,6 | Sağ destek kapağı |

## Prova ve montaj

1. `00` dosyasını önce bas. Powerbank’in yalnızca portlu ucunu kısa kanala yerleştir. Üç kabloyu takıp fiş gövdelerinin birbirine değmeden girdiğini kontrol et. Bir uçuş pilinin test yuvasına oturduğunu doğrula.
2. Hub’ı iki ön ve bir arka pil takılı hâlde çerçeveyle karşılaştır. Hub yuvası yaklaşık **138 × 117 mm** ve sağdaki fiş tarafı açıktır. Fiş takılıyken, taşıma yönündeki toplam kalınlığı **yaklaşık 115 mm** bütçeye göre ölç. Ölçüler değişirse kaynak modelde `hub_inner` ve `hub_cable_opening` değerlerini düzenle. Hub yuvasının yerleşimde ayırdığı alan sınırlı olduğu için daha geniş bir bölme diğer yuvaların yeniden yerleştirilmesini gerektirebilir.
3. Dört tabanı, kapak menteşesinden karşı kenara bakarken arka sırada **01–02**, ön sırada **03–04** şeklinde yerleştir. 05, 01’in üzerine ve 06, 02’nin üzerine oturur. `montaj.png` destek kapaklarını havada gösterir.
4. Kapakları tutturmak için dört **M3 × 8 mm havşa başlı vida** ve dört **M3 ısı ile gömülen dişli insert** kullan. Taslak insert yuvası 4,5 mm çapında ve 5,5 mm derinliğinde. Kullandığın insert farklıysa bu iki değeri değiştir. Kutuda kalıbın kaymasını ince, sökülebilir sabitleme şeritleri ve gerekirse yanlarda EVA ile önle.
5. Drone’un koruyucularını ve lens kapağını takıp kollarını katla. Kapaklardaki kısa işaretleri başlangıç noktası olarak kullan ve EVA pedleri sağlam gövde temaslarına göre yerleştir. Ortadaki lens boşluğunu kontrol et. Drone’un, koruyucu halkaların ve lenslerin üzerinde sert plastik teması bırakma. Kapağı kuvvet uygulamadan kapatıp ilk oturuşu kontrol et.
6. UGREEN’i ekranı üstte, üç portun bulunduğu kısa yüzü **ön sıraya doğru** bakacak şekilde yerleştir. Önünde **30 mm** açık fiş cebi var. Yassı kayışları taban yuvalarından geçirerek powerbank’i ve gerekiyorsa diğer cihazları tuttur. Kabloları arka tabanlardaki açık kanala al ve cihaz uçlarında yeterli gevşeklik bırak.

## Güç bağlantıları

- **USB-C1** porta hub’ın USB-C kablosunu bağla. Powerbank’i şarj etmek için hub kablosunu çıkar ve aynı **C1** porta harici şarj cihazını bağla. Giriş en çok **65 W**. Hub’ın alacağı güç iki cihazın ortak PD profiline ve aynı anda kullanılan portlara bağlıdır.
- **USB-C2** Vision gözlüğün ayrı piline ayrılabilir. **USB-A** portu bir **USB-A → USB-C** kabloyla kumandalardan birini besleyebilir. İki kumanda için ayrı kablo rotası var. Powerbank’te **üç çıkış** bulunduğu için iki kumandadan biri sırayla bağlanır.
- Şarj sırasında kutuyu aç ve hava akışını sağla. Üretici hub’ın arka koruma kapağını taşıma için öngörüyor. İki ayrı uçuş pili yuvasının yanı sıra aksesuar tepsisinde koruma kapağını koyacak yer var.

## Luban ve kaynak model

STL dosyalarını Snapmaker Luban’da **3D Printing** ekranına **mm ve %100 ölçekle** al. Parçaları tabanları tablaya bakacak şekilde yerleştir. PETG için başlangıç olarak **0,24 mm katman**, **3 duvar** ve **%20 dolgu** kullan. Modelin açıklıkları üstten erişilebilir ve tasarım düz taban üzerine desteksiz baskıya yöneliktir. Brim ve baskı alanını dilimleyicide kontrol et.

`a1-ince-kutu.scad` OpenSCAD kaynak modelidir. `part` değeri **0–6** arasında doğrudan STL’ye aktarılabilir. **7** montaj, **8** patlatılmış montaj görünümüdür. STL’lerin yedi tanesi de kapalı ve tek parça ağ olarak kontrol edildi. Fiziksel baskı, kutuya oturuş ve cihazlarla kapak testi yapılmadı.

## Üretici kaynakları

- [VEVOR YF-4636 kutu ölçüleri](https://www.vevor.ca/waterproof-hard-case-c_11853/vevor-ip67-waterproof-hard-case-15-17-hard-carrying-case-customizable-foam-p_010130117157)
- [UGREEN PB721 portları ve ölçüleri](https://us.ugreen.com/products/ugreen-nexode-power-bank-20000mah-130w)
- [Antigravity A1 hub kılavuzu](https://static.antigravity.tech/assets/49d870023e0bc0ec3ff3451ed3471cc4/Battery_Charging_Hub_Product_Information_V1.0.pdf)
- [Snapmaker Luban’da STL içe aktarma](https://wiki.snapmaker.com/en/Snapmaker_Luban/manual/luban_qsg_for_3in1)

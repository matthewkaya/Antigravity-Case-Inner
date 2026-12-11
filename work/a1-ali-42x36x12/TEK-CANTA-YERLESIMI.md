# 42 × 36 × 12 cm çantada tüm ekipman

`tek-canta-yerlesimi.scad`, satıcının verdiği 385 × 310 × 107 mm nominal iç hacimde tüm ekipman için iki katlı yerleşimi gösterir. `explode = 0` kapalı konumu, `explode = 30` üst taşıyıcılar yükseltilmiş görünümü açar. Üst rafların çantaya nasıl sabitleneceği fiziksel ölçümden sonra belirlenebilir.

| Konum | Taşınanlar |
| --- | --- |
| Taban | Koruyucuları takılı A1, Vision gözlük, Grip, üç pili takılı hub ve UGREEN PB721. Hub ve powerbank'in fişleri orta taraftaki açıklığa bakıyor. |
| Sol koruyucunun üstü | Çubukları sökülmüş iki çubuklu kumanda. Çubuklar aksesuar tepsisine giriyor. |
| Sağ koruyucunun üstü | İki yedek uçuş pili, yedek pervaneler, tornavida ve sarılmış ip. |
| UGREEN'in üstü, sap tarafından bakınca ön sol | Vision pili ve 01 numaralı yuvası. Boyun askısı halkası ve USB-C aynı uçta ortaya bakıyor. Kendi taşıyıcısı powerbank ekranına yük bindirmiyor. |

02 numaralı iki EVA kaplı destek, tabanda drone'un altına ayrı ayrı kaydırılır. Sırt tarafında kapağa yakın iki simetrik nokta çizimde deneme konumu olarak gösterilir. Sert alt temas yüzeyleri fiziksel denemede bulunur. İnce ızgara ile lenslerin altında boşluk kalmalı.

Güncel kapak cepli düzende askı tokası ve USB-C fişi için aynı kısa uçta 30 mm alan ayrıldı. [Antigravity pil ve boyun askısı çizimi](https://static.antigravity.tech/assets/d1d79257292b869f719111e2b3069264/Antigravity_A1_User%20Manual_EN_V2.0_20261106.pdf#page=13)

## Kapanma şartı

Üretici, iki çubuklu kumanda için çubuklar söküldüğünde **56,5 mm** yükseklik veriyor. Çantanın nominal **107 mm** yüksekliğinden kumanda, 3 mm taşıyıcı, kumanda altında 1 mm astar, üstte 2 mm kapak payı ve koruyucu üstünde 2 mm serbest boşluk çıkarıldığında, sol koruyucunun üstü çanta tabanından en fazla **42,5 mm** yukarıda olabilir. Drone'un altında 3 mm pad varsa, masada ölçülen sol koruyucu üstü için sınır **39,5 mm** olur. [Antigravity kumanda özellikleri](https://www.antigravity.tech/li/accessories/a1-remote-controller/buy)

Bu sınırın üzerindeki her 1 mm, kapağın içinde aynı miktarda ek yükseklik gerektirir. Örneğin sol koruyucu çanta tabanından 48 mm yukarıdaysa asgari hesap **112,5 mm net iç yükseklik** olur. Sağdaki koruyucu için yedek uçuş pilleriyle sınır **71,8 mm**. Üç pil takılı hub, 3 mm taban desteği ve 2 mm kapak payıyla 102 mm altında kalmalı. Takılı fişler için çizimde 20 mm ayrıldı.

Kumanda gelene kadar sol koruyucu yüksekliği ve gerçek kapak boşluğu kontrol edilebilir. Çanta geldiyse sünger ve iç kaburgalardan sonra kullanılabilir yüksekliği ölç. Drone'un dış uçlarında kalan toplam nominal 2,2 mm, çantaya önce çıplak yerleştirilerek doğrulanmalı. Basılmış Vision pili yuvası yerleşimde kullanılabilir. Önceki A/B çizimindeki `09-kumanda-ustu-kopru.stl` bu iki katlı yerleşimin rafı değildir.

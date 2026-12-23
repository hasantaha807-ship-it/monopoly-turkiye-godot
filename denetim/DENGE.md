# Yaşayan Dünya · v3.3 test 2

Dünya modunda zar atmadan HALK panelini aç. Ülke satırındaki Yönetimi seç düğmesi üç seçeneğin güncel brüt kirasını gösterir. Tekel, enflasyon, haber ve refah etkileri hesaba katılır. Halk anlaşmasının payı ödeme sırasında kesilir. Yeni ülkeler dengeli başlar. Değiştirilen politika üç tam tur kilitlenir.

| Politika | Kira | Normal turda refah kaybı | Standart yatırım |
|---|---:|---:|---:|
| Sosyal devlet | −%15 | 2 | +35 |
| Dengeli | Sabit | 3 | +25 |
| Ağır vergi | +%25 | 6 | +25 |

Kira tahsilatı ve tur sonu kayıpları sosyal devlette 0,6 ile çarpılıp yuvarlanır, ağır vergide ikiye katlanır. Haber, ihanet ve komşuluk etkileri kendi kurallarını korur. 75–89 refahta yatırım %10 ucuzlar. 90 ve üzerinde onun yerine kira %10 artar. 25 altında kira %25 azalır.

## Dört oyunculu denge incelemesi

Toplam 4.000 model maçı. İlk 1.200 temel koşu ve 1.200 erken yatırım denemesinden sonra son ayarlarla 1.600 koşu yapıldı. Aynı 100 rastgele başlangıç dört farklı koltuk dağılımında tekrarlandı. Her satır 400 koşudur. Her oyuncu 1.700 $ ile başlar.

| Son ayarlar | Ortalama tur | Medyan | 100 tur sınırında bitmemiş | Galibiyetler (dengeli / sosyal / ağır / değişken) | Ayaklanma |
|---|---:|---:|---:|---|---:|
| Normal | 44,91 | 39 | 6 | 102 / 108 / 51 / 133 | 129 |
| Yüksek | 39,12 | 36 | 0 | 104 / 102 / 53 / 141 | 105 |
| Kapalı | 60,15 | 51 | 99 | 84 / 79 / 34 / 104 | 185 |
| Normal, haberler kapalı | 44,94 | 39 | 6 | 102 / 108 / 51 / 133 | 138 |

Sınırda kalan oyunlar ortalamaya 100 tur olarak dahil edildi. Normal ayarda haberler en yüksek hesaplanan kirayı 4.837 $ düzeyinden 5.375 $ düzeyine yükseltti. Yüksek enflasyonda bu değer 6.706 $ oldu. Enflasyon kapalıyken uzun maç riski belirgin. Normal ayarla başlamak daha uygun.

İlk iki deneyde sürekli ağır vergi uygulayan stratejinin yatırım eşiğini 40'tan 65'e çekmek normal enflasyonda ayaklanmalarını 125'ten 35'e indirdi. Galibiyetleri 51'den 44'e düştü. Son sürümde değişken botlar ağır vergi kilidi sürerken daha erken yatırım yapar. Oyuncunun vergi oranları korunmuştur.

## Kapsam ve tekrar

Model gerçek Godot kira, tekel, inşaat bedeli, yatırım ve kayıp fonksiyonlarını çağırır. Zar, alım, inşaat ve iflas kararları basitleştirilmiştir. İflasta mülkler ve ayaklanmada ülke doğrudan boşa çıkar. Tur başına en fazla bir ayaklanma vardır. Hapis, şans, takas, konsey, anlaşmalar, komşulara yayılma ve ihale simüle edilmez. Haber sırası karıştırılır. Tur sayıları gerçek telefon maç süresi değildir.

Godot 4.7.1 ile proje kökünde denetim/finalsim.gd ve denetim/poltest.gd dosyalarını --headless --script ile çalıştır. Ağ testi için denetim/polnet.gd dosyasını iki süreçte sırasıyla -- host ve -- client ile başlat. Yerel test fiziksel telefon bağlantısını kapsamaz.

## v3.5 ilk bot deneyi

Aynı 100 zar dizisini dört koltuk sırasıyla her ayarda 400 kez karşılaştırdık. Sabit üç stratejinin yanında dördüncü oyuncu politikayı değiştiriyor. Eski kararları çalıştırmak için finalsim.gd komutunun sonuna `-- --v34` ekle. Yeni sürüm kilit süresinde bir tahsilat ve üç tur kaybı öngörüyor. Bot, tur sonu sıfıra düşecek refahı kurtaracak bir yatırım için nakit yedeğini kullanabiliyor.

| Ayar | Değişken strateji galibiyeti v3.4 → v3.5 | Ayaklanmaları v3.4 → v3.5 | 100 turda bitmeyen maçlar (iki sürümde de) |
|---|---|---|---|
| 10 tur | 133 → 133 | 3 → 3 | 6 |
| 8 tur | 141 → 141 | 1 → 1 | 0 |
| Enflasyon kapalı | 104 → 104 | 3 → 3 | 99 |
| 10 tur, haber kapalı | 133 → 132 | 3 → 3 | 6 |

Bu örneklemde kazanma veya ayaklanma açısından bir iyileşme görülmedi. Model sabit bir nakit yedeği kullanır. Gerçek bot kişiliklerini ve tam maç akışını ölçmez. Enflasyonsuz maçlarda süre sınırına ulaşan oyunları ayrıca incelemek gerekiyor.

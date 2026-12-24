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

## v3.5 Test 2 · bot karşılaştırması

`godot --headless --script res://denetim/bot_mac.gd -- 350000` komutunu 350000 ve 450000 başlangıç değerleriyle birer kez çalıştır. Her seride 50 zar dizisi ve dört koltuk rotasyonu var. Her mod ve karar sürümü için 400 maç, toplam 1.600 koşu. Aynı zarlar tekrar kullanıldığı için bunlar bağımsız 1.600 örnek sayılmaz.

| Mod ve kararlar | Ortalama tur (100 ile sınırlı) | Sınırda bitmemiş | Zorunlu satış | Satışta bozulan tekel | 12. tur sonunda sonuncuyken kazanan |
|---|---:|---:|---:|---:|---:|
| Türkiye Test 1 | 60,58 | 78 | 5691 | 492 | 24 |
| Türkiye Test 2 | 60,04 | 84 | 5589 | 422 | 23 |
| Dünya Test 1 | 57,52 | 57 | 6156 | 510 | 30 |
| Dünya Test 2 | 56,99 | 55 | 6274 | 466 | 42 |

Sıralama toplam servete göre hesaplanır. Son sırada eşitlik varsa geri dönüş sayımına alınmaz. İki modda da satışla bozulan tekeller azaldı. Dünya'da geri dönüş artarken zorunlu satış da arttı. Türkiye'de süre sınırına ulaşan maçlar arttı. Bu veriler genel bir kazanma avantajı veya kalıcı denge iyileşmesi kanıtlamıyor.

Model Test 1'in alım, inşaat ve ilk mülkü satma kararlarını Test 2 ile karşılaştırır. Dört oyuncu standart profil, Ekrem, Tülay ve Kemal. Tek zar, on turda %20 enflasyon ve borç satışında banka tabanı kullanılır. Dünya'da tur sonunda refahı tükenen mülkler boşa çıkar. Canlı ihale, şans kartları, hapis, ekstra zar, takas, konsey, anlaşma ve haber akışı modellenmez. Gerçek karar işlevlerinin ayrı senaryoları için `denetim/bot_test.gd` çalıştırılır.

## v3.5 Test 2 · gerçek oyun sahnesi

Godot 4.7.1 ile c27984c sürümünde her maç ayrı süreçte node_2d.tscn kullanır. mac_gozlem.gd, node_2d.gd sınıfını genişletir. İlk koltuğu da bot yapar ve normal oyun akışını çağırarak sayaç tutar. Python yalnız süreçleri ve raporu yönetir. Maçta kurallar, para ve zar sonuçları dışarıdan verilmez. Başlangıçtaki rastgele sayı tohumu sabittir. Bot kararları değişince rastgele sayıların tüketim sırası da değişebileceğinden aynı tohum birebir aynı zarları garanti etmez.

Proje kökünde Godot komutu PATH üzerinde değilse --godot ile yürütülebilir dosyanın yolunu ver. Her çıktı için yeni bir dosya adı gerekir.

```sh
python denetim/gercek_mac.py --seed 35001 --count 5 --out ../a.jsonl
python denetim/gercek_mac.py --seed 35006 --fps 60 --out ../b.jsonl
python denetim/gercek_mac.py --seed 35007 --count 4 --out ../c.jsonl
godot --headless --fixed-fps 30 --quit-after 1200 --script res://denetim/nadir_konsey.gd
```

Her tohumda dört koltuk rotasyonu ve iki mod kullanılır. 72 maç 12, sekiz maç 60 sabit FPS ile görüntüsüz çalıştı. 200 tur sınırı, aynı oyuncu sırasında 180 saniye oyun içi bekleme ve süreç başına 150 saniye gerçek süre sınırı var. Sınıra ulaşan maçlar galibiyet sayılmaz. Gözlemci oyun sonu paneli ve tek aktif oyuncu koşulunu arar. Çevrimiçi ağ, insan tercihleri, dokunmatik kontroller ve gerçek cihaz performansı bu ölçümün dışında.

| Mod | Biten | Ortalama tamamlanan tur | Standart | Ekrem | Tülay | Kemal | Kabul / teklif | 12. tur sonuncusunun galibiyeti |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Türkiye | 40 | 37,225 | 10 | 14 | 10 | 6 | 19 / 214 | 1 / 39 |
| Dünya | 40 | 40,25 | 9 | 17 | 8 | 6 | 21 / 194 | 1 / 40 |

Tüm maçlar kazananla tamamlandı. 12. turda toplam servetle tek sonuncu belirlenemeyen maç geri dönüş paydasına girmez. Bu küçük örneklemde Ekrem'in 31 galibiyeti ve tekliflerin %9,8 kabul oranı daha büyük bir seride incelenmeli. Önceki basitleştirilmiş koşularla doğrudan karşılaştırma yapılmamalı.

Her modda 24 farklı kart çekildi. Toplam 10.714 hareket, 2.030 ihale sonucu, 1.420 kart çekimi ve 40 uygulanan takas kaydedildi. Dünya'da 310 konsey oylamasında 11 farklı konu, üç ayaklanma ve bir ihanet görüldü. Barış Zirvesi doğal olarak çıkmadı. Ayrı test, Barış Zirvesi ve Halk Referandumu için uygunluk, her iki çoğunluk ve eşitlik sonucunu altı senaryoda denetler. Bu altı senaryo tabloda yoktur. Bir kartın çekilmesi bütün seçimlerinin denendiği anlamına gelmez.

## v3.5 Test 2 ve Test 3 · 1.000 eşleştirilmiş başlangıç

Godot 4.7.1, 12 sabit FPS, 200 tur sınırı, 36000–36124 tohumları, dört koltuk rotasyonu, Türkiye ve Dünya. A serisinde 7634278 oyun kodu ve yeni gözlem sayaçları kullanıldı. B serisi Test 3. Her iki seride 1.000 maç da bitti. Maçlar ayrı süreçlerde yürütüldü. 8 FPS ön denemesi dahil edilmedi. Bu hızda ihale sayacı zaman aşımını işleyemiyordu. Test 3'te kare başına yeniden başlatma kaldırıldı. denetim/ihale_saat.gd testi 8, 12, 16 ve 60 FPS'de geçti.

Her sürümü kendi kaynak dizininde çalıştır. B için çıktı adını B.jsonl yap. A için aynı ayrıntılı sayaçları almak üzere Test 3'ün denetim/mac_gozlem.gd dosyasını kullan.

```sh
python denetim/gercek_mac.py --seed 36000 --count 125 --fps 12 --limit 200 --workers 7 --out ../A.jsonl
python denetim/karsilastir.py ../A.jsonl ../B.jsonl ../rapor
```

| Mod | Seri | Standart | Ekrem | Tülay | Kemal | Takas kabul / teklif | 12. tur sonuncusu kazandı |
|---|---|---:|---:|---:|---:|---:|---:|
| Türkiye | A | 137 | 187 | 97 | 79 | 186 / 2391 | 19 |
| Türkiye | B | 132 | 148 | 96 | 124 | 554 / 2503 | 28 |
| Dünya | A | 128 | 196 | 94 | 82 | 234 / 2606 | 32 |
| Dünya | B | 151 | 138 | 89 | 122 | 547 / 2731 | 37 |

A serisinde 420 kabulün tümü Ekrem'in Kemal'e yaptığı tekliflerdi. B'de teklif veren dört profil de anlaşma yaptı. Retten sonra botlar fiyat yükseltebiliyor ve satıcı nakit sıkışıklığını dikkate alıyor. Ekrem'in ihale ve teklif iştahı azaltıldı, Tülay'ın ihale ve inşaat bütçesi artırıldı. Ücretli ekstra zar tercihi 18 olasılığın kira ve başlangıç geliri farkına bağlı. Kartla ücretsiz kullanım korundu.

Ortalama 37,16 → 36,73 tam tur, medyan iki seride de 36. Son sıradan galibiyet 51/998 → 65/999. Borç ihaleleri 20.536 → 21.396. Takas ve galibiyet dağılımı iyileşse de Tülay'ın kazanma oranında belirgin iyileşme yok. Değişiklikler birlikte denendiği için tek bir kuralın nedensel etkisi çıkarılamaz. Aynı tohum aynı başlangıcı sağlar, kararlar değişince sonraki zarlar ayrışabilir.

## Test 3 ve Test 4

Test 3 için d0703ac sürümündeki 1.000 kayıt kullanıldı. Test 4 aynı 125 tohum, dört koltuk rotasyonu ve iki modla 12 FPS'de 1.000 yeni maçı tamamladı. Rapor komutunun sonuna 3 4 ekle. Tülay'ın toplamı 185 → 219, borç ihaleleri 21.396 → 20.301, kabul edilen takaslar 1.101 → 1.351. Satıcı ve çekilen oyuncular için tekel engelleme primi kaldırıldı. Tülay tekel için daha fazla bütçe ayırabiliyor. Satış seçiminde borcun karşılanmayan kısmı hesaba katılıyor.

| Mod | Tülay | Kemal | Ekrem | Standart | Son sıradan galibiyet |
|---|---:|---:|---:|---:|---:|
| Türkiye | 96 → 118 | 124 → 98 | 148 → 145 | 132 → 139 | 28 → 34 |
| Dünya | 89 → 101 | 122 → 127 | 138 → 137 | 151 → 135 | 37 → 27 |

Türkiye'de Kemal'in düşüşü ve Dünya'daki geri dönüşler izlenmeli. Ayaklanma kuralları değişmedi. 500 Dünya maçında 53 → 47 ayaklanma görüldü. İlk 96 maç ayrıca yeni gözlemciyle Test 3'te tekrarlandı. Bu alt grupta ihale sonrası 150 altında nakit kalan kazanımlar 133 → 35, aynı sıradaki ek borç kontrolleri 839 → 753. Ölçümler ayrı oyuncu sayısı değildir. Aynı tohum kümesinde ayar yapıldığından yeni tohumlarla doğrulama gerekir.

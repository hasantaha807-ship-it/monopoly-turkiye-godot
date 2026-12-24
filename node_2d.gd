extends Node2D

# Eğitimde sırayı ve karar sürelerini ders yönetir.
var egitim := false

# --- ARAYÜZ BAĞLANTILARI ---
@onready var tapu_karti = $Arayuz/TapuKarti
@onready var renk_bandi = $Arayuz/TapuKarti/RenkBandi
@onready var sehir_adi_etiketi = $Arayuz/TapuKarti/RenkBandi/SehirAdi
@onready var sayac_etiketi = $Arayuz/TapuKarti/ColorRect/Sayac
@onready var bakiye_etiketi = $Arayuz/OyuncuPaneli/ScrollContainer/BakiyeYazisi 
@onready var karar_timer = $Arayuz/TapuKarti/KararTimer
@onready var satin_al_butonu = $Arayuz/TapuKarti/SatinAlButonu
@onready var pas_gec_butonu = $Arayuz/TapuKarti/PasGecButonu
@onready var path_2d = $Path2D
@onready var ayarlar_butonu = $Arayuz/AyarlarButonu

# --- YENİ: DURAKLATMA MENÜSÜ BAĞLANTILARI ---
@onready var duraklatma_ekrani = $Arayuz/DuraklatmaEkrani
@onready var tam_ekran_butonu = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/TamEkranButonu
@onready var hiz_slider = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/HizSlider
@onready var muzik_slider = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/MuzikSlider
@onready var efekt_slider = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/EfektSlider
@onready var devam_butonu = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/DevamButonu
@onready var yeniden_baslat_butonu_menu = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/YenidenBaslatButonu
@onready var ana_menu_butonu = $Arayuz/DuraklatmaEkrani/Panel/VBoxContainer/AnaMenuButonu

@onready var bildirim_paneli = $Arayuz/BildirimPaneli
@onready var bildirim_yazisi = $Arayuz/BildirimPaneli/BildirimYazisi
@onready var tamam_butonu = $Arayuz/BildirimPaneli/TamamButonu

@onready var oyun_bitti_paneli = $Arayuz/OyunBittiPaneli
@onready var kazanan_yazisi = $Arayuz/OyunBittiPaneli/KazananYazisi
@onready var yeniden_baslat_butonu = $Arayuz/OyunBittiPaneli/YenidenBaslatButonu

@onready var yukseltme_paneli = $Arayuz/YukseltmePaneli
@onready var soru_yazisi = $Arayuz/YukseltmePaneli/SoruYazisi
@onready var evet_butonu = $Arayuz/YukseltmePaneli/EvetButonu
@onready var hayir_butonu = $Arayuz/YukseltmePaneli/HayirButonu

@onready var sans_karti_paneli = $Arayuz/SansKartiPaneli
@onready var olay_yazisi = $Arayuz/SansKartiPaneli/OlayYazisi
@onready var karti_kapat_butonu = $Arayuz/SansKartiPaneli/KartiKapatButonu

@onready var hapishane_paneli = $Arayuz/HapishanePaneli
@onready var hapis_yazisi = $Arayuz/HapishanePaneli/HapisYazisi
@onready var kefalet_butonu = $Arayuz/HapishanePaneli/KefaletButonu
@onready var yat_butonu = $Arayuz/HapishanePaneli/YatButonu

@onready var zar_paneli = $Arayuz/ZarPaneli
@onready var zar_gorseli = $Arayuz/ZarPaneli/ZarGorseli
@onready var ekstra_zar_gorseli = $Arayuz/ZarPaneli/EkstraZarGorseli
@onready var kira_etiketleri = $KiraEtiketleri

@onready var satis_paneli = $Arayuz/SatisPaneli
@onready var mulk_listesi = $Arayuz/SatisPaneli/MulkListesi
@onready var sat_butonu = $Arayuz/SatisPaneli/SatButonu
@onready var ihaleye_cikar_butonu = $Arayuz/SatisPaneli/IhaleyeCikarButonu 

@onready var ihale_paneli = $Arayuz/IhalePaneli
@onready var ihale_baslik = $Arayuz/IhalePaneli/BaslikYazisi
@onready var ihale_mulk_bilgisi = $Arayuz/IhalePaneli/MulkBilgisi
@onready var ihale_durum_yazisi = $Arayuz/IhalePaneli/DurumYazisi
@onready var ihale_timer = $Arayuz/IhalePaneli/IhaleTimer
@onready var sure_yazisi = $Arayuz/IhalePaneli/SureYazisi
@onready var teklif_butonu = $Arayuz/IhalePaneli/TeklifButonu
@onready var pas_butonu = $Arayuz/IhalePaneli/PasButonu

@onready var zar_secim_paneli = $Arayuz/ZarSecimPaneli
@onready var normal_zar_butonu = $Arayuz/ZarSecimPaneli/NormalZarButonu
@onready var taktiksel_zar_butonu = $Arayuz/ZarSecimPaneli/TaktikselZarButonu

@onready var piyon_kirmizi = $Path2D/KirmiziPiyon
@onready var piyon_mavi = $Path2D/MaviPiyon
@onready var piyon_sari = $Path2D/SariPiyon
@onready var piyon_yesil = $Path2D/YesilPiyon

# --- SES BAĞLANTILARI ---
@onready var muzik_calar = $MuzikCalar
@onready var zar_sesi_player = $ZarSesi
@onready var para_sesi_player = $ParaSesi
@onready var sans_karti_sesi_player = $SansKartiSesi

var toplam_kare_sayisi = 23
var eski_bakiyeler = [0, 0, 0, 0]
var hareket_ediyor = false 
var tur_maasi = 200
var ev_ikonu = preload("res://Mulkler/ev.png")       
var plaza_ikonu = preload("res://Mulkler/plaza.png") 

var araba_kaplamalari = [
	preload("res://Arabalar/porsche.png"),
	preload("res://Arabalar/vosvos.png"),
	preload("res://Arabalar/f1.png"),
	preload("res://Arabalar/jeep.png"),
	preload("res://Arabalar/kamyonet.png")
]

# Tahtadaki kareler sırayla (kimlikler). Moddan doldurulur: _modu_yukle()
var harita_sirasi: Array = []
# Sahnedeki kira etiketleri Türkiye tahtasının şehir adlarıyla adlandırılmış; başka modda
# aynı konumdaki etiket o modun şehir kimliğiyle yeniden adlandırılır.
const SAHNE_ETIKET_ADLARI := [
	"Baslangic", "Samsun", "Trabzon", "Sivas", "Kastamonu",
	"Sinop", "Sans_Karti", "Bayburt", "Kars", "Ordu",
	"Konya", "Hapishane", "Sakarya", "Eskisehir", "Sans_Karti",
	"Adana", "Gaziantep", "Kocaeli", "Bursa", "Adiyaman",
	"Sans_Karti", "Ankara", "Istanbul"
]

var oyuncular = []
var aktif_oyuncu_indeksi = 0 
var mülkiyet_durumu = {} 
var bekleyen_kira = {"aktif": false, "odeyen": -1, "alan": -1, "miktar": 0}

var ihale_suresi = 8
var ihale_aktif = false
var ihale_verileri = {"sehir": "", "guncel_teklif": 0, "kazanan_indeks": -1, "satici": -1, "artis": 50, "cekilenler": []}

# --- RENK GRUPLARI (TEKEL) ---
var gruplar := {}                  # grup rengi -> tahtadaki sırasıyla şehirler
var gorunen_adlar := {}           # şehir kimliği -> ekranda görünen ad (moddan)

# --- ENFLASYON ---
var tur_sayaci := 0                # tamamlanan tur (her oyuncu bir kez oynayınca +1)
var enf_kademe := 0                # kaç kez enflasyon oldu
var enf_aralik := 10               # kaç turda bir (0 = kapalı)
var enf_oran := 0.2                # her seferinde kira artışı

# --- YENİ ARAYÜZ PARÇALARI ---
var _gosterge: Label = null        # sol üstte "TUR 7 · KİRA ×1,20"
var _insa_butonu_kutusu: Control = null
var _insa_butonu: Button = null
var _insa_paneli: Control = null
var _insa_listesi: VBoxContainer = null
var _bilgi_kuyrugu: Array = []     # sırada bekleyen bilgi şeritleri
var _bilgi_oncelikli := false
var _salla_bekleme := 0.0
var _salla_ipucu_gosterildi := false
var _ekstra_zar_bekliyor := false   # telefonda: ekstra zar seçildi, sallama bekleniyor
var _ekstra_buton_metni := ""

# --- MOD ---
const ModTanimi = preload("res://modlar/mod_tanimi.gd")
var aktif_mod: RefCounted = null
var pb := "TL"                   # para birimi (moddan)
var sehirler := {}                 # şehir kimliği -> {fiyat, baslangic_kirasi, renk} (moddan)


# ==========================================
# ŞANS DESTESİ (24 kart)
# ------------------------------------------
# tur: "oyuncu" (oyuncu seçtirir), "sehir" (şehir seçtirir), "herkes" (herkesi etkiler),
#      "el" (elde saklanır), "para", "hareket"
# ==========================================
var KART_BILGILERI := {}          # kart kimliği -> {baslik, tur, metin} (moddan; anahtarlar desteyi oluşturur)
const ELDE_KART_ADLARI := {"torpil": "Torpil", "kira_kalkani": "Kira Kalkanı", "cift_zar": "Çift Zar", "ihale_karti": "İhale Kartı"}
const EL_SINIRI := 2                          # Bir oyuncu elinde en fazla kaç kart tutabilir
# Deneme için: doluysa oyunun başında kartlar önce bu sırayla çekilir (ör. ["piyango", "torpil"])
const TEST_DESTESI: Array = []
var DESTE_KONUMU := Vector2(1461, 640)        # En üstteki kartın sol üst köşesi; mod "deste_konumu" ile değiştirebilir
const DESTE_KART_BOYU := Vector2(112, 146)

var _deste: Array = []              # Sunucu: çekilecek kartlar (sondan çekilir)
var _deste_kalan := 24              # Herkes: destede kalan kart sayısı (sağ üstteki rozet)
var _test_destesi_kullanildi := false
var _bekleyen_kart := ""            # Ekranda açık olan şans kartı
var _bekleyen_ek := 0               # Kartla birlikte sunucunun attığı zar (piyango, yazı tura)
var _bekleyen_secimli := false      # Kart bir oyuncu/şehir seçimi bekliyor mu?
var _muafiyetler: Array = []        # Borç senedi: {"odeyen": i, "alan": j} — j'nin sıradaki turuna kadar geçerli
var _deste_kartlari: Array = []     # Tahtadaki deste katmanları (0 = en üstteki)
var _deste_bos: Control = null
var _deste_sayac: Label = null
var _kart_kutu: PanelContainer = null
var _kart_baslik: Label = null
var _kart_etiket: Label = null
var _kart_etiket_stili: StyleBoxFlat = null
var _kart_metin: RichTextLabel = null
var _kart_ek_bilgi: RichTextLabel = null
var _kart_secenek_izgara: GridContainer = null
var _kart_durum: Label = null
var _serif: Font = null

# ==========================================
# ÇEVRİMİÇİ (AYNI Wİ-Fİ) ALTYAPISI
# ------------------------------------------
# Mantık: Oyunu kuran cihaz (sunucu) tek karar vericidir. Zar, şans kartı,
# bot kararları ve süreler sadece sunucuda üretilir. Her eylem bir "komut"
# olarak tüm cihazlara gönderilir ve her cihaz komutları AYNI SIRAYLA işler.
# Böylece herkes aynı oyunu görür. Çevrimdışı oyunda aynı komutlar doğrudan
# yerelde işlenir, yani tek oyunculu mod eskisi gibi çalışır.
# ==========================================
var online := false
var _kuyruk: Array = []
var _isleniyor := false
var _senkron_bekleniyor := false   # İstemci: sunucudan ilk durum gelene kadar komutları yok say
var _tur_basi := false
# --- v2.4: TAKAS ---
var _takas := {}                    # bekleyen teklif: kimden, kime, ver, ver_para, al, al_para
var _takas_aktif := false
var _takas_no := 0                  # zaman aşımı eski teklife denk gelmesin diye
var _takas_sayisi := 0              # bu turda yapılan teklif sayısı (en fazla 3)
var _takas_bitis := 0               # cevap süresinin bittiği an (ms)
var _bot_takas_redleri := {}        # "oyuncu:sehir" -> reddedilme sayısı
var _takas_butonu: Button = null
var _takas_paneli: Control = null
var _takas_hedef := -1
var _takas_secim := {"ver": [], "al": [], "ver_para": 0, "al_para": 0}
var _takas_hedef_kutusu: HBoxContainer = null
var _takas_ver_listesi: VBoxContainer = null
var _takas_al_listesi: VBoxContainer = null
var _takas_ver_para: Label = null
var _takas_al_para: Label = null
var _takas_al_baslik: Label = null
var _takas_ozet: Label = null
var _takas_gonder_butonu: Button = null
var _takas_gelen_paneli: Control = null
var _takas_gelen_yazi: RichTextLabel = null
var _takas_gelen_sayac: Label = null
# Takas listelerini parmakla kaydırma ve seçilen şehirleri haritada parlatma
var _takas_kaydirmalar: Array = []
var _surukle_kaydirma: ScrollContainer = null
var _surukle_baslangic := Vector2.ZERO
var _surukle_ilk_deger := 0
var _takas_suruklendi := false
var _takas_parilti := {}           # şehir -> haritadaki parlayan çerçeve
var _parilti_zamani := 0.0
const TAKAS_SURESI := 20            # saniye
const TAKAS_TUR_SINIRI := 3             # Zar atılmayı bekleyen tur başı mı?
var _oyun_basladi_mi := false      # Sunucu: ilk tur başlatıldı mı?
var _devir_bekleyen: Array = []    # Sunucu: geri dönen ve sıradaki turda kontrolü alacak oyuncular
var _bilgi_etiketi: Label = null

# --- v2.3: tepkiler, efektler, ödüller, bot kişilikleri ---
const TEPKILER := ["Hahaha!", "Bravo!", "Of ya!", "Kirayı öde!", "Şanslısın!", "Hadi oyna!", "Bekle sen!", "GG"]
const TEPKI_ARALIGI_MS := 1200      # Bir oyuncu en fazla bu sıklıkla tepki atabilir (sunucu kontrol eder)
var _tepki_butonu: Button = null
var _tepki_paneli: PanelContainer = null
var _tepki_balonlari := {}          # oyuncu -> ekrandaki balon
var _son_tepki := {}                # Sunucu: oyuncu -> son tepki zamanı
var _son_yerel_tepki := -100000
var _sarsinti_tween: Tween = null
var _dunya_orijin := Vector2.ZERO
var _borca_dusenler := {}           # borca girip mülk satan oyuncular ("Son Anda Kurtulan")

# Bot kişilikleri isimden gelir (lobide bot eklenince bu isimler verilir)
const VARSAYILAN_KISILIK := {"alim_yedek": 0, "ihale": 1.0, "ihale_yedek": 100, "insa_yedek": 200, "insa_kat": 2, "yukselt_yedek": 0, "ekstra": 30, "ekstra_para": 800, "kefalet": 300, "tepki": 35, "takas": 20, "takas_esik": 1.15, "halk_esik": 40, "ihanet": 0}
const BOT_KISILIKLERI := {
	# Her şeyi alır, ihalede coşar, parasını tuğlaya gömer
	"Emlakçı Ekrem": {"risk_yedegi": 0.9, "tekel_teklifi": 1.55, "alim_yedek": 0, "ihale": 1.18, "ihale_yedek": 50, "insa_yedek": 150, "insa_kat": 3, "yukselt_yedek": 0, "ekstra": 20, "ekstra_para": 600, "kefalet": 300, "tepki": 50, "takas": 28, "takas_esik": 1.05, "halk_esik": 30, "ihanet": 0},
	# Kenara para koyar, ihalede ucuzcudur, hapiste beklemeyi kefalete tercih eder
	"Temkinli Tülay": {"risk_yedegi": 1.5, "tekel_teklifi": 1.5, "alim_yedek": 250, "ihale": 1.06, "tekel_primi": 0.15, "ihale_yedek": 250, "insa_yedek": 300, "insa_kat": 2, "yukselt_yedek": 350, "ekstra": 0, "ekstra_para": 99999, "kefalet": 900, "tepki": 25, "takas": 18, "takas_esik": 1.18, "halk_esik": 50, "ihanet": 0},
	# Ekstra zara bayılır, riskten korkmaz
	"Kumarbaz Kemal": {"risk_yedegi": 0.6, "tekel_teklifi": 1.5, "alim_yedek": 0, "ihale": 1.1, "ihale_yedek": 100, "insa_yedek": 150, "insa_kat": 2, "yukselt_yedek": 100, "ekstra": 70, "ekstra_para": 400, "kefalet": 300, "tepki": 70, "takas": 25, "takas_esik": 1.0, "halk_esik": 30, "ihanet": 50},
}
var _bilgi_kutusu: Control = null
var _bilgi_stili: StyleBoxFlat = null
var _bilgi_sayaci := 0.0

const SADECE_SUNUCU := ["konsey", "sonuc", "devam_k", "hareket", "sans_karti", "ihale_sure", "ihale_bitti", "ihale_kapat", "sonraki_tur", "durum", "baslat", "dustu", "bilgi"]

func _yetkili() -> bool:
	return not online or multiplayer.is_server()

func _yerel() -> int:
	return Ag.yerel_indeks if online else 0

# Şu anki kararı bu cihazdaki oyuncu mu verecek?
func _kontrol_bende() -> bool:
	var o = oyuncular[aktif_oyuncu_indeksi]
	if o["yapay_zeka"]:
		return false
	if not online:
		return true
	return aktif_oyuncu_indeksi == Ag.yerel_indeks

func _panel_acik_mi() -> bool:
	return konsey != null or tapu_karti.visible or bildirim_paneli.visible or oyun_bitti_paneli.visible or yukseltme_paneli.visible or sans_karti_paneli.visible or hapishane_paneli.visible or satis_paneli.visible or ihale_paneli.visible or _ozerk_bekleyen != ""

# Botlar, zamanlayıcılar ve sunucu mantığı için
func _komut(ad: String, args: Array = []):
	_komutu_gonder(ad, args, -1)

# Bu cihazdaki oyuncunun buton basışları için
func _oyuncu_komutu(ad: String, args: Array = []):
	if online and not multiplayer.is_server():
		if not _senkron_bekleniyor:
			Ag.oyun_istegi_gonder(ad, args)
		return
	_komutu_gonder(ad, args, _yerel())

func _komutu_gonder(ad: String, args: Array, gonderen: int):
	if not online:
		_komutu_uygula(ad, args)
		return
	if not multiplayer.is_server():
		return
	if not _komut_gecerli(ad, args, gonderen):
		return
	Ag.oyun_komutu_yayinla(ad, args)

# İstemciden gelen buton isteği (Ag üzerinden iletilir)
func _komut_istegi_isle(peer_id: int, ad: String, args: Array):
	if not online or not multiplayer.is_server():
		return
	if SADECE_SUNUCU.has(ad):
		return
	var indeks = Ag.peer_indeksi(peer_id)
	if indeks == -1:
		return
	if ad == "oy":
		_oy_al(indeks, args)
		return
	_komutu_gonder(ad, args, indeks)

# Komutlar sırayla işlenir; zar hareketi bitmeden sonraki komut başlamaz
func _komutu_uygula(ad: String, args: Array):
	# Tepkiler oyun akışını etkilemez: sıraya girmeden hemen gösterilir
	if ad == "tepki":
		if args.size() == 2:
			_tepki_goster(int(args[0]), int(args[1]))
		return
	_kuyruk.append([ad, args])
	if _isleniyor:
		return
	_isleniyor = true
	while not _kuyruk.is_empty():
		var k = _kuyruk.pop_front()
		await _komutu_isle(k[0], k[1])
	_isleniyor = false

func _komutu_isle(ad: String, a: Array):
	if _senkron_bekleniyor and ad != "durum":
		return
	match ad:
		"konsey": _oturum_ac(a[0], a[1])
		"sonuc": _sonucu_goster(a[0], a[1])
		"devam_k":
			_konseyi_kapat()
			siradaki_turu_baslat()
		"baslat": siradaki_turu_baslat()
		"durum": _durumu_uygula(a[0])
		"zar": _zar_komutu(bool(a[0]))
		"hareket": await _hareketi_oynat(int(a[0]), int(a[1]), bool(a[2]))
		"sans_karti": sans_kartini_goster(str(a[0]), int(a[1]), int(a[2]), bool(a[3]))
		"karti_kapat": await _karti_kapat()
		"kart_secim": await _kart_secimi(str(a[0]), str(a[1]))
		"tamam": _tamam()
		"kalkan": _kalkan_kullan()
		"satin_al": _satin_al(str(a[0]))
		"pas_gec": _pas_gec()
		"insa": _insa(str(a[0]))
		"evet": _yukselt()
		"hayir": _yukseltme_iptal()
		"kefalet": _kefalet()
		"yat": _yat()
		"sat": _sat(str(a[0]))
		"ihaleye_cikar": _ihaleye_cikar(str(a[0]))
		"teklif": _teklifi_artir(int(a[0]))
		"ihale_pas": _ihale_pas(int(a[0]))
		"ihale_sure": _ihale_sure(int(a[0]))
		"ihale_bitti": _ihale_sonuclandir()
		"ihale_kapat": _ihale_kapat()
		"sonraki_tur": _iflas_sonrasi_devam()
		"dustu": _oyuncu_dustu(int(a[0]))
		"bilgi": _bilgi_goster(str(a[0]))
		"takas_teklif": _takas_teklifi_al(a)
		"takas_cevap": _takas_cevabi(int(a[0]), bool(a[1]))
		"ozerk_al": _ozerk_al(str(a[0]), str(a[1]))
		"ozerk_gec": _ozerk_gec_komutu()
		"politika": _politika_uygula(a[0],a[1])
		"halk_yatirim": _halk_yatirim(str(a[0]))
		"ihanet": _ihanet(str(a[0]))

# Sunucu, her komutu göndermeden önce oyun durumuna uygun mu diye kontrol eder
func _komut_gecerli(ad: String, a: Array, g: int) -> bool:
	if ad in ["konsey", "sonuc", "devam_k"]:
		return g < 0
	if konsey != null and g >= 0:
		return false
	if ad == "tepki":
		return _tepki_gecerli(a, g)
	if g >= 0:
		if SADECE_SUNUCU.has(ad):
			return false
		if oyuncular[g]["yapay_zeka"] or not oyuncular[g]["aktif_mi"]:
			return false
		if ad == "teklif" or ad == "ihale_pas" or ad == "takas_cevap":
			if a.size() < 1 or int(a[0]) != g:
				return false
		elif g != aktif_oyuncu_indeksi:
			return false
	var o = oyuncular[aktif_oyuncu_indeksi]
	match ad:
		"takas_teklif":
			return _takas_teklifi_gecerli(a) and (g < 0 or int(a[0]) == g)
		"takas_cevap":
			return a.size() == 2 and _takas_aktif and int(a[0]) == int(_takas["kime"])
		"zar":
			return a.size() == 1 and _tur_basi and not hareket_ediyor and not o["hapiste_mi"] and not _panel_acik_mi() and not _takas_aktif
		"karti_kapat":
			return sans_karti_paneli.visible and not _bekleyen_secimli
		"kart_secim":
			return a.size() == 2 and sans_karti_paneli.visible and _bekleyen_secimli and str(a[0]) == _bekleyen_kart and _kart_secimi_gecerli(_bekleyen_kart, str(a[1]))
		"tamam":
			return bildirim_paneli.visible and tamam_butonu.visible
		"kalkan":
			return bildirim_paneli.visible and bekleyen_kira["aktif"] and int(bekleyen_kira["odeyen"]) == aktif_oyuncu_indeksi and o["kartlar"].has("kira_kalkani")
		"satin_al":
			return tapu_karti.visible and a.size() == 1 and str(a[0]) == harita_sirasi[o["konum"]]
		"pas_gec":
			return tapu_karti.visible
		"insa":
			if a.size() != 1 or not sehirler.has(str(a[0])):
				return false
			return _tur_basi and not hareket_ediyor and not o["hapiste_mi"] and not _panel_acik_mi() and not _takas_aktif and _insa_edilebilir_mi(aktif_oyuncu_indeksi, str(a[0])) and o["para"] >= _insa_bedeli(str(a[0]))
		"evet", "hayir":
			return yukseltme_paneli.visible
		"kefalet", "yat":
			return hapishane_paneli.visible
		"sat", "ihaleye_cikar":
			if a.size() != 1 or ihale_aktif or o["para"] >= 0:
				return false
			var s = str(a[0])
			return mülkiyet_durumu.has(s) and mülkiyet_durumu[s]["sahip"] == aktif_oyuncu_indeksi
		"teklif":
			if a.size() != 1 or not ihale_aktif:
				return false
			var i = int(a[0])
			if i < 0 or i > 3:
				return false
			return oyuncular[i]["aktif_mi"] and i != ihale_verileri["satici"] and i != ihale_verileri["kazanan_indeks"] and not ihale_verileri["cekilenler"].has(i) and oyuncular[i]["para"] >= _siradaki_teklif()
		"ihale_pas":
			return ihale_aktif
		"ihale_bitti":
			return ihale_aktif
		"ozerk_al":
			if a.size() != 2 or _ozerk_bekleyen == "" or str(a[0]) != _ozerk_bekleyen or not _ozerk_satilir_mi(_ozerk_bekleyen):
				return false
			if str(a[1]) == "anlas":
				return not o.get("hain", false) and o["para"] >= int(sehirler[_ozerk_bekleyen]["fiyat"])
			return str(a[1]) == "zorla" and o["para"] >= _zorla_bedeli(_ozerk_bekleyen)
		"ozerk_gec":
			return _ozerk_bekleyen != ""
		"politika":
			return a.size() == 2 and typeof(a[0]) == TYPE_STRING and typeof(a[1]) == TYPE_INT and _politika_uygun(a[0], a[1])
		"halk_yatirim":
			return a.size() == 1 and sehirler.has(str(a[0])) and _halk_hamlesi_serbest_mi() and _yatirim_yapilabilir_mi(aktif_oyuncu_indeksi, str(a[0]))
		"ihanet":
			return a.size() == 1 and sehirler.has(str(a[0])) and _halk_hamlesi_serbest_mi() and _anlasmali_mi(str(a[0])) and int(mülkiyet_durumu[str(a[0])]["sahip"]) == aktif_oyuncu_indeksi
	return true

func _gecikmeli(sure: float, ad: String, args: Array = []):
	await get_tree().create_timer(sure).timeout
	if not is_inside_tree():
		return
	_komut(ad, args)

# --- DURUM EŞİTLEME (her tur başında ve yeniden bağlanmada) ---
func _durum_al() -> Dictionary:
	var liste = []
	for o in oyuncular:
		liste.append({"para": o["para"], "konum": o["konum"], "hapiste_mi": o["hapiste_mi"], "hapis_turu": o["hapis_turu"], "aktif_mi": o["aktif_mi"], "yapay_zeka": o["yapay_zeka"], "kartlar": o["kartlar"].duplicate(), "ist": o["ist"].duplicate(), "hain": o.get("hain", false)})
	return {"haber": _haber, "oturum": [konu, kalan_oy] if konsey != null and not sonuc_var else [], "aktif": aktif_oyuncu_indeksi, "oyuncular": liste, "mulk": mülkiyet_durumu.duplicate(true), "tur_basi": _tur_basi, "tur": tur_sayaci, "enf": enf_kademe, "deste": _deste_kalan, "muaf": _muafiyetler.duplicate(true), "ozerk": _ozerk.duplicate(true), "ruzgar": _ruzgar.duplicate(), "son_ayak": _son_ayaklanma_turu}

func _durum_yayinla():
	if online and multiplayer.is_server():
		Ag.oyun_komutu_yayinla("durum", [_durum_al()])

func _durumu_uygula(d: Dictionary):
	if _yetkili():
		return
	var ilk = _senkron_bekleniyor
	_senkron_bekleniyor = false
	aktif_oyuncu_indeksi = int(d["aktif"])
	for i in range(4):
		var s = d["oyuncular"][i]
		var o = oyuncular[i]
		var konum_degisti = o["konum"] != int(s["konum"])
		o["konum"] = int(s["konum"])
		o["para"] = int(s["para"])
		o["hapiste_mi"] = bool(s["hapiste_mi"])
		o["hapis_turu"] = int(s["hapis_turu"])
		o["aktif_mi"] = bool(s["aktif_mi"])
		o["yapay_zeka"] = bool(s["yapay_zeka"])
		o["kartlar"] = s.get("kartlar", []).duplicate()
		if s.has("ist"):
			o["ist"] = s["ist"].duplicate()
		o["hain"] = bool(s.get("hain", false))
		if konum_degisti and not hareket_ediyor:
			_piyonu_yerlestir(i)
		if i < Global.oyuncu_sayisi:
			o["piyon"].visible = o["aktif_mi"]
		if ilk:
			eski_bakiyeler[i] = o["para"]
	# Halk barı gibi ek alanlar her durumda alınır; evler sadece sahiplik/kat değiştiyse yeniden çizilir
	var mulk_farkli = not _mulkler_ayni_mi(d["mulk"])
	mülkiyet_durumu = d["mulk"].duplicate(true)
	if mulk_farkli:
		_evleri_yeniden_ciz()
	_ozerk = d.get("ozerk", {}).duplicate(true)
	_ruzgar = d.get("ruzgar", {}).duplicate()
	_son_ayaklanma_turu = int(d.get("son_ayak", -1))
	_tur_basi = bool(d["tur_basi"])
	tur_sayaci = int(d.get("tur", tur_sayaci))
	_haber_uygula(int(d.get("haber",-1)))
	enf_kademe = int(d.get("enf", enf_kademe))
	if ilk and not d["oturum"].is_empty():
		_oturum_ac(d["oturum"][0], d["oturum"][1])
	_deste_kalan = int(d.get("deste", _deste_kalan))
	_muafiyetler = d.get("muaf", []).duplicate(true)
	_desteyi_ciz()
	_tum_kiralari_guncelle()
	_gostergeyi_guncelle()
	piyonlarin_konumlarini_duzenle()
	arayuzu_guncelle()
	_butonlari_yenile()
	if ilk:
		_bilgi_goster("Oyuna bağlandın!")
	# Sıra bize geçtiyse (ör. geri dönen oyuncu) zar panelini aç
	if _tur_basi and _kontrol_bende() and not oyuncular[aktif_oyuncu_indeksi]["hapiste_mi"] and not hareket_ediyor and not _panel_acik_mi() and not zar_secim_paneli.visible:
		_zar_panelini_goster()

func _mulkler_ayni_mi(diger: Dictionary) -> bool:
	if diger.size() != mülkiyet_durumu.size():
		return false
	for sehir in diger.keys():
		if not mülkiyet_durumu.has(sehir):
			return false
		if int(mülkiyet_durumu[sehir]["sahip"]) != int(diger[sehir]["sahip"]) or int(mülkiyet_durumu[sehir]["seviye"]) != int(diger[sehir]["seviye"]):
			return false
	return true

func _piyonu_yerlestir(i: int):
	var curve = path_2d.curve
	var k = clampi(oyuncular[i]["konum"], 0, curve.get_point_count() - 1)
	if k == 0:
		oyuncular[i]["piyon"].progress = 0.0
	else:
		oyuncular[i]["piyon"].progress = curve.get_closest_offset(curve.get_point_position(k))

func _evleri_yeniden_ciz():
	for c in path_2d.get_children():
		if str(c.name).begins_with("Ev_"):
			path_2d.remove_child(c)
			c.queue_free()
	for sehir in sehirler.keys():
		var seviye = 0
		if mülkiyet_durumu.has(sehir):
			seviye = int(mülkiyet_durumu[sehir]["seviye"])
			var konum = harita_sirasi.find(sehir)
			var renk = oyuncular[int(mülkiyet_durumu[sehir]["sahip"])]["renk"]
			if seviye >= 4:
				insaa_et_gorsel_ev(konum, renk, 4)
			else:
				for j in range(seviye + 1):
					insaa_et_gorsel_ev(konum, renk, j)
	_tum_kiralari_guncelle()

func _butonlari_yenile():
	var kontrol = not _kontrol_bende()
	var o = oyuncular[aktif_oyuncu_indeksi]
	var s = harita_sirasi[o["konum"]]
	satin_al_butonu.disabled = kontrol or (tapu_karti.visible and sehirler.has(s) and o["para"] < sehirler[s]["fiyat"])
	pas_gec_butonu.disabled = kontrol
	evet_butonu.disabled = kontrol or (yukseltme_paneli.visible and mülkiyet_durumu.has(s) and mülkiyet_durumu[s]["seviye"] < 4 and o["para"] < _insa_bedeli(s))
	if ihale_aktif:
		_ihale_butonlarini_ayarla()
	hayir_butonu.disabled = kontrol
	karti_kapat_butonu.disabled = kontrol
	kefalet_butonu.disabled = kontrol
	yat_butonu.disabled = kontrol
	tamam_butonu.disabled = kontrol
	sat_butonu.disabled = kontrol
	ihaleye_cikar_butonu.disabled = kontrol
	_insa_arayuzunu_yenile()
	_halk_arayuzunu_yenile()
	_kart_butonlarini_yenile()

# --- BAĞLANTI OLAYLARI (sunucu) ---
func _cevrimici_hazirla():
	Ag.oyun_sahnesi_kaydet(self)
	if multiplayer.is_server():
		_bilgi_goster("Diğer oyuncular bekleniyor...", 15.0)
		# Sahnesi bizden önce yüklenen istemcilere başlangıç durumunu "baslat"tan ÖNCE gönder
		for peer_id in Ag.hazir_peerler.keys():
			if peer_id != 1:
				Ag.oyun_komutu_gonder(peer_id, "durum", [_durum_al()])
		Ag.oyuncu_dustu.connect(func(i): _komut("dustu", [i]))
		Ag.oyuncu_geri_dondu.connect(_on_oyuncu_geri_dondu)
		Ag.oyuncu_sahneye_hazir.connect(_on_oyuncu_sahneye_hazir)
		# Yavaş bir telefon yüzünden oyun sonsuza kadar beklemesin
		get_tree().create_timer(15.0).timeout.connect(_baslangic_zaman_asimi)
		Ag.sahne_hazir()
	else:
		_senkron_bekleniyor = true
		_bilgi_goster("Oyuna bağlanılıyor...")
		Ag.oyun_sahnesi_kaydet(self)
		Ag.sahne_hazir()

func _baslangic_zaman_asimi():
	if is_inside_tree() and not _oyun_basladi_mi:
		_oyun_basladi_mi = true
		_komut("baslat")

func _on_oyuncu_sahneye_hazir(peer_id: int):
	if peer_id != 1:
		Ag.oyun_komutu_gonder(peer_id, "durum", [_durum_al()])
	_baslangici_kontrol_et()

func _baslangici_kontrol_et():
	if _oyun_basladi_mi:
		return
	for y in Ag.yuvalar:
		if not y["bot"] and y["bagli"] and not Ag.hazir_peerler.has(y["peer"]):
			return
	_oyun_basladi_mi = true
	_bilgi_goster("Herkes hazır!", 1.5)
	_komut("baslat")

func _on_oyuncu_geri_dondu(i: int, _peer_id: int):
	if not _devir_bekleyen.has(i):
		_devir_bekleyen.append(i)
	_komut("bilgi", [oyuncular[i]["isim"] + " geri döndü, sıradaki turdan itibaren oynayacak."])

func _oyuncu_dustu(i: int):
	oyuncular[i]["yapay_zeka"] = true
	_devir_bekleyen.erase(i)
	_bilgi_goster(oyuncular[i]["isim"] + " bağlantısı koptu. Geri dönene kadar bot oynuyor.")
	_butonlari_yenile()
	if online and multiplayer.is_server():
		_baslangici_kontrol_et()
		_bot_devral(i)

# Bağlantısı kopan oyuncunun bekleyen kararını bot versin
func _bot_devral(i: int):
	if i != aktif_oyuncu_indeksi or hareket_ediyor:
		return
	var o = oyuncular[i]
	if tapu_karti.visible:
		_bot_tapu_karari(harita_sirasi[o["konum"]])
	elif yukseltme_paneli.visible:
		var dy = harita_sirasi[o["konum"]]
		_bot_yukseltme_karari(int(sehirler[dy]["fiyat"] * [0.5, 0.75, 1.0, 1.5][mülkiyet_durumu[dy]["seviye"]]))
	elif sans_karti_paneli.visible:
		if _bekleyen_secimli:
			_bot_kart_secimi()
		else:
			_gecikmeli(1.0, "karti_kapat")
	elif hapishane_paneli.visible:
		_bot_hapis_karari()
	elif bildirim_paneli.visible and tamam_butonu.visible:
		_gecikmeli(1.0, "kalkan" if _bot_kalkan_kullanir_mi() else "tamam")
	elif satis_paneli.visible:
		ai_mulk_sat(satilabilir_mulkleri_getir(i))
	elif _ozerk_bekleyen != "":
		_bot_ozerk_karari()
	elif _tur_basi and not o["hapiste_mi"]:
		ai_hamle_yap()

# --- BOT KARARLARI (sadece sunucuda) ---
# Görünen altı olası inişin kira yükü. Zar sonucuna veya gizli kartlara bakmaz.
func _bot_kira_riski(i: int) -> int:
	var toplam = 0
	for adim in range(1, 7):
		toplam += _bot_inis_kirasi(i, adim)
	return mini(450, ceili(toplam / 6.0 * float(_kisilik(i).get("risk_yedegi", 1.0))))

func _bot_inis_kirasi(i: int, adim: int) -> int:
	var s = harita_sirasi[(oyuncular[i].konum + adim) % harita_sirasi.size()]
	if not mülkiyet_durumu.has(s): return 0
	var sahip = mülkiyet_durumu[s].sahip
	if sahip == i or _kira_muaf_mi(i, sahip): return 0
	var kira = _kira_hesapla(s)
	return roundi(kira * 0.5) if oyuncular[sahip].hapiste_mi else kira

# 1d6 ile 1d6 + 1d3 için olası 18 sonucun kira ve başlangıç geliri farkı.
func _bot_ekstra_farki(i: int) -> float:
	var fark = 0
	for adim in range(1, 10):
		var agirlik = mini(3, mini(adim - 1, 10 - adim)) - (3 if adim <= 6 else 0)
		if agirlik == 0: continue
		var maas = tur_maasi if oyuncular[i].konum + adim >= harita_sirasi.size() else 0
		fark += agirlik * (maas - _bot_inis_kirasi(i, adim))
	return fark / 18.0

func _bot_alir_mi(i: int, sehir: String) -> bool:
	var kalan = oyuncular[i].para - sehirler[sehir].fiyat
	var yedek = maxi(_bot_kira_riski(i), int(_kisilik(i).alim_yedek))
	if _grubu_tamamlar_mi(i, sehir): yedek = ceili(yedek * 0.5)
	return kalan >= yedek

func _bot_tapu_karari(sehir: String):
	await get_tree().create_timer(1.0).timeout
	if not is_inside_tree(): return
	var i = aktif_oyuncu_indeksi
	if _bot_alir_mi(i, sehir):
		_komut("satin_al", [sehir])
	else:
		_komut("pas_gec")

func _bot_yukseltme_karari(bedel: int):
	await get_tree().create_timer(1.5).timeout
	if not is_inside_tree(): return
	if oyuncular[aktif_oyuncu_indeksi]["para"] - bedel >= maxi(_bot_kira_riski(aktif_oyuncu_indeksi), int(_kisilik(aktif_oyuncu_indeksi)["yukselt_yedek"])):
		_komut("evet")
	else:
		_komut("hayir")

func _bot_hapis_karari():
	await get_tree().create_timer(2.0).timeout
	if not is_inside_tree(): return
	# İçeride kira yarıya iner, ihale ve takas kapanır: şehri çok olan bot kefaleti daha kolay öder
	var esik = maxi(300, int(_kisilik(aktif_oyuncu_indeksi)["kefalet"]))
	if _sehirleri(aktif_oyuncu_indeksi).size() >= 4:
		esik = mini(esik, 450)
	if oyuncular[aktif_oyuncu_indeksi]["para"] >= esik:
		_komut("kefalet")
	else:
		_komut("yat")

# --- KISA BİLGİ YAZISI (ekranın üstünde) ---
func _bilgi_goster(metin: String, sure := 4.0, renk := Color(1, 0.82, 0.3), oncelikli := false):
	if egitim or _bilgi_etiketi == null:
		return
	# Ekranda önemli bir mesaj varsa yenisi sıraya girer (en fazla 3); yoksa hemen gösterilir
	if _bilgi_kutusu.visible and _bilgi_sayaci > 0 and (_bilgi_oncelikli or not _bilgi_kuyrugu.is_empty()):
		if _bilgi_kuyrugu.size() < 3:
			_bilgi_kuyrugu.append([metin, sure, renk, oncelikli])
		return
	_bilgi_oncelikli = oncelikli
	_bilgi_etiketi.text = metin
	# Kısa yazı tek satırda kalır; uzunsa en fazla BILGI_YAZI_MAKS genişliğinde alt satıra geçer
	var yazi_tipi = _bilgi_etiketi.get_theme_font("font")
	var yazi_boyu = _bilgi_etiketi.get_theme_font_size("font_size")
	var genislik = yazi_tipi.get_string_size(metin, HORIZONTAL_ALIGNMENT_LEFT, -1, yazi_boyu).x + 4
	_bilgi_etiketi.custom_minimum_size.x = minf(genislik, BILGI_YAZI_MAKS)
	_bilgi_stili.border_color = renk
	_bilgi_kutusu.visible = true
	_bilgi_sayaci = sure
	# Küçük bir "belirme" animasyonu
	_bilgi_kutusu.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(_bilgi_kutusu, "modulate:a", 1.0, 0.25)

# Bilgi şeridi ekranın tam ortasında, üstteki şehir kartlarının hemen altındaki bantta durur.
# Bakiye paneli ve tur göstergesi bu bandın altına indirildi (SOL_PANEL_KAYMA), ikisi çakışmaz.
const BILGI_YAZI_MAKS := 1160.0   # şerit en fazla x=340..1580 arası; uzun yazı 2 satıra iner
const SOL_PANEL_KAYMA := 100.0    # bakiye paneli 244 → 344, gösterge 472 → 572

func _bilgi_kutusunu_kur():
	# Şehir kartlarının hemen altında yuvarlak köşeli bilgi şeridi; uzun yazılar aşağı doğru iki satıra iner
	var merkez = HBoxContainer.new()
	merkez.alignment = BoxContainer.ALIGNMENT_CENTER
	merkez.anchor_left = 0.0
	merkez.anchor_right = 1.0
	merkez.offset_top = 212
	merkez.offset_bottom = 420
	merkez.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(merkez)
	
	var kutu = PanelContainer.new()
	kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kutu.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	_bilgi_stili = StyleBoxFlat.new()
	_bilgi_stili.bg_color = Color(0.05, 0.07, 0.1, 0.88)
	_bilgi_stili.set_corner_radius_all(36)
	_bilgi_stili.set_border_width_all(3)
	_bilgi_stili.border_color = Color(1, 0.82, 0.3)
	_bilgi_stili.shadow_color = Color(0, 0, 0, 0.45)
	_bilgi_stili.shadow_size = 14
	_bilgi_stili.content_margin_left = 40
	_bilgi_stili.content_margin_right = 40
	_bilgi_stili.content_margin_top = 10
	_bilgi_stili.content_margin_bottom = 12
	kutu.add_theme_stylebox_override("panel", _bilgi_stili)
	merkez.add_child(kutu)
	
	_bilgi_etiketi = Label.new()
	_bilgi_etiketi.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_bilgi_etiketi.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_bilgi_etiketi.add_theme_font_size_override("font_size", 32)
	_bilgi_etiketi.add_theme_color_override("font_color", Color.WHITE)
	_bilgi_etiketi.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kutu.add_child(_bilgi_etiketi)
	
	_bilgi_kutusu = merkez
	_bilgi_kutusu.hide()

	# Bakiye panelini bilgi şeridinin altına indir (sahne dosyasına dokunmadan, kodla)
	$Arayuz/OyuncuPaneli.position.y += SOL_PANEL_KAYMA

# ==========================================
# OYUN
# ==========================================
func _para_sesini_tek_cal():
	if para_sesi_player:
		para_sesi_player.stop()
		para_sesi_player.play(0)

func _ready():
	online = not egitim and Ag.online and Ag.oyun_basladi
	_modu_yukle("dunya" if egitim else str(Ag.oyun_ayarlari.get("mod", ModTanimi.VARSAYILAN)))
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	tapu_karti.hide()
	bildirim_paneli.hide()
	oyun_bitti_paneli.hide()
	yukseltme_paneli.hide()
	sans_karti_paneli.hide()
	hapishane_paneli.hide()
	zar_paneli.hide()
	satis_paneli.hide()
	ihale_paneli.hide()
	zar_secim_paneli.hide()
	duraklatma_ekrani.hide()

	# --- YENİ: DURAKLATMA MENÜSÜ SİNYAL BAĞLANTILARI ---
	tam_ekran_butonu.toggled.connect(_on_tam_ekran_degisti)
	hiz_slider.value_changed.connect(_on_hiz_degisti)
	muzik_slider.value_changed.connect(_on_muzik_degisti)
	efekt_slider.value_changed.connect(_on_efekt_degisti)
	devam_butonu.pressed.connect(_on_devam_basildi)
	yeniden_baslat_butonu_menu.pressed.connect(_on_yeniden_baslat_basildi)
	ana_menu_butonu.pressed.connect(_on_ana_menu_basildi)
	ayarlar_butonu.pressed.connect(oyunu_duraklat_veya_devam_et)
	# Kodla sonradan eklenen arayüz parçaları (inşaat butonu, gösterge, uçan yazılar...)
	# Ayarlar ekranının üstüne çıkmasın: her yeni eklemede Ayarlar en üste alınır
	$Arayuz.child_entered_tree.connect(func(_n): _ayarlari_en_uste_al.call_deferred())
	# Başlangıç değerlerini senkronize et
	var muzik_bus = AudioServer.get_bus_index("Muzik")
	var efekt_bus = AudioServer.get_bus_index("Efekt")
	muzik_slider.value = AudioServer.get_bus_volume_db(muzik_bus)
	efekt_slider.value = AudioServer.get_bus_volume_db(efekt_bus)
	var mevcut_mod = DisplayServer.window_get_mode()
	tam_ekran_butonu.button_pressed = (mevcut_mod == DisplayServer.WINDOW_MODE_FULLSCREEN or mevcut_mod == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)

	# Çevrimiçi oyunda oyun hızı herkeste aynı olmalı ve oyun tek kişi tarafından yeniden başlatılamaz
	if online:
		Engine.time_scale = 1.0
		hiz_slider.hide()
		var hiz_etiketi = duraklatma_ekrani.get_node_or_null("Panel/VBoxContainer/Label2")
		if hiz_etiketi: hiz_etiketi.hide()
		yeniden_baslat_butonu_menu.hide()
		yeniden_baslat_butonu.text = "ANA MENÜ"

	# Üstte kısa bilgi şeridi
	_bilgi_kutusunu_kur()

	# Renk grupları, enflasyon ayarı ve yeni arayüz parçaları
	_gruplari_hazirla()
	var enf_modu = 1 if egitim else int(Ag.oyun_ayarlari.get("enflasyon", 1))
	if enf_modu == 0:
		enf_aralik = 0
	elif enf_modu == 2:
		enf_aralik = 8
		enf_oran = 0.25
	else:
		enf_aralik = 10
		enf_oran = 0.2
	_grup_seritlerini_ciz()
	_halk_barlarini_kur()
	_gostergeyi_kur()
	_insa_arayuzunu_kur()
	_halk_arayuzunu_kur()
	_desteyi_kur()
	_kart_arayuzunu_kur()
	taktiksel_zar_butonu.text = taktiksel_zar_butonu.text.replace("TL", pb)   # sahnedeki yazı moda göre
	_ekstra_buton_metni = taktiksel_zar_butonu.text
	_tepki_arayuzunu_kur()
	_dunya_orijin = position

	# ----------------------------------------------------

	oyuncular = [
		{"isim": "Oyuncu 1", "para": 1500, "konum": 0, "renk": Color.RED, "piyon": piyon_kirmizi, "hapiste_mi": false, "hapis_turu": 0, "yapay_zeka": false, "aktif_mi": true, "kartlar": []},
		{"isim": "Bot 1", "para": 1500, "konum": 0, "renk": Color.BLUE, "piyon": piyon_mavi, "hapiste_mi": false, "hapis_turu": 0, "yapay_zeka": true, "aktif_mi": true, "kartlar": []},
		{"isim": "Bot 2", "para": 1500, "konum": 0, "renk": Color.YELLOW, "piyon": piyon_sari, "hapiste_mi": false, "hapis_turu": 0, "yapay_zeka": true, "aktif_mi": true, "kartlar": []},
		{"isim": "Bot 3", "para": 1500, "konum": 0, "renk": Color.GREEN, "piyon": piyon_yesil, "hapiste_mi": false, "hapis_turu": 0, "yapay_zeka": true, "aktif_mi": true, "kartlar": []}
	]
	for o in oyuncular:
		o["ist"] = {"kira_aldi": 0, "kira_odedi": 0, "hapis": 0, "insa": 0, "kurtulus": 0, "takas": 0}
		o["hain"] = false
		o["para"] = _baslangic_parasi()
	if online:
		for i in range(4):
			if i < Ag.yuvalar.size():
				var y = Ag.yuvalar[i]
				oyuncular[i]["yapay_zeka"] = y["bot"] or not y["bagli"]
	if Global.oyuncu_sayisi == 2:
		oyuncular[2]["aktif_mi"] = false
		oyuncular[2]["piyon"].hide()
		oyuncular[3]["aktif_mi"] = false
		oyuncular[3]["piyon"].hide()
	elif Global.oyuncu_sayisi == 3:
		oyuncular[3]["aktif_mi"] = false
		oyuncular[3]["piyon"].hide()

	for i in range(4):
		var ayarlar = Global.oyuncu_ayarlari[i]
		oyuncular[i]["isim"] = ayarlar["isim"]
		oyuncular[i]["renk"] = ayarlar["renk"]

		var p = oyuncular[i]["piyon"]
		var araba_sprite = null

		for alt_dugum in p.get_children():
			if alt_dugum is Sprite2D:
				araba_sprite = alt_dugum
				break

		if araba_sprite != null:
			araba_sprite.texture = araba_kaplamalari[ayarlar["araba_indeksi"]]
			araba_sprite.modulate = ayarlar["renk"]
			araba_sprite.scale = Vector2(0.18, 0.18)
			araba_sprite.rotation_degrees = 90

	for i in range(4):
		eski_bakiyeler[i] = oyuncular[i]["para"]
	arayuzu_guncelle()

	var buton_baglantilari = [
		[satin_al_butonu, _on_satin_al_basildi],
		[pas_gec_butonu, _on_pas_gec_basildi],
		[tamam_butonu, _on_tamam_basildi],
		[yeniden_baslat_butonu, _on_yeniden_baslat_basildi],
		[evet_butonu, _on_evet_basildi],
		[hayir_butonu, _on_hayir_basildi],
		[karti_kapat_butonu, _on_karti_kapat_basildi],
		[kefalet_butonu, _on_kefalet_basildi],
		[yat_butonu, _on_yat_basildi],
		[sat_butonu, _on_sat_butonu_basildi],
		[ihaleye_cikar_butonu, _on_ihaleye_cikar_basildi],
		[teklif_butonu, _on_teklif_butonu_basildi],
		[pas_butonu, _on_pas_butonu_basildi],
		[normal_zar_butonu, _on_normal_zar_basildi],
		[taktiksel_zar_butonu, _on_taktiksel_zar_basildi]
	]

	for baglanti in buton_baglantilari:
		if baglanti[0]:
			for c in baglanti[0].pressed.get_connections():
				baglanti[0].pressed.disconnect(c.callable)
			baglanti[0].pressed.connect(baglanti[1])

	if karar_timer:
		for c in karar_timer.timeout.get_connections():
			karar_timer.timeout.disconnect(c.callable)
		karar_timer.timeout.connect(_on_sure_bitti)

	if ihale_timer:
		for c in ihale_timer.timeout.get_connections():
			ihale_timer.timeout.disconnect(c.callable)
		ihale_timer.timeout.connect(_on_ihale_timer_timeout)

	if _yetkili():
		_desteyi_karistir()
	_desteyi_ciz()
	piyonlarin_konumlarini_duzenle()
	_tum_kiralari_guncelle()
	_gostergeyi_guncelle()
	if egitim:
		set_process_input(false)
		set_process(false)
		_tur_basi = true
		_salla_ipucu_gosterildi = true
		ayarlar_butonu.hide()
		_tepki_butonu.hide()
	else:
		_mobil_panelleri_kur()
		if online:
			_cevrimici_hazirla()
		else:
			siradaki_turu_baslat()



# Geniş pencereler açıkken arkadaki yarım sütunları ve zarları gizle.
var _genis_paneller: Array = []

func _mobil_panelleri_kur():
	for dugum in [$Arayuz/OyuncuPaneli, _gosterge.get_parent(), _tepki_butonu, _tepki_paneli, zar_paneli]:
		dugum.position.x -= 24
	bildirim_paneli.scale = Vector2.ONE * 1.31
	hapishane_paneli.scale = Vector2.ONE * 1.52
	satis_paneli.scale = Vector2.ONE * 1.45
	var ayar = duraklatma_ekrani.get_node("Panel")
	var liste = ayar.get_node("VBoxContainer")
	liste.add_theme_constant_override("separation", 10)
	for c in liste.get_children():
		if c is Button: c.custom_minimum_size.y = 58
		if c is HSlider: c.custom_minimum_size.y = 36
	ayar.size = Vector2(560, 664)
	ayar.pivot_offset = ayar.size / 2.0
	ayar.position = (duraklatma_ekrani.size - ayar.size) / 2.0
	ayar.scale = Vector2.ONE * 1.48
	ayar.add_theme_stylebox_override("panel", _stil_kutusu(Color("102337"), 22, Color("477083"), 2))
	_genis_paneller = [_insa_paneli, _takas_paneli, _takas_gelen_paneli, sans_karti_paneli, oyun_bitti_paneli]
	if _halk_paneli:
		_genis_paneller.append_array([_halk_paneli, _ozerk_paneli])
	for p in _genis_paneller:
		p.visibility_changed.connect(_yan_panelleri_guncelle)
	_yan_panelleri_guncelle()

func _yan_panelleri_guncelle():
	if not is_inside_tree() or is_queued_for_deletion(): return
	var goster = not _genis_paneller.any(func(p): return is_instance_valid(p) and p.visible)
	$Arayuz/OyuncuPaneli.visible = goster
	_gosterge.get_parent().visible = goster
	_tepki_butonu.visible = goster
	$SansDestesi.visible = goster
	# Zarın oyun akışının belirlediği görünürlük durumunu koru.
	zar_paneli.modulate.a = 1.0 if goster else 0.0
	if not goster: _tepki_paneli.hide()

# Yalnızca skor tablosundaki adı kısalt, bakiye ve durum aynı satırda kalsın.
func _bakiye_adi(ad: String, ek: String, aktif: bool) -> String:
	var font = bakiye_etiketi.get_theme_font("bold_font" if aktif else "normal_font")
	var son = ek.replace("[color=#ff4444]", "").replace("[/color]", "")
	var bas = "▶ " if aktif else "   "
	var n = ad.length()
	while n > 1 and font.get_string_size(bas + ad + son, HORIZONTAL_ALIGNMENT_LEFT, -1, 20).x > 278:
		n -= 1
		ad = ad.left(n) + "…"
	return ad

func arayuzu_guncelle():
	var bakiye_metni = ""

	for i in range(Global.oyuncu_sayisi):
		var o = oyuncular[i]

		if o["aktif_mi"]:
			if eski_bakiyeler.size() > 0:
				var fark = o["para"] - eski_bakiyeler[i]
				if fark != 0:
					if konsey != null and sonuc_var:
						_konsey_farklari[i] = fark
					else:
						bakiye_degisim_animasyonu_oynat(i, fark)
					eski_bakiyeler[i] = o["para"]

			var hex_renk = o["renk"].lightened(0.48 if o["renk"].get_luminance() < 0.3 else 0.16).to_html(false)
			var ek = ""
			if o.get("hain", false):
				ek += " [color=#ff4444][HAİN][/color]"
			if online and i == Ag.yerel_indeks:
				ek = " (sen)"
			elif online and o["yapay_zeka"] and i < Ag.yuvalar.size() and not Ag.yuvalar[i]["bot"]:
				ek = " (bağlantı yok)"

			var aktif = i == aktif_oyuncu_indeksi
			var son = ek + " : " + str(o["para"]) + " " + _para_simgesi()
			var satir = "[color=#" + hex_renk + "]" + ("▶ " if aktif else "   ") + _bakiye_adi(o["isim"], son, aktif) + son + "[/color]"
			bakiye_metni += ("[b]" + satir + "[/b]" if aktif else satir) + "\n" + _el_satiri(o) + "\n"
		else:
			bakiye_metni += "[color=gray]   " + _bakiye_adi(o["isim"], " : (İFLAS)", false) + " : (İFLAS)[/color]\n\n"

	if bakiye_etiketi:
		bakiye_etiketi.text = bakiye_metni

func sirayi_sonraki_oyuncuya_gecir():
	if egitim: return
	var onceki = aktif_oyuncu_indeksi
	# Borca girip mülk satarak ayakta kalan oyuncu
	if _borca_dusenler.has(onceki):
		_borca_dusenler.erase(onceki)
		if oyuncular[onceki]["aktif_mi"] and oyuncular[onceki]["para"] >= 0:
			oyuncular[onceki]["ist"]["kurtulus"] += 1
	var dongu_korumasi = 0
	while dongu_korumasi < 4:
		aktif_oyuncu_indeksi = (aktif_oyuncu_indeksi + 1) % 4
		if oyuncular[aktif_oyuncu_indeksi]["aktif_mi"]:
			break
		dongu_korumasi += 1
	# Sıra başa döndüyse bir tur tamamlandı
	if aktif_oyuncu_indeksi <= onceki:
		_tur_tamamlandi()
		if _halk_acik() and tur_sayaci % 5 == 0:
			zar_paneli.hide()
			if _yetkili():
				_durum_yayinla()
				var yeni = _gundem_sec()
				if yeni == -1:
					_komut("devam_k")
				else:
					_komut("konsey", [yeni, 15.0])
			return

	arayuzu_guncelle()
	zar_paneli.hide()
	siradaki_turu_baslat()

func siradaki_turu_baslat():
	# Sunucu: geri dönen oyunculara kontrolü tur başında geri ver
	if online and multiplayer.is_server():
		for i in _devir_bekleyen:
			if i < Ag.yuvalar.size() and Ag.yuvalar[i]["bagli"]:
				oyuncular[i]["yapay_zeka"] = false
		_devir_bekleyen.clear()

	# Borç senedi muafiyeti, senedi veren oyuncunun sırası gelince biter
	var gecerli_muaf = []
	for m in _muafiyetler:
		if int(m["alan"]) != aktif_oyuncu_indeksi and oyuncular[int(m["odeyen"])]["aktif_mi"] and oyuncular[int(m["alan"])]["aktif_mi"]:
			gecerli_muaf.append(m)
	_muafiyetler = gecerli_muaf

	_tur_basi = true
	_takas_sayisi = 0
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]

	if o_oyuncu["hapiste_mi"] and o_oyuncu["hapis_turu"] == 2:
		o_oyuncu["hapiste_mi"] = false
		o_oyuncu["hapis_turu"] = 0

	_durum_yayinla()
	arayuzu_guncelle()
	if _halk_acik() and not _halk_ipucu_gosterildi:
		_halk_ipucu_gosterildi = true
		_bilgi_goster("HALKIN SESİ: Ülkelerinin halkı kira topladıkça ve zamanla huzursuzlanır. HALK butonundan yatırım yap; memnuniyet 0'a inerse halk ayaklanır!", 7.0, Color(1, 0.8, 0.35), true)

	if _kontrol_bende():
		_titret(60)
		if online:
			_bilgi_goster("SIRA SENDE!", 2.5, o_oyuncu_rengi())

	if o_oyuncu["hapiste_mi"]:
		zar_at_ve_ilerle(false)
	else:
		if o_oyuncu["yapay_zeka"]:
			if _yetkili():
				ai_hamle_yap()
		elif _kontrol_bende():
			_zar_panelini_goster()

func o_oyuncu_rengi() -> Color:
	return oyuncular[aktif_oyuncu_indeksi]["renk"]

func _zar_panelini_goster():
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	taktiksel_zar_butonu.disabled = o_oyuncu["para"] < 100 and not _cift_zar_kartli()
	_ekstra_zar_secimini_sifirla()
	zar_secim_paneli.show()
	_insa_arayuzunu_yenile()
	if OS.has_feature("mobile") and not _salla_ipucu_gosterildi:
		_salla_ipucu_gosterildi = true
		_bilgi_goster("İpucu: Telefonu sallayarak zar atabilirsin! Ekstra zar için önce butona bas, sonra salla.", 4.0)

func _on_normal_zar_basildi():
	if not zar_secim_paneli.visible or not _kontrol_bende(): return
	_ekstra_zar_secimini_sifirla()
	_oyuncu_komutu("zar", [false])

# PC'de ekstra zar butona basınca direkt atılır.
# Telefonda önce seçilir ("Telefonu Salla!"), 100 TL ancak sallayınca düşer.
# Seçiliyken butona tekrar basılırsa sallamadan atılır.
func _on_taktiksel_zar_basildi():
	if not zar_secim_paneli.visible or not _kontrol_bende(): return
	if oyuncular[aktif_oyuncu_indeksi]["para"] < 100 and not _cift_zar_kartli(): return
	if OS.has_feature("mobile") and not _ekstra_zar_bekliyor:
		_ekstra_zar_bekliyor = true
		if _ekstra_buton_metni == "":
			_ekstra_buton_metni = taktiksel_zar_butonu.text
		taktiksel_zar_butonu.text = "SALLA!\n(KART)" if _cift_zar_kartli() else "SALLA!\n(-100 " + pb + ")"   # orijinal yazıdan geniş olmamalı, yoksa buton taşar
		taktiksel_zar_butonu.modulate = Color(1.25, 1.15, 0.6)
		_titret(40)
		_bilgi_goster("Ekstra zar seçildi — telefonu salla!", 2.5)
		return
	_ekstra_zar_at()

func _ekstra_zar_at():
	_ekstra_zar_secimini_sifirla()
	if oyuncular[aktif_oyuncu_indeksi]["para"] >= 100 or _cift_zar_kartli():
		_oyuncu_komutu("zar", [true])

func _ekstra_zar_secimini_sifirla():
	_ekstra_zar_bekliyor = false
	if _ekstra_buton_metni != "":
		taktiksel_zar_butonu.text = _ekstra_buton_yazisi()
	taktiksel_zar_butonu.modulate = Color.WHITE

func _zar_komutu(ekstra_zar: bool):
	_tur_basi = false
	if _takas_paneli:
		_takas_paneli.hide()
	if _halk_paneli:
		_halk_paneli.hide()
	zar_secim_paneli.hide()
	_insa_arayuzunu_yenile()
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	if ekstra_zar:
		if o_oyuncu["kartlar"].has("cift_zar"):
			o_oyuncu["kartlar"].erase("cift_zar")
			arayuzu_guncelle()
			_bilgi_goster(o_oyuncu["isim"] + " Çift Zar kartını kullandı: ekstra zar bedava!", 2.5, o_oyuncu["renk"])
		elif o_oyuncu["para"] >= 100:
			o_oyuncu["para"] -= 100
			eski_bakiyeler[aktif_oyuncu_indeksi] = o_oyuncu["para"]
			arayuzu_guncelle()
		else:
			ekstra_zar = false
	zar_at_ve_ilerle(ekstra_zar)

func _bot_insaat_sec(i: int) -> String:
	var butce = oyuncular[i].para - maxi(_bot_kira_riski(i), int(_kisilik(i).insa_yedek))
	var en_iyi = ""
	var puan = 0.0
	for s in _insa_secenekleri(i):
		var bedel = _insa_bedeli(s)
		if bedel > butce or bedel <= 0: continue
		var simdi = _kira_hesapla(s)
		var sonra = _kira_hesapla(s, mülkiyet_durumu[s].seviye + 1)
		var artis = sonra - simdi - _kira_halk_payi(s, sonra) + _kira_halk_payi(s, simdi)
		var getiri = float(artis) / bedel
		if getiri > puan:
			en_iyi = s
			puan = getiri
	return en_iyi

func ai_hamle_yap():
	await get_tree().create_timer(1.0).timeout
	if not is_inside_tree(): return
	# Grubunu tamamlamak için takas teklif edebilir; cevap gelene kadar bekler
	if _bot_takas_dene(aktif_oyuncu_indeksi):
		var bekle = 0.0
		while _takas_aktif and bekle < TAKAS_SURESI + 5:
			await get_tree().create_timer(0.5).timeout
			if not is_inside_tree(): return
			bekle += 0.5
		await get_tree().create_timer(0.8).timeout
		if not is_inside_tree(): return
	# Halkın Sesi: memnuniyeti düşen ülkelere yatırım (ve Kumarbaz için ara sıra ihanet)
	await _bot_halk_hamlesi()
	if not is_inside_tree(): return
	# Her kattan sonra bütçeyi ve dengeli inşaat koşullarını yeniden kontrol et.
	var kisilik = _kisilik(aktif_oyuncu_indeksi)
	for _kat in range(int(kisilik["insa_kat"])):
		var hedef = _bot_insaat_sec(aktif_oyuncu_indeksi)
		if hedef.is_empty(): break
		_komut("insa", [hedef])
		await get_tree().create_timer(0.7).timeout
		if not is_inside_tree(): return
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	var ekstra_zar_kullan = false

	if not o_oyuncu["hapiste_mi"] and o_oyuncu["para"] > int(kisilik["ekstra_para"]):
		# Avantajı yoksa bile risk seven bot bazen hızlanmayı seçer.
		var fark = _bot_ekstra_farki(aktif_oyuncu_indeksi)
		var sans = int(kisilik.ekstra)
		if fark < 0: sans = 0
		elif fark < 100: sans = roundi(sans * (0.3 + 0.7 * fark / 100.0))
		ekstra_zar_kullan = randi() % 100 < sans
	if not o_oyuncu["hapiste_mi"] and o_oyuncu["kartlar"].has("cift_zar"):
		ekstra_zar_kullan = true

	_komut("zar", [ekstra_zar_kullan])

func zar_at_ve_ilerle(ekstra_zar: bool):
	if hareket_ediyor or tapu_karti.visible or bildirim_paneli.visible or oyun_bitti_paneli.visible or yukseltme_paneli.visible or sans_karti_paneli.visible or hapishane_paneli.visible or satis_paneli.visible or ihale_paneli.visible or _ozerk_bekleyen != "":
		return

	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]

	if o_oyuncu["hapiste_mi"]:
		if o_oyuncu["hapis_turu"] == 1:
			if _kontrol_bende() and not o_oyuncu["yapay_zeka"]:
				hapis_yazisi.text = o_oyuncu["isim"] + ", HAPİSTESİN!\n\n300 " + pb + " kefalet ödeyip hemen zarı atabilir veya 1 tur içeride yatabilirsin.\n\nİçerideyken kiranın yarısını alırsın; ihaleye ve takasa katılamazsın."
			else:
				hapis_yazisi.text = o_oyuncu["isim"] + " HAPİSTE!\n\n300 " + pb + " kefalet ödeyip zarı atacak mı, yoksa 1 tur içeride mi yatacak?\n\nİçerideyken kiranın yarısını alır; ihaleye ve takasa katılamaz."
			_yaziyi_sigdir(hapis_yazisi, 21, 236.0, 462.0)
			kefalet_butonu.text = "300 " + pb + "\nKefalet Öde"
			kefalet_butonu.disabled = not _kontrol_bende()
			yat_butonu.disabled = not _kontrol_bende()
			kefalet_butonu.show()
			hapishane_paneli.show()
			if o_oyuncu["yapay_zeka"] and _yetkili():
				_bot_hapis_karari()
			return

	# Zarı sadece sunucu atar, sonuç herkese gönderilir
	if _yetkili():
		var zar1 = randi_range(1, 6)
		var zar2 = 0
		if ekstra_zar:
			zar2 = randi_range(1, 3)
		_komut("hareket", [zar1, zar2, ekstra_zar])

func _hareketi_oynat(zar1: int, zar2: int, ekstra_zar: bool):
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	_tur_basi = false
	hareket_ediyor = true

	var toplam_zar = zar1 + zar2

	zar_paneli.show()
	zar_gorseli.show()
	# Tek zar tepsinin ortasında, iki zar yan yana
	zar_gorseli.position = Vector2(104, 48) if ekstra_zar else Vector2(149, 48)
	if ekstra_zar:
		ekstra_zar_gorseli.show()
	else:
		ekstra_zar_gorseli.hide()

	var zar_kareleri = {6: 0, 5: 1, 4: 2, 3: 3, 2: 4, 1: 5}
	zar_gorseli.frame = zar_kareleri[zar1]
	if ekstra_zar:
		ekstra_zar_gorseli.frame = zar_kareleri[zar2]

	await zar_animasyonu_oynat()

	var curve = path_2d.curve
	for i in range(toplam_zar):
		o_oyuncu["konum"] += 1
		var basa_sardi = false

		if o_oyuncu["konum"] >= toplam_kare_sayisi:
			o_oyuncu["konum"] = 0
			basa_sardi = true
			o_oyuncu["para"] += tur_maasi
			arayuzu_guncelle()

		var guvenli_indeks = clampi(o_oyuncu["konum"], 0, curve.get_point_count() - 1)
		var hedef_pozisyon = curve.get_point_position(guvenli_indeks)
		var hedef_progress = curve.get_closest_offset(hedef_pozisyon)

		if basa_sardi:
			hedef_progress = curve.get_baked_length()

		var tween = create_tween()
		tween.tween_property(o_oyuncu["piyon"], "progress", hedef_progress, 0.25).set_trans(Tween.TRANS_SINE)
		await tween.finished

		if basa_sardi:
			o_oyuncu["piyon"].progress = 0.0

		await get_tree().create_timer(0.05).timeout

	_kareye_vardi()

# Araba bir kareye vardığında o karenin olayı: şans kartı, hapis, kira, tapu.
# Zar hareketinden sonra ve kartla gidilen karelerde (Bayram trafiği, Uçak bileti) kullanılır.
func _kareye_vardi():
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	hareket_ediyor = false
	piyonlarin_konumlarini_duzenle()
	var durulan_yer = harita_sirasi[o_oyuncu["konum"]]

	if durulan_yer == "Sans_Karti":
		sans_kartini_cek(o_oyuncu)
	elif durulan_yer == "Hapishane":
		if o_oyuncu["kartlar"].has("torpil"):
			o_oyuncu["kartlar"].erase("torpil")
			arayuzu_guncelle()
			bildirim_yazisi.text = "[center]\n\n\n[font_size=20][b][color=#55dd77]TORPİL![/color][/b][/font_size]\n\nPolis çevirmesinde tanıdık çıktı. Torpil kartın kullanıldı, hapse girmiyorsun![/center]"
		else:
			o_oyuncu["hapiste_mi"] = true
			o_oyuncu["hapis_turu"] = 1
			o_oyuncu["ist"]["hapis"] += 1
			arayuzu_guncelle()
			_rastgele_bot_tepkisi(aktif_oyuncu_indeksi, 0, 0.6)
			if _kontrol_bende():
				_titret(300)
			bildirim_yazisi.text = "[center]\n\n\n[font_size=20][b][color=#ff3333]KADER MAHKÛMU![/color][/b][/font_size]\n\nPolis çevirmesine takıldın. Doğruca hapishaneye gidiyorsun![/center]"
		tamam_butonu.disabled = not _kontrol_bende()
		bildirim_paneli.show()
		if o_oyuncu["yapay_zeka"] and _yetkili():
			_gecikmeli(2.0, "tamam")

	elif sehirler.has(durulan_yer):
		if mülkiyet_durumu.has(durulan_yer):
			var sahip_indeksi = mülkiyet_durumu[durulan_yer]["sahip"]
			var mevcut_seviye = mülkiyet_durumu[durulan_yer]["seviye"]

			if sahip_indeksi == aktif_oyuncu_indeksi:
				if mevcut_seviye < 4:
					var yukseltme_bedeli = _insa_bedeli(durulan_yer)

					evet_butonu.disabled = not _kontrol_bende() or o_oyuncu["para"] < yukseltme_bedeli
					hayir_butonu.disabled = not _kontrol_bende()
					yukseltme_panelini_goster(durulan_yer)

					if o_oyuncu["yapay_zeka"] and _yetkili():
						_bot_yukseltme_karari(yukseltme_bedeli)
				else:
					sirayi_sonraki_oyuncuya_gecir()
			else:
				var kira_bedeli = _kira_hesapla(durulan_yer)
				# Ev sahibi hapisteyse kiranın yarısını alır
				var sahip_hapiste = oyuncular[sahip_indeksi]["hapiste_mi"]
				if sahip_hapiste:
					kira_bedeli = int(round(kira_bedeli * 0.5))
				bekleyen_kira["aktif"] = false
				if _kira_muaf_mi(aktif_oyuncu_indeksi, sahip_indeksi):
					# Borç senedi: senedi veren oyuncunun şehirlerinde bu tur kira yok
					bildirim_yazisi.text = _kelime("[center]\n[font_size=20][b][color=#7fd4ff]BORÇ SENEDİ![/color][/b][/font_size]\n\n" + oyuncular[sahip_indeksi]["isim"] + " oyuncusuna ait " + _buyuk_ad(durulan_yer) + " şehrine bastın.\n\nBorç senedi sayesinde bu turluk kira ödemiyorsun.\n\n[s]" + str(kira_bedeli) + " " + pb + "[/s][/center]")
				else:
					# Kiranın neden yüksek olduğunu söyle: tekel ve/veya enflasyon
					var aciklama = "(Tamam'a bastığında bakiyenden düşülecektir)"
					var notlar = []
					if _tekel_mi(sahip_indeksi, durulan_yer):
						notlar.append("[color=gold]Tekel[/color]")
					if enf_kademe > 0:
						notlar.append("[color=#ff7766]enflasyon ×" + _carpan_yazisi() + "[/color]")
					if sahip_hapiste:
						notlar.append("[color=#7fd4ff]Ev sahibi hapiste: yarım kira[/color]")
					if _huzursuz_mu(durulan_yer):
						notlar.append("[color=#ff8866]halk grevde: kira " + _yuzde(1.0 - _hp("huzursuzluk_kira", 0.75)) + " az[/color]")
					if _kira_halk_payi(durulan_yer, 100) > 0:
						notlar.append("[color=#ffd34d]halk anlaşması: kiranın " + _yuzde(_hp("anlasma_payi", 0.4)) + "'ı halka[/color]")
					if not notlar.is_empty():
						aciklama = " · ".join(PackedStringArray(notlar))
					if o_oyuncu["kartlar"].has("kira_kalkani"):
						var kalkan_notu = "[color=#55dd77][b]Elinde Kira Kalkanı var![/b][/color]"
						aciklama = kalkan_notu if notlar.is_empty() else aciklama + "\n" + kalkan_notu

					bekleyen_kira = {"aktif": true, "odeyen": aktif_oyuncu_indeksi, "alan": sahip_indeksi, "miktar": kira_bedeli, "sehir": durulan_yer}
					bildirim_yazisi.text = "[center][font_size=23][b][color=#ffaa00]KİRA ÖDEMESİ[/color][/b][/font_size]\n\n" + _buyuk_ad(durulan_yer) + "  ·  Sahibi: " + oyuncular[sahip_indeksi]["isim"] + "\n[b]Ödenecek kira: " + str(kira_bedeli) + " " + pb + "[/b]\n\n" + aciklama + "[/center]"
					if _kontrol_bende():
						_titret(220)
				tamam_butonu.disabled = not _kontrol_bende()
				_kalkan_dugmesini_ayarla(bekleyen_kira["aktif"] and o_oyuncu["kartlar"].has("kira_kalkani"))
				bildirim_paneli.show()

				if o_oyuncu["yapay_zeka"] and _yetkili():
					if _bot_kalkan_kullanir_mi():
						_gecikmeli(2.0, "kalkan")
					else:
						_gecikmeli(2.0, "tamam")
		elif _ozerk.has(durulan_yer):
			_ozerk_panelini_goster(durulan_yer)
		else:
			tapu_kartini_goster(durulan_yer)
	else:
		sirayi_sonraki_oyuncuya_gecir()

# ==========================================
# ŞANS DESTESİ: ÇEKME, GÖSTERME, SEÇİM VE ETKİLER
# ------------------------------------------
# Desteyi sadece sunucu tutar ve karıştırır. Çekilen kart, destede kalan sayı ve
# kartın zarı (piyango, yazı tura) herkese "sans_karti" komutuyla gider. Seçim
# isteyen kartlarda kartı çeken oyuncu "kart_secim" gönderir, etki her cihazda
# aynı sırayla uygulanır.
# ==========================================
# Sunucu: desteyi elde tutulan kartlar hariç yeniden karıştırır
func _desteyi_karistir():
	var liste: Array = KART_BILGILERI.keys().duplicate()
	for o in oyuncular:
		for kart in o.get("kartlar", []):
			liste.erase(kart)
	liste.shuffle()
	if not _test_destesi_kullanildi:
		_test_destesi_kullanildi = true
		for i in range(TEST_DESTESI.size() - 1, -1, -1):
			var t = str(TEST_DESTESI[i])
			if liste.has(t):
				liste.erase(t)
				liste.append(t)
	_deste = liste
	_deste_kalan = _deste.size()

func sans_kartini_cek(_oyuncu):
	# Kartı sadece sunucu çeker
	if not _yetkili():
		return
	var karisti = false
	if _deste.is_empty():
		_desteyi_karistir()
		karisti = true
	var kart = str(_deste.pop_back())
	_komut("sans_karti", [kart, _deste.size(), randi_range(1, 6), karisti])

func sans_kartini_goster(kart: String, kalan: int, ek: int, karisti: bool):
	if not KART_BILGILERI.has(kart):
		kart = "vergi_affi"
	_deste_kalan = kalan
	_desteyi_ciz()
	if karisti:
		_bilgi_goster("Şans destesi karıştırıldı!", 2.0)

	_bekleyen_kart = kart
	_bekleyen_ek = ek
	var secenekler = _kart_secenekleri(kart)
	_bekleyen_secimli = not secenekler.is_empty()
	_kart_panelini_doldur(kart, secenekler)

	if sans_karti_sesi_player:
		sans_karti_sesi_player.stop()
		sans_karti_sesi_player.play(0)
	if _kontrol_bende():
		_titret(60)

	sans_karti_paneli.visible = true
	_kart_animasyonu()

	if oyuncular[aktif_oyuncu_indeksi]["yapay_zeka"] and _yetkili():
		if _bekleyen_secimli:
			_bot_kart_secimi()
		else:
			_gecikmeli(3.0, "karti_kapat")

func _on_karti_kapat_basildi():
	if not sans_karti_paneli.visible or _bekleyen_secimli or not _kontrol_bende(): return
	_oyuncu_komutu("karti_kapat")

func _karti_kapat():
	if not sans_karti_paneli.visible:
		return
	sans_karti_paneli.hide()
	await _kart_etkisini_uygula(_bekleyen_kart, "")

func _on_kart_secenek_basildi(deger: String):
	if not sans_karti_paneli.visible or not _bekleyen_secimli or not _kontrol_bende():
		return
	for b in _kart_secenek_izgara.get_children():
		if b is Button:
			b.disabled = true
	_oyuncu_komutu("kart_secim", [_bekleyen_kart, deger])
	# İstek bir sebeple kabul edilmezse butonlar tekrar açılsın
	get_tree().create_timer(2.0).timeout.connect(_kart_butonlarini_yenile)

func _kart_secimi(kart: String, deger: String):
	if not sans_karti_paneli.visible or kart != _bekleyen_kart:
		return
	sans_karti_paneli.hide()
	await _kart_etkisini_uygula(kart, deger)

# Kartın seçenekleri (oyuncular ya da şehirler). Boş dizi: kart seçim beklemez.
# Her cihaz aynı oyun durumundan aynı listeyi üretir.
func _kart_secenekleri(kart: String) -> Array:
	var liste = []
	var ben = aktif_oyuncu_indeksi
	if str(KART_BILGILERI[kart]["tur"]) == "oyuncu":
		for i in range(4):
			if i == ben or not oyuncular[i]["aktif_mi"]:
				continue
			if (kart == "yer_degistirme" or kart == "hapse_yolla") and oyuncular[i]["hapiste_mi"]:
				continue
			var bilgi = str(oyuncular[i]["para"]) + " " + pb
			if kart in ["dogum_gunu", "borc_senedi"]:
				var gelir = _aktarilabilir(i, 100 if kart == "dogum_gunu" else 150)
				bilgi = "+%d %s  →  %d %s" % [gelir, pb, oyuncular[ben]["para"] + gelir, pb]
			elif kart == "yer_degistirme":
				var kare = harita_sirasi[oyuncular[i]["konum"]]
				bilgi = _gorunen_ad(kare)
				if kare.begins_with("Sans"):
					bilgi = "Şans kartı"
				elif kare == "Baslangic":
					bilgi = "Başlangıç"
			liste.append({"deger": str(i), "yazi": oyuncular[i]["isim"] + "\n" + bilgi, "renk": oyuncular[i]["renk"], "aktif": true})
	elif kart == "ucak_bileti":
		for s in harita_sirasi:
			if sehirler.has(s) and not mülkiyet_durumu.has(s):
				liste.append({"deger": s, "yazi": _gorunen_ad(s) + "\n" + str(sehirler[s]["fiyat"]) + " " + pb, "renk": sehirler[s]["renk"], "aktif": true})
	elif kart == "komsu_pazarligi":
		for s in harita_sirasi:
			if not mülkiyet_durumu.has(s):
				continue
			var sahip = int(mülkiyet_durumu[s]["sahip"])
			if sahip == ben or not oyuncular[sahip]["aktif_mi"] or int(mülkiyet_durumu[s]["seviye"]) > 0 or _tekel_mi(sahip, s):
				continue
			var fiyat = sehirler[s]["fiyat"]
			var detay = "%s  ·  %d %s\n%s\n%s" % [_gorunen_ad(s), fiyat, pb, oyuncular[sahip]["isim"], _kalan_para(oyuncular[ben]["para"], fiyat)]
			liste.append({"deger": s, "yazi": detay, "renk": oyuncular[sahip]["renk"], "aktif": oyuncular[ben]["para"] >= fiyat})
		if not liste.is_empty():
			liste.append({"deger": "-", "yazi": "Vazgeç", "renk": Color(0.45, 0.4, 0.35), "aktif": true})
	return liste

func _kart_secimi_gecerli(kart: String, deger: String) -> bool:
	if not KART_BILGILERI.has(kart):
		return false
	for s in _kart_secenekleri(kart):
		if str(s["deger"]) == deger and s["aktif"]:
			return true
	return false

# Kartın etkisi (her cihazda aynı sırayla). Sonunda tur biter ya da gidilen karenin olayı başlar.
func _kart_etkisini_uygula(kart: String, deger: String):
	var ben = aktif_oyuncu_indeksi
	var o = oyuncular[ben]
	var ek = _bekleyen_ek
	var t = int(deger) if deger.is_valid_int() else -1
	if t >= 0 and (t == ben or t > 3 or not oyuncular[t]["aktif_mi"]):
		t = -1
	_bekleyen_kart = ""
	_bekleyen_secimli = false

	match kart:
		"dogum_gunu":
			if t >= 0:
				var miktar = _para_aktar(t, ben, 100)
				_hedefi_titret(t)
				_kart_bilgisi(_kb("dogum_gunu", "DOĞUM GÜNÜ") + ": " + oyuncular[t]["isim"] + " → " + o["isim"] + "  " + str(miktar) + " " + pb + " hediye")
		"borc_senedi":
			if t >= 0:
				var miktar = _para_aktar(t, ben, 150)
				_muafiyetler.append({"odeyen": t, "alan": ben})
				_hedefi_titret(t)
				_kart_bilgisi(_kb("borc_senedi", "BORÇ SENEDİ") + ": " + oyuncular[t]["isim"] + " → " + o["isim"] + "  " + str(miktar) + " " + pb + "  ·  " + oyuncular[t]["isim"] + " bir tur kira ödemez")
		"hayirsever":
			if t >= 0:
				_para_aktar(ben, t, 100)
				var mesaj = _kb("hayirsever", "HAYIRSEVER") + ": " + o["isim"] + " → " + oyuncular[t]["isim"] + "  100 " + pb
				if _ele_kart_ekle(ben, "kira_kalkani"):
					mesaj += "  ·  Kira Kalkanı kazandı"
				_kart_bilgisi(mesaj)
		"yer_degistirme":
			if t >= 0:
				await _yer_degistir(ben, t)
				_kart_bilgisi(_kb("yer_degistirme", "YER DEĞİŞTİRME") + ": " + o["isim"] + " ve " + oyuncular[t]["isim"] + " yer değiştirdi")
		"komsu_pazarligi":
			if mülkiyet_durumu.has(deger):
				var sahip = int(mülkiyet_durumu[deger]["sahip"])
				var f = int(sehirler[deger]["fiyat"])
				if sahip != ben and o["para"] >= f:
					o["para"] -= f
					oyuncular[sahip]["para"] += f
					mülkiyet_durumu[deger]["sahip"] = ben
					_evleri_boya(deger, o["renk"])
					_tum_kiralari_guncelle()
					_para_sesini_tek_cal()
					_hedefi_titret(sahip)
					_kart_bilgisi(_kb("komsu_pazarligi", "KOMŞU PAZARLIĞI") + ": " + _gorunen_ad(deger) + ", " + oyuncular[sahip]["isim"] + " → " + o["isim"] + "  (" + str(f) + " " + pb + ")")
					_tekel_kontrol(ben, deger)
		"hapse_yolla":
			if t >= 0:
				_hedefi_titret(t)
				await _kartla_hapse(t)
		"dugun":
			var toplam = 0
			for i in range(4):
				if i != ben and oyuncular[i]["aktif_mi"]:
					toplam += _para_aktar(i, ben, 50)
			_kart_bilgisi(_kb("dugun", "DÜĞÜN") + ": " + o["isim"] + " toplam " + str(toplam) + " " + pb + " " + _kart_ek("dugun", "takı topladı"))
		"cay_ocagi":
			var z = _en_zengin()
			for i in range(4):
				if i != z and oyuncular[i]["aktif_mi"]:
					_para_aktar(z, i, 30)
			_kart_bilgisi(_kb("cay_ocagi", "ÇAY OCAĞI") + ": " + oyuncular[z]["isim"] + " herkese 30 " + pb + " " + _kart_ek("cay_ocagi", "çay parası ödedi"), oyuncular[z]["renk"])
		"bayram_harcligi":
			var f = _en_fakir()
			_para_aktar(-1, f, 100)
			_kart_bilgisi(_kb("bayram_harcligi", "BAYRAM HARÇLIĞI") + ": " + oyuncular[f]["isim"] + " bankadan 100 " + pb + " aldı", oyuncular[f]["renk"])
		"yazi_tura":
			var r = _sonraki_aktif(ben)
			if r != ben:
				var tura = ek % 2 == 0
				var kazanan = ben if tura else r
				var kaybeden = r if tura else ben
				var miktar = _para_aktar(kaybeden, kazanan, 100)
				_kart_bilgisi(("TURA" if tura else "YAZI") + "!  " + oyuncular[kazanan]["isim"] + " kazandı  (+" + str(miktar) + " " + pb + ")", oyuncular[kazanan]["renk"])
		"dedikodu":
			pass
		"torpil", "kira_kalkani", "cift_zar", "ihale_karti":
			if _ele_kart_ekle(ben, kart):
				_kart_bilgisi(o["isim"] + " elinde saklıyor: " + _el_adi(kart))
			else:
				_kart_bilgisi("Elin dolu (en fazla " + str(EL_SINIRI) + " kart)! " + _el_adi(kart) + " desteye döndü.")
		"vergi_affi":
			_para_aktar(-1, ben, 150)
		"trafik_cezasi":
			_para_aktar(ben, -1, 100)
		"emlak_vergisi":
			var kat = _toplam_kat(ben)
			if kat > 0:
				_para_aktar(ben, -1, kat * 25)
				_kart_bilgisi(_kb("emlak_vergisi", "EMLAK VERGİSİ") + ": " + str(kat) + " kat × 25 = " + str(kat * 25) + " " + pb)
		"bayram_trafigi":
			hareket_ediyor = true
			await _geri_yuru(ben, 3)
			_kareye_vardi()
			return
		"otoyol":
			hareket_ediyor = true
			await _baslangica_sur(ben)
			o["para"] += tur_maasi
			_para_sesini_tek_cal()
		"ucak_bileti":
			if sehirler.has(deger):
				hareket_ediyor = true
				await _isinla(ben, harita_sirasi.find(deger))
				_kareye_vardi()
				return
			_para_aktar(-1, ben, 100)   # Boş şehir kalmadı: bilet iadesi
		"yanlis_adres":
			await _kartla_hapse(ben)
		"kentsel_donusum":
			var hedef = _kentsel_donusum_hedefi(ben)
			if hedef != "":
				mülkiyet_durumu[hedef]["seviye"] += 1
				var yeni_kat = int(mülkiyet_durumu[hedef]["seviye"])
				insaa_et_gorsel_ev(harita_sirasi.find(hedef), o["renk"], yeni_kat)
				_tum_kiralari_guncelle()
				_kart_bilgisi(_kb("kentsel_donusum", "KENTSEL DÖNÜŞÜM") + ": " + _gorunen_ad(hedef) + " → " + ("plaza" if yeni_kat == 4 else str(yeni_kat) + ". kat") + " (bedava)")
			else:
				_para_aktar(-1, ben, 100)
				_kart_bilgisi(_kb("kentsel_donusum", "KENTSEL DÖNÜŞÜM") + ": " + _kart_ek("kentsel_donusum", "devletten") + " 100 " + pb + " destek")
		"piyango":
			if ek == 6:
				_para_aktar(-1, ben, 300)
				_kart_bilgisi(_kb("piyango", "PİYANGO") + ": zar 6 — KAZANDIN!  +300 " + pb)
			else:
				_para_aktar(ben, -1, 30)
				_kart_bilgisi(_kb("piyango", "PİYANGO") + ": zar " + str(ek) + " — olmadı, 30 " + pb + " bilet parası")
	_kart_turunu_bitir()

func _kart_turunu_bitir():
	hareket_ediyor = false
	piyonlarin_konumlarini_duzenle()
	arayuzu_guncelle()
	if oyuncular[aktif_oyuncu_indeksi]["para"] < 0:
		borc_kontrolu()
	else:
		sirayi_sonraki_oyuncuya_gecir()

# Para aktarımı (-1 = banka). Sırası gelmeyen oyuncu elindekinden fazlasını ödemez;
# sırası gelen oyuncu eksiye düşebilir (tur sonunda borç kontrolü yapılır).
func _aktarilabilir(odeyen: int, miktar: int) -> int:
	if odeyen >= 0 and odeyen != aktif_oyuncu_indeksi:
		return mini(miktar, maxi(int(oyuncular[odeyen]["para"]), 0))
	return miktar

func _para_aktar(odeyen: int, alan: int, miktar: int) -> int:
	var tutar = _aktarilabilir(odeyen, miktar)
	if odeyen >= 0:
		oyuncular[odeyen]["para"] -= tutar
	if alan >= 0:
		oyuncular[alan]["para"] += tutar
	if tutar > 0:
		_para_sesini_tek_cal()
	return tutar

func _ele_kart_ekle(i: int, kart: String) -> bool:
	if oyuncular[i]["kartlar"].size() >= EL_SINIRI:
		return false
	oyuncular[i]["kartlar"].append(kart)
	arayuzu_guncelle()
	return true

# Kart adları moda göre değişir (ör. Dünya modunda "Çay Ocağı" yerine "Kahve Molası").
# kisa: bilgi şeridindeki BÜYÜK harfli ad; el_adi: elde tutulan kartın paneldeki adı; ek: şeritteki ifade
func _kb(kart: String, varsayilan: String) -> String:
	return str(KART_BILGILERI.get(kart, {}).get("kisa", varsayilan))

func _kart_ek(kart: String, varsayilan: String) -> String:
	return str(KART_BILGILERI.get(kart, {}).get("ek", varsayilan))

func _el_adi(kart: String) -> String:
	return str(KART_BILGILERI.get(kart, {}).get("el_adi", ELDE_KART_ADLARI.get(kart, kart)))

func _kart_bilgisi(metin: String, renk := Color(0, 0, 0, 0)):
	_bilgi_goster(metin, 3.5, o_oyuncu_rengi() if renk.a == 0.0 else renk)

# Kartın hedefi bu telefondaki oyuncuysa telefon titrer
func _hedefi_titret(i: int):
	if i == _yerel() and not oyuncular[i]["yapay_zeka"]:
		_titret(150)

func _kira_muaf_mi(odeyen: int, alan: int) -> bool:
	for m in _muafiyetler:
		if int(m["odeyen"]) == odeyen and int(m["alan"]) == alan:
			return true
	return false

func _en_zengin() -> int:
	var z = -1
	for i in range(4):
		if oyuncular[i]["aktif_mi"] and (z == -1 or oyuncular[i]["para"] > oyuncular[z]["para"]):
			z = i
	return z

func _en_fakir() -> int:
	var f = -1
	for i in range(4):
		if oyuncular[i]["aktif_mi"] and (f == -1 or oyuncular[i]["para"] < oyuncular[f]["para"]):
			f = i
	return f

func _sonraki_aktif(i: int) -> int:
	for adim in range(1, 4):
		var j = (i + adim) % 4
		if oyuncular[j]["aktif_mi"]:
			return j
	return i

func _toplam_kat(i: int) -> int:
	var kat = 0
	for s in mülkiyet_durumu.keys():
		if int(mülkiyet_durumu[s]["sahip"]) == i:
			kat += int(mülkiyet_durumu[s]["seviye"])
	return kat

# Toplam servet: para + şehirlerin alış fiyatı + dikilen katların maliyeti
func _servet(i: int) -> int:
	var toplam = int(oyuncular[i]["para"])
	var maliyet = [0.5, 0.75, 1.0, 1.5]
	for s in mülkiyet_durumu.keys():
		if int(mülkiyet_durumu[s]["sahip"]) == i:
			var f = sehirler[s]["fiyat"]
			toplam += f
			for x in range(int(mülkiyet_durumu[s]["seviye"])):
				toplam += int(f * maliyet[x])
	return toplam

func _servet_siralamasi() -> String:
	var liste = []
	for i in range(4):
		if oyuncular[i]["aktif_mi"]:
			liste.append(i)
	liste.sort_custom(func(a, b): return _servet(a) > _servet(b))
	var satirlar = []
	for n in range(liste.size()):
		satirlar.append(str(n + 1) + ".  " + _renkli_isim(liste[n]) + "  —  " + str(_servet(liste[n])) + " " + pb)
	return "\n".join(PackedStringArray(satirlar))

# Krem kart zemininde okunsun diye oyuncu rengi biraz koyulaştırılır
func _renkli_isim(i: int) -> String:
	return "[color=#" + oyuncular[i]["renk"].darkened(0.35).to_html(false) + "][b]" + oyuncular[i]["isim"] + "[/b][/color]"

func _kentsel_donusum_hedefi(i: int) -> String:
	var hedef = ""
	for s in _insa_secenekleri(i):
		if hedef == "" or sehirler[s]["fiyat"] < sehirler[hedef]["fiyat"]:
			hedef = s
	return hedef

func _evleri_boya(sehir: String, renk: Color):
	var konum = harita_sirasi.find(sehir)
	for i in range(5):
		var ev_node = path_2d.get_node_or_null("Ev_" + str(konum) + "_" + str(i))
		if ev_node:
			ev_node.modulate = renk

# Bakiye panelinde oyuncunun altındaki satır: elindeki kartlar
# İsmin altındaki küçük satır: hapis durumu ve elde tutulan kartlar.
# İsim satırına ek yazı konmaz; uzarsa alt satıra taşar ve uçan para yazıları kayar.
func _el_satiri(o: Dictionary) -> String:
	var parcalar = []
	if o.get("hapiste_mi", false):
		parcalar.append("[color=#ff6b6b]HAPİSTE[/color]")
	var kartlar: Array = o.get("kartlar", [])
	if not kartlar.is_empty():
		var adlar = []
		for k in kartlar:
			var ad = _el_adi(k)
			if kartlar.size() > 1:
				ad = {"kira_kalkani": "Kalkan", "ihale_karti": "İhale"}.get(k, ad)
			adlar.append(ad)
		var on_ek = "Kart: " if parcalar.is_empty() else ""
		parcalar.append("[color=#ffd34d]" + on_ek + " · ".join(PackedStringArray(adlar)) + "[/color]")
	if parcalar.is_empty():
		return ""
	# Sondaki normal boyutlu boşluk satır yüksekliğini korur (uçan para yazıları kaymasın)
	return "    [font_size=15]" + "  ·  ".join(PackedStringArray(parcalar)) + "[/font_size] "

func _cift_zar_kartli() -> bool:
	return oyuncular[aktif_oyuncu_indeksi]["kartlar"].has("cift_zar")

func _ekstra_buton_yazisi() -> String:
	if _cift_zar_kartli():
		return "Ekstra Zar\n(KART)"
	return _ekstra_buton_metni

# --- KARTLA HAREKET ---
# Araba yol boyunca sürmeden kaybolup yeni yerinde belirir
func _isinla(i: int, hedef: int):
	var p = oyuncular[i]["piyon"]
	var tw = create_tween()
	tw.tween_property(p, "modulate:a", 0.0, 0.25)
	await tw.finished
	oyuncular[i]["konum"] = hedef
	_piyonu_yerlestir(i)
	piyonlarin_konumlarini_duzenle()
	var tw2 = create_tween()
	tw2.tween_property(p, "modulate:a", 1.0, 0.3)
	await tw2.finished

func _yer_degistir(a: int, b: int):
	hareket_ediyor = true
	var pa = oyuncular[a]["piyon"]
	var piyon_b = oyuncular[b]["piyon"]
	var tw = create_tween().set_parallel(true)
	tw.tween_property(pa, "modulate:a", 0.0, 0.25)
	tw.tween_property(piyon_b, "modulate:a", 0.0, 0.25)
	await tw.finished
	var k = oyuncular[a]["konum"]
	oyuncular[a]["konum"] = oyuncular[b]["konum"]
	oyuncular[b]["konum"] = k
	_piyonu_yerlestir(a)
	_piyonu_yerlestir(b)
	piyonlarin_konumlarini_duzenle()
	var tw2 = create_tween().set_parallel(true)
	tw2.tween_property(pa, "modulate:a", 1.0, 0.3)
	tw2.tween_property(piyon_b, "modulate:a", 1.0, 0.3)
	await tw2.finished

# Kare kare geri gider (Başlangıç'tan geriye sarar, maaş verilmez)
func _geri_yuru(i: int, adim: int):
	var o = oyuncular[i]
	var curve = path_2d.curve
	for _a in range(adim):
		if o["konum"] == 0:
			o["piyon"].progress = curve.get_baked_length()
			o["konum"] = toplam_kare_sayisi - 1
		else:
			o["konum"] -= 1
		var hedef = curve.get_closest_offset(curve.get_point_position(clampi(o["konum"], 0, curve.get_point_count() - 1)))
		if o["konum"] == 0:
			hedef = 0.0
		var tw = create_tween()
		tw.tween_property(o["piyon"], "progress", hedef, 0.25).set_trans(Tween.TRANS_SINE)
		await tw.finished
		await get_tree().create_timer(0.05).timeout

# Otoyol: yolun sonuna kadar hızla sürüp Başlangıç'a varır
func _baslangica_sur(i: int):
	var p = oyuncular[i]["piyon"]
	var tw = create_tween()
	tw.tween_property(p, "progress", path_2d.curve.get_baked_length(), 0.9).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await tw.finished
	p.progress = 0.0
	oyuncular[i]["konum"] = 0
	piyonlarin_konumlarini_duzenle()

# Kartla hapis (Yanlış adres, Hapse yolla). Elinde Torpil varsa kart kullanılır, hapse girmez.
func _kartla_hapse(i: int):
	var o = oyuncular[i]
	if o["kartlar"].has("torpil"):
		o["kartlar"].erase("torpil")
		arayuzu_guncelle()
		_kart_bilgisi(_kb("torpil", "TORPİL") + "! " + o["isim"] + " son anda hapisten yırttı.", o["renk"])
		return
	hareket_ediyor = true
	await _isinla(i, harita_sirasi.find("Hapishane"))
	o["hapiste_mi"] = true
	o["hapis_turu"] = 1
	o["ist"]["hapis"] += 1
	arayuzu_guncelle()
	_kart_bilgisi(o["isim"] + " hapse girdi!", Color(1, 0.4, 0.35))

# --- BOT KARARLARI (sunucuda) ---
func _bot_kart_secimi():
	var kart = _bekleyen_kart
	await get_tree().create_timer(3.0).timeout
	if not is_inside_tree() or not sans_karti_paneli.visible or not _bekleyen_secimli or _bekleyen_kart != kart:
		return
	_komut("kart_secim", [kart, _bot_kart_karari(kart)])

func _bot_kart_karari(kart: String) -> String:
	var ben = aktif_oyuncu_indeksi
	var para = int(oyuncular[ben]["para"])
	var gecerli = []
	for s in _kart_secenekleri(kart):
		if s["aktif"]:
			gecerli.append(str(s["deger"]))
	if gecerli.is_empty():
		return "-"
	match kart:
		"ucak_bileti":
			# Parasının yettiği en pahalı boş şehir (100 TL yedek), yoksa en ucuzu
			var en_iyi = ""
			for s in gecerli:
				if para - sehirler[s]["fiyat"] >= 100 and (en_iyi == "" or sehirler[s]["fiyat"] > sehirler[en_iyi]["fiyat"]):
					en_iyi = s
			if en_iyi == "":
				en_iyi = gecerli[0]
				for s in gecerli:
					if sehirler[s]["fiyat"] < sehirler[en_iyi]["fiyat"]:
						en_iyi = s
			return en_iyi
		"komsu_pazarligi":
			# Önce grubunu tamamlayan şehir, yoksa 200 TL yedek bırakarak en pahalısı
			var en_iyi = "-"
			for s in gecerli:
				if s == "-":
					continue
				var tamamlar = true
				for g in _grup_sehirleri(s):
					if g != s and (not mülkiyet_durumu.has(g) or int(mülkiyet_durumu[g]["sahip"]) != ben):
						tamamlar = false
				if tamamlar:
					return s
				if para - sehirler[s]["fiyat"] >= 200 and (en_iyi == "-" or sehirler[s]["fiyat"] > sehirler[en_iyi]["fiyat"]):
					en_iyi = s
			return en_iyi
		"hayirsever":
			return _secenekteki_oyuncu(gecerli, false)     # en fakire bağışlar
		"yer_degistirme":
			return gecerli[randi() % gecerli.size()]
	return _secenekteki_oyuncu(gecerli, true)              # diğer kartlarda en zengini hedef alır

func _secenekteki_oyuncu(degerler: Array, en_zengin: bool) -> String:
	var secilen = str(degerler[0])
	for d in degerler:
		var p = oyuncular[int(d)]["para"]
		var q = oyuncular[int(secilen)]["para"]
		if (en_zengin and p > q) or (not en_zengin and p < q):
			secilen = str(d)
	return secilen

# --- KART EKRANI ---
func _serif_yazi_tipi() -> Font:
	if _serif == null:
		var f = SystemFont.new()
		f.font_names = PackedStringArray(["Georgia", "Cambria", "Times New Roman", "Noto Serif", "serif"])
		f.font_weight = 700
		_serif = f
	return _serif

func _kart_yazi_alani(boyut: int) -> RichTextLabel:
	var r = RichTextLabel.new()
	r.bbcode_enabled = true
	r.fit_content = true
	r.scroll_active = false
	r.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	r.custom_minimum_size = Vector2(570, 0)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.add_theme_font_size_override("normal_font_size", boyut)
	r.add_theme_font_size_override("bold_font_size", boyut)
	r.add_theme_color_override("default_color", Color(0.15, 0.12, 0.1))
	return r

# Ekranın ortasında açılan büyük şans kartı (eski küçük panelin yerine)
func _kart_arayuzunu_kur():
	var kok = CenterContainer.new()
	kok.set_anchors_preset(Control.PRESET_FULL_RECT)
	kok.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kok.hide()
	$Arayuz.add_child(kok)

	_kart_kutu = PanelContainer.new()
	_kart_kutu.custom_minimum_size = Vector2(1100, 0)
	var stil = StyleBoxFlat.new()
	stil.bg_color = Color(0.91, 0.89, 0.83)
	stil.set_corner_radius_all(22)
	stil.border_color = Color(0.29, 0.25, 0.21)
	stil.set_border_width_all(5)
	stil.shadow_color = Color(0, 0, 0, 0.55)
	stil.shadow_size = 22
	stil.content_margin_left = 34
	stil.content_margin_right = 34
	stil.content_margin_top = 18
	stil.content_margin_bottom = 26
	_kart_kutu.add_theme_stylebox_override("panel", stil)
	kok.add_child(_kart_kutu)

	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	_kart_kutu.add_child(v)

	var ust = Label.new()
	ust.text = "Ş A N S   K A R T I"
	ust.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ust.add_theme_font_override("font", _serif_yazi_tipi())
	ust.add_theme_font_size_override("font_size", 17)
	ust.add_theme_color_override("font_color", Color(0.45, 0.38, 0.3))
	v.add_child(ust)

	_kart_baslik = Label.new()
	_kart_baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_kart_baslik.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_kart_baslik.add_theme_font_override("font", _serif_yazi_tipi())
	_kart_baslik.add_theme_font_size_override("font_size", 38)
	v.add_child(_kart_baslik)

	var etiket_ortala = CenterContainer.new()
	v.add_child(etiket_ortala)
	var etiket_kutu = PanelContainer.new()
	_kart_etiket_stili = StyleBoxFlat.new()
	_kart_etiket_stili.set_corner_radius_all(12)
	_kart_etiket_stili.content_margin_left = 16
	_kart_etiket_stili.content_margin_right = 16
	_kart_etiket_stili.content_margin_top = 3
	_kart_etiket_stili.content_margin_bottom = 4
	etiket_kutu.add_theme_stylebox_override("panel", _kart_etiket_stili)
	etiket_ortala.add_child(etiket_kutu)
	_kart_etiket = Label.new()
	_kart_etiket.add_theme_font_size_override("font_size", 15)
	_kart_etiket.add_theme_color_override("font_color", Color.WHITE)
	etiket_kutu.add_child(_kart_etiket)

	var cizgi = ColorRect.new()
	cizgi.custom_minimum_size = Vector2(0, 2)
	cizgi.color = Color(0.45, 0.38, 0.3, 0.55)
	v.add_child(cizgi)

	_kart_metin = _kart_yazi_alani(32)
	v.add_child(_kart_metin)
	_kart_ek_bilgi = _kart_yazi_alani(29)
	v.add_child(_kart_ek_bilgi)

	var izgara_ortala = CenterContainer.new()
	v.add_child(izgara_ortala)
	_kart_secenek_izgara = GridContainer.new()
	_kart_secenek_izgara.add_theme_constant_override("h_separation", 10)
	_kart_secenek_izgara.add_theme_constant_override("v_separation", 10)
	izgara_ortala.add_child(_kart_secenek_izgara)

	_kart_durum = Label.new()
	_kart_durum.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_kart_durum.add_theme_font_size_override("font_size", 26)
	_kart_durum.add_theme_color_override("font_color", Color(0.4, 0.34, 0.28))
	v.add_child(_kart_durum)

	var buton_ortala = CenterContainer.new()
	v.add_child(buton_ortala)
	var devam = Button.new()
	devam.text = "DEVAM ET"
	devam.custom_minimum_size = Vector2(400, 100)
	devam.add_theme_font_size_override("font_size", 26)
	devam.add_theme_color_override("font_color", Color.WHITE)
	devam.add_theme_color_override("font_disabled_color", Color(0.92, 0.92, 0.92))
	devam.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.12, 0.45, 0.16), 12))
	devam.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.16, 0.56, 0.2), 12))
	devam.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.09, 0.36, 0.12), 12))
	devam.add_theme_stylebox_override("disabled", _stil_kutusu(Color(0.55, 0.52, 0.48), 12))
	buton_ortala.add_child(devam)

	# Oyunun geri kalanı bu değişkenlerle çalışıyor (görünürlük kontrolleri, butonlar)
	sans_karti_paneli = kok
	karti_kapat_butonu = devam
	olay_yazisi = _kart_metin

func _kart_panelini_doldur(kart: String, secenekler: Array):
	var bilgi = KART_BILGILERI[kart]
	var tur = str(bilgi["tur"])
	var etiketler = {
		"oyuncu": ["OYUNCU SEÇ", Color(0.45, 0.24, 0.6)],
		"sehir": [_kelime("ŞEHİR SEÇ"), Color(0.45, 0.24, 0.6)],
		"herkes": ["HERKESİ ETKİLER", Color(0.07, 0.47, 0.5)],
		"el": ["ELDE SAKLANIR", Color(0.6, 0.44, 0.06)],
		"para": ["PARA", Color(0.17, 0.48, 0.2)],
		"hareket": ["HAREKET", Color(0.14, 0.33, 0.62)]
	}
	var e = etiketler.get(tur, etiketler["para"])
	_kart_baslik.text = str(bilgi["baslik"])
	_kart_baslik.add_theme_color_override("font_color", Color(e[1]).darkened(0.3))
	_kart_etiket.text = str(e[0])
	_kart_etiket_stili.bg_color = e[1]
	_kart_metin.text = "[center]" + str(bilgi["metin"]) + "[/center]"
	var ek_bilgi = _kart_ek_bilgisi(kart, secenekler)
	_kart_ek_bilgi.text = "[center]" + ek_bilgi + "[/center]"
	_kart_ek_bilgi.visible = ek_bilgi != ""

	for c in _kart_secenek_izgara.get_children():
		_kart_secenek_izgara.remove_child(c)
		c.queue_free()
	_kart_secenek_izgara.columns = clampi(secenekler.size(), 1, 5 if secenekler.size() > 9 else 3)
	_kart_secenek_izgara.visible = not secenekler.is_empty()
	for s in secenekler:
		_kart_secenek_izgara.add_child(_kart_secenek_butonu(s))
	karti_kapat_butonu.visible = secenekler.is_empty()
	_kart_butonlarini_yenile()

func _kart_secenek_butonu(s: Dictionary) -> Button:
	var b = Button.new()
	b.text = str(s["yazi"])
	var sutun = _kart_secenek_izgara.columns
	var genislik = 320 if sutun > 3 else 384
	b.custom_minimum_size = Vector2(genislik, 106)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var font = b.get_theme_font("font")
	var boyut = 26 if sutun > 3 else 29
	while boyut > 19 and font.get_multiline_string_size(b.text, HORIZONTAL_ALIGNMENT_LEFT, -1, boyut).x > genislik - 16:
		boyut -= 1
	b.add_theme_font_size_override("font_size", boyut)
	b.add_theme_color_override("font_color", Color(0.13, 0.1, 0.08))
	b.add_theme_color_override("font_hover_color", Color(0.05, 0.03, 0.02))
	b.add_theme_color_override("font_pressed_color", Color(0.05, 0.03, 0.02))
	b.add_theme_color_override("font_focus_color", Color(0.13, 0.1, 0.08))
	b.add_theme_color_override("font_disabled_color", Color(0.45, 0.42, 0.38))
	var renk: Color = s["renk"]
	b.add_theme_stylebox_override("normal", _stil_kutusu(Color(1, 1, 1, 0.55), 10, renk, 3))
	b.add_theme_stylebox_override("hover", _stil_kutusu(Color(1, 1, 1, 0.85), 10, renk, 3))
	b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(1, 1, 1, 0.35), 10, renk, 3))
	b.add_theme_stylebox_override("disabled", _stil_kutusu(Color(1, 1, 1, 0.25), 10, Color(renk, 0.35), 2))
	b.set_meta("aktif", bool(s["aktif"]))
	var deger: String = str(s["deger"])
	b.pressed.connect(func(): _on_kart_secenek_basildi(deger))
	return b

# Butonlar ve "... seçiyor" yazısı, kararı kimin verdiğine göre
func _kart_butonlarini_yenile():
	if _kart_secenek_izgara == null:
		return
	var bende = _kontrol_bende()
	for b in _kart_secenek_izgara.get_children():
		if b is Button:
			b.disabled = not (bende and bool(b.get_meta("aktif", false)))
	karti_kapat_butonu.disabled = not bende
	var isim = oyuncular[aktif_oyuncu_indeksi]["isim"]
	if _bekleyen_secimli:
		_kart_durum.text = "Seçimini yap" if bende else isim + " seçiyor..."
	elif not bende:
		_kart_durum.text = isim + " kartı okuyor..."
	else:
		_kart_durum.text = ""
	_kart_durum.visible = _kart_durum.text != ""

# Kartın altındaki, o anki duruma göre hesaplanan bilgi satırı
func _kart_bakiyesi(fark: int) -> String:
	var para = oyuncular[aktif_oyuncu_indeksi]["para"]
	var renk = "#186139" if fark >= 0 else "#a73221"
	return "[color=%s][b]Bakiye  %d → %d %s  (%+d %s)[/b][/color]" % [renk, para, para + fark, pb, fark, pb]

func _kart_ek_bilgisi(kart: String, secenekler: Array) -> String:
	var ben = aktif_oyuncu_indeksi
	var o = oyuncular[ben]
	var tur = str(KART_BILGILERI[kart]["tur"])
	var uyari = "[color=#b3261e][b]Bakiye eksiye düşer. Borcu kapatman gerekir.[/b][/color]"
	if tur == "oyuncu" and secenekler.is_empty():
		return "Seçilebilecek oyuncu yok. Kartın etkisi olmadı."
	match kart:
		"ucak_bileti":
			if secenekler.is_empty():
				return _kelime("Boş şehir kalmadı. Bilet iadesi\n") + _kart_bakiyesi(100)
			return "Uçuş ücretsiz. Aşağıdaki tutarlar satış fiyatı."
		"dogum_gunu", "borc_senedi":
			return "Rakip en fazla elindeki parayı verir.\nAlacağın tutar → Yeni bakiyen"
		"yer_degistirme":
			return "İsmin altındaki kareye geçersin. Orada kart çekmezsin."
		"komsu_pazarligi":
			if secenekler.is_empty():
				return _kelime("Satın alınabilecek şehir yok.")
			for s in secenekler:
				if str(s["deger"]) != "-" and s["aktif"]:
					return ""
			return _kelime("Paran hiçbir şehre yetmiyor.")
		"hayirsever":
			var notlar = [_kart_bakiyesi(-100)]
			if o["kartlar"].size() >= EL_SINIRI:
				notlar.append("Elin dolu olduğu için kalkan verilemez.")
			if o["para"] < 100:
				notlar.append(uyari)
			return "\n".join(PackedStringArray(notlar))
		"cay_ocagi":
			var z = _en_zengin()
			var kalan = oyuncular[z]["para"]
			var degisim = 0
			for i in range(4):
				if i != z and oyuncular[i]["aktif_mi"]:
					var pay = 30 if z == ben else clampi(kalan, 0, 30)
					kalan -= pay
					if i == ben:
						degisim = pay
			return "Ödeyen  %s\n%s" % [_renkli_isim(z), _kart_bakiyesi(kalan - o["para"] if z == ben else degisim)]
		"bayram_harcligi":
			var f = _en_fakir()
			return "%s  ·  Bakiye %d → %d %s" % [_renkli_isim(f), oyuncular[f]["para"], oyuncular[f]["para"] + 100, pb]
		"yazi_tura":
			var rakip = _sonraki_aktif(ben)
			if rakip == ben:
				return "Rakip yok. Bakiye değişmez."
			return "Rakip  %s\nTura gelirse %d %s  ·  Yazı gelirse %d %s kalır" % [_renkli_isim(rakip), o["para"] + _aktarilabilir(rakip, 100), pb, o["para"] - 100, pb]
		"dugun":
			var toplam = 0
			for i in range(4):
				if i != ben and oyuncular[i]["aktif_mi"]:
					toplam += _aktarilabilir(i, 50)
			return "Parası yetmeyen elindeki kadarını verir.\n" + _kart_bakiyesi(toplam)
		"vergi_affi":
			return _kart_bakiyesi(150)
		"dedikodu":
			return _servet_siralamasi()
		"trafik_cezasi":
			return _kart_bakiyesi(-100) + ("\n" + uyari if o["para"] < 100 else "")
		"emlak_vergisi":
			var kat = _toplam_kat(ben)
			if kat == 0:
				return "Hiç katın yok: vergi çıkmadı."
			var metin = "%d kat × 25 %s\n" % [kat, pb] + _kart_bakiyesi(-kat * 25)
			if o["para"] < kat * 25:
				metin += "\n" + uyari
			return metin
		"kentsel_donusum":
			var h = _kentsel_donusum_hedefi(ben)
			if h == "":
				return _kelime("Kat çıkabileceğin şehir yok. Destek ödemesi\n") + _kart_bakiyesi(100)
			return "Ücretsiz  [b]%s[/b]\n%s" % [_kat_basligi(h), _kat_getirisi(h)]
		"otoyol":
			return _kart_bakiyesi(tur_maasi)
		"yanlis_adres":
			if o["kartlar"].has("torpil"):
				return "[color=#1e6b2a][b]Torpilin var: hapse girmeyeceksin![/b][/color]"
		"piyango":
			var tahmin = "Yeni bakiye  ·  6 gelirse %d %s  ·  Diğer zarlarda %d %s" % [o["para"] + 300, pb, o["para"] - 30, pb]
			if o["para"] < 30:
				tahmin += "\n[color=#b3261e]Kaybedersen borca girersin.[/color]"
			return tahmin
	if tur == "el":
		if o["kartlar"].size() >= EL_SINIRI:
			return "[color=#b3261e]Elin dolu (en fazla " + str(EL_SINIRI) + " kart): bu kart desteye geri döner.[/color]"
		return "Kart, bakiye panelinde adının altında görünür."
	return ""

# Kart desteden kalkıp ortaya uçar, ardından kart yüzü belirir
func _kart_animasyonu():
	_kart_kutu.modulate.a = 0.0
	var ucan = _kart_arkasi_olustur()
	ucan.position = DESTE_KONUMU
	$Arayuz.add_child(ucan)
	var hedef = Vector2(960, 540) - DESTE_KART_BOYU / 2.0
	var tw = create_tween().set_parallel(true)
	tw.tween_property(ucan, "position", hedef, 0.45).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(ucan, "scale", Vector2(2.6, 2.6), 0.45).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(ucan, "rotation_degrees", -6.0, 0.45)
	tw.chain().tween_property(ucan, "modulate:a", 0.0, 0.18)
	tw.chain().tween_callback(ucan.queue_free)
	await get_tree().create_timer(0.38).timeout
	if not is_inside_tree() or not sans_karti_paneli.visible:
		return
	_kart_kutu.pivot_offset = _kart_kutu.size / 2.0
	_kart_kutu.scale = Vector2(0.85, 0.85)
	var tw2 = create_tween().set_parallel(true)
	tw2.tween_property(_kart_kutu, "modulate:a", 1.0, 0.22)
	tw2.tween_property(_kart_kutu, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

# --- TAHTADAKİ DESTE (zarların üstünde) ---
func _kart_arkasi_olustur() -> Control:
	var kart = Panel.new()
	kart.size = DESTE_KART_BOYU
	kart.pivot_offset = DESTE_KART_BOYU / 2.0
	kart.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var stil = StyleBoxFlat.new()
	stil.bg_color = Color(0.89, 0.87, 0.81)
	stil.set_corner_radius_all(12)
	stil.border_color = Color(0.29, 0.25, 0.21)
	stil.set_border_width_all(3)
	stil.shadow_color = Color(0, 0, 0, 0.35)
	stil.shadow_size = 6
	stil.shadow_offset = Vector2(3, 4)
	kart.add_theme_stylebox_override("panel", stil)

	var ic = Panel.new()
	ic.position = Vector2(6, 6)
	ic.size = DESTE_KART_BOYU - Vector2(12, 12)
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var ic_stil = StyleBoxFlat.new()
	ic_stil.bg_color = Color(0, 0, 0, 0)
	ic_stil.set_corner_radius_all(8)
	ic_stil.border_color = Color(0.6, 0.56, 0.49)
	ic_stil.set_border_width_all(1)
	ic.add_theme_stylebox_override("panel", ic_stil)
	kart.add_child(ic)

	var baslik = Label.new()
	baslik.text = "ŞANS"
	baslik.position = Vector2(0, 9)
	baslik.size = Vector2(DESTE_KART_BOYU.x, 26)
	baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	baslik.mouse_filter = Control.MOUSE_FILTER_IGNORE
	baslik.add_theme_font_override("font", _serif_yazi_tipi())
	baslik.add_theme_font_size_override("font_size", 20)
	baslik.add_theme_color_override("font_color", Color(0.18, 0.15, 0.12))
	kart.add_child(baslik)

	var kutu = Panel.new()
	kutu.position = Vector2(26, 40)
	kutu.size = Vector2(60, 90)
	kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var kutu_stil = StyleBoxFlat.new()
	kutu_stil.bg_color = Color(0.94, 0.92, 0.88)
	kutu_stil.set_corner_radius_all(7)
	kutu_stil.border_color = Color(0.16, 0.14, 0.12)
	kutu_stil.set_border_width_all(3)
	kutu.add_theme_stylebox_override("panel", kutu_stil)
	kart.add_child(kutu)

	var soru = Label.new()
	soru.text = "?"
	soru.size = Vector2(60, 90)
	soru.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	soru.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	soru.mouse_filter = Control.MOUSE_FILTER_IGNORE
	soru.add_theme_font_override("font", _serif_yazi_tipi())
	soru.add_theme_font_size_override("font_size", 60)
	soru.add_theme_color_override("font_color", Color(0.27, 0.15, 0.4))
	kutu.add_child(soru)
	return kart

func _desteyi_kur():
	var deste = Node2D.new()
	deste.name = "SansDestesi"
	add_child(deste)
	move_child(deste, 1)   # Tahta görselinin hemen üstü; arabalar ve arayüz bunun üstünde kalır

	_deste_bos = Panel.new()
	_deste_bos.position = DESTE_KONUMU
	_deste_bos.size = DESTE_KART_BOYU
	_deste_bos.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var bos_stil = StyleBoxFlat.new()
	bos_stil.bg_color = Color(0, 0, 0, 0.18)
	bos_stil.set_corner_radius_all(12)
	bos_stil.border_color = Color(1, 1, 1, 0.45)
	bos_stil.set_border_width_all(2)
	_deste_bos.add_theme_stylebox_override("panel", bos_stil)
	deste.add_child(_deste_bos)

	# Alttaki kartlar hafif kaydırılıp döndürülür, deste kalınlığı belli olsun
	var acilar = [0.0, -3.0, 2.5, -2.0, 3.5]
	_deste_kartlari.resize(5)
	for k in range(4, -1, -1):
		var kart = _kart_arkasi_olustur()
		kart.position = DESTE_KONUMU + Vector2(-2.5 * k, 3.0 * k)
		kart.rotation_degrees = acilar[k]
		deste.add_child(kart)
		_deste_kartlari[k] = kart

	# Sağ üstte kalan kart sayısı
	var rozet = Panel.new()
	rozet.size = Vector2(44, 44)
	rozet.position = DESTE_KONUMU + Vector2(DESTE_KART_BOYU.x - 26, -18)
	rozet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var rozet_stil = StyleBoxFlat.new()
	rozet_stil.bg_color = Color(0.85, 0.64, 0.17)
	rozet_stil.set_corner_radius_all(22)
	rozet_stil.border_color = Color(0.24, 0.16, 0.04)
	rozet_stil.set_border_width_all(3)
	rozet_stil.shadow_color = Color(0, 0, 0, 0.35)
	rozet_stil.shadow_size = 4
	rozet.add_theme_stylebox_override("panel", rozet_stil)
	deste.add_child(rozet)
	_deste_sayac = Label.new()
	_deste_sayac.size = Vector2(44, 44)
	_deste_sayac.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_deste_sayac.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_deste_sayac.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_deste_sayac.add_theme_font_size_override("font_size", 20)
	_deste_sayac.add_theme_color_override("font_color", Color(0.12, 0.08, 0.02))
	rozet.add_child(_deste_sayac)

	# Altta "ŞANS DESTESİ" yazısı
	var yazi_kutu = Panel.new()
	yazi_kutu.size = Vector2(184, 32)
	yazi_kutu.position = Vector2(DESTE_KONUMU.x + DESTE_KART_BOYU.x / 2.0 - 92, DESTE_KONUMU.y + DESTE_KART_BOYU.y + 20)
	yazi_kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var yazi_stil = StyleBoxFlat.new()
	yazi_stil.bg_color = Color(0.04, 0.05, 0.08, 0.86)
	yazi_stil.set_corner_radius_all(16)
	yazi_stil.border_color = Color(0.85, 0.64, 0.17)
	yazi_stil.set_border_width_all(2)
	yazi_kutu.add_theme_stylebox_override("panel", yazi_stil)
	deste.add_child(yazi_kutu)
	var yazi = Label.new()
	yazi.text = "ŞANS DESTESİ"
	yazi.size = Vector2(184, 32)
	yazi.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	yazi.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	yazi.mouse_filter = Control.MOUSE_FILTER_IGNORE
	yazi.add_theme_font_size_override("font_size", 17)
	yazi.add_theme_color_override("font_color", Color.WHITE)
	yazi_kutu.add_child(yazi)
	_desteyi_ciz()

# Deste kalınlığı ve sayaç, kalan kart sayısına göre
func _desteyi_ciz():
	if _deste_sayac == null:
		return
	var katman = clampi(_deste_kalan, 0, 5)
	for k in range(5):
		_deste_kartlari[k].visible = k < katman
	_deste_bos.visible = _deste_kalan <= 0
	_deste_sayac.text = str(_deste_kalan)

# --- KİRA KALKANI: kira ekranında "Kalkanı Kullan" / "Kirayı Öde" seçimi ---
var _kalkan_butonu: Button = null

func _kalkan_dugmesini_ayarla(goster: bool):
	if _kalkan_butonu == null:
		_kalkan_butonu = Button.new()
		_kalkan_butonu.text = "Kalkanı Kullan"
		_kalkan_butonu.focus_mode = Control.FOCUS_NONE
		_kalkan_butonu.add_theme_font_size_override("font_size", 22)
		_kalkan_butonu.add_theme_color_override("font_color", Color(1, 1, 1))
		_kalkan_butonu.add_theme_color_override("font_hover_color", Color(1, 1, 1))
		_kalkan_butonu.add_theme_color_override("font_pressed_color", Color(1, 1, 1))
		_kalkan_butonu.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.13, 0.55, 0.3), 12))
		_kalkan_butonu.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.17, 0.65, 0.36), 12))
		_kalkan_butonu.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.1, 0.45, 0.25), 12))
		_kalkan_butonu.add_theme_stylebox_override("disabled", _stil_kutusu(Color(0.2, 0.3, 0.25), 12))
		_kalkan_butonu.position = Vector2(60, 314)
		_kalkan_butonu.size = Vector2(230, 64)
		_kalkan_butonu.pressed.connect(_on_kalkan_basildi)
		bildirim_paneli.add_child(_kalkan_butonu)
	_kalkan_butonu.visible = goster
	_kalkan_butonu.disabled = not _kontrol_bende()
	if goster:
		tamam_butonu.position = Vector2(310, 314)
		tamam_butonu.size = Vector2(230, 64)
		tamam_butonu.text = "Kirayı Öde"
	else:
		tamam_butonu.position = Vector2(200, 314)
		tamam_butonu.size = Vector2(200, 64)
		tamam_butonu.text = "Tamam"

func _on_kalkan_basildi():
	if not bildirim_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("kalkan")

func _kalkan_kullan():
	var odeyen = int(bekleyen_kira["odeyen"])
	var o = oyuncular[odeyen]
	o["kartlar"].erase("kira_kalkani")
	bekleyen_kira["aktif"] = false
	_bilgi_goster("KİRA KALKANI! " + o["isim"] + ", " + oyuncular[int(bekleyen_kira["alan"])]["isim"] + " oyuncusuna " + str(bekleyen_kira["miktar"]) + " " + pb + " kira ödemedi.", 4.0, Color(0.4, 0.9, 0.55))
	_bot_tepkisi(odeyen, 0, 0.6)
	arayuzu_guncelle()
	_tamam()

# Bot kalkanı küçük kiraya harcamaz: kira pahalıysa ya da ödeyemeyecekse kullanır
func _bot_kalkan_kullanir_mi() -> bool:
	if not bekleyen_kira["aktif"]:
		return false
	var o = oyuncular[aktif_oyuncu_indeksi]
	if not o["kartlar"].has("kira_kalkani"):
		return false
	var kira = int(bekleyen_kira["miktar"])
	return kira > int(o["para"]) or kira * 4 >= maxi(600, int(o["para"]))

func _on_tamam_basildi():
	if not bildirim_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("tamam")

func _tamam():
	bildirim_paneli.hide()
	_kalkan_dugmesini_ayarla(false)

	if bekleyen_kira["aktif"]:
		var odeyen = oyuncular[bekleyen_kira["odeyen"]]
		var alan = oyuncular[bekleyen_kira["alan"]]

		odeyen["para"] -= bekleyen_kira["miktar"]
		alan["para"] += bekleyen_kira["miktar"]
		odeyen["ist"]["kira_odedi"] += bekleyen_kira["miktar"]
		alan["ist"]["kira_aldi"] += bekleyen_kira["miktar"]
		_ucan_para(bekleyen_kira["odeyen"], bekleyen_kira["alan"], bekleyen_kira["miktar"])
		_bot_tepkisi(bekleyen_kira["alan"], 0, 0.8)
		if bekleyen_kira["miktar"] >= 200:
			_bot_tepkisi(bekleyen_kira["odeyen"], [2, 6][randi() % 2], 0.8)
		_para_sesini_tek_cal()
		if bekleyen_kira["alan"] == _yerel() and not alan["yapay_zeka"]:
			_titret(40)
		bekleyen_kira["aktif"] = false
		_kira_halk_etkisi(str(bekleyen_kira.get("sehir", "")), int(bekleyen_kira["alan"]), int(bekleyen_kira["miktar"]))
		arayuzu_guncelle()

		if odeyen["para"] < 0:
			borc_kontrolu()
		else:
			sirayi_sonraki_oyuncuya_gecir()
		return

	if oyuncular[aktif_oyuncu_indeksi]["para"] < 0:
		borc_kontrolu()
	else:
		sirayi_sonraki_oyuncuya_gecir()

func borc_kontrolu():
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	var satilabilir_mulkler = satilabilir_mulkleri_getir(aktif_oyuncu_indeksi)

	if satilabilir_mulkler.size() == 0:
		satis_paneli.hide()
		ihale_paneli.hide()
		o_oyuncu["aktif_mi"] = false
		o_oyuncu["piyon"].hide()
		o_oyuncu["kartlar"].clear()
		_borca_dusenler.erase(aktif_oyuncu_indeksi)
		if aktif_oyuncu_indeksi == _yerel() and not o_oyuncu["yapay_zeka"]:
			_titret(500)
		_ekrani_sars()
		_rastgele_bot_tepkisi(aktif_oyuncu_indeksi, 7, 1.5)

		var kalan = []
		for p in oyuncular:
			if p["aktif_mi"]:
				kalan.append(p)

		if kalan.size() == 1:
			var kazanan_renk_hex = kalan[0]["renk"].to_html(false)
			oyun_bitti_animasyonunu_baslat(kalan[0]["isim"], kazanan_renk_hex)
		else:
			bildirim_yazisi.text = "[center]\n\n\n[font_size=20][b][color=#aa0000]" + o_oyuncu["isim"] + " İFLAS ETTİ![/color][/b][/font_size]\n\n(Oyun 5 saniye içinde devam edecek...)[/center]"
			tamam_butonu.hide()
			bildirim_paneli.show()

			# Süreyi sunucu tutar ki herkes aynı anda devam etsin
			if _yetkili():
				_gecikmeli(5.0, "sonraki_tur")
	else:
		_borca_dusenler[aktif_oyuncu_indeksi] = true
		if o_oyuncu["yapay_zeka"]:
			if _yetkili():
				ai_mulk_sat(satilabilir_mulkler)
		else:
			satis_panelini_doldur(satilabilir_mulkler)
			sat_butonu.disabled = not _kontrol_bende()
			ihaleye_cikar_butonu.disabled = not _kontrol_bende()
			satis_paneli.show()

func _iflas_sonrasi_devam():
	bildirim_paneli.hide()
	tamam_butonu.show()
	sirayi_sonraki_oyuncuya_gecir()

func satilabilir_mulkleri_getir(o_indeks):
	var liste = []
	for sehir in mülkiyet_durumu.keys():
		if mülkiyet_durumu[sehir]["sahip"] == o_indeks:
			var f = sehirler[sehir]["fiyat"]
			var s = mülkiyet_durumu[sehir]["seviye"]
			var harcanan = f
			if s >= 1: harcanan += int(f * 0.50)
			if s >= 2: harcanan += int(f * 0.75)
			if s >= 3: harcanan += int(f * 1.00)
			if s >= 4: harcanan += int(f * 1.50)

			liste.append({"sehir_adi": sehir, "satis_bedeli": floori(harcanan / 2.0)})
	return liste

func _satis_bedeli(sehir_adi: String) -> int:
	for m in satilabilir_mulkleri_getir(aktif_oyuncu_indeksi):
		if m["sehir_adi"] == sehir_adi:
			return m["satis_bedeli"]
	return 0

func satis_panelini_doldur(satilabilir_liste):
	mulk_listesi.clear()
	for m in satilabilir_liste:
		mulk_listesi.add_item(_gorunen_ad(m["sehir_adi"]) + " (Banka: " + str(m["satis_bedeli"]) + " " + pb + ")")
		mulk_listesi.set_item_metadata(mulk_listesi.get_item_count() - 1, m["sehir_adi"])
	# Açılan liste parmakla rahat seçilsin: yazı büyük, satırlar arası geniş.
	# Şehir sayısı arttıkça aralık daralır, liste ekrana (≈520 px) sığar.
	var acilir = mulk_listesi.get_popup()
	var adet = maxi(1, mulk_listesi.get_item_count())
	acilir.add_theme_font_size_override("font_size", 24)
	acilir.add_theme_constant_override("v_separation", clampi(int((520.0 - adet * 30) / adet), 6, 18))
	acilir.add_theme_constant_override("item_start_padding", 14)
	acilir.add_theme_constant_override("item_end_padding", 14)

func _on_sat_butonu_basildi():
	if not satis_paneli.visible or not _kontrol_bende(): return
	var secili_index = mulk_listesi.selected
	if secili_index == -1: return
	_oyuncu_komutu("sat", [str(mulk_listesi.get_item_metadata(secili_index))])

func _sat(sehir_adi: String):
	if not mülkiyet_durumu.has(sehir_adi): return
	mulku_bankaya_sat(sehir_adi, _satis_bedeli(sehir_adi))

# İhale tabanında borca karşılık kaybedilecek kira ve grup bonusu.
func _bot_satis_sec(i: int, liste: Array) -> String:
	var borc = maxi(1, -oyuncular[i].para)
	var hedef = ""
	var en_az = INF
	for m in liste:
		var s = m.sehir_adi
		var kira = _kira_hesapla(s)
		var kayip = float(kira - _kira_halk_payi(s, kira))
		if _tekel_mi(i, s):
			for diger in _grup_sehirleri(s):
				if diger == s: continue
				var gelir = _kira_hesapla(diger)
				var oran = 0.5 if mülkiyet_durumu[diger].seviye == 0 else 1.0 / 3.0
				kayip += (gelir - _kira_halk_payi(diger, gelir)) * oran
		# Fazla nakit için gereksiz yere büyük bir gelir kaynağından vazgeçme.
		var puan = kayip / maxi(1, mini(borc, m.satis_bedeli))
		# Benzer gelir kaybında tek satışla borcu kapatmayı tercih et.
		if m.satis_bedeli < borc:
			puan *= 1.25 + 1.25 * (1.0 - float(m.satis_bedeli) / borc)
		if puan < en_az:
			en_az = puan
			hedef = s
	return hedef

func ai_mulk_sat(satilabilir_liste):
	await get_tree().create_timer(1.0).timeout
	if not is_inside_tree(): return
	_komut("ihaleye_cikar", [_bot_satis_sec(aktif_oyuncu_indeksi, satilabilir_liste)])

func mulku_bankaya_sat(sehir_adi, satis_bedeli):
	oyuncular[aktif_oyuncu_indeksi]["para"] += satis_bedeli
	_para_sesini_tek_cal()
	var konum = harita_sirasi.find(sehir_adi)

	for i in range(5):
		var ev_node = path_2d.get_node_or_null("Ev_" + str(konum) + "_" + str(i))
		if ev_node:
			path_2d.remove_child(ev_node)
			ev_node.queue_free()

	mülkiyet_durumu.erase(sehir_adi)
	haritadaki_kirayi_guncelle(sehir_adi, 0)
	arayuzu_guncelle()

	if oyuncular[aktif_oyuncu_indeksi]["para"] < 0:
		borc_kontrolu()
	else:
		satis_paneli.hide()
		sirayi_sonraki_oyuncuya_gecir()

func _on_ihaleye_cikar_basildi():
	if not satis_paneli.visible or not _kontrol_bende(): return
	var secili_index = mulk_listesi.selected
	if secili_index == -1: return
	_oyuncu_komutu("ihaleye_cikar", [str(mulk_listesi.get_item_metadata(secili_index))])

func _ihaleye_cikar(sehir: String):
	if not mülkiyet_durumu.has(sehir): return
	_ihale_kurulumu_yap(sehir, _satis_bedeli(sehir))

func _kalan_para(para: int, bedel: int) -> String:
	return str(absi(para - bedel)) + " " + pb + (" kalır" if para >= bedel else " eksik")

# İndirim sadece banka ihalesi kazanılınca uygulanır. Teklif için tam tutar gerekir.
func _ihale_bedeli(i: int, bedel: int) -> int:
	if ihale_verileri["satici"] == -1 and oyuncular[i]["kartlar"].has("ihale_karti"):
		return maxi(10, int(round(bedel * 0.8 / 10.0)) * 10)
	return bedel

func _ihale_butonlarini_ayarla():
	var ben = _yerel()
	var lider = ihale_verileri["kazanan_indeks"]
	var fiyat = ihale_verileri["guncel_teklif"]
	var siradaki = _siradaki_teklif()
	var katilabilir = ben >= 0 and ben != ihale_verileri["satici"] and oyuncular[ben]["aktif_mi"] and not oyuncular[ben]["yapay_zeka"] and not ihale_verileri["cekilenler"].has(ben)
	var onde = ben >= 0 and lider == ben
	teklif_butonu.disabled = not katilabilir or onde or oyuncular[ben]["para"] < siradaki
	pas_butonu.disabled = not katilabilir or onde
	teklif_butonu.text = "Öndesin" if onde else "Teklif ver\n%d %s" % [siradaki, pb]
	var baslik = "İlk teklif" if lider < 0 else ("Teklifin" if onde else oyuncular[lider]["isim"].replace("[", "[lb]"))
	var bilgi = "[center][font_size=24][b][color=#8af5e1]%s  ·  %d %s[/color][/b][/font_size]\n" % [baslik, fiyat, pb]
	if ben >= 0 and ben == ihale_verileri["satici"]:
		bilgi += "Satış sonrası bakiye  %d %s" % [oyuncular[ben]["para"] + fiyat, pb]
	elif katilabilir or onde:
		var teklif = fiyat if onde else siradaki
		var tutar = _ihale_bedeli(ben, teklif)
		var para = oyuncular[ben]["para"]
		if para < teklif:
			bilgi += "Teklif için %s" % _kalan_para(para, teklif)
		else:
			var kart = " (İhale Kartı)" if tutar != teklif else ""
			bilgi += "Kazanırsan %d %s ödersin%s\nBakiye  %d → %d %s" % [tutar, pb, kart, para, para - tutar, pb]
	elif ben >= 0 and oyuncular[ben]["hapiste_mi"]:
		bilgi += "Hapisteyken teklif veremezsin."
	elif ihale_verileri["cekilenler"].has(ben):
		bilgi += "İhaleden çekildin."
	ihale_durum_yazisi.text = bilgi + "[/center]"

# Teklif artışı şehrin fiyatına göre: Kars'ta 10 TL, İstanbul'da 50 TL
func _ihale_artisi(sehir: String) -> int:
	return maxi(10, int(round(sehirler[sehir]["fiyat"] * 0.1 / 10.0)) * 10)

# İlk teklif başlangıç fiyatıdır, sonrakiler birer artış üstüne çıkar
func _siradaki_teklif() -> int:
	if ihale_verileri["kazanan_indeks"] == -1:
		return ihale_verileri["guncel_teklif"]
	return ihale_verileri["guncel_teklif"] + ihale_verileri["artis"]

# satici = -1: pas geçilen şehir (banka ihalesi); satici >= 0: borcunu kapatmak için satılan şehir
func _ihale_kurulumu_yap(sehir_adi, baslangic_fiyati, satici: int = -2):
	if satici == -2:
		satici = aktif_oyuncu_indeksi
	satis_paneli.hide()
	tapu_karti.hide()
	ihale_verileri["sehir"] = sehir_adi
	ihale_verileri["guncel_teklif"] = baslangic_fiyati
	ihale_verileri["kazanan_indeks"] = -1
	ihale_verileri["satici"] = satici
	ihale_verileri["artis"] = _ihale_artisi(sehir_adi)
	ihale_verileri["cekilenler"].clear()
	# Hapisteki oyuncular dışarıyla iş yapamaz: ihaleye katılamazlar
	for i in range(4):
		if oyuncular[i]["aktif_mi"] and oyuncular[i]["hapiste_mi"] and i != satici:
			ihale_verileri["cekilenler"].append(i)

	ihale_baslik.text = "BANKA İHALESİ" if satici == -1 else "AÇIK ARTIRMA"
	var fiyat = sehirler[sehir_adi]["fiyat"] if satici == -1 else baslangic_fiyati
	var etiket = "Liste fiyatı" if satici == -1 else "Başlangıç"
	ihale_mulk_bilgisi.text = "[center][font_size=28][b][color=gold]%s[/color][/b][/font_size]\n%s  %d %s    ·    Artış  +%d %s[/center]" % [_buyuk_ad(sehir_adi), etiket, fiyat, pb, ihale_verileri["artis"], pb]
	ihale_suresi = 8
	sure_yazisi.show()
	sure_yazisi.text = "Kalan Süre: 8"

	teklif_butonu.show()
	pas_butonu.show()
	_ihale_butonlarini_ayarla()
	if not teklif_butonu.disabled:
		_titret(60)

	ihale_paneli.visible = true
	_takas_parilti_guncelle([sehir_adi])   # ihaledeki şehir haritada parlasın
	ihale_paneli.scale = Vector2(0, 0)
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(ihale_paneli, "scale", Vector2(1.35, 1.35), 0.5)

	ihale_aktif = true
	# Yalnızca ihale açılınca başlat. Tam sıfırda is_stopped() doğru
	# dönebilir, _process içinden yeniden başlatmak timeout sinyalini yutar.
	if _yetkili():
		ihale_timer.one_shot = false
		ihale_timer.start(1.0)

func _on_ihale_timer_timeout():
	if not ihale_aktif or not _yetkili(): return
	var yeni_sure = ihale_suresi - 1
	_komut("ihale_sure", [yeni_sure])

	var teklif_verildi = false
	if yeni_sure > 0:
		var adaylar = []
		var siradaki = _siradaki_teklif()
		# Banka ihalesinde fiyat hâlâ liste fiyatının altındaysa kelepirdir: botlar daha istekli olur
		var kelepir = ihale_verileri["satici"] == -1 and siradaki < sehirler[ihale_verileri["sehir"]]["fiyat"]
		for i in range(4):
			if not oyuncular[i]["yapay_zeka"] or not oyuncular[i]["aktif_mi"]:
				continue
			if i == ihale_verileri["satici"] or i == ihale_verileri["kazanan_indeks"] or ihale_verileri["cekilenler"].has(i):
				continue
			if siradaki > _bot_ihale_siniri(i):
				ihale_verileri["cekilenler"].append(i)   # bu fiyata değmez, çekilir
			elif oyuncular[i].para - siradaki >= _bot_ihale_yedegi(i, kelepir):
				adaylar.append(i)

		if adaylar.size() > 0:
			var sans = 40
			if yeni_sure <= 3: sans = 65
			if yeni_sure == 1: sans = 90
			if kelepir: sans += 15
			if randi() % 100 < sans:
				_komut("teklif", [adaylar[randi() % adaylar.size()]])
				teklif_verildi = true

	# Süre bittiyse ya da teklif verebilecek kimse kalmadıysa beklemeden bitir
	if yeni_sure <= 0 or (not teklif_verildi and _ihalede_aday_kalmadi()):
		_komut("ihale_bitti")

# Hâlâ teklif verebilecek biri var mı? (botlar 100 TL yedek bırakır)
func _ihalede_aday_kalmadi() -> bool:
	var siradaki = _siradaki_teklif()
	for i in range(4):
		if not oyuncular[i]["aktif_mi"]:
			continue
		if i == ihale_verileri["satici"] or i == ihale_verileri["kazanan_indeks"] or ihale_verileri["cekilenler"].has(i):
			continue
		var gerekli = siradaki + (100 if oyuncular[i]["yapay_zeka"] else 0)
		if oyuncular[i]["para"] >= gerekli:
			return false
	return true

# Bot bu şehre en fazla ne öder? Grubunu tamamlıyorsa çok, rakibinkini bozuyorsa biraz daha fazla
func _bot_ihale_yedegi(i: int, kelepir: bool) -> int:
	var taban = int(_kisilik(i).ihale_yedek)
	var risk = _bot_kira_riski(i)
	# İhale sonrası bir sonraki tur için nakit bırak.
	return maxi(risk, mini(100, taban) if kelepir else maxi(150, taban))

func _bot_ihale_siniri(i: int) -> int:
	var s = ihale_verileri["sehir"]
	var f = sehirler[s]["fiyat"]
	var deger = f
	if mülkiyet_durumu.has(s):
		for x in range(mülkiyet_durumu[s]["seviye"]):
			deger += int(f * [0.5, 0.75, 1.0, 1.5][x])
	var carpan = 1.0 if ihale_verileri["satici"] == -1 else 1.3
	var grup = _grup_sehirleri(s)
	var bende = 0
	var rakipte = {}
	for g in grup:
		if g == s or not mülkiyet_durumu.has(g):
			continue
		var sahip = mülkiyet_durumu[g]["sahip"]
		if sahip == i:
			bende += 1
		else:
			rakipte[sahip] = rakipte.get(sahip, 0) + 1
	if grup.size() > 1 and bende == grup.size() - 1:
		carpan += 0.6 + float(_kisilik(i).get("tekel_primi", 0.0))
	else:
		for sahip in rakipte:
			# Satıcı kendi ihalesine giremez. Onu engellemek için fazladan ödeme.
			if sahip == ihale_verileri.satici or sahip in ihale_verileri.cekilenler:
				continue
			if rakipte[sahip] == grup.size() - 1:
				carpan += 0.3
	return int(deger * carpan * float(_kisilik(i)["ihale"]))

func _ihale_sure(kalan: int):
	ihale_suresi = kalan
	if ihale_aktif:
		sure_yazisi.text = "Kalan Süre: " + str(ihale_suresi)

func _on_teklif_butonu_basildi():
	if not ihale_paneli.visible or not ihale_aktif: return
	var ben = _yerel()
	if ben < 0 or not oyuncular[ben]["aktif_mi"]: return
	if ben == ihale_verileri["kazanan_indeks"]:
		sure_yazisi.text = "EN YÜKSEK\nTEKLİF SENDE"
		return
	if oyuncular[ben]["para"] >= _siradaki_teklif():
		_oyuncu_komutu("teklif", [ben])
	else:
		sure_yazisi.text = "BAKİYE\nYETERSİZ!"

func _on_pas_butonu_basildi():
	if not ihale_paneli.visible: return
	var ben = _yerel()
	if ben < 0 or not oyuncular[ben]["aktif_mi"]: return
	_oyuncu_komutu("ihale_pas", [ben])

func _ihale_pas(indeks: int):
	if not ihale_verileri["cekilenler"].has(indeks):
		ihale_verileri["cekilenler"].append(indeks)
	if indeks == _yerel():
		_ihale_butonlarini_ayarla()

func _teklifi_artir(veren_indeks):
	var onceki = ihale_verileri["kazanan_indeks"]
	ihale_verileri["guncel_teklif"] = _siradaki_teklif()
	ihale_verileri["kazanan_indeks"] = veren_indeks
	ihale_suresi = 8
	sure_yazisi.text = "Kalan Süre: 8"
	_ihale_butonlarini_ayarla()
	# Teklifi geçilen oyuncunun telefonu kısa titrer
	if onceki == _yerel() and onceki != veren_indeks and not oyuncular[onceki]["yapay_zeka"]:
		_titret(80)

func _ihale_sonuclandir():
	ihale_aktif = false
	ihale_timer.stop()
	sure_yazisi.hide()
	teklif_butonu.hide()
	pas_butonu.hide()

	var s = ihale_verileri["sehir"]
	var k = ihale_verileri["kazanan_indeks"]
	var bedel = ihale_verileri["guncel_teklif"]
	var satici_no = ihale_verileri["satici"]
	var konum = harita_sirasi.find(s)

	if k != -1:
		var alici = oyuncular[k]
		var indirim_notu = ""
		if satici_no == -1 and alici["kartlar"].has("ihale_karti"):
			var indirimli = _ihale_bedeli(k, bedel)
			indirim_notu = "\n[color=#ffd34d]İhale Kartı: %20 indirim (" + str(bedel) + " → " + str(indirimli) + " " + pb + ")[/color]"
			bedel = indirimli
			alici["kartlar"].erase("ihale_karti")
		alici["para"] -= bedel
		_para_sesini_tek_cal()
		if satici_no >= 0:
			oyuncular[satici_no]["para"] += bedel
			mülkiyet_durumu[s]["sahip"] = k
			for i in range(5):
				var ev_node = path_2d.get_node_or_null("Ev_" + str(konum) + "_" + str(i))
				if ev_node: ev_node.modulate = alici["renk"]
		else:
			mülkiyet_durumu[s] = {"sahip": k, "seviye": 0}
			insaa_et_gorsel_ev(konum, alici["renk"], 0)

		var hex_renk = alici["renk"].lightened(0.4).to_html(false)
		ihale_durum_yazisi.text = "[center][b][color=gold]İHALE BİTTİ[/color][/b]\nKazanan   [color=#" + hex_renk + "]" + alici["isim"] + "[/color]\nÖdenen   [color=#80e69a]" + str(bedel) + " " + pb + "[/color]" + indirim_notu + "[/center]"
		if k == _yerel() and not alici["yapay_zeka"]:
			_titret(120)
		_tekel_kontrol(k, s)
	elif satici_no >= 0:
		oyuncular[satici_no]["para"] += bedel
		for i in range(5):
			var ev_node = path_2d.get_node_or_null("Ev_" + str(konum) + "_" + str(i))
			if ev_node:
				path_2d.remove_child(ev_node)
				ev_node.queue_free()
		mülkiyet_durumu.erase(s)
		ihale_durum_yazisi.text = "[center][b][color=red]İHALE BİTTİ![/color][/b]\n\nKimse teklif vermedi.\nMülk bankaya iade edildi.[/center]"
	else:
		ihale_durum_yazisi.text = _kelime("[center][b][color=red]İHALE BİTTİ![/color][/b]\n\nKimse teklif vermedi.\nŞehir bankada kaldı.[/center]")

	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	# Bekleme sunucuda tutulur ki herkes aynı anda devam etsin
	if not egitim and _yetkili():
		_gecikmeli(3.0 if k != -1 else 1.5, "ihale_kapat")

func _ihale_kapat():
	ihale_paneli.hide()
	var satici_no = ihale_verileri["satici"]
	if satici_no == -1:
		# Banka ihalesi bitti: pas geçen oyuncunun turu sona erer
		sirayi_sonraki_oyuncuya_gecir()
		return
	if oyuncular[satici_no]["para"] < 0:
		borc_kontrolu()
	elif satici_no == aktif_oyuncu_indeksi:
		sirayi_sonraki_oyuncuya_gecir()

# Eski çağrılar için: artık tek bir şehir değil, tüm etiketler güncellenir (tekel komşu şehirleri de etkiler)
func haritadaki_kirayi_guncelle(_sehir_adi: String, _yeni_seviye: int = 0):
	_tum_kiralari_guncelle()

# ==========================================
# RENK GRUPLARI VE TEKEL
# ==========================================
func _gruplari_hazirla():
	gruplar.clear()
	for sehir in harita_sirasi:
		if sehirler.has(sehir):
			var anahtar = sehirler[sehir]["renk"].to_html(false)
			if not gruplar.has(anahtar):
				gruplar[anahtar] = []
			gruplar[anahtar].append(sehir)

func _grup_sehirleri(sehir: String) -> Array:
	return gruplar.get(sehirler[sehir]["renk"].to_html(false), [sehir])

func _gorunen_ad(sehir: String) -> String:
	return gorunen_adlar.get(sehir, sehir)

# Modun kare kelimesi: Dünya modunda kareler şehir değil ülke. Kodda "şehir" geçen oyuncu
# yazıları bu fonksiyondan geçer; mod dosyasındaki "kelimeler" eşlemesiyle değiştirilir.
func _kelime(metin: String) -> String:
	if aktif_mod == null or aktif_mod.kelimeler.is_empty():
		return metin
	var anahtarlar: Array = aktif_mod.kelimeler.keys()
	anahtarlar.sort_custom(func(a, b): return str(a).length() > str(b).length())
	for k in anahtarlar:
		metin = metin.replace(str(k), str(aktif_mod.kelimeler[k]))
	return metin

# Bakiye panelinde kısa simge: TL için ₺, diğer modlarda para biriminin kendisi ($ gibi)
func _para_simgesi() -> String:
	return "₺" if pb == "TL" else pb

# Türkçe büyük harf: "İstanbul" → "İSTANBUL", "Eskişehir" → "ESKİŞEHİR"
func _buyuk_ad(sehir: String) -> String:
	return _gorunen_ad(sehir).replace("i", "İ").to_upper()

# Oyuncu bu şehrin grubundaki tüm şehirlere sahip mi?
func _tekel_mi(sahip: int, sehir: String) -> bool:
	if sahip < 0:
		return false
	for g in _grup_sehirleri(sehir):
		if not mülkiyet_durumu.has(g) or mülkiyet_durumu[g]["sahip"] != sahip:
			return false
	return true

# Yeni bir tekel oluştuysa herkese duyur
func _tekel_kontrol(oyuncu: int, sehir: String):
	if not _tekel_mi(oyuncu, sehir):
		return
	var adlar = []
	for g in _grup_sehirleri(sehir):
		adlar.append(_gorunen_ad(g))
	_bilgi_goster("TEKEL! " + oyuncular[oyuncu]["isim"] + ": " + " · ".join(PackedStringArray(adlar)) + "  (arsa ×2, katlı ×1,5)", 3.5, oyuncular[oyuncu]["renk"], true)
	if oyuncu == _yerel() and not oyuncular[oyuncu]["yapay_zeka"]:
		_titret(150)

# Kira: seviye, tekel ve enflasyon dahil. seviye verilmezse şehrin mevcut seviyesi kullanılır
func _kira_hesapla(sehir: String, seviye: int = -1, onizleme: int = -1, tekel_olacak := false) -> int:
	var f = sehirler[sehir]["fiyat"]
	var sv = 0
	var tekel = tekel_olacak
	if mülkiyet_durumu.has(sehir):
		sv = mülkiyet_durumu[sehir]["seviye"]
		tekel = _tekel_mi(mülkiyet_durumu[sehir]["sahip"], sehir)
	if seviye >= 0:
		sv = seviye
	var k = sehirler[sehir]["baslangic_kirasi"] if sv == 0 else int(f * [0.5, 1.0, 1.5, 2.0][sv - 1])
	if tekel:
		k = k * 2 if sv == 0 else int(k * 1.5)
	var sonuc = k * _kira_carpani() * _haber_carpani(sehir)
	if _halk_acik() and mülkiyet_durumu.has(sehir):
		sonuc *= POL_KIRA[_politika(sehir) if onizleme < 0 else onizleme]
		if _halk(sehir) >= 90:
			sonuc *= 1.10
	if _huzursuz_mu(sehir):
		sonuc *= _hp("huzursuzluk_kira", 0.75)
	return int(round(sonuc))

func _tum_kiralari_guncelle():
	if kira_etiketleri == null:
		return
	for sehir in sehirler.keys():
		var etiket = kira_etiketleri.get_node_or_null(sehir)
		if etiket == null:
			continue
		etiket.text = "Fiyat: " + str(sehirler[sehir]["fiyat"]) + " " + pb + "\nKira: " + str(_kira_hesapla(sehir)) + " " + pb
		if _ozerk.has(sehir):
			etiket.text = _ozerk_etiket_yazisi(sehir)
			etiket.add_theme_color_override("font_color", Color(1, 0.62, 0.55))
		# Tekeldeki şehirlerin kirası altın renkte görünür
		elif mülkiyet_durumu.has(sehir) and _tekel_mi(mülkiyet_durumu[sehir]["sahip"], sehir):
			etiket.add_theme_color_override("font_color", Color(1, 0.84, 0.2))
		else:
			etiket.remove_theme_color_override("font_color")
	_halk_barlarini_guncelle()
	_ozerk_armalarini_guncelle()

# Tahtadaki renk bantları grupları göstermediği için her şehrin etiketinin üstüne grup rengi şerit
func _grup_seritlerini_ciz():
	if kira_etiketleri == null:
		return
	for sehir in sehirler.keys():
		var etiket = kira_etiketleri.get_node_or_null(sehir)
		if etiket == null or etiket.has_node("GrupSeridi"):
			continue
		var serit = ColorRect.new()
		serit.name = "GrupSeridi"
		serit.color = sehirler[sehir]["renk"]
		serit.mouse_filter = Control.MOUSE_FILTER_IGNORE
		serit.position = Vector2(0, -7)
		serit.size = Vector2(etiket.size.x, 6)
		etiket.add_child(serit)
		# Mod isterse fiyat bandı grup renginin koyusuna boyanır: aynı gruptaki kartlar tek renk olur
		if aktif_mod and str(aktif_mod.arayuz.get("bant_rengi", "")) == "grup":
			var bant = StyleBoxFlat.new()
			bant.bg_color = Color(sehirler[sehir]["renk"]).darkened(0.45)
			bant.corner_radius_bottom_left = 8
			bant.corner_radius_bottom_right = 8
			etiket.add_theme_stylebox_override("normal", bant)
			etiket.add_theme_constant_override("outline_size", 4)
			etiket.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))

# ==========================================
# İNŞAAT (TEKELDEKİ ŞEHİRLERE SIRA SENDEYKEN KAT ÇIKMA)
# ==========================================
func _insa_bedeli(sehir: String) -> int:
	return int(sehirler[sehir]["fiyat"] * [0.5, 0.75, 1.0, 1.5][mülkiyet_durumu[sehir]["seviye"]])

# Dengeli inşaat: gruptaki en düşük katlı şehirlere önce kat çıkılır
func _insa_edilebilir_mi(oyuncu: int, sehir: String) -> bool:
	if not mülkiyet_durumu.has(sehir) or mülkiyet_durumu[sehir]["sahip"] != oyuncu:
		return false
	var sv = mülkiyet_durumu[sehir]["seviye"]
	if sv >= 4 or not _tekel_mi(oyuncu, sehir):
		return false
	for g in _grup_sehirleri(sehir):
		if mülkiyet_durumu[g]["seviye"] < sv:
			return false
	return true

func _insa_secenekleri(oyuncu: int) -> Array:
	var liste = []
	for sehir in harita_sirasi:
		if sehirler.has(sehir) and _insa_edilebilir_mi(oyuncu, sehir):
			liste.append(sehir)
	return liste

# "insa" komutu: tüm cihazlarda aynı şekilde çalışır
func _insa(sehir: String):
	var o = oyuncular[aktif_oyuncu_indeksi]
	if not _insa_edilebilir_mi(aktif_oyuncu_indeksi, sehir):
		return
	var bedel = _insa_bedeli(sehir)
	if o["para"] < bedel:
		return
	o["para"] -= bedel
	_para_sesini_tek_cal()
	mülkiyet_durumu[sehir]["seviye"] += 1
	var kat = mülkiyet_durumu[sehir]["seviye"]
	insaa_et_gorsel_ev(harita_sirasi.find(sehir), o["renk"], kat)
	o["ist"]["insa"] += 1
	if kat == 4:
		_plaza_kutlamasi(harita_sirasi.find(sehir))
	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	var kira = _kira_hesapla(sehir)
	_bilgi_goster(o["isim"] + ": " + _kat_basligi(sehir, kat) + "  (net kira " + str(kira - _kira_halk_payi(sehir, kira)) + " " + pb + ")", 2.5, o["renk"])
	_insa_arayuzunu_yenile()

func _stil_kutusu(renk: Color, kose: int, kenar_rengi := Color(0, 0, 0, 0), kenar := 0) -> StyleBoxFlat:
	var s = StyleBoxFlat.new()
	s.bg_color = renk
	s.set_corner_radius_all(kose)
	if kenar > 0:
		s.border_color = kenar_rengi
		s.set_border_width_all(kenar)
	s.content_margin_left = 16
	s.content_margin_right = 16
	s.content_margin_top = 8
	s.content_margin_bottom = 8
	return s

func _insa_arayuzunu_kur():
	# Zar seçim panelinin hemen altında "İNŞAAT YAP" butonu
	_insa_butonu_kutusu = CenterContainer.new()
	_insa_butonu_kutusu.anchor_left = 0.0
	_insa_butonu_kutusu.anchor_right = 1.0
	_insa_butonu_kutusu.offset_top = 658
	_insa_butonu_kutusu.offset_bottom = 734
	_insa_butonu_kutusu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(_insa_butonu_kutusu)
	_insa_butonu = Button.new()
	_insa_butonu.text = "İNŞAAT YAP"
	_insa_butonu.custom_minimum_size = Vector2(280, 84)
	_insa_butonu.add_theme_font_size_override("font_size", 28)
	_insa_butonu.add_theme_color_override("font_color", Color.WHITE)
	_insa_butonu.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.85, 0.5, 0.08), 10))
	_insa_butonu.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.95, 0.6, 0.15), 10))
	_insa_butonu.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.7, 0.4, 0.05), 10))
	_insa_butonu.pressed.connect(_on_insa_butonu_basildi)
	var buton_sirasi = HBoxContainer.new()
	buton_sirasi.add_theme_constant_override("separation", 16)
	_insa_butonu_kutusu.add_child(buton_sirasi)
	buton_sirasi.add_child(_insa_butonu)
	_takas_butonu = Button.new()
	_takas_butonu.text = "TAKAS"
	_takas_butonu.custom_minimum_size = Vector2(230, 84)
	_takas_butonu.add_theme_font_size_override("font_size", 28)
	_takas_butonu.add_theme_color_override("font_color", Color.WHITE)
	_takas_butonu.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.45, 0.3, 0.75), 10))
	_takas_butonu.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.55, 0.4, 0.85), 10))
	_takas_butonu.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.35, 0.22, 0.6), 10))
	_takas_butonu.pressed.connect(_on_takas_butonu_basildi)
	buton_sirasi.add_child(_takas_butonu)
	# Halkın Sesi (sadece modda açıksa görünür)
	_halk_butonu = Button.new()
	_halk_butonu.text = "HALK"
	_halk_butonu.custom_minimum_size = Vector2(200, 84)
	_halk_butonu.add_theme_font_size_override("font_size", 28)
	_halk_butonu.add_theme_color_override("font_color", Color.WHITE)
	_halk_butonu.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.62, 0.48, 0.08), 10))
	_halk_butonu.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.72, 0.57, 0.14), 10))
	_halk_butonu.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.5, 0.38, 0.05), 10))
	_halk_butonu.pressed.connect(_on_halk_butonu_basildi)
	buton_sirasi.add_child(_halk_butonu)
	_halk_butonu.hide()
	_insa_butonu_kutusu.hide()
	_takas_arayuzunu_kur()

	# İnşaat paneli (ortada)
	_insa_paneli = CenterContainer.new()
	_insa_paneli.set_anchors_preset(Control.PRESET_FULL_RECT)
	_insa_paneli.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(_insa_paneli)
	var kart = PanelContainer.new()
	kart.custom_minimum_size = Vector2(1240, 0)
	var stil = _stil_kutusu(Color(0.07, 0.09, 0.13, 0.97), 18, Color(0.95, 0.6, 0.15), 3)
	stil.content_margin_left = 28
	stil.content_margin_right = 28
	stil.content_margin_top = 20
	stil.content_margin_bottom = 20
	kart.add_theme_stylebox_override("panel", stil)
	_insa_paneli.add_child(kart)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	kart.add_child(v)
	var baslik = Label.new()
	baslik.text = "İNŞAAT"
	baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	baslik.add_theme_font_size_override("font_size", 36)
	baslik.add_theme_color_override("font_color", Color(1, 0.75, 0.3))
	v.add_child(baslik)
	var aciklama = Label.new()
	aciklama.text = _kelime("Gruptaki en az katlı şehirden başla.\nİnşa etmek için bir satıra dokun.")
	aciklama.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	aciklama.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aciklama.add_theme_font_size_override("font_size", 28)
	aciklama.add_theme_color_override("font_color", Color(0.75, 0.78, 0.85))
	v.add_child(aciklama)
	_insa_listesi = VBoxContainer.new()
	_insa_listesi.add_theme_constant_override("separation", 8)
	var kaydirma = ScrollContainer.new()
	kaydirma.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_insa_listesi.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	kaydirma.add_child(_insa_listesi)
	v.add_child(kaydirma)
	_takas_kaydirmalar.append(kaydirma)
	var kapat = Button.new()
	kapat.text = "TAHTAYA DÖN"
	kapat.custom_minimum_size = Vector2(0, 96)
	kapat.add_theme_font_size_override("font_size", 30)
	kapat.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.17, 0.55, 0.13), 10))
	kapat.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.22, 0.65, 0.18), 10))
	kapat.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.12, 0.42, 0.1), 10))
	kapat.pressed.connect(_on_insa_kapat_basildi)
	v.add_child(kapat)
	_insa_paneli.hide()

# Butonun ve panelin görünürlüğünü / listesini güncel duruma göre ayarlar
func _insa_arayuzunu_yenile():
	if _insa_butonu_kutusu == null:
		return
	var sira_bende = _kontrol_bende() and _tur_basi and not hareket_ediyor and not oyuncular[aktif_oyuncu_indeksi]["hapiste_mi"]
	var secenekler = _insa_secenekleri(aktif_oyuncu_indeksi) if sira_bende else []
	if _insa_paneli.visible:
		if not sira_bende:
			_insa_paneli.hide()
		else:
			_insa_listesini_doldur(secenekler)
	var serbest = sira_bende and zar_secim_paneli.visible and not _insa_paneli.visible and not _takas_aktif and not (_takas_paneli and _takas_paneli.visible) and not (_halk_paneli and _halk_paneli.visible)
	_insa_butonu.visible = serbest and not secenekler.is_empty()
	_takas_butonu.visible = serbest and _takas_sayisi < TAKAS_TUR_SINIRI and _takas_yapilabilir_mi(aktif_oyuncu_indeksi)
	_halk_butonu.visible = serbest and _halk_acik() and not _sehirleri(aktif_oyuncu_indeksi).is_empty()
	_insa_butonu_kutusu.visible = _insa_butonu.visible or _takas_butonu.visible or _halk_butonu.visible

func _insa_listesini_doldur(secenekler: Array):
	_insa_listesi.get_parent().custom_minimum_size.y = clampi(secenekler.size(), 1, 5) * 120
	for c in _insa_listesi.get_children():
		_insa_listesi.remove_child(c)
		c.queue_free()
	if secenekler.is_empty():
		var bos = Label.new()
		bos.text = _kelime("Şu an kat çıkılabilecek şehir yok.")
		bos.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		bos.add_theme_font_size_override("font_size", 22)
		_insa_listesi.add_child(bos)
		return
	var para = oyuncular[aktif_oyuncu_indeksi]["para"]
	for sehir in secenekler:
		var bedel = _insa_bedeli(sehir)
		var b = Button.new()
		b.text = "%s    ·    %d %s    ·    %s\n%s" % [_kat_basligi(sehir), bedel, pb, _kalan_para(para, bedel), _kat_getirisi(sehir)]
		b.custom_minimum_size = Vector2(0, 112)
		b.add_theme_font_size_override("font_size", 30)
		b.add_theme_stylebox_override("normal", _stil_kutusu(Color(1, 1, 1, 0.08), 10, sehirler[sehir]["renk"], 2))
		b.add_theme_stylebox_override("hover", _stil_kutusu(Color(1, 1, 1, 0.16), 10, sehirler[sehir]["renk"], 2))
		b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(1, 1, 1, 0.04), 10, sehirler[sehir]["renk"], 2))
		b.add_theme_stylebox_override("disabled", _stil_kutusu(Color(1, 1, 1, 0.03), 10, Color(1, 1, 1, 0.1), 2))
		b.disabled = para < bedel
		var hedef: String = sehir
		b.pressed.connect(func():
			if not _takas_suruklendi:
				_oyuncu_komutu("insa", [hedef]))
		_insa_listesi.add_child(b)

func _on_insa_butonu_basildi():
	if not _kontrol_bende() or not _tur_basi:
		return
	zar_secim_paneli.hide()
	_insa_butonu_kutusu.hide()
	_insa_paneli.show()
	_insa_arayuzunu_yenile()

func _on_insa_kapat_basildi():
	_insa_paneli.hide()
	if _kontrol_bende() and _tur_basi and not hareket_ediyor:
		_zar_panelini_goster()

# ==========================================
# ENFLASYON VE TUR GÖSTERGESİ
# ==========================================
# Başlangıç parası oyuncu sayısına göre: 2 kişide tahtayı iki kişi paylaştığı için 1.500 TL az kalıyor
# (simülasyon: oyuncular ilk 15 turda düştükleri şehirlerin %20'sini alamıyordu, 2.000 TL ile %10).
# 3 kişide de 1.500 sıkışık kalıyor (%12 alamama); 1.800 ile 4 kişilik oyunun dengesine geliyor.
# Mod dosyasındaki "baslangic_ek" üstüne eklenir (Dünya: halka yatırım masrafını karşılasın diye +200).
const BASLANGIC_PARASI := 1500
const BASLANGIC_PARASI_UC_KISI := 1800
const BASLANGIC_PARASI_IKI_KISI := 2000

func _baslangic_parasi() -> int:
	var taban = BASLANGIC_PARASI
	if Global.oyuncu_sayisi == 2:
		taban = BASLANGIC_PARASI_IKI_KISI
	elif Global.oyuncu_sayisi == 3:
		taban = BASLANGIC_PARASI_UC_KISI
	var ek = aktif_mod.baslangic_ek if aktif_mod != null else 0
	return taban + ek

func _kira_carpani() -> float:
	return pow(1.0 + enf_oran, enf_kademe)

func _carpan_yazisi() -> String:
	return ("%.2f" % _kira_carpani()).replace(".", ",")

# Her oyuncu bir kez oynayınca çağrılır (tüm cihazlarda aynı anda)
func _tur_tamamlandi():
	tur_sayaci += 1
	var enflasyon_oldu = enf_aralik > 0 and tur_sayaci % enf_aralik == 0
	if enflasyon_oldu:
		enf_kademe += 1
		_tum_kiralari_guncelle()
		_bilgi_goster("ENFLASYON! Tüm kiralar %" + str(int(round(enf_oran * 100))) + " arttı  (kira ×" + _carpan_yazisi() + ")", 4.0, Color(1, 0.4, 0.35), true)
		_titret(150)
	_halk_tur_sonu(enflasyon_oldu)
	_haber_turu()
	_gostergeyi_guncelle()

func _gostergeyi_kur():
	var kutu = PanelContainer.new()
	kutu.position = Vector2(257, 472 + SOL_PANEL_KAYMA)
	kutu.custom_minimum_size = Vector2(298, 0)
	kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kutu.add_theme_stylebox_override("panel", _stil_kutusu(Color(0.05, 0.07, 0.1, 0.82), 10))
	$Arayuz.add_child(kutu)
	$Arayuz.move_child(kutu, bildirim_paneli.get_index())
	_gosterge = Label.new()
	_gosterge.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_gosterge.add_theme_font_size_override("font_size", 19)
	_gosterge.add_theme_color_override("font_color", Color(0.92, 0.92, 0.95))
	kutu.add_child(_gosterge)

func _gostergeyi_guncelle():
	if _gosterge == null:
		return
	var metin = "TUR " + str(tur_sayaci + 1)
	if enf_aralik > 0:
		var kalan = enf_aralik - (tur_sayaci % enf_aralik)
		metin += "   ·   KİRA ×" + _carpan_yazisi() + "\nEnflasyona " + str(kalan) + " tur"
		_gosterge.add_theme_color_override("font_color", Color(1, 0.55, 0.5) if kalan == 1 else Color(0.92, 0.92, 0.95))
	_gosterge.text = metin

# ==========================================
# TİTREŞİM (sadece telefonda)
# ==========================================
func _titret(ms: int):
	if OS.has_feature("mobile"):
		Input.vibrate_handheld(ms)

# Uzun yazı (örn. uzun bot adı) etiketi büyütüp düğmelerin üstüne taşırmasın:
# etiket kutusunda sabit kalır, sığana kadar yazı boyutu küçülür.
func _yaziyi_sigdir(etiket: Label, en_buyuk: int, ust: float, alt: float, en_kucuk := 14):
	var yukseklik = alt - ust
	var boy = en_buyuk
	while true:
		etiket.add_theme_font_size_override("font_size", boy)
		var satir = etiket.get_line_height() + etiket.get_theme_constant("line_spacing")
		if boy <= en_kucuk or etiket.get_line_count() * satir <= yukseklik:
			break
		boy -= 1
	etiket.offset_top = ust
	etiket.offset_bottom = alt
	etiket.size.y = yukseklik

func _on_kefalet_basildi():
	if not hapishane_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("kefalet")

func _kefalet():
	var o_oyuncu = oyuncular[aktif_oyuncu_indeksi]
	if o_oyuncu["para"] >= 300:
		o_oyuncu["para"] -= 300
		_para_sesini_tek_cal()
		o_oyuncu["hapiste_mi"] = false
		o_oyuncu["hapis_turu"] = 0
		arayuzu_guncelle()
		hapishane_paneli.hide()

		if o_oyuncu["yapay_zeka"]:
			if _yetkili():
				ai_hamle_yap()
		elif _kontrol_bende():
			_zar_panelini_goster()
	else:
		hapis_yazisi.text = "YETERSİZ BAKİYE!\n\n300 " + pb + " kefalet ödeyecek paran yok!"
		_yaziyi_sigdir(hapis_yazisi, 21, 236.0, 462.0)
		kefalet_butonu.hide()

func _on_yat_basildi():
	if not hapishane_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("yat")

func _yat():
	oyuncular[aktif_oyuncu_indeksi]["hapis_turu"] = 2
	hapishane_paneli.hide()
	bildirim_yazisi.text = "[center]\n\n\n[font_size=20][b][color=#ff3333]CEZANI ÇEKİYORSUN![/color][/b][/font_size]\n\nBu turu hapiste yatarak geçiriyorsun.[/center]"
	tamam_butonu.disabled = not _kontrol_bende()
	bildirim_paneli.show()

	if oyuncular[aktif_oyuncu_indeksi]["yapay_zeka"] and _yetkili():
		_gecikmeli(2.0, "tamam")

func tapu_kartini_goster(sehir_anahtari: String):
	var f = sehirler[sehir_anahtari]["fiyat"]
	sehir_adi_etiketi.text = _buyuk_ad(sehir_anahtari)
	renk_bandi.color = sehirler[sehir_anahtari]["renk"]

	# Gruptan kaç şehir bu oyuncuda? (tapu kartındaki boş satıra yazılır)
	var grup = _grup_sehirleri(sehir_anahtari)
	var bende = 0
	for g in grup:
		if mülkiyet_durumu.has(g) and mülkiyet_durumu[g]["sahip"] == aktif_oyuncu_indeksi:
			bende += 1
	var tamam = _grubu_tamamlar_mi(aktif_oyuncu_indeksi, sehir_anahtari)
	var grup_satiri = "Alırsan %d/%d  ·  Tam grupta kira artar" % [bende + 1, grup.size()]
	if tamam:
		grup_satiri = "Tekel dahil · Boş arsa ×2, katlı ×1,5"
	_tapu_tablosunu_doldur(sehir_anahtari, grup_satiri, tamam)
	karar_timer.start(15)
	var para = oyuncular[aktif_oyuncu_indeksi]["para"]
	tapu_karti.scale = Vector2(1.5, 1.5)
	satin_al_butonu.add_theme_font_size_override("font_size", 18)
	pas_gec_butonu.add_theme_font_size_override("font_size", 18)
	satin_al_butonu.text = "Satın al\n" + _kalan_para(para, f)
	pas_gec_butonu.text = "İhale aç\nTaban %d %s" % [_banka_ihale_baslangici(sehir_anahtari), pb]
	satin_al_butonu.disabled = not _kontrol_bende() or para < f
	pas_gec_butonu.disabled = not _kontrol_bende()
	tapu_karti.show()

	if oyuncular[aktif_oyuncu_indeksi]["yapay_zeka"] and _yetkili():
		_bot_tapu_karari(sehir_anahtari)

func _on_satin_al_basildi():
	if not tapu_karti.visible or not _kontrol_bende(): return
	var o = oyuncular[aktif_oyuncu_indeksi]
	_oyuncu_komutu("satin_al", [harita_sirasi[o["konum"]]])

func _satin_al(dy: String):
	if not sehirler.has(dy): return
	var o = oyuncular[aktif_oyuncu_indeksi]
	var f = sehirler[dy]["fiyat"]

	if o["para"] >= f:
		o["para"] -= f
		_para_sesini_tek_cal()
		mülkiyet_durumu[dy] = {"sahip": aktif_oyuncu_indeksi, "seviye": 0}
		arayuzu_guncelle()
		insaa_et_gorsel_ev(harita_sirasi.find(dy), o["renk"], 0)
		_tum_kiralari_guncelle()
		_tekel_kontrol(aktif_oyuncu_indeksi, dy)
		tapu_karti.hide()
		karar_timer.stop()
		sirayi_sonraki_oyuncuya_gecir()

func _on_evet_basildi():
	if not yukseltme_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("evet")

func _yukselt():
	var o = oyuncular[aktif_oyuncu_indeksi]
	var dy = harita_sirasi[o["konum"]]
	if not mülkiyet_durumu.has(dy):
		yukseltme_paneli.hide()
		sirayi_sonraki_oyuncuya_gecir()
		return
	var bedel = _insa_bedeli(dy)

	if o["para"] >= bedel:
		o["para"] -= bedel
		_para_sesini_tek_cal()
		mülkiyet_durumu[dy]["seviye"] += 1
		haritadaki_kirayi_guncelle(dy, mülkiyet_durumu[dy]["seviye"])
		o["ist"]["insa"] += 1
		if mülkiyet_durumu[dy]["seviye"] == 4:
			_plaza_kutlamasi(o["konum"])
		arayuzu_guncelle()
		insaa_et_gorsel_ev(o["konum"], o["renk"], mülkiyet_durumu[dy]["seviye"])
		yukseltme_paneli.hide()
		sirayi_sonraki_oyuncuya_gecir()
	else:
		yukseltme_paneli.hide()
		sirayi_sonraki_oyuncuya_gecir()

func _on_hayir_basildi():
	if not yukseltme_paneli.visible or not _kontrol_bende(): return
	_oyuncu_komutu("hayir")

func _yukseltme_iptal():
	yukseltme_paneli.hide()
	sirayi_sonraki_oyuncuya_gecir()

func _on_pas_gec_basildi():
	if not tapu_karti.visible or not _kontrol_bende(): return
	_oyuncu_komutu("pas_gec")

func _pas_gec():
	tapu_karti.hide()
	karar_timer.stop()
	var sehir = harita_sirasi[oyuncular[aktif_oyuncu_indeksi]["konum"]]
	if sehirler.has(sehir) and not mülkiyet_durumu.has(sehir):
		_ihale_kurulumu_yap(sehir, _banka_ihale_baslangici(sehir), -1)
	else:
		sirayi_sonraki_oyuncuya_gecir()

# Banka ihalesinin taban fiyatı: liste fiyatının %70'i (10'a yuvarlanır).
# Pas diyen oyuncu da ihaleye girebilir ama arsayı yarı fiyata kapatamaz.
const BANKA_IHALE_TABAN_ORANI := 0.7

func _banka_ihale_baslangici(sehir: String) -> int:
	return maxi(10, floori(sehirler[sehir]["fiyat"] * BANKA_IHALE_TABAN_ORANI / 10.0) * 10)

func _on_sure_bitti():
	# 15 saniyelik karar süresini sunucu bitirir
	if not tapu_karti.visible or not _yetkili(): return
	_komut("pas_gec")

func insaa_et_gorsel_ev(indeks: int, renk: Color, ev_sirasi: int):
	if ev_sirasi == 4:
		for i in range(4):
			var eski_ev = path_2d.get_node_or_null("Ev_" + str(indeks) + "_" + str(i))
			if eski_ev:
				path_2d.remove_child(eski_ev)
				eski_ev.queue_free()

	var ev = Sprite2D.new()

	if ev_sirasi == 4:
		ev.texture = plaza_ikonu
		ev.scale = Vector2(0.06, 0.06)
	else:
		ev.texture = ev_ikonu
		ev.scale = Vector2(0.04, 0.04)

	ev.modulate = renk
	ev.name = "Ev_" + str(indeks) + "_" + str(ev_sirasi)

	var kordinat = path_2d.curve.get_point_position(clampi(indeks, 0, path_2d.curve.get_point_count() - 1))

	if ev_sirasi == 4:
		ev.position = kordinat + Vector2(0, -7)
	else:
		ev.position = kordinat + Vector2(-30 + (ev_sirasi * 20), -20)

	path_2d.add_child(ev)

func piyonlarin_konumlarini_duzenle():
	for kare in range(toplam_kare_sayisi):
		var bu_karedeki_oyuncular = []

		for i in range(Global.oyuncu_sayisi):
			if oyuncular[i]["aktif_mi"] and oyuncular[i]["konum"] == kare:
				bu_karedeki_oyuncular.append(i)

		var kisi_sayisi = bu_karedeki_oyuncular.size()

		for i in range(kisi_sayisi):
			var o_indeks = bu_karedeki_oyuncular[i]
			var p = oyuncular[o_indeks]["piyon"]

			var araba_sprite = null
			for alt_dugum in p.get_children():
				if alt_dugum is Sprite2D:
					araba_sprite = alt_dugum
					break

			if araba_sprite != null:
				var ofset = Vector2.ZERO

				if kisi_sayisi == 2:
					ofset = [Vector2(-20, 0), Vector2(20, 0)][i]
				elif kisi_sayisi == 3:
					ofset = [Vector2(-20, -15), Vector2(20, -15), Vector2(0, 15)][i]
				elif kisi_sayisi == 4:
					ofset = [Vector2(-20, -20), Vector2(20, -20), Vector2(-20, 20), Vector2(20, 20)][i]

				var tween = create_tween()
				tween.tween_property(araba_sprite, "position", ofset, 0.3).set_trans(Tween.TRANS_SINE)

func zar_animasyonu_oynat():
	if zar_sesi_player:
		zar_sesi_player.play()
		
	zar_gorseli.rotation_degrees = 0
	if ekstra_zar_gorseli: ekstra_zar_gorseli.rotation_degrees = 0
		
	var yukari_tween = create_tween().set_parallel(true)
	yukari_tween.tween_property(zar_gorseli, "scale", Vector2(0.28, 0.28), 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	yukari_tween.tween_property(zar_gorseli, "rotation_degrees", 360.0, 0.4).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	if ekstra_zar_gorseli and ekstra_zar_gorseli.visible:
		yukari_tween.tween_property(ekstra_zar_gorseli, "scale", Vector2(0.28, 0.28), 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		yukari_tween.tween_property(ekstra_zar_gorseli, "rotation_degrees", -360.0, 0.4).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	await get_tree().create_timer(0.3).timeout
	
	var asagi_tween = create_tween().set_parallel(true)
	asagi_tween.tween_property(zar_gorseli, "scale", Vector2(0.25, 0.25), 0.2).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	
	if ekstra_zar_gorseli and ekstra_zar_gorseli.visible:
		asagi_tween.tween_property(ekstra_zar_gorseli, "scale", Vector2(0.25, 0.25), 0.2).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		
	await get_tree().create_timer(0.3).timeout
	
func oyun_bitti_animasyonunu_baslat(kazanan_isim: String, renk_hex: String):
	var panel = $Arayuz/OyunBittiPaneli
	var yazi = $Arayuz/OyunBittiPaneli/KazananYazisi
	renk_hex = Color(renk_hex).lightened(0.35).to_html(false)
	
	panel.visible = true
	panel.scale = Vector2(0, 0)
	yazi.text = "\n[center][font_size=30][b][color=gold]OYUN BİTTİ[/color][/b][/font_size]\n\n[font_size=34]Kazanan: [color=#" + renk_hex + "]" + kazanan_isim + "[/color][/font_size]\n\n" + _odul_metni() + "[/center]"
	_konfeti(get_viewport_rect().size / 2.0, 160)
	
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK) 
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(panel, "scale", Vector2(1.46, 1.46), 0.7)
	
# Aynı kira, halk payı ve refah kuralları hem ücretsiz hem ücretli katlarda geçerli.
func _kat_getirisi(s: String, ayirac := "    ·    ") -> String:
	var kat = int(mülkiyet_durumu[s]["seviye"])
	var eski = _kira_hesapla(s, kat)
	var yeni = _kira_hesapla(s, kat + 1)
	var eski_pay = _kira_halk_payi(s, eski)
	var yeni_pay = _kira_halk_payi(s, yeni)
	var sonuc = "Net kira  %d → %d %s" % [eski - eski_pay, yeni - yeni_pay, pb]
	if _halk_acik():
		var refah = _halk(s)
		var sonra = clampi(refah + _tahsilat_refahi(s, yeni_pay, -1, kat + 1), 0, 100)
		sonuc += ayirac + "İlk kirada refah  %d → %d" % [refah, sonra]
		if sonra == 0:
			sonuc += " (ayaklanma)"
	return sonuc

func _kat_basligi(s: String, kat := -1) -> String:
	if kat < 0:
		kat = int(mülkiyet_durumu[s]["seviye"]) + 1
	return _gorunen_ad(s) + "  ·  " + ("Plaza" if kat == 4 else str(kat) + ". kat")

func yukseltme_panelini_goster(s: String):
	var bedel = _insa_bedeli(s)
	var para = oyuncular[aktif_oyuncu_indeksi]["para"]
	var t = "[center][font_size=26][b][color=gold]%s[/color][/b][/font_size]\n\n" % _kat_basligi(s)
	t += "İnşaat bedeli  [b]%d %s[/b]\n%s\n\n" % [bedel, pb, _kalan_para(para, bedel)]
	t += "[color=#99f5df]" + _kat_getirisi(s, "\n") + "[/color][/center]"
	$Arayuz/YukseltmePaneli/SoruYazisi.text = t
	evet_butonu.text = "İnşa et"
	hayir_butonu.text = "Vazgeç"
	yukseltme_paneli.show()
	yukseltme_paneli.scale = Vector2.ZERO
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(yukseltme_paneli, "scale", Vector2(1.65, 1.65), 0.5)

func bakiye_degisim_animasyonu_oynat(oyuncu_indeksi: int, miktar: int, konseyden := false):
	var ucan_yazi = Label.new()
	
	ucan_yazi.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ucan_yazi.add_theme_font_size_override("font_size", 34 if konseyden else 23)
	ucan_yazi.add_theme_constant_override("outline_size", 5)
	ucan_yazi.add_theme_color_override("font_outline_color", Color.BLACK)
	
	var oyuncu_rengi = oyuncular[oyuncu_indeksi]["renk"]
	ucan_yazi.add_theme_color_override("font_color", oyuncu_rengi)
	
	if miktar > 0:
		ucan_yazi.text = "+" + str(miktar) + " " + pb
	else:
		ucan_yazi.text = str(miktar) + " " + pb 
		
	# Dar karar penceresi açıkken tutarı ülke kartının üstüne taşırma.
	$Arayuz/OyuncuPaneli.add_child(ucan_yazi)
	var yer = Vector2(305, oyuncu_indeksi * 55 - 1)
	if ihale_paneli.visible or bildirim_paneli.visible or yukseltme_paneli.visible or satis_paneli.visible:
		yer = Vector2(12 + 144 * (oyuncu_indeksi % 2), -88 + 42 * floori(oyuncu_indeksi / 2.0))
		ucan_yazi.add_theme_stylebox_override("normal", _stil_kutusu(Color("102337"), 9))
	ucan_yazi.global_position = bakiye_etiketi.global_position + yer
	ucan_yazi.modulate.a = 1.0
	
	var tween = create_tween()
	if konseyden:
		ucan_yazi.add_theme_color_override("font_color", Color("65ebce") if miktar > 0 else Color("ff927f"))
		tween.tween_interval(1.4)
	tween.tween_property(ucan_yazi, "modulate:a", 0.0, 1.0).set_ease(Tween.EASE_OUT)
	tween.tween_callback(ucan_yazi.queue_free)
	

# ==========================================
# YENİ EKLENEN DURAKLATMA (PAUSE) MENÜSÜ SİSTEMİ
# ==========================================
func _input(event):
	if konsey != null:
		return
	if event.is_action_pressed("ui_cancel"): 
		oyunu_duraklat_veya_devam_et()
	_takas_kaydirma_girdisi(event)

# Takas listeleri parmakla (bilgisayarda fareyle sürükleyerek ya da tekerlekle) kaydırılır.
# Dokunuş telefonda fare olayına çevrildiği için tek yol ikisinde de çalışır.
func _takas_kaydirma_girdisi(event):
	if (_takas_paneli == null or not _takas_paneli.visible) and (_halk_paneli == null or not _halk_paneli.visible) and (_insa_paneli == null or not _insa_paneli.visible):
		_surukle_kaydirma = null
		return
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				_takas_suruklendi = false
				_surukle_kaydirma = null
				for k in _takas_kaydirmalar:
					if k.is_visible_in_tree() and k.get_global_rect().has_point(event.position):
						_surukle_kaydirma = k
						_surukle_baslangic = event.position
						_surukle_ilk_deger = k.scroll_vertical
			else:
				_surukle_kaydirma = null
		elif event.pressed and (event.button_index == MOUSE_BUTTON_WHEEL_UP or event.button_index == MOUSE_BUTTON_WHEEL_DOWN):
			for k in _takas_kaydirmalar:
				if k.is_visible_in_tree() and k.get_global_rect().has_point(event.position):
					k.scroll_vertical += 50 if event.button_index == MOUSE_BUTTON_WHEEL_DOWN else -50
	elif event is InputEventMouseMotion and _surukle_kaydirma != null and (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
		var dy = event.position.y - _surukle_baslangic.y
		if absf(dy) > 12.0:
			_takas_suruklendi = true
		if _takas_suruklendi:
			_surukle_kaydirma.scroll_vertical = _surukle_ilk_deger - int(dy)

# Takasta seçilen şehirlerin haritadaki kartları altın çerçeveyle yanıp söner
func _takas_parilti_guncelle(sehir_listesi: Array):
	for s in _takas_parilti.keys():
		if is_instance_valid(_takas_parilti[s]):
			_takas_parilti[s].visible = sehir_listesi.has(s)
	if kira_etiketleri == null:
		return
	for s in sehir_listesi:
		if _takas_parilti.has(s) and is_instance_valid(_takas_parilti[s]):
			continue
		var etiket = kira_etiketleri.get_node_or_null(str(s))
		if etiket == null:
			continue
		var cerceve = Panel.new()
		cerceve.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var st = StyleBoxFlat.new()
		st.bg_color = Color(1, 0.85, 0.3, 0.14)
		st.border_color = Color(1, 0.85, 0.3)
		st.set_border_width_all(5)
		st.set_corner_radius_all(12)
		st.shadow_color = Color(1, 0.8, 0.2, 0.7)
		st.shadow_size = 16
		cerceve.add_theme_stylebox_override("panel", st)
		# Kira etiketi kartın altında; çerçeve tüm kartı (başlık + resim + etiket) sarar
		cerceve.position = Vector2(-8, -131)
		cerceve.size = Vector2(etiket.size.x + 16, etiket.size.y + 137)
		cerceve.z_index = 5
		etiket.add_child(cerceve)
		_takas_parilti[str(s)] = cerceve

# Ayarlar ekranı ve Ayarlar butonu her zaman Arayuz katmanının en üstünde çizilsin
func _ayarlari_en_uste_al():
	if not is_inside_tree():
		return
	var arayuz = $Arayuz
	arayuz.move_child(duraklatma_ekrani, -1)
	arayuz.move_child(ayarlar_butonu, -1)

func oyunu_duraklat_veya_devam_et():
	_ayarlari_en_uste_al()
	# Çevrimiçi oyunda oyun durdurulamaz (diğer telefonlarla senkron bozulur), sadece menü açılır
	if online:
		duraklatma_ekrani.visible = not duraklatma_ekrani.visible
		return
	var yeni_durum = not get_tree().paused
	get_tree().paused = yeni_durum
	duraklatma_ekrani.visible = yeni_durum

func _on_devam_basildi():
	oyunu_duraklat_veya_devam_et()

# Not: Eski OyunBitti fonksiyonunu burayla birleştirdik. 
# Artık oyunu yeniden başlattığında zaman/hız sıfırlanıp öyle başlayacak.
func _on_yeniden_baslat_basildi():
	if online:
		_on_ana_menu_basildi()
		return
	get_tree().paused = false
	Engine.time_scale = 1.0 
	get_tree().reload_current_scene() 

func _on_ana_menu_basildi():
	if online:
		Ag.ayril()
	get_tree().paused = false 
	Engine.time_scale = 1.0 
	get_tree().change_scene_to_file("res://ana_menu.tscn")

func _on_tam_ekran_degisti(aktif_mi: bool):
	if aktif_mi:
		# Tam ekrana geç
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		# Pencereli moda geç
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		
		# Windows'un kafası karışmasın diye pencere boyutunu manuel veriyoruz (Standart 1152x648)
		DisplayServer.window_set_size(Vector2(1920, 1080))
		
		# Pencereyi ekranın tam ortasına yerleştir
		var ekran_boyutu = DisplayServer.screen_get_size()
		var pencere_boyutu = DisplayServer.window_get_size()
		DisplayServer.window_set_position(Vector2i((Vector2(ekran_boyutu) - Vector2(pencere_boyutu)) / 2.0))

func _on_hiz_degisti(deger: float):
	Engine.time_scale = deger 

func _on_muzik_degisti(deger: float):
	var muzik_bus = AudioServer.get_bus_index("Muzik")
	AudioServer.set_bus_mute(muzik_bus, deger <= -30)
	AudioServer.set_bus_volume_db(muzik_bus, deger)

func _on_efekt_degisti(deger: float):
	var efekt_bus = AudioServer.get_bus_index("Efekt")
	AudioServer.set_bus_mute(efekt_bus, deger <= -30)
	AudioServer.set_bus_volume_db(efekt_bus, deger)

func _process(delta):
	if konsey != null:
		_oy_say(delta)
		return
	_halk_yanip_sonme(delta)
	# Takas/ihale panelleri açıkken ilgili şehirler yanıp söner; kapanınca söner
	if not _takas_parilti.is_empty():
		var acik = (_takas_paneli != null and _takas_paneli.visible) or (_takas_gelen_paneli != null and _takas_gelen_paneli.visible) or ihale_paneli.visible
		_parilti_zamani += delta
		var parlaklik = 0.55 + 0.45 * sin(_parilti_zamani * 6.0)
		for s in _takas_parilti:
			var c = _takas_parilti[s]
			if not is_instance_valid(c):
				continue
			if not acik:
				c.visible = false
			elif c.visible:
				c.modulate.a = parlaklik
	# Üstteki bilgi yazısının süresi
	if _bilgi_kutusu and _bilgi_kutusu.visible:
		_bilgi_sayaci -= delta
		# Sırada mesaj varsa mevcut olanı fazla bekletme
		if not _bilgi_kuyrugu.is_empty() and not _bilgi_oncelikli:
			_bilgi_sayaci = minf(_bilgi_sayaci, 1.2)
		if _bilgi_sayaci <= 0:
			_bilgi_kutusu.hide()
			_bilgi_oncelikli = false
			if not _bilgi_kuyrugu.is_empty():
				var m = _bilgi_kuyrugu.pop_front()
				_bilgi_goster(m[0], m[1], m[2], m[3])

	# Telefonu sallayarak zar atma (sadece mobilde, zar seçimi ekrandayken)
	if _salla_bekleme > 0.0:
		_salla_bekleme -= delta
	elif OS.has_feature("mobile") and zar_secim_paneli.visible and _kontrol_bende() and not duraklatma_ekrani.visible:
		if Input.get_accelerometer().length() > 22.0:
			_salla_bekleme = 1.5
			_titret(60)
			if _ekstra_zar_bekliyor:
				_ekstra_zar_at()
			else:
				_on_normal_zar_basildi()
	
	# 1. ŞEHİR ALMA (TAPU) KARTI SÜRESİ (15 Saniye)
	# Eğer tapu kartı ekrandaysa ve timer çalışıyorsa, kalan süreyi sayaca yaz:
	if tapu_karti.visible and not karar_timer.is_stopped():
		sayac_etiketi.text = str(int(ceil(karar_timer.time_left)))


# ==========================================
# v2.3 — HIZLI TEPKİLER
# ------------------------------------------
# "tepki" komutu sıraya girmez, herkesin ekranında o oyuncunun arabasının
# üstünde bir balon olarak çıkar. Sunucu oyuncu başına sıklığı sınırlar.
# ==========================================
func _tepki_gecerli(a: Array, g: int) -> bool:
	if a.size() != 2:
		return false
	var i = int(a[0])
	var t = int(a[1])
	if i < 0 or i > 3 or t < 0 or t >= TEPKILER.size():
		return false
	if g >= 0 and i != g:
		return false
	var simdi = Time.get_ticks_msec()
	if simdi - int(_son_tepki.get(i, -100000)) < TEPKI_ARALIGI_MS:
		return false
	_son_tepki[i] = simdi
	return true

func _tepki_arayuzunu_kur():
	_tepki_butonu = Button.new()
	_tepki_butonu.text = "TEPKİ VER"
	_tepki_butonu.position = Vector2(257, 652)
	_tepki_butonu.custom_minimum_size = Vector2(298, 54)
	_tepki_butonu.focus_mode = Control.FOCUS_NONE
	_tepki_butonu.add_theme_font_size_override("font_size", 22)
	_tepki_butonu.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.1, 0.14, 0.22, 0.92), 10, Color(1, 1, 1, 0.25), 2))
	_tepki_butonu.add_theme_stylebox_override("hover", _stil_kutusu(Color(0.16, 0.22, 0.34, 0.95), 10, Color(1, 1, 1, 0.4), 2))
	_tepki_butonu.add_theme_stylebox_override("pressed", _stil_kutusu(Color(0.22, 0.3, 0.45, 0.95), 10, Color(1, 1, 1, 0.5), 2))
	_tepki_butonu.pressed.connect(func(): _tepki_paneli.visible = not _tepki_paneli.visible)
	$Arayuz.add_child(_tepki_butonu)

	_tepki_paneli = PanelContainer.new()
	zar_paneli.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_tepki_paneli.position = _tepki_butonu.position + Vector2(0, 62)
	_tepki_paneli.custom_minimum_size = Vector2(298, 0)
	var stil = _stil_kutusu(Color(0.05, 0.07, 0.1, 0.94), 10, Color(1, 1, 1, 0.2), 2)
	stil.content_margin_left = 8
	stil.content_margin_right = 8
	_tepki_paneli.add_theme_stylebox_override("panel", stil)
	_tepki_paneli.hide()
	$Arayuz.add_child(_tepki_paneli)
	var izgara = GridContainer.new()
	izgara.columns = 2
	izgara.add_theme_constant_override("h_separation", 8)
	izgara.add_theme_constant_override("v_separation", 8)
	_tepki_paneli.add_child(izgara)
	for t in range(TEPKILER.size()):
		var b = Button.new()
		b.text = TEPKILER[t]
		b.custom_minimum_size = Vector2(133, 50)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 19)
		b.add_theme_stylebox_override("normal", _stil_kutusu(Color(0.95, 0.95, 0.97), 10))
		b.add_theme_stylebox_override("hover", _stil_kutusu(Color(1, 0.9, 0.55), 10))
		b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(1, 0.8, 0.3), 10))
		b.add_theme_color_override("font_color", Color(0.1, 0.1, 0.12))
		b.add_theme_color_override("font_hover_color", Color(0.1, 0.1, 0.12))
		b.add_theme_color_override("font_pressed_color", Color(0.1, 0.1, 0.12))
		b.pressed.connect(_tepki_secildi.bind(t))
		izgara.add_child(b)
	# Zarlar tepki seçeneklerinin arkasında, ikisi de karar ekranlarının altında.
	$Arayuz.move_child(_tepki_paneli, 0)
	$Arayuz.move_child(_tepki_butonu, 0)
	$Arayuz.move_child(zar_paneli, 0)

func _tepki_secildi(t: int):
	_tepki_paneli.hide()
	var simdi = Time.get_ticks_msec()
	if simdi - _son_yerel_tepki < TEPKI_ARALIGI_MS + 100:
		return
	_son_yerel_tepki = simdi
	_oyuncu_komutu("tepki", [_yerel(), t])

# Oyuncunun ekrandaki yeri: arabası, araba yoksa (iflas) bakiye satırı
func _oyuncu_ekran_konumu(i: int) -> Vector2:
	var p = oyuncular[i]["piyon"]
	if p.visible:
		for alt in p.get_children():
			if alt is Sprite2D:
				return alt.global_position
		return p.global_position
	return bakiye_etiketi.global_position + Vector2(150, i * 55 + 20)

func _tepki_goster(i: int, t: int):
	if i < 0 or i > 3 or t < 0 or t >= TEPKILER.size():
		return
	if _tepki_balonlari.has(i) and is_instance_valid(_tepki_balonlari[i]):
		_tepki_balonlari[i].queue_free()
	var o = oyuncular[i]
	var kutu = PanelContainer.new()
	kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var stil = _stil_kutusu(Color(1, 1, 1, 0.97), 14, o["renk"], 3)
	stil.content_margin_left = 14
	stil.content_margin_right = 14
	stil.content_margin_top = 6
	stil.content_margin_bottom = 6
	kutu.add_theme_stylebox_override("panel", stil)
	var l = Label.new()
	l.text = TEPKILER[t] if o["piyon"].visible else o["isim"] + ": " + TEPKILER[t]
	l.add_theme_font_size_override("font_size", 24)
	l.add_theme_color_override("font_color", Color(0.1, 0.1, 0.12))
	kutu.add_child(l)
	kutu.modulate.a = 0.0
	$Arayuz.add_child(kutu)
	_tepki_balonlari[i] = kutu
	await get_tree().process_frame
	if not is_instance_valid(kutu):
		return
	var hedef = _oyuncu_ekran_konumu(i)
	var konum = hedef + Vector2(-kutu.size.x / 2.0, -kutu.size.y - 34)
	konum.x = clampf(konum.x, 8, 1912 - kutu.size.x)
	konum.y = clampf(konum.y, 8, 1072 - kutu.size.y)
	kutu.position = konum
	kutu.pivot_offset = Vector2(kutu.size.x / 2.0, kutu.size.y)
	kutu.scale = Vector2(0.3, 0.3)
	var tw = create_tween()
	tw.set_parallel(true)
	tw.tween_property(kutu, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(kutu, "modulate:a", 1.0, 0.15)
	tw.chain().tween_interval(2.2)
	tw.chain().tween_property(kutu, "modulate:a", 0.0, 0.4)
	tw.chain().tween_callback(kutu.queue_free)
	if i != _yerel():
		_titret(25)

# Lobide eklenen gerçek botlar (bağlantısı kopan oyuncu değil)
func _gercek_bot_mu(i: int) -> bool:
	if not oyuncular[i]["yapay_zeka"] or not oyuncular[i]["aktif_mi"]:
		return false
	if online:
		return i < Ag.yuvalar.size() and Ag.yuvalar[i]["bot"]
	return true

# Sunucu: bot, kişiliğine göre bir olaya tepki verebilir
func _bot_tepkisi(i: int, t: int, carpan := 1.0):
	if not _yetkili() or i < 0 or i > 3 or not _gercek_bot_mu(i):
		return
	if randi() % 100 >= int(float(_kisilik(i)["tepki"]) * carpan):
		return
	await get_tree().create_timer(randf_range(0.6, 1.4)).timeout
	if not is_inside_tree():
		return
	_komut("tepki", [i, t])

# Sunucu: olaya karışmayan botlardan biri tepki verebilir
func _rastgele_bot_tepkisi(haric: int, t: int, carpan := 1.0):
	if not _yetkili():
		return
	var adaylar = []
	for i in range(4):
		if i != haric and _gercek_bot_mu(i):
			adaylar.append(i)
	if adaylar.is_empty():
		return
	_bot_tepkisi(adaylar[randi() % adaylar.size()], t, carpan)

# ==========================================
# v2.3 — BOT KİŞİLİKLERİ
# ==========================================
func _kisilik(i: int) -> Dictionary:
	return BOT_KISILIKLERI.get(str(oyuncular[i]["isim"]), VARSAYILAN_KISILIK)

# Bu şehirle grubun tamamı bu oyuncunun olur mu?
func _grubu_tamamlar_mi(i: int, sehir: String) -> bool:
	var grup = _grup_sehirleri(sehir)
	if grup.size() < 2:
		return false
	for g in grup:
		if g == sehir:
			continue
		if not mülkiyet_durumu.has(g) or mülkiyet_durumu[g]["sahip"] != i:
			return false
	return true

# ==========================================
# v2.3 — GÖRSEL EFEKTLER
# ==========================================
# Kira ödenince paralar ödeyenin arabasından alanınkine uçar
func _ucan_para(kimden: int, kime: int, miktar: int):
	if kimden < 0 or kime < 0:
		return
	var a = _oyuncu_ekran_konumu(kimden)
	var b = _oyuncu_ekran_konumu(kime)
	var adet = clampi(int(miktar / 100.0) + 3, 4, 10)
	for k in range(adet):
		var para = Panel.new()
		para.mouse_filter = Control.MOUSE_FILTER_IGNORE
		para.size = Vector2(28, 28)
		para.add_theme_stylebox_override("panel", _stil_kutusu(Color(1, 0.82, 0.2), 14, Color(0.72, 0.5, 0.05), 3))
		var yazi = Label.new()
		yazi.text = pb
		yazi.size = Vector2(28, 28)
		yazi.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		yazi.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		yazi.add_theme_font_size_override("font_size", 11)
		yazi.add_theme_color_override("font_color", Color(0.45, 0.3, 0.0))
		para.add_child(yazi)
		var baslangic = a + Vector2(randf_range(-12, 12), randf_range(-12, 12))
		var orta = (a + b) / 2.0 + Vector2(randf_range(-60, 60), -110 - randf_range(0, 80))
		para.position = baslangic - Vector2(14, 14)
		para.modulate.a = 0.0
		$Arayuz.add_child(para)
		var tw = create_tween()
		tw.tween_interval(k * 0.08)
		tw.tween_property(para, "modulate:a", 1.0, 0.08)
		var ucus = func(t: float):
			var u = 1.0 - t
			para.position = u * u * baslangic + 2.0 * u * t * orta + t * t * b - Vector2(14, 14)
		tw.tween_method(ucus, 0.0, 1.0, 0.75).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		tw.tween_property(para, "modulate:a", 0.0, 0.12)
		tw.tween_callback(para.queue_free)

func _konfeti(konum: Vector2, adet := 90):
	var p = CPUParticles2D.new()
	p.one_shot = true
	p.amount = adet
	p.lifetime = 1.8
	p.explosiveness = 0.95
	p.direction = Vector2(0, -1)
	p.spread = 75.0
	p.initial_velocity_min = 280.0
	p.initial_velocity_max = 560.0
	p.gravity = Vector2(0, 750)
	p.damping_min = 20.0
	p.damping_max = 70.0
	p.scale_amount_min = 6.0
	p.scale_amount_max = 11.0
	p.angle_min = 0.0
	p.angle_max = 360.0
	p.angular_velocity_min = -420.0
	p.angular_velocity_max = 420.0
	var renkler = Gradient.new()
	renkler.interpolation_mode = Gradient.GRADIENT_INTERPOLATE_CONSTANT
	renkler.offsets = PackedFloat32Array([0.0, 0.17, 0.34, 0.5, 0.67, 0.84])
	renkler.colors = PackedColorArray([Color(1, 0.25, 0.3), Color(1, 0.82, 0.2), Color(0.3, 0.85, 1), Color(0.35, 0.95, 0.45), Color(0.9, 0.4, 1), Color(1, 1, 1)])
	p.color_initial_ramp = renkler
	$Arayuz.add_child(p)
	if oyun_bitti_paneli.visible:
		$Arayuz.move_child(p, oyun_bitti_paneli.get_index())
	p.position = konum
	p.emitting = true
	await get_tree().create_timer(p.lifetime + 0.6).timeout
	if is_instance_valid(p):
		p.queue_free()

func _plaza_kutlamasi(kare: int):
	var nokta = path_2d.curve.get_point_position(clampi(kare, 0, path_2d.curve.get_point_count() - 1))
	_konfeti(path_2d.to_global(nokta))
	if aktif_oyuncu_indeksi == _yerel() and not oyuncular[aktif_oyuncu_indeksi]["yapay_zeka"]:
		_titret(120)
	_rastgele_bot_tepkisi(aktif_oyuncu_indeksi, 1, 1.2)

# İflasta tahta sarsılır ve ekran kızarır
func _ekrani_sars(guc := 20.0, sure := 0.55):
	if _sarsinti_tween and _sarsinti_tween.is_valid():
		_sarsinti_tween.kill()
	_sarsinti_tween = create_tween()
	var adim = 12
	for k in range(adim):
		var g = guc * (1.0 - float(k) / adim)
		_sarsinti_tween.tween_property(self, "position", _dunya_orijin + Vector2(randf_range(-g, g), randf_range(-g, g)), sure / adim)
	_sarsinti_tween.tween_property(self, "position", _dunya_orijin, 0.05)
	var kizil = ColorRect.new()
	kizil.color = Color(0.9, 0.05, 0.05, 0.28)
	kizil.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kizil.position = Vector2.ZERO
	kizil.size = Vector2(1920, 1080)
	$Arayuz.add_child(kizil)
	var tw = create_tween()
	tw.tween_property(kizil, "color:a", 0.0, 0.8)
	tw.tween_callback(kizil.queue_free)

# ==========================================
# v2.3 — OYUN SONU ÖDÜLLERİ
# ==========================================
func _odul_metni() -> String:
	var oduller = [
		["Ev Ağası", "kira_aldi", " " + pb + " kira topladı"],
		["Kira Mağduru", "kira_odedi", " " + pb + " kira ödedi"],
		["Müteahhit", "insa", " kat dikti"],
		["Hapis Kuşu", "hapis", " kez hapse girdi"],
		["Son Anda Kurtulan", "kurtulus", " kez borçtan döndü"],
		["Tüccar", "takas", " takas yaptı"],
	]
	var satirlar = []
	for od in oduller:
		var en_iyi = -1
		var deger = 0
		for i in range(Global.oyuncu_sayisi):
			var v = int(oyuncular[i]["ist"].get(od[1], 0))
			if v > deger:
				deger = v
				en_iyi = i
		if en_iyi == -1:
			continue
		var renk = oyuncular[en_iyi]["renk"].lightened(0.35).to_html(false)
		satirlar.append("[color=gold]" + od[0] + "[/color]  [color=#" + renk + "]" + oyuncular[en_iyi]["isim"] + "[/color] [color=#bbbbbb](" + str(deger) + od[2] + ")[/color]")
	if satirlar.is_empty():
		return ""
	return "[font_size=24][b]ÖDÜLLER[/b][/font_size]\n[font_size=21]" + "\n".join(PackedStringArray(satirlar)) + "[/font_size]"


# ==========================================
# v2.3 — TAPU KARTI KİRA TABLOSU
# ------------------------------------------
# Panellerin görünümü (renkler, butonlar, yerleşim) node_2d.tscn sahne dosyasında;
# Godot editöründe doğrudan düzenlenebilir. Burada sadece tapu kartındaki tablo doldurulur.
# ==========================================
@onready var _tapu_tablo: RichTextLabel = $Arayuz/TapuKarti/KiraTablosu

func _tapu_tablosunu_doldur(sehir: String, grup_satiri: String, tamam: bool):
	if _tapu_tablo == null:
		return
	var f = sehirler[sehir]["fiyat"]
	var satirlar = []
	var adlar = ["Boş arsa kirası", "1 kat", "2 kat", "3 kat", "Plaza"]
	for kat in range(adlar.size()):
		satirlar.append([adlar[kat], _kira_hesapla(sehir, kat, -1, tamam)])
	var t = "[center][font_size=17][color=#7a6a58]SATIN ALMA BEDELİ[/color][/font_size]\n[font_size=38][b]" + str(f) + " " + pb + "[/b][/font_size]\n[font_size=17][color=#7a6a58]" + grup_satiri + "[/color][/font_size][/center]\n"
	# Tablo içeriği kadar geniş ve kartın tam ortasında
	t += "[center][table=2]"
	for s in satirlar:
		t += "[cell][left]" + s[0] + "[/left][/cell][cell][right][b]" + str(s[1]) + " " + pb + "[/b][/right][/cell]"
	t += "[/table][/center]"
	_tapu_tablo.text = t


# ==========================================
# v2.4 — TAKAS
# ------------------------------------------
# Sıra sendeyken, zar atmadan önce başka bir oyuncuya şehir + para karşılığında
# şehir + para teklif edilir. Katlı şehirler katlarıyla birlikte el değiştirir.
# Komutlar: takas_teklif [kimden, kime, ver, ver_para, al, al_para], takas_cevap [kime, kabul]
# ==========================================
func _mulk_degeri(s: String) -> int:
	var f = sehirler[s]["fiyat"]
	var sv = mülkiyet_durumu[s]["seviye"] if mülkiyet_durumu.has(s) else 0
	var toplam = f
	for k in range(sv):
		toplam += int(f * [0.5, 0.75, 1.0, 1.5][k])
	return toplam

func _sehirleri(i: int) -> Array:
	var liste = []
	for s in harita_sirasi:
		if mülkiyet_durumu.has(s) and int(mülkiyet_durumu[s]["sahip"]) == i:
			liste.append(s)
	return liste

func _takas_yapilabilir_mi(i: int) -> bool:
	var bende = not _sehirleri(i).is_empty()
	for j in range(4):
		if j != i and oyuncular[j]["aktif_mi"] and not oyuncular[j]["hapiste_mi"] and (bende or not _sehirleri(j).is_empty()):
			return true
	return false

func _takas_teklifi_gecerli(a: Array) -> bool:
	if a.size() != 6 or _takas_aktif or not _tur_basi or hareket_ediyor or _panel_acik_mi():
		return false
	var kimden = int(a[0])
	var kime = int(a[1])
	if kimden != aktif_oyuncu_indeksi or kime == kimden or kime < 0 or kime > 3:
		return false
	if not oyuncular[kime]["aktif_mi"] or oyuncular[kime]["hapiste_mi"] or oyuncular[kimden]["hapiste_mi"] or _takas_sayisi >= TAKAS_TUR_SINIRI:
		return false
	var ver: Array = a[2]
	var al: Array = a[4]
	var ver_para = int(a[3])
	var al_para = int(a[5])
	if ver.is_empty() and al.is_empty():
		return false   # en az bir şehir el değiştirmeli
	if ver_para < 0 or al_para < 0 or ver_para > oyuncular[kimden]["para"] or al_para > oyuncular[kime]["para"]:
		return false
	for s in ver:
		if not mülkiyet_durumu.has(str(s)) or int(mülkiyet_durumu[str(s)]["sahip"]) != kimden:
			return false
	for s in al:
		if not mülkiyet_durumu.has(str(s)) or int(mülkiyet_durumu[str(s)]["sahip"]) != kime:
			return false
	return true

func _takas_metni(sehirler_: Array, para: int) -> String:
	var parcalar = []
	for s in sehirler_:
		var sv = int(mülkiyet_durumu[str(s)]["seviye"]) if mülkiyet_durumu.has(str(s)) else 0
		var ek = "" if sv == 0 else (" (plaza)" if sv == 4 else " (" + str(sv) + " kat)")
		if _halk_acik() and _anlasmali_mi(str(s)):
			ek += " (halk anlaşmalı)"
		parcalar.append(_gorunen_ad(str(s)) + ek)
	if para > 0:
		parcalar.append(str(para) + " " + pb)
	return "hiçbir şey" if parcalar.is_empty() else ", ".join(PackedStringArray(parcalar))

# --- Teklif geldi (tüm cihazlarda) ---
func _takas_teklifi_al(a: Array):
	_takas = {"kimden": int(a[0]), "kime": int(a[1]), "ver": Array(a[2]).duplicate(), "ver_para": int(a[3]), "al": Array(a[4]).duplicate(), "al_para": int(a[5])}
	_takas_aktif = true
	_takas_no += 1
	_takas_sayisi += 1
	_takas_bitis = Time.get_ticks_msec() + TAKAS_SURESI * 1000
	zar_secim_paneli.hide()
	if _takas_paneli:
		_takas_paneli.hide()
	_insa_arayuzunu_yenile()
	var veren = oyuncular[_takas["kimden"]]
	var alan = oyuncular[_takas["kime"]]
	var kime = int(_takas["kime"])
	if kime == _yerel() and not alan["yapay_zeka"]:
		_takas_gelen_panelini_goster()
		_titret(120)
	else:
		_bilgi_goster("TAKAS TEKLİFİ: " + veren["isim"] + " → " + alan["isim"] + "  ·  cevap bekleniyor...", float(TAKAS_SURESI), veren["renk"])
	if _yetkili():
		var no = _takas_no
		if alan["yapay_zeka"]:
			_bot_takas_cevapla(no)
		var zaman_asimi = func():
			if is_inside_tree() and _takas_aktif and _takas_no == no:
				_komut("takas_cevap", [kime, false])
		get_tree().create_timer(float(TAKAS_SURESI)).timeout.connect(zaman_asimi)

func _bot_takas_cevapla(no: int):
	await get_tree().create_timer(randf_range(1.2, 2.2)).timeout
	if not is_inside_tree() or not _takas_aktif or _takas_no != no:
		return
	_komut("takas_cevap", [int(_takas["kime"]), _bot_takas_karari(int(_takas["kime"]), _takas)])

# --- Cevap geldi (tüm cihazlarda) ---
func _takas_cevabi(kime: int, kabul: bool):
	if not _takas_aktif or kime != int(_takas["kime"]):
		return
	var t = _takas
	_takas_aktif = false
	_takas = {}
	if _takas_gelen_paneli:
		_takas_gelen_paneli.hide()
	var veren = oyuncular[int(t["kimden"])]
	var alan = oyuncular[kime]
	# Teklif bekledikten sonra hâlâ geçerli mi? (para / sahiplik değişmiş olabilir)
	var hala_gecerli = veren["para"] >= int(t["ver_para"]) and alan["para"] >= int(t["al_para"])
	for s in t["ver"]:
		hala_gecerli = hala_gecerli and mülkiyet_durumu.has(str(s)) and int(mülkiyet_durumu[str(s)]["sahip"]) == int(t["kimden"])
	for s in t["al"]:
		hala_gecerli = hala_gecerli and mülkiyet_durumu.has(str(s)) and int(mülkiyet_durumu[str(s)]["sahip"]) == kime
	if kabul and hala_gecerli:
		_takasi_uygula(t)
		_bilgi_goster("TAKAS TAMAM! " + veren["isim"] + " ⇄ " + alan["isim"], 3.0, Color(0.6, 0.45, 0.95), true)
		_rastgele_bot_tepkisi(-1, 1, 0.5)
	else:
		_bilgi_goster(alan["isim"] + " takas teklifini reddetti.", 2.5, alan["renk"])
		if t["al"].size() == 1:
			var anahtar = str(t["kimden"]) + ":" + str(t["al"][0])
			_bot_takas_redleri[anahtar] = int(_bot_takas_redleri.get(anahtar, 0)) + 1
	arayuzu_guncelle()
	# Sıra sahibi insan ise zar paneline geri döner
	if _kontrol_bende() and _tur_basi and not hareket_ediyor:
		_zar_panelini_goster()
	_insa_arayuzunu_yenile()

func _takasi_uygula(t: Dictionary):
	var kimden = int(t["kimden"])
	var kime = int(t["kime"])
	for s in t["ver"]:
		_mulku_devret(str(s), kime)
	for s in t["al"]:
		_mulku_devret(str(s), kimden)
	oyuncular[kimden]["para"] += int(t["al_para"]) - int(t["ver_para"])
	oyuncular[kime]["para"] += int(t["ver_para"]) - int(t["al_para"])
	if int(t["ver_para"]) > 0:
		_ucan_para(kimden, kime, int(t["ver_para"]))
	if int(t["al_para"]) > 0:
		_ucan_para(kime, kimden, int(t["al_para"]))
	oyuncular[kimden]["ist"]["takas"] = int(oyuncular[kimden]["ist"].get("takas", 0)) + 1
	oyuncular[kime]["ist"]["takas"] = int(oyuncular[kime]["ist"].get("takas", 0)) + 1
	_para_sesini_tek_cal()
	_tum_kiralari_guncelle()
	var bakilan = {}
	for s in t["ver"] + t["al"]:
		var sahip = int(mülkiyet_durumu[str(s)]["sahip"])
		var grup = str(sahip) + ":" + str(sehirler[str(s)]["renk"])
		if not bakilan.has(grup):
			bakilan[grup] = true
			_tekel_kontrol(sahip, str(s))

func _mulku_devret(s: String, yeni_sahip: int):
	mülkiyet_durumu[s]["sahip"] = yeni_sahip
	var indeks = harita_sirasi.find(s)
	for k in range(5):
		var ev = path_2d.get_node_or_null("Ev_" + str(indeks) + "_" + str(k))
		if ev:
			ev.modulate = oyuncular[yeni_sahip]["renk"]

# --- Bot kararları (sadece sunucuda) ---
# Bir şehrin bot için değeri: grubu tamamlıyorsa ya da tekelini bozuyorsa çok daha değerli
# Bir paket aynı gruptan hem alınan hem verilen şehirler içerebilir.
func _bot_sehir_degeri(bot: int, s: String, t: Dictionary) -> float:
	var deger = float(_mulk_degeri(s))
	var grup = _grup_sehirleri(s)
	if grup.size() < 2: return deger
	var aliyor = s in t.ver
	var bende = 0
	var onda = 0
	for yer in grup:
		var sahip = mülkiyet_durumu.get(yer, {}).get("sahip", -1)
		if yer in t.ver: sahip = bot
		elif yer in t.al: sahip = t.kimden
		if sahip == bot: bende += 1
		elif sahip == t.kimden: onda += 1
	if aliyor and bende == grup.size(): return deger * 1.8
	if not aliyor:
		if _tekel_mi(bot, s): return deger * 4.0
		if onda == grup.size():
			# Tekeli rakibe bırakmak pahalı. Nakit sıkışıklığında satıcı
			# ancak teklif gerçekten para getiriyorsa daha az prim ister.
			var dar = oyuncular[bot].para < maxi(250, _bot_kira_riski(bot))
			return deger * (1.35 if dar and t.get("ver_para",0) > t.get("al_para",0) else 1.6)
	return deger

func _bot_takas_karari(bot: int, t: Dictionary) -> bool:
	var alinan = float(t["ver_para"])
	var verilen = float(t["al_para"])
	for s in t["ver"]:
		alinan += _bot_sehir_degeri(bot, str(s), t)
	for s in t["al"]:
		verilen += _bot_sehir_degeri(bot, str(s), t)
	if t.al_para > t.ver_para and oyuncular[bot].para - t.al_para + t.ver_para < maxi(50, _bot_kira_riski(bot)):
		return false
	if verilen <= 0.0:
		return alinan > 0.0
	return alinan >= verilen * float(_kisilik(bot)["takas_esik"])

func _bot_tekel_bedeli(i: int, s: String) -> int:
	var katsayi = float(_kisilik(i).get("tekel_teklifi", 1.5))
	# İkinci teklif farklı olsun. Tekel değerinin üzerine çıkma.
	if _bot_takas_redleri.get(str(i) + ":" + s, 0) > 0:
		katsayi = minf(1.8, katsayi + 0.2)
	return roundi(_mulk_degeri(s) * katsayi / 10.0) * 10

# Bot: grubunda tek eksik şehir başka bir oyuncudaysa para teklif eder
func _bot_takas_dene(bot: int) -> bool:
	if not _yetkili() or not _gercek_bot_mu(bot) or oyuncular[bot]["hapiste_mi"]:
		return false
	var k = _kisilik(bot)
	if randi() % 100 >= int(k.get("takas", 20)):
		return false
	var adaylar = []
	for s in harita_sirasi:
		if not mülkiyet_durumu.has(s):
			continue
		var sahip = int(mülkiyet_durumu[s]["sahip"])
		if sahip == bot or not oyuncular[sahip]["aktif_mi"] or oyuncular[sahip]["hapiste_mi"]:
			continue
		if int(_bot_takas_redleri.get(str(bot) + ":" + s, 0)) >= 2:
			continue
		var grup = _grup_sehirleri(s)
		if grup.size() < 2:
			continue
		var eksik = 0
		for g in grup:
			if not mülkiyet_durumu.has(g) or int(mülkiyet_durumu[g]["sahip"]) != bot:
				eksik += 1
		if eksik == 1:
			adaylar.append(s)
	if adaylar.is_empty():
		return false
	var butce = oyuncular[bot].para - maxi(int(k.insa_yedek), _bot_kira_riski(bot))
	var en_iyi = []
	var puan = 0.0
	for hedef in adaylar:
		var sahibi = int(mülkiyet_durumu[hedef].sahip)
		var teklif = _bot_tekel_bedeli(bot, hedef)
		if teklif > butce: continue
		var a = [bot, sahibi, [], teklif, [hedef], 0]
		if not _takas_teklifi_gecerli(a): continue
		var getiri = float(_kira_hesapla(hedef)) / maxi(1, teklif)
		if getiri > puan:
			puan = getiri
			en_iyi = a
	if en_iyi.is_empty(): return false
	_komut("takas_teklif", en_iyi)
	return true

# --- Arayüz: teklif hazırlama paneli ---
func _takas_arayuzunu_kur():
	_takas_paneli = CenterContainer.new()
	_takas_paneli.set_anchors_preset(Control.PRESET_FULL_RECT)
	_takas_paneli.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(_takas_paneli)
	var kart = PanelContainer.new()
	kart.custom_minimum_size = Vector2(1420, 0)
	var stil = _stil_kutusu(Color(0.06, 0.08, 0.12, 0.97), 20, Color(0.55, 0.4, 0.9), 2)
	stil.border_width_top = 8
	stil.shadow_color = Color(0, 0, 0, 0.6)
	stil.shadow_size = 26
	stil.content_margin_left = 28
	stil.content_margin_right = 28
	stil.content_margin_top = 18
	stil.content_margin_bottom = 22
	kart.add_theme_stylebox_override("panel", stil)
	_takas_paneli.add_child(kart)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	kart.add_child(v)

	var baslik = Label.new()
	baslik.text = "TAKAS"
	baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	baslik.add_theme_font_size_override("font_size", 36)
	baslik.add_theme_color_override("font_color", Color(0.75, 0.62, 1.0))
	v.add_child(baslik)

	var hedef_satiri = HBoxContainer.new()
	hedef_satiri.alignment = BoxContainer.ALIGNMENT_CENTER
	hedef_satiri.add_theme_constant_override("separation", 10)
	var kiminle = Label.new()
	kiminle.text = "Kiminle:"
	kiminle.add_theme_font_size_override("font_size", 29)
	hedef_satiri.add_child(kiminle)
	_takas_hedef_kutusu = HBoxContainer.new()
	_takas_hedef_kutusu.add_theme_constant_override("separation", 10)
	hedef_satiri.add_child(_takas_hedef_kutusu)
	v.add_child(hedef_satiri)

	var sutunlar = HBoxContainer.new()
	sutunlar.add_theme_constant_override("separation", 20)
	v.add_child(sutunlar)
	var sol = _takas_sutunu("SEN VERİYORSUN", Color(1, 0.75, 0.4))
	sutunlar.add_child(sol[0])
	_takas_ver_listesi = sol[1]
	_takas_ver_para = sol[2]
	var sag = _takas_sutunu("KARŞILIĞINDA İSTEDİĞİN", Color(0.5, 0.9, 0.6))
	sutunlar.add_child(sag[0])
	_takas_al_listesi = sag[1]
	_takas_al_para = sag[2]
	_takas_al_baslik = sag[3]

	_takas_ozet = Label.new()
	_takas_ozet.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_takas_ozet.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_takas_ozet.custom_minimum_size.y = 84
	_takas_ozet.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_takas_ozet.add_theme_font_size_override("font_size", 27)
	_takas_ozet.add_theme_color_override("font_color", Color(0.75, 0.78, 0.85))
	v.add_child(_takas_ozet)

	var butonlar = HBoxContainer.new()
	butonlar.alignment = BoxContainer.ALIGNMENT_CENTER
	butonlar.add_theme_constant_override("separation", 20)
	v.add_child(butonlar)
	var vazgec = _takas_butonu_yap("VAZGEÇ", Color(0.3, 0.34, 0.42))
	vazgec.pressed.connect(_on_takas_vazgec)
	butonlar.add_child(vazgec)
	_takas_gonder_butonu = _takas_butonu_yap("TEKLİF GÖNDER", Color(0.16, 0.6, 0.27))
	_takas_gonder_butonu.pressed.connect(_on_takas_gonder)
	butonlar.add_child(_takas_gonder_butonu)
	_takas_paneli.hide()

	# Gelen teklif paneli
	_takas_gelen_paneli = CenterContainer.new()
	_takas_gelen_paneli.set_anchors_preset(Control.PRESET_FULL_RECT)
	_takas_gelen_paneli.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(_takas_gelen_paneli)
	var gk = PanelContainer.new()
	gk.custom_minimum_size = Vector2(1420, 0)
	gk.add_theme_stylebox_override("panel", stil.duplicate() as StyleBox)
	_takas_gelen_paneli.add_child(gk)
	var gv = VBoxContainer.new()
	gv.add_theme_constant_override("separation", 14)
	gk.add_child(gv)
	var gb = Label.new()
	gb.text = "TAKAS TEKLİFİ"
	gb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	gb.add_theme_font_size_override("font_size", 34)
	gb.add_theme_color_override("font_color", Color(0.75, 0.62, 1.0))
	gv.add_child(gb)
	_takas_gelen_yazi = RichTextLabel.new()
	_takas_gelen_yazi.bbcode_enabled = true
	_takas_gelen_yazi.fit_content = true
	_takas_gelen_yazi.scroll_active = false
	_takas_gelen_yazi.add_theme_font_size_override("normal_font_size", 29)
	_takas_gelen_yazi.add_theme_font_size_override("bold_font_size", 29)
	gv.add_child(_takas_gelen_yazi)
	_takas_gelen_sayac = Label.new()
	_takas_gelen_sayac.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_takas_gelen_sayac.add_theme_font_size_override("font_size", 26)
	_takas_gelen_sayac.add_theme_color_override("font_color", Color(1, 0.85, 0.45))
	gv.add_child(_takas_gelen_sayac)
	var gbutonlar = HBoxContainer.new()
	gbutonlar.alignment = BoxContainer.ALIGNMENT_CENTER
	gbutonlar.add_theme_constant_override("separation", 20)
	gv.add_child(gbutonlar)
	var reddet = _takas_butonu_yap("REDDET", Color(0.6, 0.16, 0.19))
	reddet.pressed.connect(func(): _takas_cevap_ver(false))
	gbutonlar.add_child(reddet)
	var kabul = _takas_butonu_yap("KABUL ET", Color(0.16, 0.6, 0.27))
	kabul.pressed.connect(func(): _takas_cevap_ver(true))
	gbutonlar.add_child(kabul)
	_takas_gelen_paneli.hide()

	var sayac = Timer.new()
	sayac.wait_time = 0.25
	sayac.autostart = true
	sayac.timeout.connect(_takas_sayacini_guncelle)
	add_child(sayac)

func _takas_butonu_yap(yazi: String, renk: Color) -> Button:
	var b = Button.new()
	b.text = yazi
	b.custom_minimum_size = Vector2(360, 98)
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 30)
	for c in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(c, Color.WHITE)
	b.add_theme_color_override("font_disabled_color", Color(0.6, 0.62, 0.66))
	for d in [["normal", renk], ["hover", renk.lightened(0.15)], ["pressed", renk.darkened(0.2)], ["disabled", Color(0.25, 0.27, 0.31)]]:
		var s = StyleBoxFlat.new()
		s.bg_color = d[1]
		s.set_corner_radius_all(14)
		s.border_width_bottom = 2 if d[0] == "pressed" else 5
		s.border_color = d[1].darkened(0.45)
		b.add_theme_stylebox_override(d[0], s)
	return b

# [kutu, şehir listesi, para etiketi, başlık]
func _takas_sutunu(baslik_yazisi: String, renk: Color) -> Array:
	var kutu = PanelContainer.new()
	kutu.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var s = _stil_kutusu(Color(1, 1, 1, 0.05), 14, Color(renk.r, renk.g, renk.b, 0.45), 2)
	kutu.add_theme_stylebox_override("panel", s)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	kutu.add_child(v)
	var b = Label.new()
	b.text = baslik_yazisi
	b.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	b.add_theme_font_size_override("font_size", 29)
	b.add_theme_color_override("font_color", renk)
	v.add_child(b)
	var kaydirma = ScrollContainer.new()
	kaydirma.custom_minimum_size = Vector2(0, 300)
	kaydirma.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	kaydirma.mouse_filter = Control.MOUSE_FILTER_IGNORE   # sürükleme _takas_kaydirma_girdisi ile
	kaydirma.get_v_scroll_bar().custom_minimum_size.x = 14
	v.add_child(kaydirma)
	_takas_kaydirmalar.append(kaydirma)
	var liste = VBoxContainer.new()
	liste.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	liste.add_theme_constant_override("separation", 6)
	kaydirma.add_child(liste)
	var para_satiri = HBoxContainer.new()
	para_satiri.alignment = BoxContainer.ALIGNMENT_CENTER
	para_satiri.add_theme_constant_override("separation", 6)
	v.add_child(para_satiri)
	var etiket = Label.new()
	etiket.custom_minimum_size = Vector2(130, 0)
	etiket.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiket.add_theme_font_size_override("font_size", 30)
	var taraf = "ver_para" if baslik_yazisi.begins_with("SEN") else "al_para"
	for adim in [-100, -10]:
		para_satiri.add_child(_para_butonu(taraf, adim))
	para_satiri.add_child(etiket)
	for adim in [10, 100]:
		para_satiri.add_child(_para_butonu(taraf, adim))
	return [kutu, liste, etiket, b]

func _para_butonu(taraf: String, adim: int) -> Button:
	var b = Button.new()
	b.text = ("+" if adim > 0 else "−") + str(abs(adim))
	b.custom_minimum_size = Vector2(110, 90)
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 27)
	b.add_theme_stylebox_override("normal", _stil_kutusu(Color(1, 1, 1, 0.1), 10))
	b.add_theme_stylebox_override("hover", _stil_kutusu(Color(1, 1, 1, 0.18), 10))
	b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(1, 1, 1, 0.05), 10))
	var degistir = func():
		var sinir = oyuncular[aktif_oyuncu_indeksi]["para"] if taraf == "ver_para" else (oyuncular[_takas_hedef]["para"] if _takas_hedef >= 0 else 0)
		_takas_secim[taraf] = clampi(int(_takas_secim[taraf]) + adim, 0, maxi(0, int(sinir)))
		_takas_panelini_yenile()
	b.pressed.connect(degistir)
	return b

func _on_takas_butonu_basildi():
	if not _kontrol_bende() or not _tur_basi or _takas_aktif:
		return
	_takas_secim = {"ver": [], "al": [], "ver_para": 0, "al_para": 0}
	_takas_hedef = -1
	for j in range(4):
		if j != aktif_oyuncu_indeksi and oyuncular[j]["aktif_mi"] and not oyuncular[j]["hapiste_mi"]:
			_takas_hedef = j
			break
	_insa_paneli.hide()
	zar_secim_paneli.hide()
	_takas_paneli.show()
	_takas_one_al(_takas_paneli)
	_takas_panelini_yenile()
	_insa_arayuzunu_yenile()

func _on_takas_vazgec():
	_takas_paneli.hide()
	if _kontrol_bende() and _tur_basi and not hareket_ediyor and not _takas_aktif:
		_zar_panelini_goster()

# Teklif iki tarafta da kendi oyuncusunun bakış açısından okunur.
func _tekel_sayisi(tapular: Array) -> int:
	var sayi = 0
	for s in tapular:
		var grup = _grup_sehirleri(s)
		if grup.size() > 1 and s == grup[0] and grup.all(func(g): return g in tapular):
			sayi += 1
	return sayi

func _takas_sonucu(ben: int, rakip: int, ver: Array, al: Array, fark: int) -> String:
	var benim = _sehirleri(ben)
	var onun = _sehirleri(rakip)
	var para = oyuncular[ben]["para"]
	var once = _tekel_sayisi(benim)
	var rakip_once = _tekel_sayisi(onun)
	for s in ver:
		benim.erase(s)
		onun.append(s)
	for s in al:
		onun.erase(s)
		benim.append(s)
	return "Bakiye  %d → %d %s    ·    Tekel sayın  %d → %d    ·    Rakibin tekel sayısı  %d → %d" % [para, para + fark, pb, once, _tekel_sayisi(benim), rakip_once, _tekel_sayisi(onun)]

func _takas_panelini_yenile():
	var ben = aktif_oyuncu_indeksi
	for c in _takas_hedef_kutusu.get_children():
		c.queue_free()
	for j in range(4):
		if j == ben or not oyuncular[j]["aktif_mi"]:
			continue
		var b = Button.new()
		b.text = oyuncular[j]["isim"]
		if oyuncular[j]["hapiste_mi"]:
			b.text += " (hapiste)"
			b.disabled = true
		b.custom_minimum_size = Vector2(304, 86)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 26)
		var secili = j == _takas_hedef
		var renk: Color = oyuncular[j]["renk"]
		b.add_theme_stylebox_override("normal", _stil_kutusu(Color(renk.r, renk.g, renk.b, 0.45 if secili else 0.12), 10, renk, 3 if secili else 1))
		b.add_theme_stylebox_override("hover", _stil_kutusu(Color(renk.r, renk.g, renk.b, 0.3), 10, renk, 2))
		b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(renk.r, renk.g, renk.b, 0.5), 10, renk, 3))
		var hedef = j
		var sec = func():
			_takas_hedef = hedef
			_takas_secim["al"] = []
			_takas_secim["al_para"] = 0
			_takas_panelini_yenile()
		b.pressed.connect(sec)
		_takas_hedef_kutusu.add_child(b)
	_takas_sehir_listesi(_takas_ver_listesi, ben, "ver")
	_takas_sehir_listesi(_takas_al_listesi, _takas_hedef, "al")
	_takas_secim["ver_para"] = mini(int(_takas_secim["ver_para"]), int(oyuncular[ben]["para"]))
	if _takas_hedef >= 0:
		_takas_secim["al_para"] = mini(int(_takas_secim["al_para"]), maxi(0, int(oyuncular[_takas_hedef]["para"])))
		_takas_al_baslik.text = oyuncular[_takas_hedef]["isim"].to_upper() + " VERİYOR"
	_takas_ver_para.text = str(_takas_secim["ver_para"]) + " " + pb
	_takas_al_para.text = str(_takas_secim["al_para"]) + " " + pb
	var a = _takas_secimi_dizi()
	var gecerli = _takas_hedef >= 0 and _takas_teklifi_gecerli(a)
	_takas_gonder_butonu.disabled = not gecerli
	if _takas_hedef < 0:
		_takas_ozet.text = "Takas yapabileceğin oyuncu yok."
	elif _takas_secim["ver"].is_empty() and _takas_secim["al"].is_empty():
		_takas_ozet.text = _kelime("En az bir şehir seç. Şehirler katlarıyla birlikte el değiştirir.")
	else:
		var ver = _takas_secim["ver"]
		var al = _takas_secim["al"]
		var odeme = int(_takas_secim["ver_para"])
		var gelir = int(_takas_secim["al_para"])
		var ozet = "Veriyorsun  %s    /    Alıyorsun  %s" % [_takas_metni(ver, odeme), _takas_metni(al, gelir)]
		if ozet.length() > 78:
			ozet = "Veriyorsun  %d mülk + %d %s    /    Alıyorsun  %d mülk + %d %s" % [ver.size(), odeme, pb, al.size(), gelir, pb]
		_takas_ozet.text = ozet + "\n" + _takas_sonucu(ben, _takas_hedef, ver, al, gelir - odeme)
	_takas_parilti_guncelle(_takas_secim["ver"] + _takas_secim["al"])

func _takas_sehir_listesi(liste: VBoxContainer, sahip: int, taraf: String):
	for c in liste.get_children():
		c.queue_free()
	if sahip < 0:
		return
	var sehirleri = _sehirleri(sahip)
	if sehirleri.is_empty():
		var bos = Label.new()
		bos.text = _kelime("Şehri yok")
		bos.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		bos.add_theme_font_size_override("font_size", 27)
		bos.add_theme_color_override("font_color", Color(0.6, 0.62, 0.66))
		liste.add_child(bos)
		return
	for s in sehirleri:
		var sv = int(mülkiyet_durumu[s]["seviye"])
		var ek = "" if sv == 0 else ("  · plaza" if sv == 4 else "  · " + str(sv) + " kat")
		var b = Button.new()
		b.toggle_mode = true
		b.button_pressed = _takas_secim[taraf].has(s)
		b.text = _gorunen_ad(s) + ek + "   ·   Değer " + str(_mulk_degeri(s)) + " " + pb
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.custom_minimum_size = Vector2(0, 82)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_font_size_override("font_size", 27)
		var renk: Color = sehirler[s]["renk"]
		b.add_theme_stylebox_override("normal", _stil_kutusu(Color(1, 1, 1, 0.04), 10, Color(renk.r, renk.g, renk.b, 0.6), 2))
		b.add_theme_stylebox_override("hover", _stil_kutusu(Color(1, 1, 1, 0.1), 10, renk, 2))
		b.add_theme_stylebox_override("pressed", _stil_kutusu(Color(renk.r, renk.g, renk.b, 0.45), 10, renk, 3))
		b.add_theme_stylebox_override("hover_pressed", _stil_kutusu(Color(renk.r, renk.g, renk.b, 0.55), 10, renk, 3))
		var sehir: String = s
		var isaretle = func(acik: bool):
			if _takas_suruklendi:
				b.set_pressed_no_signal(not acik)   # liste kaydırıldı, dokunuş seçim sayılmaz
				return
			if acik and not _takas_secim[taraf].has(sehir):
				_takas_secim[taraf].append(sehir)
			elif not acik:
				_takas_secim[taraf].erase(sehir)
			_takas_panelini_yenile.call_deferred()
		b.toggled.connect(isaretle)
		liste.add_child(b)

func _takas_secimi_dizi() -> Array:
	return [aktif_oyuncu_indeksi, _takas_hedef, _takas_secim["ver"].duplicate(), int(_takas_secim["ver_para"]), _takas_secim["al"].duplicate(), int(_takas_secim["al_para"])]

func _on_takas_gonder():
	if not _kontrol_bende() or _takas_hedef < 0:
		return
	var a = _takas_secimi_dizi()
	if not _takas_teklifi_gecerli(a):
		return
	_takas_paneli.hide()
	_oyuncu_komutu("takas_teklif", a)
	# Teklif sunucuda reddedilirse (durum değişmiş olabilir) zar paneli geri gelsin
	await get_tree().create_timer(3.0).timeout
	if is_inside_tree() and not _takas_aktif and _kontrol_bende() and _tur_basi and not hareket_ediyor and not zar_secim_paneli.visible and not _panel_acik_mi():
		_zar_panelini_goster()

# --- Arayüz: gelen teklif ---
func _takas_gelen_panelini_goster():
	var veren = oyuncular[int(_takas["kimden"])]
	var renk = veren["renk"].lightened(0.45).to_html(false)
	var t = "[center][color=#" + renk + "][b]" + veren["isim"] + "[/b][/color] sana takas teklif ediyor:[/center]\n\n"
	t += "[color=#80e69a]Sana veriyor:[/color]  [b]" + _takas_metni(_takas["ver"], int(_takas["ver_para"])) + "[/b]\n\n"
	t += "[color=#ffbf66]Senden istiyor:[/color]  [b]" + _takas_metni(_takas["al"], int(_takas["al_para"])) + "[/b]"
	var sonuc = _takas_sonucu(_takas["kime"], _takas["kimden"], _takas["al"], _takas["ver"], _takas["ver_para"] - _takas["al_para"])
	_takas_gelen_yazi.text = t + "\n\n[center][color=#8af5e1]Kabul edersen\n[b]" + sonuc + "[/b][/color][/center]"
	_takas_parilti_guncelle(Array(_takas["ver"]) + Array(_takas["al"]))
	_takas_gelen_paneli.show()
	_takas_sayacini_guncelle()
	_takas_one_al(_takas_gelen_paneli)

func _takas_cevap_ver(kabul: bool):
	if not _takas_aktif or int(_takas["kime"]) != _yerel():
		return
	_takas_gelen_paneli.hide()
	_oyuncu_komutu("takas_cevap", [_yerel(), kabul])

func _takas_sayacini_guncelle():
	if egitim:
		return
	if _takas_gelen_paneli and _takas_gelen_paneli.visible:
		var kalan = maxi(0, int(ceil((_takas_bitis - Time.get_ticks_msec()) / 1000.0)))
		_takas_gelen_sayac.text = "Cevap için " + str(kalan) + " sn  (süre dolarsa reddedilmiş sayılır)"

# Takas pencereleri sonradan eklenen arayüz parçalarının (TEPKİ VER vb.) altında kalmasın;
# Ayarlar menüsü yine her şeyin üstünde kalır
func _takas_one_al(panel: Control):
	if _tepki_paneli:
		_tepki_paneli.hide()
	$Arayuz.move_child(panel, -1)
	_ayarlari_en_uste_al()


# ==========================================
# MOD YÜKLEME
# ------------------------------------------
# Tahta verisi (kareler, fiyatlar, gruplar, şans kartları, para birimi) koda gömülü değil;
# res://modlar/<id>/mod.json dosyasından okunur. Mod yüklenemezse Türkiye açılır.
# ==========================================
func _modu_yukle(mod_id: String):
	var mod = ModTanimi.yukle(mod_id)
	if mod.hata != "":
		push_error("Mod yüklenemedi (" + mod_id + "): " + mod.hata)
		mod = ModTanimi.yukle(ModTanimi.VARSAYILAN)
		if mod.hata != "":
			push_error("Varsayılan mod da yüklenemedi: " + mod.hata)
			return
	aktif_mod = mod
	pb = mod.para_birimi
	if mod.deste_konumu.x >= 0:
		DESTE_KONUMU = mod.deste_konumu
	# Oyuncu paneli: haritayı daha az kapatsın diye saydamlığı moddan ayarlanabilir
	if mod.arayuz.has("panel_saydamlik"):
		var ps = StyleBoxFlat.new()
		ps.bg_color = Color(0.04, 0.05, 0.08, clampf(float(mod.arayuz["panel_saydamlik"]), 0.0, 1.0))
		ps.set_corner_radius_all(10)
		$Arayuz/OyuncuPaneli.add_theme_stylebox_override("panel", ps)
		bakiye_etiketi.add_theme_constant_override("outline_size", 5)
		bakiye_etiketi.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	tur_maasi = mod.tur_maasi
	KART_BILGILERI = mod.kartlar
	harita_sirasi.clear()
	sehirler.clear()
	gorunen_adlar.clear()
	for k in mod.kareler:
		harita_sirasi.append(k["id"])
		gorunen_adlar[k["id"]] = k["ad"]
		if k["tur"] == "sehir":
			sehirler[k["id"]] = {"fiyat": k["fiyat"], "baslangic_kirasi": k["kira"], "renk": k["renk"]}
	toplam_kare_sayisi = harita_sirasi.size()
	_deste_kalan = KART_BILGILERI.size()
	# Tahta görseli
	if mod.harita_gorseli != "" and ResourceLoader.exists(mod.harita_gorseli):
		var tahta = get_node_or_null("Sprite2D")
		if tahta:
			tahta.texture = load(mod.harita_gorseli)
	# Kira etiketlerini bu modun şehir kimlikleriyle yeniden adlandır (konumlar aynı kalır).
	# İki aşamalı: önce geçici adlar, sonra asıl adlar (aynı ad çakışmasın).
	if kira_etiketleri:
		var etiketler := {}
		for i in range(SAHNE_ETIKET_ADLARI.size()):
			var e = kira_etiketleri.get_node_or_null(SAHNE_ETIKET_ADLARI[i])
			if e and not etiketler.values().has(e):
				etiketler[i] = e
		for i in etiketler:
			etiketler[i].name = "_gecici_" + str(i)
		for i in etiketler:
			etiketler[i].name = harita_sirasi[i]
	if mod.kart_cizimi == "kod":
		_kart_yuzlerini_ciz.call_deferred(mod)


# Tahta görseli bu modun şehirlerini göstermiyorsa (henüz çizilmemiş tahta), her şehir kartının
# resimli üst kısmı kodla çizilen bir kart yüzüyle örtülür: ad, alt yazı (ülke) ve büyük kısaltma.
# Fiyat/kira etiketi ve grup şeridi aynen görünür kalır.
func _kart_yuzlerini_ciz(mod):
	if kira_etiketleri == null:
		return
	for k in mod.kareler:
		if k["tur"] != "sehir":
			continue
		var etiket = kira_etiketleri.get_node_or_null(str(k["id"]))
		if etiket == null or etiket.has_node("KartYuzu"):
			continue
		var yuz = PanelContainer.new()
		yuz.name = "KartYuzu"
		yuz.show_behind_parent = true          # fiyat/kira yazısı ve grup şeridi önde kalsın
		yuz.mouse_filter = Control.MOUSE_FILTER_IGNORE
		yuz.position = Vector2(-8, -131)
		yuz.size = Vector2(etiket.size.x + 16, 131)
		var st = StyleBoxFlat.new()
		st.bg_color = Color(0.95, 0.92, 0.85)
		st.set_corner_radius_all(10)
		st.corner_radius_bottom_left = 0
		st.corner_radius_bottom_right = 0
		st.content_margin_top = 8
		st.content_margin_bottom = 10
		yuz.add_theme_stylebox_override("panel", st)
		var v = VBoxContainer.new()
		v.add_theme_constant_override("separation", 2)
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		yuz.add_child(v)
		var ad = Label.new()
		ad.text = str(k["ad"])
		ad.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		ad.add_theme_font_size_override("font_size", 26 if str(k["ad"]).length() <= 9 else 21)
		ad.add_theme_color_override("font_color", Color(0.18, 0.14, 0.1))
		v.add_child(ad)
		var alt = Label.new()
		alt.text = str(k.get("alt", ""))
		alt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		alt.add_theme_font_size_override("font_size", 15)
		alt.add_theme_color_override("font_color", Color(0.42, 0.36, 0.3))
		v.add_child(alt)
		var resim_yolu := str(k.get("gorsel", ""))
		if resim_yolu != "" and ResourceLoader.exists(resim_yolu):
			# Kartın resmi (ünlü yapı): kalan alanı doldurur, oranı korunur
			var resim = TextureRect.new()
			resim.texture = load(resim_yolu)
			resim.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			resim.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			resim.size_flags_vertical = Control.SIZE_EXPAND_FILL
			resim.custom_minimum_size = Vector2(0, 40)
			resim.mouse_filter = Control.MOUSE_FILTER_IGNORE
			v.add_child(resim)
			alt.visible = false          # resim varsa alt yazıya yer yok; resmin kendisi anlatıyor
			etiket.add_child(yuz)
			continue
		var rozet = PanelContainer.new()
		rozet.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		rozet.size_flags_vertical = Control.SIZE_EXPAND_FILL
		rozet.custom_minimum_size = Vector2(minf(etiket.size.x - 30, 130), 0)
		var rs = StyleBoxFlat.new()
		rs.bg_color = k["renk"].darkened(0.15)
		rs.set_corner_radius_all(8)
		rozet.add_theme_stylebox_override("panel", rs)
		var kod = Label.new()
		kod.text = str(k.get("kod", ""))
		kod.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		kod.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		kod.add_theme_font_size_override("font_size", 34)
		kod.add_theme_color_override("font_color", Color.WHITE)
		kod.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.35))
		kod.add_theme_constant_override("outline_size", 4)
		rozet.add_child(kod)
		v.add_child(rozet)
		etiket.add_child(yuz)


# ==========================================
# v3.0 — HALKIN SESİ
# ------------------------------------------
# Mod dosyasında "mekanikler.halk" varsa açılır (şimdilik Dünya modu).
# - Sahipli her ülkenin 0–100 arası halk memnuniyeti var. Kira topladıkça ve
#   her tur biraz düşer; sahibi kendi sırasında "Halka Yatırım" ile doldurur.
# - Bar eşiğin altına inince huzursuzluk (kira az), 0'a inince ayaklanma:
#   ülke sahibinden gider ve "özerk" olur, komşularına devrim rüzgârı eser.
# - Özerk ülke sadece zorla (pahalı) ya da halkla anlaşarak (kiranın bir payı
#   halka) alınır. Anlaşmayı bozan oyuncu "hain" olur; sonuçları ağırdır.
# Bütün değişiklikler komutların içinde olur ve her cihazda aynı sırayla çalışır.
# Veri: mülkiyet_durumu[ülke] içinde "halk", "anlasma", "ihanet", "yatirim_tur";
# _ozerk[ülke] = {"kilit": bu turdan önce satılmaz, "ihanet": ihanet görmüş mü};
# _ruzgar[ülke] = devrim rüzgârının bittiği tur; oyuncular[i]["hain"].
# ==========================================
var _ozerk := {}
var _ruzgar := {}
var _son_ayaklanma_turu := -1
var _ozerk_bekleyen := ""           # üstünde durulan, karar bekleyen özerk ülke
var _halk_butonu: Button = null
var _halk_paneli: Control = null
var _halk_listesi: VBoxContainer = null
var _rehber: Control
var _incelenen := -1
var _halk_kaydirma: ScrollContainer = null
var _ozerk_paneli: Control = null
var _ozerk_baslik: Label = null
var _ozerk_yazi: RichTextLabel = null
var _ozerk_zorla: Button = null
var _ozerk_anlas: Button = null
var _ozerk_gec: Button = null
var _ihanet_onay := ""              # "Anlaşmayı Boz" iki dokunuşla onaylanır
var _yanip_sonme := 0.0
var _halk_ipucu_gosterildi := false

func _halk_acik() -> bool:
	return aktif_mod != null and aktif_mod.mekanikler.has("halk")

# Mod dosyasındaki ayar (yoksa varsayılan)
func _hp(anahtar: String, varsayilan: float) -> float:
	if not _halk_acik():
		return varsayilan
	return float(aktif_mod.mekanikler["halk"].get(anahtar, varsayilan))

func _halk(s: String) -> int:
	if not mülkiyet_durumu.has(s):
		return 0
	return int(mülkiyet_durumu[s].get("halk", int(_hp("baslangic", 70))))

func _komsular(s: String) -> Array:
	if aktif_mod == null:
		return []
	return aktif_mod.komsular.get(s, [])

func _ruzgar_var(s: String) -> bool:
	return int(_ruzgar.get(s, -1)) > tur_sayaci

func _huzursuz_mu(s: String) -> bool:
	return _halk_acik() and mülkiyet_durumu.has(s) and _halk(s) < int(_hp("huzursuzluk_esigi", 25))

func _anlasmali_mi(s: String) -> bool:
	return mülkiyet_durumu.has(s) and bool(mülkiyet_durumu[s].get("anlasma", false))

const POL_AD = ["Dengeli", "Sosyal devlet", "Ağır vergi"]
const POL_KIRA = [1.0, 0.85, 1.25]
const POL_RENK = [Color("245c92"),Color("116557"),Color("963d40")]
var _politika_secimi := ""
var _liste_y := 0

func _politika(s: String) -> int:
	return mülkiyet_durumu.get(s, {}).get("politika", 0)

func _kilit(s: String) -> int:
	return maxi(0, mülkiyet_durumu[s].get("kilit_tur",0)-tur_sayaci)

func _politika_uygun(s: String, n: int) -> bool:
	return n >= 0 and n < 3 and _halk_hamlesi_serbest_mi() and mülkiyet_durumu.has(s) and mülkiyet_durumu[s].sahip == aktif_oyuncu_indeksi and _kilit(s)==0 and n != _politika(s)

func _politika_uygula(s: String, n: int):
	if not _halk_acik() or not mülkiyet_durumu.has(s) or mülkiyet_durumu[s].sahip != aktif_oyuncu_indeksi or _kilit(s)>0 or n not in [0,1,2] or n == _politika(s):
		return
	mülkiyet_durumu[s].politika = n
	mülkiyet_durumu[s].kilit_tur = tur_sayaci + 3
	_politika_secimi = ""
	_konumu_koru()
	_tum_kiralari_guncelle()
	_halk_arayuzunu_yenile()

func _refah_kaybi(s: String, miktar: int, onizleme := -1) -> int:
	var n = _politika(s) if onizleme < 0 else onizleme
	return roundi(miktar * [1.0, 0.6, 2.0][n])

# Önizleme ve gerçek tahsilat aynı katsayıları ve yuvarlamayı kullanır.
func _tahsilat_refahi(s: String, pay: int, n := -1, kat := -1) -> int:
	if pay > 0:
		return int(_hp("anlasma_artis", 5))
	if kat < 0:
		kat = int(mülkiyet_durumu[s]["seviye"])
	var dusus = int(_hp("kira_dusus", 5)) + int(_hp("kat_dusus", 5)) * kat
	if bool(mülkiyet_durumu[s].get("ihanet", false)):
		dusus *= int(_hp("ihanet_kira_carpani", 2))
	return -_refah_kaybi(s, dusus, n)

func _tur_kaybi(s: String, enflasyon: bool, n := -1) -> int:
	var miktar = int(_hp("tur_dusus", 3))
	if enflasyon:
		miktar += int(_hp("enflasyon_dusus", 5))
	return _refah_kaybi(s, miktar, n)

func _yonetim_tahmini(s: String, n: int) -> Dictionary:
	var kira = _kira_hesapla(s, -1, n)
	var pay = _kira_halk_payi(s, kira)
	var enf = enf_aralik > 0 and (tur_sayaci + 1) % enf_aralik == 0
	var refah = _halk(s)
	var tahsilat = clampi(refah + _tahsilat_refahi(s, pay, n), 0, 100)
	var kayip = _tur_kaybi(s, enf, n)
	return {"net": kira - pay, "pay": pay, "tahsilat": tahsilat, "tur": kayip,
		"son": maxi(0, tahsilat - kayip), "enflasyon": enf,
		"yatirim": mini(100, refah + _yatirim_artisi(s, n))}


func _yatirim_bedeli(s: String) -> int:
	var bedel = maxi(10, int(round(sehirler[s]["fiyat"] * _hp("yatirim_orani", 0.15) / 10.0)) * 10)

	return roundi(bedel * 0.9) if _halk(s) >= 75 and _halk(s) < 90 else bedel

func _yatirim_artisi(s: String, onizleme := -1) -> int:
	var artis = int(_hp("yatirim_artis", 25))
	if (_politika(s) if onizleme < 0 else onizleme) == 1: artis += 10
	return int(artis * 0.5) if _ruzgar_var(s) else artis

func _zorla_bedeli(s: String) -> int:
	return int(round(sehirler[s]["fiyat"] * _hp("zorla_carpan", 2.0) / 10.0)) * 10

func _ozerk_kilit_kalan(s: String) -> int:
	if not _ozerk.has(s):
		return 0
	return maxi(0, int(_ozerk[s].get("kilit", -1)) - tur_sayaci)

func _yuzde(oran: float) -> String:
	return "%" + str(int(round(oran * 100)))

# Barı değiştirir. taban > 0 ise düşüş barı tek başına bu değerin altına indiremez
# (komşu etkisi zincirleme ayaklanma başlatmasın diye).
func _halk_degistir(s: String, fark: int, taban := 0):
	if not _halk_acik() or not mülkiyet_durumu.has(s):
		return
	var eski = _halk(s)
	var yeni = clampi(eski + fark, 0, 100)
	if fark < 0 and taban > 0:
		yeni = maxi(yeni, mini(eski, taban))
	mülkiyet_durumu[s]["halk"] = yeni
	var esik = int(_hp("huzursuzluk_esigi", 25))
	if eski >= esik and yeni < esik and yeni > 0:
		var sahip = int(mülkiyet_durumu[s]["sahip"])
		_bilgi_goster("HUZURSUZLUK! " + _gorunen_ad(s) + " halkı " + oyuncular[sahip]["isim"] + " yönetiminden bıktı: kira " + _yuzde(1.0 - _hp("huzursuzluk_kira", 0.75)) + " az", 3.5, Color(1, 0.45, 0.3))
		if sahip == _yerel() and not oyuncular[sahip]["yapay_zeka"]:
			_titret(150)

# Kira ödendikten sonra (tüm cihazlarda): anlaşma payı halka gider, bar değişir
func _kira_halk_payi(s: String, miktar: int) -> int:
	if not _halk_acik() or not _anlasmali_mi(s):
		return 0
	return int(round(miktar * _hp("anlasma_payi", 0.4)))

func _kira_halk_etkisi(s: String, alan: int, miktar: int):
	if not _halk_acik() or not mülkiyet_durumu.has(s):
		return
	var pay = _kira_halk_payi(s, miktar)
	if pay > 0:
		oyuncular[alan]["para"] -= pay
		_bilgi_goster("Halk anlaşması: " + oyuncular[alan]["isim"] + " kiranın " + str(pay) + " " + pb + "'ını " + _gorunen_ad(s) + " halkına verdi", 2.5, Color(1, 0.83, 0.3))
	_halk_degistir(s, _tahsilat_refahi(s, pay))
	_ayaklanma_kontrol()
	_tum_kiralari_guncelle()

# Tur tamamlanınca (tüm cihazlarda): bütün barlar biraz düşer; enflasyon turunda daha çok
func _halk_tur_sonu(enflasyon_oldu: bool):
	if not _halk_acik():
		return
	for s in harita_sirasi:
		if mülkiyet_durumu.has(s):
			_halk_degistir(s, -_tur_kaybi(s, enflasyon_oldu))
	_ayaklanma_kontrol()
	_tum_kiralari_guncelle()

# Barı 0 olan ilk ülkede ayaklanma çıkar (turda en fazla bir)
func _ayaklanma_kontrol():
	if not _halk_acik() or _son_ayaklanma_turu == tur_sayaci:
		return
	for s in harita_sirasi:
		if mülkiyet_durumu.has(s) and _halk(s) <= 0:
			_ayaklanma(s)
			return

func _ayaklanma(s: String):
	var sahip = int(mülkiyet_durumu[s]["sahip"])
	var ihanetli = bool(mülkiyet_durumu[s].get("ihanet", false))
	_duyuru_sesi("protesto")
	_son_ayaklanma_turu = tur_sayaci
	var konum = harita_sirasi.find(s)
	for i in range(5):
		var ev_node = path_2d.get_node_or_null("Ev_" + str(konum) + "_" + str(i))
		if ev_node:
			path_2d.remove_child(ev_node)
			ev_node.queue_free()
	mülkiyet_durumu.erase(s)
	var kilit = tur_sayaci + int(_hp("ihanet_kilit_turu", 5)) if ihanetli else -1
	_ozerk[s] = {"kilit": kilit, "ihanet": ihanetli}
	# Komşular örnek aldı: barları düşer, birkaç tur doldurmak zorlaşır
	var etkilenen = []
	for n in _komsular(s):
		_ruzgar[n] = tur_sayaci + int(_hp("ruzgar_turu", 3))
		if mülkiyet_durumu.has(n):
			_halk_degistir(n, -int(_hp("komsu_dusus", 15)), int(_hp("komsu_taban", 10)))
			etkilenen.append(_gorunen_ad(n))
	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	var metin = _gorunen_ad(s) + " halkı " + oyuncular[sahip]["isim"] + " yönetimini devirdi. Ülke artık özerk."
	if ihanetli:
		metin += "\nİhanete uğrayan halk " + str(int(_hp("ihanet_kilit_turu", 5))) + " tur kimseyle anlaşmayacak."
	if not etkilenen.is_empty():
		metin += "\nDevrim rüzgârı: " + ", ".join(PackedStringArray(etkilenen)) + " halkı huzursuz."
	_buyuk_duyuru("AYAKLANMA!", metin, Color(1, 0.32, 0.25), 6.5)
	_ekrani_sars(24.0, 0.7)
	_titret(400)
	_bot_tepkisi(sahip, 2, 1.5)
	_rastgele_bot_tepkisi(sahip, 0, 0.8)
	_halk_arayuzunu_yenile()

# --- Özerk ülkeye gelindi ---
func _ozerk_satilir_mi(s: String) -> bool:
	return _ozerk.has(s) and _ozerk_kilit_kalan(s) <= 0

func _ozerk_panelini_goster(s: String):
	_ozerk_bekleyen = s
	var o = oyuncular[aktif_oyuncu_indeksi]
	var f = int(sehirler[s]["fiyat"])
	var zorla = _zorla_bedeli(s)
	var pay = _yuzde(_hp("anlasma_payi", 0.4))
	_ozerk_baslik.text = _buyuk_ad(s) + " · HALK YÖNETİMİ"
	var metin = "[center]Bu ülkenin halkı ayaklanıp yönetimi ele geçirdi. Burada kira ödemezsin.[/center]\n"
	if not _ozerk_satilir_mi(s):
		metin += "\n[center][color=#ff7766][b]Halk ihanete uğradı.[/b] " + str(_ozerk_kilit_kalan(s)) + " tur daha kimseyle konuşmayacak.[/color][/center]"
	else:
		metin += "\n[b][color=#ff9a7a]Zorla al · " + str(zorla) + " " + pb + "[/color][/b]\nHalk küskün başlar (memnuniyet " + str(int(_hp("zorla_baslangic", 35))) + ").\n"
		metin += "\n[b][color=#ffd34d]Halkla anlaş · " + str(f) + " " + pb + "[/color][/b]\nBu ülkeden alacağın her kiranın " + pay + "'ı halka gider. Memnuniyet " + str(int(_hp("anlasma_baslangic", 80))) + "'den başlar ve anlaşmaya uydukça artar. İstersen sonra anlaşmayı bozabilirsin… ama halk unutmaz."
		if o.get("hain", false):
			metin += "\n\n[color=#ff5555][b]Sen bir hainsin:[/b] hiçbir halk seninle anlaşmaz.[/color]"
	_ozerk_yazi.text = metin
	var bende = _kontrol_bende()
	_ozerk_zorla.visible = _ozerk_satilir_mi(s)
	_ozerk_anlas.visible = _ozerk_satilir_mi(s)
	_ozerk_zorla.text = "ZORLA AL\n" + str(zorla) + " " + pb
	_ozerk_anlas.text = "HALKLA ANLAŞ\n" + str(f) + " " + pb
	_ozerk_zorla.disabled = not bende or o["para"] < zorla
	_ozerk_anlas.disabled = not bende or o["para"] < f or o.get("hain", false)
	_ozerk_gec.text = "GEÇ" if _ozerk_satilir_mi(s) else "TAMAM"
	_ozerk_gec.disabled = not bende
	_ozerk_paneli.show()
	if o["yapay_zeka"] and _yetkili():
		_bot_ozerk_karari()

func _ozerk_al(s: String, yol: String):
	if s != _ozerk_bekleyen or not _ozerk_satilir_mi(s):
		return
	var i = aktif_oyuncu_indeksi
	var o = oyuncular[i]
	var anlas = yol == "anlas"
	var bedel = int(sehirler[s]["fiyat"]) if anlas else _zorla_bedeli(s)
	if o["para"] < bedel or (anlas and o.get("hain", false)):
		return
	o["para"] -= bedel
	_para_sesini_tek_cal()
	var baslangic = int(_hp("anlasma_baslangic", 80)) if anlas else int(_hp("zorla_baslangic", 35))
	mülkiyet_durumu[s] = {"sahip": i, "seviye": 0, "halk": baslangic, "anlasma": anlas}
	_ozerk.erase(s)
	insaa_et_gorsel_ev(harita_sirasi.find(s), o["renk"], 0)
	_ozerk_paneli.hide()
	_ozerk_bekleyen = ""
	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	if anlas:
		_bilgi_goster(o["isim"] + " " + _gorunen_ad(s) + " halkıyla anlaştı: kiranın " + _yuzde(_hp("anlasma_payi", 0.4)) + "'ı halka", 3.5, o["renk"], true)
	else:
		_bilgi_goster(o["isim"] + " " + _gorunen_ad(s) + " ülkesini zorla aldı! Halk küskün.", 3.5, o["renk"], true)
		_rastgele_bot_tepkisi(i, 6, 0.7)
	_tekel_kontrol(i, s)
	sirayi_sonraki_oyuncuya_gecir()

func _ozerk_gec_komutu():
	if _ozerk_bekleyen == "":
		return
	_ozerk_paneli.hide()
	_ozerk_bekleyen = ""
	sirayi_sonraki_oyuncuya_gecir()

# --- Halka yatırım ve ihanet (kendi sırasında, zar atmadan önce) ---
func _halk_hamlesi_serbest_mi() -> bool:
	var o = oyuncular[aktif_oyuncu_indeksi]
	return _halk_acik() and _tur_basi and not hareket_ediyor and not o["hapiste_mi"] and not _panel_acik_mi() and not _takas_aktif

func _yatirim_yapilabilir_mi(i: int, s: String) -> bool:
	return mülkiyet_durumu.has(s) and int(mülkiyet_durumu[s]["sahip"]) == i and int(mülkiyet_durumu[s].get("yatirim_tur", -1)) != tur_sayaci and _halk(s) < 100 and oyuncular[i]["para"] >= _yatirim_bedeli(s)

func _halk_yatirim(s: String):
	var i = aktif_oyuncu_indeksi
	if not _yatirim_yapilabilir_mi(i, s):
		return
	var o = oyuncular[i]
	var bedel = _yatirim_bedeli(s)
	o["para"] -= bedel
	_para_sesini_tek_cal()
	var artis = _yatirim_artisi(s)
	_halk_degistir(s, artis)
	mülkiyet_durumu[s]["yatirim_tur"] = tur_sayaci
	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	var ek = "  (devrim rüzgârı: yarı etki)" if _ruzgar_var(s) else ""
	_bilgi_goster(o["isim"] + ": " + _gorunen_ad(s) + " halkına yatırım (" + str(bedel) + " " + pb + ") → memnuniyet " + str(_halk(s)) + ek, 2.5, o["renk"])
	_halk_arayuzunu_yenile()

func _ihanet(s: String):
	var i = aktif_oyuncu_indeksi
	if not _anlasmali_mi(s) or int(mülkiyet_durumu[s]["sahip"]) != i:
		return
	var o = oyuncular[i]
	mülkiyet_durumu[s]["anlasma"] = false
	mülkiyet_durumu[s]["ihanet"] = true
	o["hain"] = true
	_halk_degistir(s, -int(_hp("ihanet_dusus", 40)))
	for n in _komsular(s):
		if mülkiyet_durumu.has(n):
			_halk_degistir(n, -int(_hp("ihanet_komsu_dusus", 10)), int(_hp("komsu_taban", 10)))
	_ihanet_onay = ""
	_tum_kiralari_guncelle()
	arayuzu_guncelle()
	_buyuk_duyuru("İHANET!", o["isim"] + ", " + _gorunen_ad(s) + " halkıyla yaptığı anlaşmayı bozdu.\nArtık hiçbir halk onunla anlaşmayacak.", Color(0.85, 0.15, 0.2), 5.0)
	_ekrani_sars(14.0, 0.45)
	_titret(300)
	_rastgele_bot_tepkisi(i, 6, 1.2)
	_ayaklanma_kontrol()
	_halk_arayuzunu_yenile()

# --- Botlar (sadece sunucuda) ---
func _bot_ozerk_karari():
	await get_tree().create_timer(1.5).timeout
	if not is_inside_tree() or _ozerk_bekleyen == "":
		return
	var i = aktif_oyuncu_indeksi
	var s = _ozerk_bekleyen
	var o = oyuncular[i]
	var yedek = int(_kisilik(i)["alim_yedek"])
	var f = int(sehirler[s]["fiyat"])
	if not _ozerk_satilir_mi(s):
		_komut("ozerk_gec")
	elif not o.get("hain", false) and o["para"] - f >= yedek:
		_komut("ozerk_al", [s, "anlas"])
	elif o["para"] - _zorla_bedeli(s) >= yedek + 200:
		_komut("ozerk_al", [s, "zorla"])
	else:
		_komut("ozerk_gec")

# Zar atmadan önce: memnuniyeti düşen ülkelere yatırım; Kumarbaz parası azalınca ihanet edebilir
# Üç turluk kilitte bir kira tahsilatı olursa grev riski doğar mı?
func _bot_politika_tercihi(s: String, para: int, esik: int) -> int:
	if _kilit(s) > 0:
		return _politika(s)
	if _halk(s) < esik:
		return 1
	if para >= 550 or _halk(s) < 68:
		return 0
	var tahmin = _yonetim_tahmini(s, 2)
	var kalan = int(tahmin.son)
	for tur in [2, 3]:
		var enf = enf_aralik > 0 and (tur_sayaci + tur) % enf_aralik == 0
		kalan -= _tur_kaybi(s, enf, 2)
	return 2 if kalan >= int(_hp("huzursuzluk_esigi", 25)) else 0

# Tur sonunda refahı sıfırlanacak bir ülkeyi kurtarmak için yedeğe dokunabilir.
func _bot_yatirim_yedegi(s: String, yedek: int) -> int:
	var enf = enf_aralik > 0 and (tur_sayaci + 1) % enf_aralik == 0
	var kalan = _halk(s) - _tur_kaybi(s, enf)
	if kalan <= 0 and kalan + _yatirim_artisi(s) > 0:
		return 0
	return yedek

func _bot_halk_hamlesi():
	if not _halk_acik():
		return
	var i = aktif_oyuncu_indeksi
	var kisilik = _kisilik(i)
	var esik = int(kisilik.get("halk_esik", 40))
	var liste = _sehirleri(i)
	liste.sort_custom(func(x, y): return _halk(x) < _halk(y))
	for s in liste:
		var tercih = _bot_politika_tercihi(s, oyuncular[i].para, esik)
		if _politika_uygun(s,tercih):
			_komut("politika",[s,tercih])
		if _halk(s) >= esik and not (_politika(s) == 2 and _halk(s) < 65):
			continue
		var yedek = _bot_yatirim_yedegi(s, int(kisilik["insa_yedek"] * 0.5))
		if not _yatirim_yapilabilir_mi(i, s) or oyuncular[i]["para"] - _yatirim_bedeli(s) < yedek:
			continue
		_komut("halk_yatirim", [s])
		await get_tree().create_timer(0.7).timeout
		if not is_inside_tree():
			return
	var ihanet_sansi = int(kisilik.get("ihanet", 0))
	if ihanet_sansi > 0 and oyuncular[i]["para"] < 300:
		for s in _sehirleri(i):
			if _anlasmali_mi(s) and _halk(s) >= 60 and randi() % 100 < ihanet_sansi:
				_komut("ihanet", [s])
				await get_tree().create_timer(1.5).timeout
				return

# --- Arayüz ---
func _buyuk_duyuru(baslik: String, metin: String, renk: Color, sure := 3.2):
	var kutu = CenterContainer.new()
	kutu.set_anchors_preset(Control.PRESET_FULL_RECT)
	kutu.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var kart = PanelContainer.new()
	kart.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var stil = _stil_kutusu(Color(0.06, 0.05, 0.07, 0.94), 18, renk, 4)
	stil.content_margin_left = 36
	stil.content_margin_right = 36
	stil.content_margin_top = 22
	stil.content_margin_bottom = 22
	kart.add_theme_stylebox_override("panel", stil)
	kutu.add_child(kart)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	kart.add_child(v)
	var b = Label.new()
	b.text = baslik
	b.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	b.add_theme_font_size_override("font_size", 52)
	b.add_theme_color_override("font_color", renk.lightened(0.15))
	b.add_theme_constant_override("outline_size", 6)
	b.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
	v.add_child(b)
	var m = Label.new()
	m.text = metin
	m.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	m.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	m.custom_minimum_size = Vector2(720, 0)
	m.add_theme_font_size_override("font_size", 24)
	m.add_theme_color_override("font_color", Color(0.95, 0.93, 0.9))
	v.add_child(m)
	$Arayuz.add_child(kutu)
	kart.pivot_offset = kart.size / 2.0
	kutu.modulate.a = 0.0
	var t = create_tween()
	t.tween_property(kutu, "modulate:a", 1.0, 0.25)
	t.tween_interval(sure)
	t.tween_property(kutu, "modulate:a", 0.0, 0.5)
	t.tween_callback(kutu.queue_free)

func _halk_dugmesi(metin: String, renk: Color, boyut := 20) -> Button:
	var b = Button.new()
	b.text = metin
	b.add_theme_font_size_override("font_size", boyut)
	b.add_theme_color_override("font_color", Color.WHITE)
	b.add_theme_color_override("font_disabled_color", Color(1, 1, 1, 0.35))
	b.add_theme_stylebox_override("normal", _stil_kutusu(renk, 10))
	b.add_theme_stylebox_override("hover", _stil_kutusu(renk.lightened(0.12), 10))
	b.add_theme_stylebox_override("pressed", _stil_kutusu(renk.darkened(0.2), 10))
	b.add_theme_stylebox_override("disabled", _stil_kutusu(Color(1, 1, 1, 0.06), 10))
	return b

func _halk_arayuzunu_kur():
	if not _halk_acik():
		return
	# 1) Özerk ülke penceresi
	_ozerk_paneli = CenterContainer.new()
	_ozerk_paneli.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ozerk_paneli.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Arayuz.add_child(_ozerk_paneli)
	var kart = PanelContainer.new()
	kart.custom_minimum_size = Vector2(1140, 0)
	var stil = _stil_kutusu(Color(0.08, 0.06, 0.07, 0.97), 18, Color(0.85, 0.3, 0.25), 3)
	stil.content_margin_left = 30
	stil.content_margin_right = 30
	stil.content_margin_top = 22
	stil.content_margin_bottom = 22
	kart.add_theme_stylebox_override("panel", stil)
	_ozerk_paneli.add_child(kart)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation", 14)
	kart.add_child(v)
	_ozerk_baslik = Label.new()
	_ozerk_baslik.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_ozerk_baslik.add_theme_font_size_override("font_size", 34)
	_ozerk_baslik.add_theme_color_override("font_color", Color(1, 0.55, 0.45))
	v.add_child(_ozerk_baslik)
	_ozerk_yazi = RichTextLabel.new()
	_ozerk_yazi.bbcode_enabled = true
	_ozerk_yazi.fit_content = true
	_ozerk_yazi.scroll_active = false
	_ozerk_yazi.add_theme_font_size_override("normal_font_size", 30)
	_ozerk_yazi.add_theme_font_size_override("bold_font_size", 31)
	v.add_child(_ozerk_yazi)
	var sira = HBoxContainer.new()
	sira.alignment = BoxContainer.ALIGNMENT_CENTER
	sira.add_theme_constant_override("separation", 14)
	v.add_child(sira)
	_ozerk_zorla = _halk_dugmesi("ZORLA AL", Color(0.62, 0.2, 0.16), 22)
	_ozerk_anlas = _halk_dugmesi("HALKLA ANLAŞ", Color(0.62, 0.48, 0.08), 22)
	_ozerk_gec = _halk_dugmesi("GEÇ", Color(0.25, 0.28, 0.34), 22)
	for b in [_ozerk_zorla, _ozerk_anlas, _ozerk_gec]:
		b.custom_minimum_size = Vector2(340, 106)
		b.add_theme_font_size_override("font_size", 29)
		sira.add_child(b)
	_ozerk_zorla.pressed.connect(func(): _ozerk_butonu("zorla"))
	_ozerk_anlas.pressed.connect(func(): _ozerk_butonu("anlas"))
	_ozerk_gec.pressed.connect(func(): _ozerk_butonu("gec"))
	_ozerk_paneli.hide()

	# 2) Halk paneli (kendi ülkelerinin memnuniyeti, yatırım, anlaşmayı bozma)
	_halk_paneli = CenterContainer.new()
	_halk_paneli.set_anchors_preset(Control.PRESET_FULL_RECT)
	$Arayuz.add_child(_halk_paneli)
	_halk_paneli.mouse_filter = Control.MOUSE_FILTER_STOP
	_rehber = preload("res://halk_rehberi.gd").new()
	_halk_paneli.add_child(_rehber)
	_rehber.kur(self)
	_halk_kaydirma = _rehber.kaydir
	_halk_listesi = _rehber.icerik
	_takas_kaydirmalar.append(_halk_kaydirma)
	_halk_paneli.hide()

func _ozerk_butonu(secim: String):
	if _ozerk_bekleyen == "" or not _kontrol_bende():
		return
	if secim == "gec":
		_oyuncu_komutu("ozerk_gec")
	else:
		_oyuncu_komutu("ozerk_al", [_ozerk_bekleyen, secim])

func _on_halk_butonu_basildi():
	if not _kontrol_bende() or not _tur_basi:
		return
	_ihanet_onay = ""
	zar_secim_paneli.hide()
	_insa_butonu_kutusu.hide()
	_politika_secimi = ""
	_halk_paneli.show()
	_halk_arayuzunu_yenile()

func _on_halk_kapat_basildi():
	_politika_secimi = ""
	_halk_paneli.hide()
	_ihanet_onay = ""
	if _kontrol_bende() and _tur_basi and not hareket_ediyor:
		_zar_panelini_goster()

func _halk_arayuzunu_yenile():
	if _halk_paneli == null:
		return
	if _halk_paneli.visible:
		var sira_bende = _kontrol_bende() and _tur_basi and not hareket_ediyor and not oyuncular[aktif_oyuncu_indeksi]["hapiste_mi"]
		if not sira_bende:
			_halk_paneli.hide()
		else:
			_halk_listesini_doldur()
	_insa_arayuzunu_yenile()

func _halk_rengi(deger: int) -> Color:
	if deger < int(_hp("huzursuzluk_esigi", 25)):
		return Color(0.9, 0.25, 0.2)
	if deger < 60:
		return Color(0.95, 0.75, 0.2)
	return Color(0.3, 0.8, 0.35)

func _yonetim_ac(s: String):
	if _takas_suruklendi: return
	if _politika_secimi == "":
		_liste_y = _halk_kaydirma.scroll_vertical
	_incelenen = _politika(s) if mülkiyet_durumu.has(s) else -1
	_politika_secimi = s
	_ihanet_onay = ""
	_halk_listesini_doldur()
	_konumu_koru()

func _konumu_koru():
	await get_tree().process_frame
	if _halk_paneli.visible:
		_halk_kaydirma.scroll_vertical = 0 if _politika_secimi != "" else _liste_y

func _yonetim_incele(s: String, n: int):
	if _takas_suruklendi or s != _politika_secimi: return
	_incelenen = n
	_halk_listesini_doldur()

func _yonetim_onay(s: String, n: int):
	if not _takas_suruklendi and _politika_uygun(s,n):
		_oyuncu_komutu("politika",[s,n])

func _halk_listesini_doldur():
	for c in _halk_listesi.get_children():
		_halk_listesi.remove_child(c)
		c.queue_free()
	var i = aktif_oyuncu_indeksi
	var liste = _sehirleri(i)
	if _politika_secimi == "@rehber":
		_rehber.yardim()
	elif _politika_secimi in liste:
		_rehber.karsilastir(_politika_secimi, _incelenen)
	else:
		_politika_secimi = ""
		_rehber.listeyi_goster(liste, i)

func _halk_anlasma_onayi(s: String):
	if _takas_suruklendi: return
	if _ihanet_onay == s:
		_oyuncu_komutu("ihanet", [s])
	else:
		_ihanet_onay = s
		_halk_listesini_doldur()

# Haritadaki her ülke kartının üstünde ince memnuniyet barı.
# Çerçeve rengi: altın = halk anlaşması, kırmızı = ihanet görmüş.
func _halk_barlarini_kur():
	if not _halk_acik() or kira_etiketleri == null:
		return
	for sehir in sehirler.keys():
		var etiket = kira_etiketleri.get_node_or_null(sehir)
		if etiket == null or etiket.has_node("HalkBari"):
			continue
		var cerceve = ColorRect.new()
		cerceve.name = "HalkBari"
		cerceve.mouse_filter = Control.MOUSE_FILTER_IGNORE
		cerceve.position = Vector2(4, -21)
		cerceve.size = Vector2(etiket.size.x - 8, 12)
		cerceve.color = Color(0, 0, 0, 0.75)
		var dolgu = ColorRect.new()
		dolgu.name = "Dolgu"
		dolgu.mouse_filter = Control.MOUSE_FILTER_IGNORE
		dolgu.position = Vector2(2, 2)
		dolgu.size = Vector2(cerceve.size.x - 4, 8)
		cerceve.add_child(dolgu)
		cerceve.hide()
		etiket.add_child(cerceve)

func _halk_barlarini_guncelle():
	if not _halk_acik() or kira_etiketleri == null:
		return
	for sehir in sehirler.keys():
		var etiket = kira_etiketleri.get_node_or_null(sehir)
		if etiket == null:
			continue
		var cerceve = etiket.get_node_or_null("HalkBari")
		if cerceve == null:
			continue
		if not mülkiyet_durumu.has(sehir):
			cerceve.hide()
			continue
		var deger = _halk(sehir)
		cerceve.show()
		cerceve.color = Color(0, 0, 0, 0.75)
		if _anlasmali_mi(sehir):
			cerceve.color = Color(1, 0.8, 0.2, 0.95)
		elif bool(mülkiyet_durumu[sehir].get("ihanet", false)):
			cerceve.color = Color(0.75, 0.05, 0.1, 0.95)
		var dolgu = cerceve.get_node("Dolgu")
		dolgu.size.x = maxf(2.0, (cerceve.size.x - 4) * deger / 100.0)
		dolgu.color = _halk_rengi(deger)

# Özerk ülkelerin fiyat etiketinde alış seçenekleri yazar
func _ozerk_etiket_yazisi(sehir: String) -> String:
	if _ozerk_kilit_kalan(sehir) > 0:
		return "HALK YÖNETİMİ\nKapalı: " + str(_ozerk_kilit_kalan(sehir)) + " tur"
	return "HALK YÖNETİMİ\nAnlaş: " + str(sehirler[sehir]["fiyat"]) + " " + pb

func _halk_yanip_sonme(delta: float):
	if not _halk_acik() or kira_etiketleri == null:
		return
	_yanip_sonme += delta
	var a = 0.45 + 0.55 * absf(sin(_yanip_sonme * 4.0))
	for sehir in sehirler.keys():
		var etiket = kira_etiketleri.get_node_or_null(sehir)
		if etiket == null:
			continue
		var cerceve = etiket.get_node_or_null("HalkBari")
		if cerceve and cerceve.visible:
			cerceve.modulate.a = a if _huzursuz_mu(sehir) else 1.0

# Özerk ülkenin kart resmi siyaha döner, ortasına kırmızı yumruk arması gelir.
# Ülkenin yapısı arkada gölge gibi seçilir. Arma tahta görselinin çocuğu olduğu
# için arabaların ve evlerin altında kalır. Resim alanları mod dosyasından gelir.
var _arma_dokusu: Texture2D = null
var _armalar := {}                  # ülke -> tahtadaki arma düğümü

func _ozerk_armalarini_guncelle():
	if not _halk_acik() or aktif_mod.resim_alanlari.is_empty():
		return
	var tahta = get_node_or_null("Sprite2D")
	if tahta == null or tahta.texture == null:
		return
	if _arma_dokusu == null:
		var yol = str(aktif_mod.mekanikler["halk"].get("arma", ""))
		if yol != "" and ResourceLoader.exists(yol):
			_arma_dokusu = load(yol)
	for s in _armalar.keys():
		if not _ozerk.has(s):
			if is_instance_valid(_armalar[s]):
				_armalar[s].queue_free()
			_armalar.erase(s)
	var yarim = tahta.texture.get_size() / 2.0
	for s in _ozerk.keys():
		if _armalar.has(s) or not aktif_mod.resim_alanlari.has(s):
			continue
		var r = aktif_mod.resim_alanlari[s]
		var alan = Rect2(Vector2(float(r[0]), float(r[1])) - yarim, Vector2(float(r[2]) - float(r[0]), float(r[3]) - float(r[1])))
		var zemin = ColorRect.new()
		zemin.mouse_filter = Control.MOUSE_FILTER_IGNORE
		zemin.position = alan.position
		zemin.size = alan.size
		zemin.color = Color(0.02, 0.01, 0.01, 0.84)
		if _arma_dokusu:
			var yumruk = TextureRect.new()
			yumruk.mouse_filter = Control.MOUSE_FILTER_IGNORE
			yumruk.texture = _arma_dokusu
			yumruk.modulate = Color(1.35, 1.12, 1.12)   # koyu zeminde daha canlı kırmızı
			yumruk.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			yumruk.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			yumruk.position = Vector2(0, 3)
			yumruk.size = alan.size - Vector2(0, 6)
			yumruk.pivot_offset = yumruk.size / 2.0
			zemin.add_child(yumruk)
			# Kısa bir "yükseliş": yumruk küçükten büyür
			yumruk.scale = Vector2(0.4, 0.4)
			create_tween().tween_property(yumruk, "scale", Vector2.ONE, 0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		zemin.modulate.a = 0.0
		create_tween().tween_property(zemin, "modulate:a", 1.0, 0.5)
		tahta.add_child(zemin)
		_armalar[s] = zemin

# Dünya Konseyi: yalnızca sunucu oyları tutar, toplamları yayınlar.
const GUNDEM = [
	["Kalkınma fonu", "Fon nasıl dağıtılsın?", "Hedefli yardım", "En az nakdi olana 120 $", "Ortak pay", "Herkese 30 $"],
	["Turizm sezonu", "Turizm geliri nereye aktarılsın?", "Yerel bütçe", "Ülke başına 10 $", "Halk festivali", "Her ülkede +10 refah"],
	["Sosyal reform", "Öncelik hangi ülkelerde olsun?", "Acil destek", "40 altı refaha +25", "Genel destek", "Her ülkede +8 refah"],
	["Servet vergisi", "En yüksek bakiyeye vergi gelsin mi?", "Vergi getir", "En zengin 150 $ öder", "Muaf tut", "Vergi alınmaz"],
	["Genel af", "Hapis cezaları kaldırılsın mı?", "Af çıkar", "Herkes serbest kalır", "Af çıkarma", "Cezalar devam eder"],
	["Halk devrimi", "Refah desteği nasıl dağıtılsın?", "Öncelikli yardım", "En mutsuz ülkeye +35", "Ortak destek", "Her ülkeye +5 refah"],
	["IMF desteği", "En düşük bakiyeye kim destek olsun?", "IMF fonu", "En fakire 200 $", "Dayanışma", "Zenginden fakire 100 $"],
	["Kemer sıkma", "Kriz bedelini kim üstlensin?", "Ortak kesinti", "Herkes 50 $ öder", "Bütçe kesintisi", "Her ülkede −10 refah"],
	["Barış zirvesi", "İhanet affedilsin mi?", "Sicilleri temizle", "Hain damgaları silinir", "Affetme", "Damgalar kalır"],
	["Kamulaştırma", "En zengin oyuncu ne versin?", "Ülke devri", "Ülke bankaya döner", "Nakit ödeme", "250 $ öder"],
	["Uluslararası festival", "Kutlamalar nasıl finanse edilsin?", "Turizm geliri", "Herkese 60 $", "Halk şenliği", "Her ülkeye +15 refah"],
	["Halk referandumu", "Hangi ülkelere yatırım yapılsın?", "Anlaşmalılar", "Anlaşmalı ülkelere +30", "Diğer ülkeler", "Anlaşmasızlara +10"]
]
var konsey: CanvasLayer
var konu := 0
var kalan_oy := 0.0
var sonuc_var := false
var _konsey_farklari := {}
var oylar := {}
var secim := -1

func _oturum_ac(no: int, sure: float):
	if konsey != null:
		return
	if _bilgi_kutusu:
		_bilgi_kutusu.modulate.a = 0
	konu = no
	kalan_oy = sure
	sonuc_var = false
	secim = -1
	oylar.clear()
	konsey = preload("res://konsey.gd").new()
	add_child(konsey)
	var ben = oyuncular[_yerel()]
	var kart = GUNDEM[no].duplicate()
	if no == 9: kart[3] = _gorunen_ad(_devir(_nakit_sirasi().back())) + " bankaya"
	if no == 5: kart[3] = _gorunen_ad(_mutsuz()) + " +35 refah"
	konsey.kur(kart, tur_sayaci, ben.aktif_mi and not ben.yapay_zeka)
	if _yetkili():
		for i in range(oyuncular.size()):
			var o = oyuncular[i]
			if o.aktif_mi and o.yapay_zeka:
				oylar[i] = _bot_oyu(i)

var _gorulen: Array = []
var _son_konu := -1

func _nakit_sirasi() -> Array:
	var liste = []
	for i in oyuncular.size():
		if oyuncular[i].aktif_mi:
			liste.append(i)
	liste.sort_custom(func(a,b): return oyuncular[a].para < oyuncular[b].para)
	return liste

func _devir(zengin: int) -> String:
	var aday := ""
	var sayi := 0
	for s in harita_sirasi:
		if not mülkiyet_durumu.has(s) or mülkiyet_durumu[s].sahip != zengin:
			continue
		sayi += 1
		if mülkiyet_durumu[s].seviye == 0 and not _anlasmali_mi(s) and sehirler[s].fiyat <= 250:
			if aday == "" or sehirler[s].fiyat < sehirler[aday].fiyat:
				aday = s
	return aday if sayi > 1 else ""

func _mutsuz() -> String:
	var aday := ""
	for s in harita_sirasi:
		if mülkiyet_durumu.has(s) and (aday == "" or _halk(s) < _halk(aday)):
			aday = s
	return aday

func _uygun_konular() -> Array:
	var ids = _nakit_sirasi()
	var az = oyuncular[ids.front()].para
	var cok = oyuncular[ids.back()].para
	var tek_az = ids.size() > 1 and az < oyuncular[ids[1]].para
	var tek_cok = ids.size() > 1 and cok > oyuncular[ids[-2]].para
	var liste = []
	if tek_az: liste.append(0)
	if tek_cok and cok >= 300: liste.append(3)
	if ids.any(func(i): return oyuncular[i].hapiste_mi): liste.append(4)
	if tek_az and tek_cok and cok - az >= 200: liste.append(6)
	if ids.any(func(i): return oyuncular[i].get("hain",false)): liste.append(8)
	if tek_cok and cok >= 500 and _devir(ids.back()) != "": liste.append(9)
	var s = _mutsuz()
	if s != "":
		liste.append_array([1,10])
		if _halk(s) < 40: liste.append(2)
		if _halk(s) < 95: liste.append(5)
		if az >= 100 and _halk(s) > 10: liste.append(7)
		var ulkeler = mülkiyet_durumu.keys()
		if ulkeler.any(_anlasmali_mi) and not ulkeler.all(_anlasmali_mi): liste.append(11)
	return liste

func _gundem_sec() -> int:
	var uygun = _uygun_konular()
	if uygun.is_empty() or uygun == [_son_konu]: return -1
	var havuz = uygun.filter(func(n): return not _gorulen.has(n))
	if havuz.is_empty():
		_gorulen.clear()
		havuz = uygun
	if havuz.size() > 1: havuz.erase(_son_konu)
	_son_konu = havuz.pick_random()
	_gorulen.append(_son_konu)
	return _son_konu

func _bot_oyu(i: int) -> int:
	var ids = _nakit_sirasi()
	var o = oyuncular[i]
	var benim = mülkiyet_durumu.keys().filter(func(s): return mülkiyet_durumu[s].sahip == i)
	var risk = benim.any(func(s): return _halk(s) < 40)
	match konu:
		0: return int(i != ids.front())
		6: return int(i != ids.front() and i != ids.back())
		1,10:
			var esik = int(_kisilik(i).halk_esik)
			var kritik = benim.any(func(s): return _halk(s) <= _tur_kaybi(s, enf_aralik > 0 and (tur_sayaci + 1) % enf_aralik == 0))
			var nakit_lazim = o.para < maxi(150, _bot_kira_riski(i))
			return int(kritik or (not nakit_lazim and benim.any(func(s): return _halk(s) < esik)))
		2: return int(not risk)
		3: return int(i == ids.back())
		4: return int(not o.hapiste_mi)
		5: return int(not benim.has(_mutsuz()))
		7: return int(not risk or o.para < 150)
		8: return int(not o.get("hain",false))
		9: return int(i == ids.back() and o.para > 750)
		11: return int(not benim.any(_anlasmali_mi))
	return 0

func _oy_ver(k: int):
	if secim != -1 or sonuc_var:
		return
	secim = k
	konsey.isaretle()
	if _yetkili():
		_oy_al(_yerel(), [tur_sayaci, k])
	else:
		Ag.oyun_istegi_gonder("oy", [tur_sayaci, k])

func _oy_al(i: int, a: Array):
	if konsey == null or sonuc_var or oylar.has(i) or i < 0 or i >= oyuncular.size():
		return
	if a.size() != 2 or typeof(a[0]) != TYPE_INT or a[0] != tur_sayaci or typeof(a[1]) != TYPE_INT or not a[1] in [0,1]:
		return
	if oyuncular[i].aktif_mi and not oyuncular[i].yapay_zeka:
		oylar[i] = a[1]

func _oy_say(delta: float):
	if sonuc_var:
		return
	kalan_oy = maxf(0, kalan_oy - delta)
	konsey.sayac(kalan_oy)
	if not _yetkili():
		return
	var aktif := 0
	for o in oyuncular:
		if o.aktif_mi:
			aktif += 1
	if kalan_oy <= 0 or (oylar.size() >= aktif and kalan_oy < 13.8):
		sonuc_var = true
		_komut("sonuc", [oylar.values().count(0), oylar.values().count(1)])

func _sonucu_goster(sol: int, sag: int):
	if konsey == null:
		return
	sonuc_var = true
	var kazanan = -1 if sol == sag else int(sag > sol)
	if kazanan >= 0:
		var ids = _nakit_sirasi()
		var fakir = oyuncular[ids.front()]
		var zengin = oyuncular[ids.back()]
		var taban = fakir.para
		match konu:
			0:
				for o in oyuncular:
					if o.aktif_mi and (kazanan == 1 or o.para == taban):
						o.para += 30 if kazanan else 120
			1:
				for s in mülkiyet_durumu:
					if kazanan == 0:
						oyuncular[mülkiyet_durumu[s].sahip].para += 10
					else:
						_halk_degistir(s, 10)
			2:
				for s in mülkiyet_durumu:
					if kazanan == 1 or _halk(s) < 40:
						_halk_degistir(s, 8 if kazanan else 25)
			3:
				if kazanan == 0: zengin.para -= 150
			4:
				if kazanan == 0:
					for i in ids:
						oyuncular[i].hapiste_mi = false
						oyuncular[i].hapis_turu = 0
			5:
				if kazanan == 0: _halk_degistir(_mutsuz(),35)
				else:
					for s in mülkiyet_durumu: _halk_degistir(s,5)
			6:
				fakir.para += 200 if kazanan == 0 else 100
				if kazanan == 1: zengin.para -= 100
			7,10:
				if kazanan == 0:
					for i in ids: oyuncular[i].para += -50 if konu == 7 else 60
				else:
					for s in mülkiyet_durumu: _halk_degistir(s,-10 if konu == 7 else 15)
			8:
				if kazanan == 0:
					for i in ids: oyuncular[i].hain = false
			9:
				if kazanan == 0:
					var ulke = _devir(ids.back())
					mülkiyet_durumu.erase(ulke)
					haritadaki_kirayi_guncelle(ulke,0)
				else: zengin.para -= 250
			11:
				for s in mülkiyet_durumu:
					if _anlasmali_mi(s) == (kazanan == 0):
						_halk_degistir(s,30 if kazanan == 0 else 10)
		_tum_kiralari_guncelle()
		arayuzu_guncelle()
	_duyuru_sesi("muhur")
	konsey.sonuc(sol, sag, kazanan, _konsey_farklari.get(_yerel(), 0))
	if not egitim and _yetkili():
		await get_tree().create_timer(3.0).timeout
		if konsey != null:
			_komut("devam_k")

func _konseyi_kapat():
	if konsey != null:
		if _bilgi_kutusu:
			_bilgi_kutusu.modulate.a = 1
		konsey.queue_free()
		konsey = null
		if not _konsey_farklari.is_empty():
			_para_sesini_tek_cal()
			for i in _konsey_farklari:
				bakiye_degisim_animasyonu_oynat(i, _konsey_farklari[i], true)
			_konsey_farklari.clear()

# Bir haber iki tam tur sürer. Konseyden önce etkisi biter.
const HABERLER = [
	["Akdeniz’de turizm patlaması", 20, ["Turkiye","Yunanistan","Misir"]],
	["Avrupa’da ekonomik kriz", -20, ["Fransa","Almanya","Ingiltere"]],
	["Pasifik teknoloji fuarı", 20, ["Cin","Japonya","Malezya"]],
	["Amerika’da uçuşlar aksadı", -20, ["ABD","Kanada","Meksika"]],
	["Dünya futbol turnuvası", 20, ["Brezilya","Ispanya","Italya"]],
	["Asya’da ihracat yavaşladı", -20, ["Hindistan","Cin","Rusya"]],
	["Yeni okyanus rotaları", 20, ["Avustralya","Hindistan","Meksika"]],
	["Akdeniz’de liman grevi", -20, ["Italya","Turkiye","Ispanya"]],
	["Kuzeyde kış festivali", 20, ["Kanada","Rusya","Ingiltere"]],
	["Pasifik’te fırtına", -20, ["Japonya","Avustralya","Malezya"]],
	["Uluslararası sanat fuarı", 20, ["ABD","Fransa","Almanya"]],
	["Kruvaziyer seferleri iptal", -20, ["Brezilya","Misir","Yunanistan"]]
]
var _haber := -1
var _haber_destesi := []
var _haber_isaretleri := []

func _haber_turu():
	if not _halk_acik():
		return
	if tur_sayaci % 5 == 4:
		_haber_uygula(-1)
	elif tur_sayaci % 5 == 2 and _yetkili():
		# Artış ve düşüşler sırayla gelir. Her grupta tekrar yok.
		if _haber_destesi.is_empty():
			var arti = []
			var eksi = []
			for i in HABERLER.size():
				if HABERLER[i][1] > 0: arti.append(i)
				else: eksi.append(i)
			arti.shuffle()
			eksi.shuffle()
			for i in arti.size():
				_haber_destesi.append_array([arti[i],eksi[i]])
		_haber_uygula(_haber_destesi.pop_front())

func _haber_carpani(s: String) -> float:
	if _haber < 0 or not HABERLER[_haber][2].has(s):
		return 1.0
	return 1.0 + HABERLER[_haber][1] / 100.0

func _haber_uygula(no: int):
	if _haber == no or not _halk_acik():
		return
	_haber = no
	for panel in _haber_isaretleri:
		panel.queue_free()
	_haber_isaretleri.clear()
	_tum_kiralari_guncelle()
	if no < 0:
		return
	_duyuru_sesi("bulten")
	var olay = HABERLER[no]
	var renk = Color("60f3cb") if olay[1] > 0 else Color("ff967e")
	var oran = ("+" if olay[1] > 0 else "−") + "%" + str(abs(olay[1]))
	var adlar = []
	for s in olay[2]:
		adlar.append(_gorunen_ad(s))
		var etiket = kira_etiketleri.get_node_or_null(s)
		if etiket == null:
			continue
		var rozet = Label.new()
		rozet.text = oran
		rozet.position = Vector2(-1,-75)
		rozet.mouse_filter = Control.MOUSE_FILTER_IGNORE
		rozet.add_theme_font_size_override("font_size",25)
		rozet.add_theme_constant_override("line_spacing",0)
		rozet.add_theme_color_override("font_color",renk)
		var fon = _stil_kutusu(Color("0d1e32"),6)
		fon.content_margin_left = 6
		fon.content_margin_right = 6
		rozet.add_theme_stylebox_override("normal",fon)
		etiket.add_child(rozet)
		_haber_isaretleri.append(rozet)
		var t = rozet.create_tween()
		t.tween_property(rozet,"modulate:a",0.45,0.35)
		t.tween_property(rozet,"modulate:a",1.0,0.35)
	var metin = "DÜNYA   /   %s\n%s   ·   Kira %s   ·   %d tur" % [olay[0],", ".join(adlar),oran,4-tur_sayaci%5]
	_bilgi_goster(metin,4.5,renk,true)

const DUYURULAR = {
	"bulten": preload("res://Sesler/bulten.wav"),
	"muhur": preload("res://Sesler/muhur.wav"),
	"protesto": preload("res://Sesler/protesto.wav")
}

func _duyuru_sesi(ad: String):
	var ses = AudioStreamPlayer.new()
	ses.stream = DUYURULAR[ad]
	ses.bus = "Efekt"
	ses.volume_db = -8.0
	add_child(ses)
	ses.finished.connect(ses.queue_free)
	ses.play()

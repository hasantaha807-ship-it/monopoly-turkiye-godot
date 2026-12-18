extends RefCounted
# ==========================================
# MOD TANIMI
# ------------------------------------------
# Her mod (Türkiye, Dünya, Orta Çağ...) tek bir JSON dosyasıdır:
#   res://modlar/<id>/mod.json
# Tahtanın iskeleti (23 kare, köşelerin yeri, araba yolu, kira etiketlerinin
# konumları) şimdilik bütün modlarda aynı; mod sadece içeriği değiştirir:
# kare adları, fiyat/kira, renk grupları, şans kartı yazıları, para birimi,
# maaş ve tahta görseli.
#
# Kullanım (class_name yok, preload ile):
#   const ModTanimi = preload("res://modlar/mod_tanimi.gd")
#   var mod = ModTanimi.yukle("turkiye")
# ==========================================

# Oyunda seçilebilen modlar (lobideki sırayla). Yeni mod eklerken buraya da yaz.
const MODLAR: Array[String] = ["turkiye", "dunya"]
const VARSAYILAN := "turkiye"

# Tahta iskeleti: kare türlerinin sırası. Bir mod bu sırayı bozamaz
# (köşeler, şans kareleri ve araba yolu sahnede sabit).
const ISKELET: Array[String] = [
	"baslangic", "sehir", "sehir", "sehir", "sehir",
	"sehir", "sans", "sehir", "sehir", "sehir",
	"sehir", "hapis", "sehir", "sehir", "sans",
	"sehir", "sehir", "sehir", "sehir", "sehir",
	"sans", "sehir", "sehir"
]

var id := ""
var surum := 0
var ad := ""
var aciklama := ""
var para_birimi := "TL"
var tur_maasi := 200
var baslangic_ek := 0          # başlangıç parasına eklenen tutar (oyuncu sayısına göre olan tabanın üstüne)
var harita_gorseli := ""
var kart_cizimi := ""          # "kod": şehir kartlarının yüzü tahta görselinin üstüne kodla çizilir
var kareler: Array = []        # [{id, tur, ad, fiyat, kira, renk}] tahtadaki sırayla
var deste_konumu := Vector2(-1, -1)  # şans destesinin tahtadaki yeri (sol üst); -1: varsayılan
var arayuz: Dictionary = {}    # görünüm ayarları: "bant_rengi": "grup", "panel_saydamlik": 0..1
var mekanikler: Dictionary = {}  # moda özel kurallar; ör. "halk": memnuniyet barı, ayaklanma, halk anlaşması (Dünya)
var resim_alanlari: Dictionary = {}  # kare id -> [x0, y0, x1, y1]: kartın resim alanı (tahta görselinin pikseli)
var komsular: Dictionary = {}   # kare id -> komşu kare id'leri (ayaklanmanın yayılması için; iki yönlü tamamlanır)
var kelimeler: Dictionary = {}  # oyuncu yazılarında "şehir" yerine geçecek kelimeler (ör. "şehrine": "ülkesine")
var kartlar: Dictionary = {}   # kart_id -> {baslik, tur, metin}; anahtarlar desteyi oluşturur
var ozet := ""                 # dosya içeriğinin sha256'sı (ağda "herkeste aynı mod mu?" kontrolü)
var hata := ""                 # yüklenemediyse sebebi


# Ağ kontrolü için: modun içerik özeti (dosya yoksa boş)
static func ozet_hesapla(mod_id: String) -> String:
	var yol = dosya_yolu(mod_id)
	if not FileAccess.file_exists(yol):
		return ""
	return FileAccess.get_file_as_string(yol).replace("\r", "").sha256_text()


# Lobide gösterilecek kısa bilgi: {ad, aciklama}
static func bilgi(mod_id: String) -> Dictionary:
	var yol = dosya_yolu(mod_id)
	if not FileAccess.file_exists(yol):
		return {"ad": mod_id, "aciklama": ""}
	var veri = JSON.parse_string(FileAccess.get_file_as_string(yol))
	if typeof(veri) != TYPE_DICTIONARY:
		return {"ad": mod_id, "aciklama": ""}
	return {"ad": str(veri.get("ad", mod_id)), "aciklama": str(veri.get("aciklama", ""))}


static func dosya_yolu(mod_id: String) -> String:
	return "res://modlar/" + mod_id + "/mod.json"


# Modu yükler. Bir sorun varsa hata alanı dolu döner ve oyun Türkiye'ye düşer.
static func yukle(mod_id: String) -> RefCounted:
	var m = load("res://modlar/mod_tanimi.gd").new()
	m.id = mod_id
	var yol = dosya_yolu(mod_id)
	if not FileAccess.file_exists(yol):
		m.hata = "Mod dosyası yok: " + yol
		return m
	var metin = FileAccess.get_file_as_string(yol)
	var veri = JSON.parse_string(metin)
	if typeof(veri) != TYPE_DICTIONARY:
		m.hata = "Mod dosyası okunamadı (JSON hatalı): " + yol
		return m
	# Windows satır sonu farkı özeti değiştirmesin
	m.ozet = metin.replace("\r", "").sha256_text()
	m.surum = int(veri.get("surum", 1))
	m.ad = str(veri.get("ad", mod_id))
	m.aciklama = str(veri.get("aciklama", ""))
	m.para_birimi = str(veri.get("para_birimi", "TL"))
	m.tur_maasi = int(veri.get("tur_maasi", 200))
	m.baslangic_ek = int(veri.get("baslangic_ek", 0))
	m.harita_gorseli = str(veri.get("harita_gorseli", ""))
	m.kart_cizimi = str(veri.get("kart_cizimi", ""))
	m.kartlar = veri.get("kartlar", {})
	m.kelimeler = veri.get("kelimeler", {})
	m.arayuz = veri.get("arayuz", {})
	m.mekanikler = veri.get("mekanikler", {})
	m.resim_alanlari = veri.get("resim_alanlari", {})
	# Komşuluk iki yönlü olsun: dosyada A→B yazılıysa B→A da eklenir
	var ks = veri.get("komsular", {})
	if ks is Dictionary:
		for a in ks.keys():
			for b in ks[a]:
				for cift in [[str(a), str(b)], [str(b), str(a)]]:
					if not m.komsular.has(cift[0]):
						m.komsular[cift[0]] = []
					if not m.komsular[cift[0]].has(cift[1]):
						m.komsular[cift[0]].append(cift[1])
	var dk = veri.get("deste_konumu", [])
	if dk is Array and dk.size() == 2:
		m.deste_konumu = Vector2(float(dk[0]), float(dk[1]))
	# JSON'da bütün sayılar ondalıklı gelir: tam sayıya çevir
	for k in veri.get("kareler", []):
		var kare := {"id": str(k.get("id", "")), "tur": str(k.get("tur", "")), "ad": str(k.get("ad", k.get("id", "")))}
		if kare["tur"] == "sehir":
			kare["alt"] = str(k.get("alt", ""))     # kartta adın altındaki küçük yazı (ör. ülke)
			kare["kod"] = str(k.get("kod", ""))     # kartın ortasındaki büyük kısaltma (ör. IST)
			kare["gorsel"] = str(k.get("gorsel", ""))  # kartın resmi (yoksa kısaltma rozeti çizilir)
			kare["fiyat"] = int(k.get("fiyat", 0))
			kare["kira"] = int(k.get("kira", 0))
			var r = k.get("renk", [1, 1, 1])
			kare["renk"] = Color(float(r[0]), float(r[1]), float(r[2]))
		m.kareler.append(kare)
	m.hata = m._dogrula()
	return m


func _dogrula() -> String:
	if kareler.size() != ISKELET.size():
		return "Kare sayısı %d olmalı, %d bulundu" % [ISKELET.size(), kareler.size()]
	var goruldu := {}
	for i in range(kareler.size()):
		var k = kareler[i]
		if k["tur"] != ISKELET[i]:
			return "%d. kare '%s' olmalı, '%s' bulundu" % [i, ISKELET[i], k["tur"]]
		if k["tur"] == "sehir":
			if k["id"] == "" or goruldu.has(k["id"]):
				return "Şehir kimliği boş ya da tekrar ediyor: '%s'" % k["id"]
			goruldu[k["id"]] = true
	if kartlar.is_empty():
		return "Şans destesi boş"
	for a in komsular.keys():
		for b in [a] + komsular[a]:
			if not goruldu.has(b):
				return "Komşu listesinde bilinmeyen kare: '%s'" % b
	return ""

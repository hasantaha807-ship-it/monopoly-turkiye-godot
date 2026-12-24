extends "res://node_2d.gd"

# Test sahnesinde ilk oyuncu da gerçek bot akışına girer.
var olay = {}
var son = ""
var sonuncu = -1
var sira_sayisi = 0

func kaydet(ad):
	olay[ad] = olay.get(ad, 0) + 1

func siradaki_turu_baslat():
	oyuncular[0].yapay_zeka = true
	sira_sayisi += 1
	super()

func _komutu_isle(ad: String, a: Array):
	if ad == "takas_teklif":
		kaydet("sunan:" + oyuncular[a[0]].isim)
		kaydet("alan:" + oyuncular[a[1]].isim)
	if ad in ["satin_al","insa","ihaleye_cikar","halk_yatirim"]:
		kaydet(ad + ":" + oyuncular[aktif_oyuncu_indeksi].isim)
	if ad == "hareket" and a[2]: kaydet("ekstra:" + oyuncular[aktif_oyuncu_indeksi].isim)
	son = ad
	kaydet(ad)
	if ad == "hareket" and a[2]: kaydet("ekstra_zar")
	if ad == "tamam" and bekleyen_kira.aktif: kaydet("kira")
	if ad == "sans_karti": kaydet("kart:" + str(a[0]))
	if ad == "konsey": kaydet("konu:" + str(a[0]))
	await super(ad,a)

func _takasi_uygula(t: Dictionary):
	kaydet("anlasan:" + oyuncular[t.kimden].isim)
	kaydet("kabul:" + oyuncular[t.kime].isim)
	kaydet("takas_kabul")
	super(t)

func _ayaklanma(s: String):
	kaydet("ayaklanma")
	super(s)

func _haber_uygula(no: int):
	if no >= 0 and no != _haber and _halk_acik(): kaydet("haber")
	super(no)

func _tur_tamamlandi():
	var once = enf_kademe
	super()
	if enf_kademe > once: kaydet("enflasyon")
	if tur_sayaci == 12:
		var aktif = _nakit_sirasi()
		var alt = aktif.map(func(i): return _servet(i)).min()
		var aday = aktif.filter(func(i): return _servet(i) == alt)
		if aday.size() == 1: sonuncu = aday[0]

var son_borc_sirasi = -1

func borc_kontrolu():
	if son_borc_sirasi != sira_sayisi:
		kaydet("borc")
		son_borc_sirasi = sira_sayisi
	else:
		kaydet("tekrar_borc")
	super()

func _ihale_sonuclandir():
	var i = ihale_verileri.kazanan_indeks
	super()
	if i >= 0:
		kaydet("ihale_aldi:" + oyuncular[i].isim)
		if oyuncular[i].para < 150: kaydet("dusuk_nakit")

func _halk_degistir(s: String, fark: int, taban := 0):
	var once = _halk(s)
	super(s, fark, taban)
	if once >= 25 and _halk(s) < 25: kaydet("grev")

extends PanelContainer

# Tüm ölçüler oyunun 1920 x 1080 tasarım alanındadır.
const ACIK = Color("f4f8fc")
const SOLUK = Color("bdcfe1")
const ALTIN = Color("ffcf75")
const YESIL = Color("72e5c3")
const KIRMIZI = Color("ff9988")
const KOYU = Color("102337")
const SATIR = Color("1c354b")
const IKINCIL = Color("294860")
const EYLEM = Color("116557")

var oyun
var baslik: Label
var aciklama: Label
var kaydir: ScrollContainer
var icerik: VBoxContainer
var alt: HBoxContainer

func _yazi(ana, metin, boy, renk = ACIK, sol = false):
	var l = Label.new()
	l.text = metin
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if sol else HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size",boy)
	l.add_theme_color_override("font_color",renk)
	l.mouse_filter = MOUSE_FILTER_IGNORE
	ana.add_child(l)
	return l

func _dugme(ana, metin, renk, genislik, eylem, boy = 31):
	var b = oyun._halk_dugmesi(metin, renk, boy)
	b.custom_minimum_size = Vector2(genislik,112)
	b.add_theme_color_override("font_disabled_color",SOLUK)
	b.pressed.connect(eylem)
	ana.add_child(b)
	return b

func kur(g):
	oyun = g
	custom_minimum_size.x = 1580
	var stil = oyun._stil_kutusu(KOYU,26,Color("477083"),3)
	stil.content_margin_left = 28
	stil.content_margin_right = 28
	stil.content_margin_top = 22
	stil.content_margin_bottom = 22
	add_theme_stylebox_override("panel",stil)
	var v = VBoxContainer.new()
	v.add_theme_constant_override("separation",14)
	add_child(v)
	baslik = _yazi(v,"",40,ALTIN)
	aciklama = _yazi(v,"",32,SOLUK)
	kaydir = ScrollContainer.new()
	kaydir.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	v.add_child(kaydir)
	icerik = VBoxContainer.new()
	icerik.size_flags_horizontal = SIZE_EXPAND_FILL
	icerik.add_theme_constant_override("separation",12)
	kaydir.add_child(icerik)
	alt = HBoxContainer.new()
	alt.add_theme_constant_override("separation",16)
	v.add_child(alt)

func _sayfa(ad, bilgi, yukseklik):
	for c in alt.get_children():
		alt.remove_child(c)
		c.queue_free()
	baslik.text = ad
	aciklama.text = bilgi
	kaydir.custom_minimum_size.y = yukseklik

func _geri():
	return _dugme(alt, "‹   Ülkelerim", IKINCIL, 355, oyun._yonetim_ac.bind(""))

func _yatir(s):
	if not oyun._takas_suruklendi and oyun._yatirim_yapilabilir_mi(oyun.aktif_oyuncu_indeksi,s):
		oyun._oyuncu_komutu("halk_yatirim",[s])

func _durum(h):
	if h == 0: return "Ayaklanma riski"
	if h < 25: return "Kira %25 düşük"
	if h < 50: return "Huzursuz"
	if h < 75: return "İstikrarlı"
	if h < 90: return "Yatırım %10 ucuz"
	return "Kira %10 yüksek"

func _satir():
	var p = PanelContainer.new()
	p.add_theme_stylebox_override("panel",oyun._stil_kutusu(SATIR,16))
	icerik.add_child(p)
	var h = HBoxContainer.new()
	h.add_theme_constant_override("separation",14)
	p.add_child(h)
	return h

func listeyi_goster(liste, i):
	_sayfa("Halkın Sesi   ·   Bakiyen %d $" % oyun.oyuncular[i].para,
		"Yönetim adına dokunarak seçenekleri karşılaştır. Refahı artırmak için yatırım yap.",
		mini(684, maxi(162, liste.size()*174-12)))
	if liste.is_empty():
		_yazi(icerik,"İlk ülkeni aldığında yönetimini buradan seçebilirsin.",32)
	for s in liste:
		var h = _satir()
		var r = oyun._halk(s)
		var n = oyun._politika(s)
		var t = oyun._yonetim_tahmini(s,n)
		var renk = KIRMIZI if r < 25 else (ALTIN if r < 50 else YESIL)
		var v = VBoxContainer.new()
		v.alignment = BoxContainer.ALIGNMENT_CENTER
		v.size_flags_horizontal = SIZE_EXPAND_FILL
		h.add_child(v)
		_yazi(v,oyun._gorunen_ad(s)+"   ·   Net kira %d $" % t.net,32,ACIK,true)
		_yazi(v,"Refah %d/100   ·   %s" % [r,_durum(r)],29,renk,true)
		var kilit = oyun._kilit(s)
		var yon = oyun.POL_AD[n] + ("\n%d tur kilitli" % kilit if kilit else "\nKarşılaştır")
		_dugme(h,yon,oyun.POL_RENK[n],276,oyun._yonetim_ac.bind(s),30).custom_minimum_size.y = 146
		var bedel = oyun._yatirim_bedeli(s)
		var yatir = "%d $ yatır\nRefah %d → %d" % [bedel,r,t.yatirim]
		if r == 100: yatir = "Refah tam\n100 / 100"
		elif oyun.mülkiyet_durumu[s].get("yatirim_tur",-1)==oyun.tur_sayaci: yatir = "Bu tur\nyatırım yaptın"
		elif oyun.oyuncular[i].para < bedel: yatir = "%d $ gerekli\nBakiye yetersiz" % bedel
		var y = _dugme(h,yatir,EYLEM,307,_yatir.bind(s),30)
		y.disabled = not oyun._yatirim_yapilabilir_mi(i,s)
		if oyun._anlasmali_mi(s):
			var onay = oyun._ihanet_onay == s
			_dugme(h,"Emin misin?\nİhanet et" if onay else "Anlaşmayı\nboz",Color("a53840") if onay else Color("683646"),226,oyun._halk_anlasma_onayi.bind(s),28)
		else:
			var uyari = "Tur sonu\n−%d refah" % t.tur
			if oyun._ruzgar_var(s): uyari = "Yatırım etkisi\nyarıya düştü"
			elif oyun.mülkiyet_durumu[s].get("ihanet",false): uyari = "İhanet gördü"
			_yazi(h,uyari,28,SOLUK).custom_minimum_size.x = 226
	_dugme(alt,"Refah nasıl işler?",IKINCIL,580,oyun._yonetim_ac.bind("@rehber"))
	_dugme(alt,"Tahtaya dön",EYLEM,0,oyun._on_halk_kapat_basildi).size_flags_horizontal = SIZE_EXPAND_FILL

func yardim():
	_sayfa("Refah nasıl işler?", "Refah, halkın memnuniyetidir. Her ülkenin ayrı bir puanı var.", 615)
	var satirlar = [
		["Her tur", "Herkes sırasını tamamlayınca refah düşer. Enflasyon bu kaybı artırır."],
		["Kira alınca", "Refah ayrıca düşer. Kat sayısı arttıkça bu kayıp büyür."],
		["Halkla anlaşma", "Kiranın %40’ı halka gider. Kira alınca refah düşmek yerine 5 artar."],
		["Yatırım", "Ülke başına turda bir kez para harcayıp refahı en fazla 100’e çıkarırsın."],
		["0 puan", "Ülke ayaklanıp elinden çıkabilir. Komşular da etkilenir."],
		["1–24 puan", "Kira %25 düşer. 25’e ulaşınca bu kesinti kalkar."],
		["25–74 puan", "Refah kirayı ve yatırım bedelini değiştirmez."],
		["75–89 puan", "Halka yatırım yapmak %10 daha ucuzdur."],
		["90–100 puan", "Yatırım indirimi biter. Bunun yerine kira %10 artar."]
	]
	for bilgi in satirlar:
		var h = _satir()
		_yazi(h,bilgi[0],29,ALTIN,true).custom_minimum_size.x = 274
		_yazi(h,bilgi[1],29,ACIK,true)
	_geri().size_flags_horizontal = SIZE_EXPAND_FILL

func _hucre(ana, metin, y, boy, renk, sol = false):
	var l = _yazi(ana,metin,boy,renk,sol)
	l.position = Vector2(0,y)
	l.size = Vector2(ana.custom_minimum_size.x,64)

func karsilastir(s, secili):
	var kilit = oyun._kilit(s)
	var mevcut = oyun._politika(s)
	var r = oyun._halk(s)
	var t = oyun._yonetim_tahmini(s,secili)
	var bedel = oyun._yatirim_bedeli(s)
	var yatirildi = oyun.mülkiyet_durumu[s].get("yatirim_tur",-1) == oyun.tur_sayaci
	var ad = oyun._gorunen_ad(s)
	var bilgi = "Karşılaştırmak için bir sütuna dokun. Onaydan sonra 3 tur boyunca değiştiremezsin."
	if kilit > 0: bilgi = "Yönetim %d tur daha kilitli. Seçeneklere dokunarak etkilerini karşılaştırabilirsin." % kilit
	_sayfa("%s   ·   Refah %d/100" % [ad,r],bilgi,590)
	var tablo = HBoxContainer.new()
	tablo.add_theme_constant_override("separation",12)
	icerik.add_child(tablo)
	var sol = Control.new()
	sol.custom_minimum_size = Vector2(386,433)
	tablo.add_child(sol)
	_hucre(sol,"Yönetim",14,33,ALTIN,true)
	_hucre(sol,"Sana kalan kira",124,32,ACIK,true)
	_hucre(sol,"Kira alınca refah",200,32,ACIK,true)
	_hucre(sol,"Tur sonu kaybı",276,32,ACIK,true)
	var satir_adi = "Bu tur yatırım" if yatirildi or r == 100 else "%d $ yatırınca refah" % bedel
	_hucre(sol,satir_adi,352,32,ACIK,true)
	for n in [1,0,2]:
		var veri = oyun._yonetim_tahmini(s,n)
		var b = _dugme(tablo,"",SATIR,364,oyun._yonetim_incele.bind(s,n))
		b.size_flags_horizontal = SIZE_EXPAND_FILL
		var ton = [Color("9bcaff"),YESIL,KIRMIZI][n]
		var fon = SATIR.lerp(oyun.POL_RENK[n],0.43 if n == secili else 0.1)
		var stil = oyun._stil_kutusu(fon,18,ton,4 if n==secili else 0)
		for hal in ["normal","hover","pressed"]: b.add_theme_stylebox_override(hal,stil)
		_hucre(b,oyun.POL_AD[n],8,36,ton)
		var etiket = ["Standart kira","Kira −%15","Kira +%25"][n]
		if n == mevcut: etiket = "Şu an   ·   "+etiket
		_hucre(b,etiket,59,26,SOLUK)
		_hucre(b,"%d $" % veri.net,124,42,ACIK)
		_hucre(b,"%+d puan" % (veri.tahsilat-r),200,33,ACIK)
		_hucre(b,"−%d puan" % veri.tur,276,33,ACIK)
		var yatirim = "%d → %d" % [r,veri.yatirim]
		if r == 100: yatirim = "Refah tam"
		elif yatirildi: yatirim = "Yapıldı"
		_hucre(b,yatirim,352,34,YESIL)
	var ozet = _satir()
	var simdi = oyun._yonetim_tahmini(s,mevcut)
	var fark = t.net - simdi.net
	var puan = t.son - simdi.son
	var mesaj = ["Dengeli yönetim, standart kira ve refah kaybı uygular.",
		"Sosyal devlet kirayı düşürür, refahı korur ve yatırımın etkisini artırır.",
		"Ağır vergi kirayı artırır ama refah daha hızlı düşer."][secili]
	if t.pay > 0:
		mesaj = "Halkla anlaşman var. %d $ kiranın %d $’ı halka gider, sana %d $ kalır." % [t.net+t.pay,t.pay,t.net]
	if secili != mevcut:
		var gelir = "aynı kira" if fark == 0 else "%d $ daha %s kira" % [absi(fark),"fazla" if fark>0 else "az"]
		var etki = "aynı refah" if puan == 0 else "%d puan daha %s refah" % [absi(puan),"yüksek" if puan>0 else "düşük"]
		mesaj = "Mevcut yönetime göre %s ve tur sonunda %s." % [gelir,etki]
	var ornek = "Bir kez kira alırsan refah %d → %d, tur bitince %d olur." % [r,t.tahsilat,t.son]
	if t.tahsilat == 0:
		ornek = "Tek bir kira tahsilatıyla refah sıfıra iner."
	if t.son == 0: ornek += " Ayaklanma riski!"
	elif t.son < 25: ornek += " Kira %25 düşük."
	elif t.enflasyon: ornek += " Enflasyon dahil."
	_yazi(ozet,mesaj+"\n"+ornek,31,ALTIN if t.son<25 else ACIK).size_flags_horizontal = SIZE_EXPAND_FILL
	_geri()
	if kilit or secili == mevcut:
		var notum = "%d tur sonra değiştirebilirsin" % kilit if kilit else "Geçerli yönetim   ·   "+oyun.POL_AD[mevcut]
		_yazi(alt,notum,31,SOLUK).size_flags_horizontal = SIZE_EXPAND_FILL
	else:
		_dugme(alt,"Onayla   ·   %s" % oyun.POL_AD[secili],EYLEM,0,oyun._yonetim_onay.bind(s,secili),34).size_flags_horizontal = SIZE_EXPAND_FILL

extends CanvasLayer

# Her alıştırma kendi başlangıç durumunu kurar. Menüden ayrılınca maç silinir.
const AD = ["İlk adımlar", "Ekonomini büyüt", "Ülkeni yönet", "Dünya siyaseti"]
const OZET = ["Zar, tapu ve kira", "Tekel, inşaat, ihale ve takas", "Vergi, refah ve yatırım", "Konsey, haber, enflasyon ve kartlar"]
const SAYI = [4, 4, 4, 4]
const LACI = Color("102439")
const MINT = Color("72eed1")
const ALTIN = Color("ffcf78")
const YESIL = Color("106956")
const MAVI = Color("244866")
var dosya = "user://ogrenme_34.cfg"
var kayit = ConfigFile.new()
var g
var onceki_sayi
var bolum = 0
var adim = 0
var ekran
var ipucu_yazisi
var hedefler = []
var kilit = false
var sira = 0
var ders_sonucu = false

func _ready():
	layer = 110
	kayit.load(dosya)
	if not kayit.has_section_key("ders","tanitim") and Ag.son_mesaj == "":
		yeni(0.72)
		get_parent().v_box_container.hide()
		get_parent().get_node("ArkaPlan/OyunIsmi").hide()
		var p = kutu(385,272,1150,536)
		yaz(p,"DÜNYA MODU     /     4 KISA BÖLÜM",42,32,MINT)
		yaz(p,"İlk maçından önce dene",116,58)
		yaz(p,"Gerçek tahtada adım adım oyna.\nSüren sınırsız. İstediğin zaman ara verebilirsin.",211,36,Color("ccdcec"),114)
		tus(p,"Şimdi değil",58,377,435,110,MAVI,kapat)
		tus(p,"Oynamayı öğren",519,377,572,110,YESIL,liste)

func siradaki(n):
	for a in SAYI[n]:
		if not kayit.get_value("bolum"+str(n),str(a),false): return a
	return SAYI[n]

func sakla():
	kayit.set_value("ders","tanitim",true)
	return kayit.save(dosya) == OK

func stil(renk, kenar = Color.TRANSPARENT, boy = 0):
	var st = StyleBoxFlat.new()
	st.bg_color = renk
	st.set_corner_radius_all(22)
	st.border_color = kenar
	st.set_border_width_all(boy)
	return st

func temizle():
	sira += 1
	hedefler.clear()
	if is_instance_valid(ekran):
		ekran.hide()
		ekran.queue_free()
		ekran = null

func yeni(alfa = 0.13):
	temizle()
	kilit = false
	ekran = ColorRect.new()
	ekran.size = Vector2(1920,1080)
	ekran.color = Color(0.015,0.04,0.09,alfa)
	add_child(ekran)

func kutu(x,y,w,h):
	var p = Panel.new()
	p.position = Vector2(x,y)
	p.size = Vector2(w,h)
	p.add_theme_stylebox_override("panel",stil(LACI,Color("456584"),3))
	ekran.add_child(p)
	return p

func yaz(p,t,y,boy,renk = Color.WHITE,h = 0):
	var l = Label.new()
	l.text = t
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.position = Vector2(12,y)
	l.size = Vector2(p.size.x-24,h if h else boy*1.5)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size",boy)
	l.add_theme_color_override("font_color",renk)
	p.add_child(l)
	return l

func tus(p,t,x,y,w,h,renk,islem,boy = 36):
	var b = Button.new()
	b.text = t
	b.position = Vector2(x,y)
	b.size = Vector2(w,h)
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size",boy)
	b.add_theme_stylebox_override("normal",stil(renk))
	b.add_theme_stylebox_override("hover",stil(renk.lightened(0.08)))
	b.add_theme_stylebox_override("pressed",stil(renk.darkened(0.18)))
	p.add_child(b)
	b.pressed.connect(sec.bind(islem,sira))
	hedefler.append(b)
	return b

func sec(islem,no):
	if kilit or no != sira: return
	kilit = true
	islem.call()

func tahtayi_kaldir():
	if is_instance_valid(g):
		get_parent().remove_child(g)
		g.queue_free()
		g = null
		Global.oyuncu_sayisi = onceki_sayi
		get_parent().get_node("ArkaPlan").show()

func kapat():
	sakla()
	temizle()
	tahtayi_kaldir()
	get_parent().get_node("ArkaPlan/OyunIsmi").show()
	get_parent().v_box_container.show()

func _input(e):
	if ekran != null and e.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		if is_instance_valid(g): liste()
		else: kapat()

func liste():
	sakla()
	get_parent().get_node("ArkaPlan/OyunIsmi").hide()
	tahtayi_kaldir()
	get_parent().v_box_container.hide()
	yeni(0.78)
	var p = kutu(230,80,1460,920)
	yaz(p,"OYNAMAYI ÖĞREN",34,52,ALTIN)
	yaz(p,"İstediğin kadar tekrar oyna. Tamamladığın adımlar kayıtlı kalır.",120,33,Color("bed3e3"))
	for n in 4:
		var a = siradaki(n)
		var durum = "Başla" if a == 0 else ("Devam  %d/4" % (a+1) if a < 4 else "Tamamlandı  ·  Tekrar oyna")
		var x = 48 + (n%2)*693
		var y = 209 + floori(n/2.0)*278
		var b = tus(p,"",x,y,670,253,YESIL if a < 4 and a > 0 else MAVI,basla.bind(n,a%4))
		yaz(b,"%02d    %s" % [n+1,AD[n]],27,43)
		yaz(b,OZET[n],103,32,Color("d9e8fa"))
		yaz(b,durum+"   ›",174,34,MINT)
	tus(p,"Ana menü",48,783,670,102,MAVI,kapat)
	tus(p,"Baştan oyna",741,783,670,102,YESIL,basla.bind(0,0))

func basla(n,a):
	tahtayi_kaldir()
	bolum = n
	adim = a
	get_parent().get_node("ArkaPlan").hide()
	get_parent().v_box_container.hide()
	onceki_sayi = Global.oyuncu_sayisi
	Global.oyuncu_sayisi = 3
	g = load("res://node_2d.tscn").instantiate()
	g.egitim = true
	get_parent().add_child(g)
	for i in 3:
		g.oyuncular[i].isim = ["Sen","Ece","Can"][i]
		g.oyuncular[i].yapay_zeka = false
		g.oyuncular[i].para = 1700
	g.eski_bakiyeler.fill(1700)
	g.arayuzu_guncelle()
	g.zar_secim_paneli.hide()
	g._insa_butonu_kutusu.hide()
	g._bilgi_kutusu.hide()
	ders()

func cerceve(ipucu):
	yeni()
	ders_sonucu = false
	var ust = kutu(303,8,1314,96)
	yaz(ust,"%02d     %s      /      %d / %d" % [bolum+1,AD[bolum],adim+1,SAYI[bolum]],12,40,MINT)
	tus(ekran,"‹  Bölümler",16,8,268,96,LACI,liste,34)
	tus(ekran,"Atla  ›",1636,8,268,96,LACI,atla,34)
	var alt = kutu(104,970,1712,102)
	ipucu_yazisi = yaz(alt,ipucu,0,35,Color.WHITE,102)

func atla():
	if adim == 3: liste()
	else: basla(bolum,adim+1)

func yanlari_gizle():
	g.get_node("Arayuz/OyuncuPaneli").hide()
	g._gosterge.get_parent().hide()
	g.get_node("SansDestesi").hide()

func kart(baslik,metin,notum,secimler):
	var p = kutu(0,0,1208,552)
	p.position = (ekran.size - p.size) / 2.0
	yanlari_gizle()
	g.zar_paneli.hide()
	g._takas_parilti_guncelle([])
	yaz(p,baslik,39,50,ALTIN)
	yaz(p,metin,135,36,Color.WHITE,117)
	yaz(p,notum,283,36,MINT,68)
	var w = (p.size.x - 80 - (secimler.size()-1)*20)/secimler.size()
	for i in secimler.size():
		tus(p,secimler[i][0],40+i*(w+20),394,w,112,YESIL if i == 0 and not (bolum == 3 and adim == 1 and not ders_sonucu) else MAVI,secimler[i][1])

func sonuc(baslik,metin,notum):
	kayit.set_value("bolum"+str(bolum),str(adim),true)
	var kaydedildi = sakla()
	var bitti = bolum == SAYI.size()-1 and adim == SAYI[bolum]-1
	for n in 4:
		if siradaki(n) < SAYI[n]: bitti = false
	var bilgi = "Dört bölümü de tamamladın. Bölümlerden tekrar oynayabilirsin." if bitti else "İlerlemen kaydedildi. İstersen aynı kararı tekrar deneyebilirsin."
	cerceve(bilgi if kaydedildi else "İlerleme yalnızca bu oturumda saklanabildi.")
	ders_sonucu = true
	hedefler[1].hide()
	var son = adim == 3
	var devam = "Bölümler" if son and bolum == 3 else ("Sonraki bölüm" if son else "Devam et")
	var ileri = liste if son and bolum == 3 else basla.bind(bolum+int(son),(adim+1)%4)
	if son and siradaki(bolum) < 4:
		devam = "Eksikleri bitir"
		ileri = basla.bind(bolum,siradaki(bolum))
	kart(baslik,metin,notum,[[devam,ileri],["Tekrar dene",basla.bind(bolum,adim)]])

# Vurgular gerçek kontrollerin yerini kullanır. Eğitim dışındaki dokunuşları perde tutar.
func odak(dugme,islem,vurgula = true):
	var r = dugme.get_global_rect().grow(4)
	if r.size.y < 96:
		r = r.grow_individual(0,(96-r.size.y)/2,0,(96-r.size.y)/2)
	var b = tus(ekran,"",r.position.x,r.position.y,r.size.x,r.size.y,Color.TRANSPARENT,islem)
	for hal in ["normal","hover","pressed"]:
		b.add_theme_stylebox_override(hal,stil(Color("ffda6510"),ALTIN,6))
	if not vurgula:
		b.add_theme_stylebox_override("normal",stil(Color.TRANSPARENT))
		b.add_theme_stylebox_override("hover",stil(Color("ffffff15")))
		return
	var tw = b.create_tween().set_loops()
	tw.tween_property(b,"modulate:a",0.5,0.72)
	tw.tween_property(b,"modulate:a",1.0,0.72)

func bekle():
	var no = sira
	for i in 6: await get_tree().process_frame
	return no == sira

func mulk(s,i,kat=0,h=70,n=0):
	g.mülkiyet_durumu[s] = {"sahip":i,"seviye":kat,"halk":h,"politika":n}
	g._evleri_yeniden_ciz()
	g.arayuzu_guncelle()

func konum(i,s):
	g.oyuncular[i].konum = g.harita_sirasi.find(s)
	g._piyonu_yerlestir(i)
	g.piyonlarin_konumlarini_duzenle()

func ders():
	match bolum:
		0: ilk()
		1: ekonomi()
		2: yonetim()
		3: dunya()

func ilk():
	match adim:
		0:
			cerceve("Yeşil düğmeyle ücretsiz zar at. Eğitimde zarlar önceden belirlenir.")
			g._zar_panelini_goster()
			if await bekle(): odak(g.normal_zar_butonu,zar)
		1:
			cerceve("Tapuda fiyatı ve kalan paranı kontrol et. Avustralya’yı satın al.")
			konum(0,"Avustralya")
			g.tapu_kartini_goster("Avustralya")
			g.karar_timer.stop()
			g.sayac_etiketi.text = "∞"
			odak(g.satin_al_butonu,satin_al.bind("Avustralya"))
			odak(g.pas_gec_butonu,uyar.bind("İhale açarsan rakiplerin de teklif verebilir. İlk tapunu doğrudan almayı dene."),false)
		2,3:
			var al = adim == 3
			mulk("Avustralya",0)
			mulk("Yunanistan",1)
			g.oyuncular[0].para -= g.sehirler.Avustralya.fiyat
			if al:
				g.oyuncular[0].para -= g._kira_hesapla("Yunanistan")
			g.eski_bakiyeler[0] = g.oyuncular[0].para
			g.aktif_oyuncu_indeksi = int(al)
			konum(int(al),"Avustralya" if al else "Yunanistan")
			g.arayuzu_guncelle()
			kira(al,false)

func uyar(t):
	kilit = false
	ipucu_yazisi.text = t

func zar():
	g.zar_secim_paneli.hide()
	cerceve("Zar 2 geldi. Araban başlangıçtan iki kare ilerliyor.")
	kilit = true
	await g._hareketi_oynat(2,0,false)
	g.karar_timer.stop()
	g.tapu_karti.hide()
	sonuc("Avustralya’ya geldin","Ücretsiz zarla iki kare ilerledin.\nBoş bir ülkeye gelirsen tapusu açılır.","Sonraki adımda ilk mülkünü al.")

func satin_al(s):
	var kira1 = g._kira_hesapla(s)
	g._satin_al(s)
	if bolum == 0:
		sonuc("İlk tapun hazır","Avustralya artık senin. Rakibin buraya gelirse\n%d $ kira alırsın." % g._kira_hesapla(s),"Bakiye    1700 → %d $" % g.oyuncular[0].para)
	else:
		sonuc("Tekel kurdun","Kanada ve Rusya aynı renk grubunda.\nBoş arsanın kirası iki katına çıktı.","Rusya kirası    %d → %d $" % [kira1,g._kira_hesapla(s)])

func kira(al,kalkan):
	cerceve("Kalkan tek kullanımlık. Şimdi kullan veya sonraki kiraya sakla." if kalkan else ("Ece senin ülkene geldi. Onun ödemesini onayla ve kendi bakiyeni izle." if al else "Rakibin ülkesine geldin. Tutarı kontrol edip kirayı öde."))
	g._kareye_vardi()
	if al:
		g.bildirim_yazisi.text = "[center]\n[b][color=gold]KİRA GELİRİ[/color][/b]\n\nEce, Avustralya’ya geldi.\n\n[b]Alacağın kira    %d $[/b]\n\nOnaylayınca para Ece’den sana geçer.[/center]" % g.bekleyen_kira.miktar
	g.bildirim_paneli.scale = Vector2(1.38,1.38)
	# Büyütülen ödeme penceresi ile sol sütun arasında boşluk bırak.
	var sol = g.get_node("Arayuz/OyuncuPaneli")
	var tur = g._gosterge.get_parent()
	sol.position.x -= 24
	tur.position.x = sol.position.x
	odak(g.tamam_butonu,kira_bitir.bind(false))
	if kalkan: odak(g._kalkan_butonu,kira_bitir.bind(true))

func kira_bitir(koru):
	var once = g.oyuncular[0].para
	var bedel = g.bekleyen_kira.miktar
	if koru: g._kalkan_kullan()
	else: g._tamam()
	var sonra = g.oyuncular[0].para
	var metin = "Ödediğin %d $ Ece’ye geçti." % bedel
	if bolum == 3:
		metin = "%d $ cebinde kaldı. Kalkan kullanıldı." % bedel if koru else "Kirayı ödedin. Kalkanı daha pahalı bir kira için sakladın."
	elif adim == 3:
		metin = "Ece’den %d $ aldın. Kira tahsilatı\nülkenin refahını da etkiler." % bedel
	sonuc("Kira Kalkanı" if bolum == 3 else ("Kira geliri" if sonra > once else "Kira gideri"),metin,"Bakiye    %d → %d $" % [once,sonra])

func ekonomi():
	mulk("Kanada",0)
	if adim == 0:
		cerceve("Kanada sende. Aynı renkteki Rusya’yı alarak grubu tamamla.")
		konum(0,"Rusya")
		g.tapu_kartini_goster("Rusya")
		g.karar_timer.stop()
		g.sayac_etiketi.text = "∞"
		odak(g.satin_al_butonu,satin_al.bind("Rusya"))
		odak(g.pas_gec_butonu,uyar.bind("İhalede Rusya’yı kaybedebilirsin. Tekeli garantilemek için satın al."),false)
		return
	mulk("Rusya",0)
	match adim:
		1:
			cerceve("Grubun tamamı sende. Zar atmadan önce İNŞAAT düğmesini aç.")
			g._zar_panelini_goster()
			if await bekle(): odak(g._insa_butonu,insa_ac)
		2:
			cerceve("Banka ihalesinde ilk teklifi Ece verdi. Bir adım artırarak onu geç.")
			g._ihale_kurulumu_yap("Ispanya",g._banka_ihale_baslangici("Ispanya"),-1)
			g.ihale_timer.stop()
			g._teklifi_artir(1)
			g.sure_yazisi.text = "Eğitim"
			var no = sira
			await get_tree().create_timer(0.55).timeout
			if no != sira: return
			odak(g.teklif_butonu,ihale)
			odak(g.pas_butonu,uyar.bind("Çekilirsen Ece kazanır. Bu denemede yeşil düğmeyle teklif ver."),false)
		3:
			mulk("Ispanya",1)
			yanlari_gizle()
			g._takas = {"kimden":1,"kime":0,"ver":["Ispanya"],"ver_para":100,"al":["Kanada"],"al_para":0}
			g._takas_gelen_panelini_goster()
			g._takas_gelen_sayac.text = "Eğitim   ·   Süre sınırı yok"
			cerceve("100 $ almak için tekelini bozar mısın? İki seçenek de denenebilir.")
			if await bekle():
				for b in g._takas_gelen_paneli.find_children("*","Button",true,false):
					odak(b,takas.bind(b.text == "KABUL ET"))

func insa_ac():
	yanlari_gizle()
	g._on_insa_butonu_basildi()
	cerceve("İki ülke de boş. Bedeli ve kira artışını karşılaştır, birini seç.")
	if await bekle():
		var aday = g._insa_secenekleri(0)
		for i in aday.size():
			odak(g._insa_listesi.get_child(i),insa.bind(aday[i]))

func insa(s):
	var kira1 = g._kira_hesapla(s)
	g._insa(s)
	g._insa_paneli.hide()
	sonuc("İlk katın hazır","%s için %d $ harcadın.\nSıradaki katı grubun en az katlı ülkesine çık." % [g._gorunen_ad(s),1700-g.oyuncular[0].para],"Kira    %d → %d $" % [kira1,g._kira_hesapla(s)])

func ihale():
	g._teklifi_artir(0)
	g._ihale_sonuclandir()
	g.ihale_paneli.hide()
	sonuc("İhale senin","Başka teklif gelmedi. İspanya’yı liste fiyatının\n%d $ altına aldın." % (g.sehirler.Ispanya.fiyat-1700+g.oyuncular[0].para),"Bakiye    1700 → %d $" % g.oyuncular[0].para)

func takas(kabul):
	if kabul: g._takasi_uygula(g._takas)
	g._takas_gelen_paneli.hide()
	sonuc("Takas tamamlandı" if kabul else "Tekeli korudun","İspanya’yı ve 100 $ aldın. Kanada’yı verince\nRusya’daki tekel bonusunu kaybettin." if kabul else "Kanada ve Rusya sende kaldı.\nİnşaat yapmaya devam edebilirsin.","Rusya kirası    %d $     ·     Bakiye    %d $" % [g._kira_hesapla("Rusya"),g.oyuncular[0].para])

func yonetim():
	if adim in [1,3]:
		yanlari_gizle()
	mulk("Kanada",0,0,[42,42,26,16][adim],0 if adim < 2 else 2)
	match adim:
		0:
			cerceve("Kanada’nın refahını görmek için zar atmadan önce HALK düğmesine dokun.")
			g._zar_panelini_goster()
			if await bekle(): odak(g._halk_butonu,halk_ac)
		1:
			g._on_halk_butonu_basildi()
			politika()
		2:
			cerceve("Kira geliri artarken refah düşebilir. Tahsilatın etkisini gör.")
			kart("Ağır verginin bedeli","Kanada’da refah 26. Kira alınca 10 puan düşecek.\n25’in altında kira %25 azalır.","Şimdiki kira    %d $" % g._kira_hesapla("Kanada"),[["Kirayı tahsil et",tahsil]])
		3:
			g._on_halk_butonu_basildi()
			cerceve("Refah sıfıra düşerse ayaklanma çıkabilir. Kanada’ya yatırım yap.")
			if await bekle(): odak(g._halk_listesi.get_child(0).get_child(0).get_child(2),yatir)

func halk_ac():
	yanlari_gizle()
	g._on_halk_butonu_basildi()
	cerceve("42/100 refahı gösterir. Yönetim türlerini görmek için Dengeli’ye dokun.")
	if await bekle(): odak(g._halk_listesi.get_child(0).get_child(0).get_child(1),karsilastir)

func karsilastir():
	g._halk_paneli.hide()
	sonuc("Gelir ve refah","Sosyal devlet refah kaybını yavaşlatır.\nAğır vergi kirayı ve refah kaybını artırır.","Dengeli yönetim standart değerleri kullanır.")

func politika(n = -1):
	# Tam ekran kapsayıcıyı merkezden ölçekle. Vurgular son ölçüleri kullanır.
	g._halk_paneli.pivot_offset = ekran.size / 2.0
	g._halk_paneli.scale = Vector2(0.92,0.92)
	g._yonetim_ac("Kanada")
	if n >= 0: g._yonetim_incele("Kanada",n)
	cerceve("Üç sütunu karşılaştır. Bu alıştırmada Ağır vergi’yi seç." if n != 2 else "Kira artışına ve refah kaybına bak. Onaylayınca yönetim 3 tur kilitlenir.")
	if await bekle():
		var tablo = g._halk_listesi.get_child(0)
		for i in 3:
			odak(tablo.get_child(i+1),politika.bind([1,0,2][i]),n != 2 and i == 2)
		if n == 2: odak(g._rehber.alt.get_child(1),vergi)

func vergi():
	g._politika_uygula("Kanada",2)
	g._halk_paneli.hide()
	var t = g._yonetim_tahmini("Kanada",2)
	sonuc("Ağır vergi yürürlükte","Bir kira alırsan refah 42’den %d’ye düşer.\nTur sonunda %d olur. Yönetim 3 tur kilitli." % [t.tahsilat,t.son],"Kira    15 → %d $" % t.net)

func tahsil():
	konum(1,"Kanada")
	g.aktif_oyuncu_indeksi = 1
	g._kareye_vardi()
	g._tamam()
	sonuc("Kira gelirin düştü","Refah 25’in altına indi. Vergi yüksek olsa da\nbir sonraki kiran %d $ olacak." % g._kira_hesapla("Kanada"),"Refah    26 → %d" % g._halk("Kanada"))

func yatir():
	g._halk_yatirim("Kanada")
	g._halk_paneli.hide()
	sonuc("Refah yeniden 25’in üstünde","%d $ yatırdın. Kira kesintisi kalktı.\nAynı ülkeye turda bir kez yatırım yapabilirsin." % (1700-g.oyuncular[0].para),"Refah    16 → %d     ·     Kira    %d $" % [g._halk("Kanada"),g._kira_hesapla("Kanada")])

func dunya():
	mulk("Turkiye",0)
	match adim:
		0:
			g.tur_sayaci = 5
			g._gostergeyi_guncelle()
			g._oturum_ac(1,15.0)
			g.konsey.durum.text = "Eğitim   ·   Diğer iki oy eşit. Kararı sen belirle."
			cerceve("Para mı, refah mı? Oyunu ver. Eşitlik olursa karar çıkmaz.")
			for i in 2: odak(g.konsey.tuslar[i],oy.bind(i))
		1:
			g._haber_uygula(0)
			cerceve("Tahtadaki yüzde etiketlerine bak. Turizm haberi iki tur sürer.")
			kart("Akdeniz’de turizm patlaması","Türkiye’nin kirası haberden önce 80 $ idi.\n%20 artınca yeni kira kaç dolar olur?","Türkiye   ·   Yunanistan   ·   Mısır",[["100 $",uyar.bind("Artış 20 dolar değil, 80 doların %20’si. Yeniden dene.")],["96 $",haber]])
		2:
			g.tur_sayaci = 9
			g._gostergeyi_guncelle()
			cerceve("Kira çarpanının nasıl değiştiğine bak. Bu örnekte enflasyon normal düzeyde.")
			kart("Enflasyon geliyor","Turizm haberi sona erdi. Türkiye’nin kirası 80 $.\nEnflasyon tüm tahtadaki kiraları artırır.","Şu an    ×1,00",[["Sonraki tura geç",enflasyon]])
		3:
			mulk("ABD",1,1)
			g._ele_kart_ekle(0,"kira_kalkani")
			konum(0,"ABD")
			kira(false,true)

func oy(i):
	g._oy_ver(i)
	g._sonucu_goster(2-i,1+i)
	g._konseyi_kapat()
	sonuc("Konsey kararı   ·   2–1","Yerel bütçe kazandı. Sahip olduğun her ülke\nsana 10 $ kazandırdı." if i == 0 else "Halk festivali kazandı. Bütün ülkelerde\nrefah 10 puan yükseldi.","Bakiye    %d $     ·     Türkiye refahı    %d" % [g.oyuncular[0].para,g._halk("Turkiye")])

func haber():
	sonuc("Doğru hesap","80 $’ın %20’si 16 $. Haber bitince\nbu geçici artış da sona erer.","Türkiye kirası    80 → %d $" % g._kira_hesapla("Turkiye"))

func enflasyon():
	g._tur_tamamlandi()
	sonuc("Bütün kiralar arttı","Haber sadece belirli ülkeleri etkiler.\nEnflasyon artışı kalıcıdır.","Çarpan    ×%s     ·     Türkiye    %d $" % [g._carpan_yazisi(),g._kira_hesapla("Turkiye")])

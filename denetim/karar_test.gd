extends SceneTree

# Godot --headless --path . --script denetim/karar_test.gd
var g

func _initialize():
	call_deferred("run")

func hazirla(mod: String):
	root.get_node("Ag").oyun_ayarlari["mod"] = mod
	g = load("res://node_2d.tscn").instantiate()
	root.add_child(g)
	g._bilgi_kutusu.hide()
	g.zar_secim_paneli.hide()

func run():
	root.get_node("Global").oyuncu_sayisi = 4
	for mod in ["turkiye", "dunya"]:
		hazirla(mod)
		await kartlar()
		await insaat()
		g.free()
		print(mod, " CARDS AND CONSTRUCTION PASS")
	hazirla("dunya")
	await buyuk_teklif()
	g.free()
	hazirla("dunya")
	takas()
	g.free()
	hazirla("dunya")
	tapu_ve_ihale()
	print("TRADE, PURCHASE AND AUCTION PASS")
	quit()

func kartlar():
	var o = g.oyuncular[0]
	o.para = 1700
	g.oyuncular[1].para = 35
	g.oyuncular[2].para = 0
	g.oyuncular[3].para = 200
	for kart in ["dogum_gunu", "borc_senedi"]:
		var secim = g._kart_secenekleri(kart)
		assert("+35 " in secim[0].yazi and "1735 " in secim[0].yazi)
		assert("+0 " in secim[1].yazi and "1700 " in secim[1].yazi)
		assert(("+100 " if kart == "dogum_gunu" else "+150 ") in secim[2].yazi)
	assert("1785 " in g._kart_ek_bilgisi("dugun", []))
	assert(g._para_aktar(1, 0, 100) == 35 and o.para == 1735)
	o.para = 25
	assert("25 → -75" in g._kart_ek_bilgisi("trafik_cezasi", []))
	assert("325 " in g._kart_ek_bilgisi("piyango", []) and "-5 " in g._kart_ek_bilgisi("piyango", []))
	g.sans_karti_paneli.show()
	for i in range(1, 4):
		g.oyuncular[i].isim = "W".repeat(14)
	for kart in g.KART_BILGILERI:
		if kart == "komsu_pazarligi":
			var i = 0
			for s in g.sehirler:
				g.mülkiyet_durumu[s] = {"sahip": 1 + i % 3, "seviye": 0}
				i += 1
		var secimler = g._kart_secenekleri(kart)
		g._bekleyen_secimli = not secimler.is_empty()
		g._kart_panelini_doldur(kart, secimler)
		for _f in 6: await process_frame
		var boy = g._kart_kutu.size
		assert(boy.x <= 1920 and boy.y <= 1080, kart + " " + str(boy))
		g.mülkiyet_durumu.clear()
	g.sans_karti_paneli.hide()
	g._bekleyen_secimli = false

func insaat():
	for s in g.sehirler:
		g.mülkiyet_durumu[s] = {"sahip": 0, "seviye": 0, "halk": 42, "politika": 2}
	var o = g.oyuncular[0]
	o.para = 0
	g._on_insa_butonu_basildi()
	for _f in 5: await process_frame
	var liste = g._insa_listesi
	assert(liste.get_child_count() == g.sehirler.size() and liste.get_child(0).disabled)
	assert(liste.size.y > liste.get_parent().size.y and g._insa_paneli.get_child(0).size.y <= 1080)
	var s = "Kanada" if g._halk_acik() else g._insa_secenekleri(0)[0]
	o.para = 1700
	g._insa_arayuzunu_yenile()
	var satir = liste.get_child(g._insa_secenekleri(0).find(s))
	var tahmin = satir.text
	assert(not satir.disabled and ("refah" in tahmin) == g._halk_acik())
	g._takas_suruklendi = true
	satir.pressed.emit()
	assert(o.para == 1700)
	g._takas_suruklendi = false
	satir.pressed.emit()
	assert(g.mülkiyet_durumu[s].seviye == 1 and str(o.para) in tahmin)
	var kira = g._kira_hesapla(s)
	assert("→ %d %s" % [kira, g.pb] in tahmin)
	if g._halk_acik():
		g._kira_halk_etkisi(s, 0, kira)
		assert("42 → 22" in tahmin and g._halk(s) == 22)
		g.mülkiyet_durumu[s].anlasma = true
		var yeni = g._kira_hesapla(s, 2)
		assert("→ %d %s" % [yeni - g._kira_halk_payi(s, yeni), g.pb] in g._kat_getirisi(s))

func takas():
	g.mülkiyet_durumu = {"Rusya": {"sahip": 0, "seviye": 0}, "Kanada": {"sahip": 0, "seviye": 0}, "ABD": {"sahip": 1, "seviye": 0}}
	g.oyuncular[0].para = 1700
	g.oyuncular[1].para = 1400
	var t = {"kimden": 1, "kime": 0, "ver": ["ABD"], "ver_para": 10, "al": ["Kanada"], "al_para": 100}
	var veren = g._takas_sonucu(1, 0, t.ver, t.al, 90)
	assert("1400 → 1490" in veren and "1 → 0" in veren)
	g._takas = t
	g._takas_gelen_panelini_goster()
	assert("1700 → 1610" in g._takas_gelen_yazi.text and "1 → 0" in g._takas_gelen_yazi.text)
	assert(g._tekel_sayisi(g._sehirleri(0)) == 1)
	g._takasi_uygula(t)
	assert(g.oyuncular[0].para == 1610 and g.oyuncular[1].para == 1490)
	assert(g._tekel_sayisi(g._sehirleri(0)) == 0)

func tapu_ve_ihale():
	g.mülkiyet_durumu["ABD"] = {"sahip": 0, "seviye": 0}
	var o = g.oyuncular[0]
	o.konum = g.harita_sirasi.find("Turkiye")
	o.para = 300
	g.tapu_kartini_goster("Turkiye")
	assert(g.satin_al_butonu.disabled and "50 $ eksik" in g.satin_al_butonu.text)
	assert("160 $" in g._tapu_tablo.text and "262 $" in g._tapu_tablo.text)
	o.kartlar.append("ihale_karti")
	g._pas_gec()
	g.ihale_timer.stop()
	assert("240 $" in g.teklif_butonu.text and "190 $" in g.ihale_durum_yazisi.text)
	g._teklifi_artir(1)
	assert("280 $" in g.teklif_butonu.text and "300 → 80" in g.ihale_durum_yazisi.text)
	o.para = 250
	g._ihale_butonlarini_ayarla()
	assert(g.teklif_butonu.disabled and "30 $ eksik" in g.ihale_durum_yazisi.text)
	o.para = 300
	g._teklifi_artir(0)
	assert(g.teklif_butonu.disabled and "ihale_karti" in o.kartlar)
	g._ihale_sonuclandir()
	assert(o.para == 80 and not "ihale_karti" in o.kartlar)
	assert(g._kira_hesapla("Turkiye") == 160 and g._kira_hesapla("Turkiye", 1) == 262)

func buyuk_teklif():
	for i in range(1,4):
		g.oyuncular[i].isim = "W".repeat(14)
		g.oyuncular[i].hapiste_mi = i > 1
	var i = 0
	for s in g.sehirler:
		g.mülkiyet_durumu[s] = {"sahip": i % 2, "seviye": 4, "anlasma": true}
		i += 1
	g._on_takas_butonu_basildi()
	g._takas_secim = {"ver": g._sehirleri(0), "al": g._sehirleri(1), "ver_para": 100, "al_para": 300}
	g._takas_panelini_yenile()
	for _f in 8: await process_frame
	print("EDITOR ",g._takas_paneli.get_child(0).size)
	g._takas_paneli.hide()
	g._takas = g._takas_secim.duplicate(true)
	g._takas["kimden"] = 0
	g._takas["kime"] = 1
	g._takas_gelen_panelini_goster()
	for _f in 8: await process_frame
	print("OFFER ",g._takas_gelen_paneli.get_child(0).size)
	assert(g._takas_gelen_paneli.get_child(0).size.y <= 1080 and g._takas_paneli.get_child(0).size.x <= 1920)

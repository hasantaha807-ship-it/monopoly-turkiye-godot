extends SceneTree
func _initialize(): call_deferred("run")
func run():
	root.get_node("Global").oyuncu_sayisi = 4
	for mod in ["turkiye", "dunya"]:
		root.get_node("Ag").oyun_ayarlari.mod = mod
		var g = load("res://node_2d.tscn").instantiate()
		root.add_child(g)
		var o = g.oyuncular[0]
		o.isim = "Deneme"
		var a = g.harita_sirasi[1]
		var b = g.harita_sirasi[2]
		o.konum = 0
		o.para = g.sehirler[a].fiyat
		assert(g._bot_alir_mi(0,a))
		g.mülkiyet_durumu[b] = {"sahip":1,"seviye":3}
		assert(not g._bot_alir_mi(0,a))
		var risk = g._bot_kira_riski(0)
		g.oyuncular[1].hapiste_mi = true
		assert(g._bot_kira_riski(0) < risk)
		g.oyuncular[1].hapiste_mi = false
		g.mülkiyet_durumu[a] = {"sahip":0,"seviye":0}
		var paket = {"kimden":1,"ver":[b],"al":[a]}
		assert(g._bot_sehir_degeri(0,b,paket) == g._mulk_degeri(b))
		assert(g._bot_ihale_yedegi(0,true) >= risk)
		g.mülkiyet_durumu.clear()
		var grup = g._grup_sehirleri(a)
		for yer in grup:
			g.mülkiyet_durumu[yer] = {"sahip":0,"seviye":0}
		grup.sort_custom(func(x,y): return g._insa_bedeli(x) < g._insa_bedeli(y))
		o.para = 200 + g._insa_bedeli(grup[0])
		assert(g._bot_insaat_sec(0) == grup[0])
		o.para -= 1
		assert(g._bot_insaat_sec(0) == "")
		g.mülkiyet_durumu.clear()
		g.mülkiyet_durumu[b] = {"sahip":1,"seviye":3}
		var riskler = []
		for ad in ["Kumarbaz Kemal","Emlakçı Ekrem","Temkinli Tülay"]:
			o.isim = ad
			riskler.append(g._bot_kira_riski(0))
		assert(riskler[0] < riskler[1] and riskler[1] < riskler[2])
		if mod == "dunya":
			g.konu = 1
			o.para = 800
			g.mülkiyet_durumu[a] = {"sahip":0,"seviye":0,"halk":42}
			assert(g._bot_oyu(0) == 1)
			o.isim = "Kumarbaz Kemal"
			assert(g._bot_oyu(0) == 0)
			g.mülkiyet_durumu[a].halk = 1
			assert(g._bot_oyu(0) == 1)
		g.mülkiyet_durumu.clear()
		for yer in grup:
			g.mülkiyet_durumu[yer] = {"sahip":0,"seviye":2}
		var diger = g.sehirler.keys().filter(func(y): return not y in grup)
		diger.sort_custom(func(x,y): return g.sehirler[x].fiyat < g.sehirler[y].fiyat)
		g.mülkiyet_durumu[diger[0]] = {"sahip":0,"seviye":0}
		o.para = -20
		var sat = g.satilabilir_mulkleri_getir(0)
		assert(g._bot_satis_sec(0,sat) == diger[0])
		sat.reverse()
		assert(g._bot_satis_sec(0,sat) == diger[0])
		o.para = -9999
		assert(g._bot_satis_sec(0,sat) in g._sehirleri(0))
		g.mülkiyet_durumu.clear()
		for yer in grup:
			g.mülkiyet_durumu[yer] = {"sahip":1,"seviye":0}
		o.para = 1500
		var toplu = {"kimden":1,"ver":grup,"al":[],"ver_para":0,"al_para":100}
		assert(g._bot_sehir_degeri(0,a,toplu) > g._mulk_degeri(a))
		assert(g._bot_takas_karari(0,toplu))
		toplu.al_para = 1500
		assert(not g._bot_takas_karari(0,toplu))
		for yer in grup: g.mülkiyet_durumu[yer].sahip = 0
		var ters = {"kimden":1,"ver":[],"al":grup,"ver_para":100,"al_para":0}
		assert(not g._bot_takas_karari(0,ters))
		# Ekstra zar hesabını olası bütün çiftler üzerinden bağımsız doğrula.
		for pos in g.harita_sirasi.size():
			o.konum = pos
			var toplam = 0
			for ilk in range(1,7):
				for ek in range(1,4):
					toplam += g._bot_inis_kirasi(0,ilk) - g._bot_inis_kirasi(0,ilk+ek)
					if pos+ilk < g.harita_sirasi.size() and pos+ilk+ek >= g.harita_sirasi.size():
						toplam += g.tur_maasi
			assert(is_equal_approx(g._bot_ekstra_farki(0),toplam / 18.0))
		g.mülkiyet_durumu[a].sahip = 1
		var teklif = {"kimden":0,"ver":[],"al":[a],"ver_para":0,"al_para":0}
		g.oyuncular[1].isim = "Kumarbaz Kemal"
		g.oyuncular[1].para = 1500
		o.isim = "Standart"
		teklif.ver_para = g._bot_tekel_bedeli(0,a)
		assert(not g._bot_takas_karari(1,teklif))
		g._bot_takas_redleri["0:"+a] = 1
		teklif.ver_para = g._bot_tekel_bedeli(0,a)
		assert(g._bot_takas_karari(1,teklif))
		for yer in grup: g.mülkiyet_durumu[yer].sahip = 1
		g.ihale_verileri = {"sehir":a,"satici":1,"cekilenler":[]}
		var normal = g._bot_ihale_siniri(0)
		g.ihale_verileri.satici = 2
		assert(g._bot_ihale_siniri(0) > normal)
		g.ihale_verileri.cekilenler = [1]
		assert(g._bot_ihale_siniri(0) == normal)
		o.isim = "Temkinli Tülay"
		var tek = g._bot_ihale_siniri(0)
		for yer in grup:
			if yer != a: g.mülkiyet_durumu[yer].sahip = 0
		assert(g._bot_ihale_siniri(0) > tek)
		assert(g._bot_ihale_yedegi(0,false) >= 250)
		o.isim = "Emlakçı Ekrem"
		assert(g._bot_ihale_yedegi(0,false) >= 150)
		# Taban bedeli borcu kapatacak mülkü seç, teklif sırasına bağlı kalma.
		g.mülkiyet_durumu.clear()
		for yer in [a,b]:
			g.mülkiyet_durumu[yer] = {"sahip":0,"seviye":0}
		o.para = -100
		var secenekler = [{"sehir_adi":a,"satis_bedeli":30},{"sehir_adi":b,"satis_bedeli":100}]
		assert(g._bot_satis_sec(0,secenekler) == b)
		g.free()
		print("BOT PASS ",mod)
	quit()

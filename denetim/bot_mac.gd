extends SceneTree

# Aynı zar dizileri, her kişilik her koltukta bir kez. İhale için taban bedeli.
var g
var rng = RandomNumberGenerator.new()
var adlar = ["Standart", "Emlakçı Ekrem", "Temkinli Tülay", "Kumarbaz Kemal"]
var stats
var yeni
var seri = 350000
func _initialize(): call_deferred("run")

func run():
	if not OS.get_cmdline_user_args().is_empty(): seri = int(OS.get_cmdline_user_args()[0])
	root.get_node("Global").oyuncu_sayisi = 4
	for mod in ["turkiye","dunya"]:
		root.get_node("Ag").oyun_ayarlari.mod = mod
		g = load("res://node_2d.tscn").instantiate()
		root.add_child(g)
		g.set_process(false)
		for test in [false,true]:
			yeni = test
			stats = {"galibiyet":[0,0,0,0],"limit":0,"tur":0,"satis":0,"tekel_kaybi":0,"sonuncu":0,"donus":0}
			for id in 50:
				for kaydir in 4:
					oyna(id,kaydir)
			print("RESULT ",mod," ",yeni," ",stats)
		g.free()
	quit()

func plan(i):
	var o = g.oyuncular[i]
	var k = g._kisilik(i)
	if g._halk_acik():
		for s in g._sehirleri(i):
			var d = g.mülkiyet_durumu[s]
			var n = g._bot_politika_tercihi(s,o.para,k.halk_esik)
			if d.politika != n:
				d.politika = n
				d.kilit_tur = g.tur_sayaci + 3
			var bedel = g._yatirim_bedeli(s)
			if (d.halk < k.halk_esik or (n == 2 and d.halk < 65)) and o.para >= bedel + g._bot_yatirim_yedegi(s,int(k.insa_yedek * 0.5)):
				o.para -= bedel
				d.halk = mini(100,d.halk + g._yatirim_artisi(s))
	for kat in k.insa_kat:
		var hedef = ""
		if yeni:
			hedef = g._bot_insaat_sec(i)
		else:
			for s in g._insa_secenekleri(i):
				if hedef == "" or g.sehirler[s].fiyat > g.sehirler[hedef].fiyat: hedef = s
			if hedef != "" and o.para < g._insa_bedeli(hedef) + k.insa_yedek: break
		if hedef == "": break
		o.para -= g._insa_bedeli(hedef)
		g.mülkiyet_durumu[hedef].seviye += 1

func oyna(id,kaydir):
	rng.seed = seri + id
	var own = g.mülkiyet_durumu
	own.clear()
	var aktif = [0,1,2,3]
	var son = -1
	for i in 4:
		var o = g.oyuncular[i]
		o.isim = adlar[(i+kaydir)%4]
		o.para = 1700 if g._halk_acik() else 1500
		o.konum = 0
		o.aktif_mi = true
	g.enf_aralik = 10
	g.enf_oran = 0.2
	for t in 100:
		g.tur_sayaci = t
		g.enf_kademe = int(t/10.0)
		if t == 12:
			var dusuk = aktif.map(func(i):return g._servet(i)).min()
			var liste = aktif.filter(func(i): return g._servet(i)==dusuk)
			if liste.size()==1:
				son = liste[0]
				stats.sonuncu += 1
		for i in 4:
			var zar = rng.randi_range(1,6)
			if not i in aktif: continue
			g.aktif_oyuncu_indeksi = i
			var o = g.oyuncular[i]
			plan(i)
			o.konum += zar
			if o.konum >= g.harita_sirasi.size():
				o.konum -= g.harita_sirasi.size()
				o.para += g.tur_maasi
			var s = g.harita_sirasi[o.konum]
			if not g.sehirler.has(s): continue
			if not own.has(s):
				var fiyat = g.sehirler[s].fiyat
				var al = o.para >= fiyat and (o.para - fiyat >= g._kisilik(i).alim_yedek or g._grubu_tamamlar_mi(i,s))
				if yeni: al = g._bot_alir_mi(i,s)
				if al:
					o.para -= fiyat
					own[s] = {"sahip":i,"seviye":0,"politika":0,"halk":70}
			elif own[s].sahip != i:
				var d = own[s]
				var kira = g._kira_hesapla(s)
				o.para -= kira
				while o.para < 0:
					var aday = g.satilabilir_mulkleri_getir(i)
					if aday.is_empty(): break
					var sat = g._bot_satis_sec(i,aday) if yeni else aday[0].sehir_adi
					stats.satis += 1
					if g._tekel_mi(i,sat): stats.tekel_kaybi += 1
					o.para += g._satis_bedeli(sat)
					own.erase(sat)
				g.oyuncular[d.sahip].para += kira + mini(o.para,0)
				if o.para < 0:
					aktif.erase(i)
					o.aktif_mi = false
				if g._halk_acik(): d.halk += g._tahsilat_refahi(s,0)
				if aktif.size()==1:
					stats.galibiyet[(aktif[0]+kaydir)%4] += 1
					stats.tur += t+1
					if aktif[0]==son: stats.donus += 1
					return
		if g._halk_acik():
			for s in own.keys():
				own[s].halk -= g._tur_kaybi(s,(t+1)%10==0)
				if own[s].halk<=0: own.erase(s)
	stats.limit += 1
	stats.tur += 100

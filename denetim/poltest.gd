extends SceneTree
func _initialize(): call_deferred("run")
func run():
	root.get_node("Global").oyuncu_sayisi=4
	for m in ["turkiye","dunya"]:
		root.get_node("Ag").oyun_ayarlari["mod"]=m
		var g=load("res://node_2d.tscn").instantiate()
		root.add_child(g)
		if m=="turkiye":
			assert(not g._halk_acik() and g._halk_paneli==null)
			assert(not g._politika_uygun("Turkiye",1))
			g.free()
			continue
		var s="Turkiye"
		g.mülkiyet_durumu[s]={"sahip":0,"seviye":0,"halk":70}
		var d=g.mülkiyet_durumu[s]
		var tur=g.tur_sayaci
		var aralik=g.enf_aralik
		g.enf_aralik=10
		g.tur_sayaci=5
		assert(g._bot_politika_tercihi(s,400,40)==2)
		assert(g._bot_politika_tercihi(s,550,40)==0)
		d.seviye=2
		assert(g._bot_politika_tercihi(s,400,40)==0)
		d.seviye=1
		assert(g._bot_politika_tercihi(s,400,40)==2)
		g.tur_sayaci=7
		assert(g._bot_politika_tercihi(s,400,40)==0)
		d.seviye=0
		d.halk=6
		assert(g._bot_politika_tercihi(s,400,40)==1)
		assert(g._bot_yatirim_yedegi(s,100)==100)
		g.tur_sayaci=9
		assert(g._bot_yatirim_yedegi(s,100)==0)
		g.tur_sayaci=tur
		g.enf_aralik=aralik
		for n in 3:
			d.politika=n
			for h in [1,24,25,49,50,74,75,89,90,100]:
				d.halk=h
				assert(g._kira_hesapla(s)==roundi([80,68,100][n]*(0.75 if h<25 else (1.1 if h>=90 else 1.0))))
				assert(g._yatirim_bedeli(s)==(45 if h>=75 and h<90 else 50))
				assert(g._yatirim_artisi(s)==[25,35,25][n])
			g._halk_tur_sonu(false)
			assert(d.halk==[97,98,94][n])
			g._kira_halk_etkisi(s,0,100)
			assert(d.halk==[92,95,84][n])
		d.politika=0
		assert(not g._komut_gecerli("politika",[s,3],0))
		assert(not g._komut_gecerli("politika",[s,1],1))
		g._oyuncu_komutu("politika",[s,1])
		assert(g._kilit(s)==3)
		g.tur_sayaci+=2
		assert(not g._politika_uygun(s,0))
		g.tur_sayaci+=1
		assert(g._politika_uygun(s,0))
		for key in g.DUYURULAR:
			g._duyuru_sesi(key)
			var snd=g.get_child(-1)
			assert(snd.playing and snd.bus=="Efekt")
		g.free()
	print("POLICY PASS")
	quit()

extends SceneTree

var g

func _initialize():
	call_deferred("run")

func yerles():
	for i in 4:
		await process_frame

func run():
	root.get_node("Global").oyuncu_sayisi=4
	for mod in ["turkiye","dunya"]:
		root.get_node("Ag").oyun_ayarlari["mod"]=mod
		g=load("res://node_2d.tscn").instantiate()
		root.add_child(g)
		var o=g.oyuncular[0]
		var ss=g.sehirler.keys()
		var a=ss[0]
		var b=ss[1]
		var c=ss[-1]
		for i in 4:
			g.oyuncular[i].isim="W".repeat(14)
			g.oyuncular[i].kartlar=["kira_kalkani","ihale_karti"]
		g._bilgi_kutusu.hide()
		g.mülkiyet_durumu={a:{"sahip":0,"seviye":0},b:{"sahip":0,"seviye":0},c:{"sahip":1,"seviye":3}}
		for s in g._grup_sehirleri(c):
			g.mülkiyet_durumu[s]={"sahip":1,"seviye":4,"halk":17,"anlasma":true}
		g.arayuzu_guncelle()
		g._zar_panelini_goster()
		await yerles()
		assert(g.bakiye_etiketi.get_content_height() <= 230)
		assert(not g._tepki_butonu.get_global_rect().intersects(g._insa_butonu.get_global_rect()))
		g.duraklatma_ekrani.show()
		await yerles()
		var ayar = g.duraklatma_ekrani.get_node("Panel").get_global_rect()
		assert(ayar.get_center().distance_to(Vector2(960,540)) < 2)
		g.duraklatma_ekrani.hide()
		g._on_insa_butonu_basildi()
		assert(not g._tepki_butonu.visible)
		g._insa_paneli.hide()
		assert(g._tepki_butonu.visible)
		o.konum=g.harita_sirasi.find(c)
		g.enf_kademe=3
		g.oyuncular[1].hapiste_mi=true
		for el in [[], ["kira_kalkani"]]:
			o.kartlar=el
			g._kareye_vardi()
			await yerles()
			assert(g.bildirim_paneli.visible)
			assert(g.bildirim_yazisi.get_content_height() <= 286)
			assert(not g.bildirim_paneli.get_global_rect().intersects(g._gosterge.get_parent().get_global_rect()))
			g.bildirim_paneli.hide()
		g._ihale_kurulumu_yap(c,420,-1)
		g.ihale_timer.stop()
		g._teklifi_artir(0)
		g._ihale_sonuclandir()
		assert(not g.sure_yazisi.visible)
		g.free()
		print("PASS ",mod)
	quit()

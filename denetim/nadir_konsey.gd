extends SceneTree

# Olağan maç örnekleminden ayrı çalışır. Gerçek botlar oy verir.
func _initialize(): call_deferred("run")

func run():
	root.get_node("Global").oyuncu_sayisi = 4
	root.get_node("Ag").oyun_ayarlari.mod = "dunya"
	for konu in [8, 11]:
		for sol in [1, 2, 3]:
			var g = load("res://node_2d.tscn").instantiate()
			root.add_child(g)
			assert(konu not in g._uygun_konular())
			var ulkeler = g.sehirler.keys()
			for i in 4:
				g.oyuncular[i].yapay_zeka = true
				g.oyuncular[i].hain = konu == 8 and i < sol
				g.mülkiyet_durumu[ulkeler[i]] = {"sahip":i,"halk":60,"seviye":0,"anlasma":konu == 11 and i < sol}
			assert(konu in g._uygun_konular())
			g._komut("konsey", [konu,15.0])
			assert(g.oylar.values().count(0) == sol)
			for kare in 180:
				if g.sonuc_var: break
				await process_frame
			assert(g.sonuc_var)
			for i in 4:
				if konu == 8:
					assert(g.oyuncular[i].hain == (sol <= 2 and i < sol))
				else:
					var artis = 30 if sol > 2 and i < sol else (10 if sol < 2 and i >= sol else 0)
					assert(g._halk(ulkeler[i]) == 60 + artis)
			g.free()
			print("PASS ",konu," ",sol,"/",4-sol)
	quit()

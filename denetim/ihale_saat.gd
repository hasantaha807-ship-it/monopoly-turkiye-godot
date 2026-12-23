extends SceneTree

func _initialize(): call_deferred("run")

func run():
	root.get_node("Global").oyuncu_sayisi = 4
	var g = load("res://node_2d.tscn").instantiate()
	root.add_child(g)
	for frame in 20: await process_frame
	for o in g.oyuncular: o.yapay_zeka = false
	g._ihale_kurulumu_yap(g.sehirler.keys()[0], 10, -1)
	var sure = g.ihale_suresi
	var gecen = 0.0
	while gecen < 1.6:
		await process_frame
		gecen += g.get_process_delta_time()
		if g.ihale_suresi < sure:
			print("TIMER PASS ", gecen)
			quit()
			return
	printerr("TIMER FAILED ", g.ihale_timer.time_left)
	quit(1)

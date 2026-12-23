extends SceneTree

func _initialize(): call_deferred("run")

func run():
	var args = OS.get_cmdline_user_args()
	var mod = args[0] if args.size() else "dunya"
	var no = int(args[1]) if args.size()>1 else 35001
	var rot = int(args[2]) if args.size()>2 else 0
	var limit = int(args[3]) if args.size()>3 else 200
	if mod not in ["dunya","turkiye"] or rot not in range(4) or limit < 1:
		quit(2)
		return
	var ag = root.get_node("Ag")
	var ayar = root.get_node("Global")
	ayar.oyuncu_sayisi = 4
	ag.oyun_ayarlari.mod = mod
	var adlar = ["Standart"] + Array(ag.BOT_ISIMLERI)
	for i in 4: ayar.oyuncu_ayarlari[i].isim = adlar[(i+rot)%4]
	var g = load("res://node_2d.tscn").instantiate()
	g.set_script(load("res://denetim/mac_gozlem.gd"))
	seed(no)
	root.add_child(g)
	var durum = "limit"
	var tikanma = 0.0
	var son_sira = 0
	var kim = -1
	while g.tur_sayaci < limit:
		await process_frame
		if g.oyun_bitti_paneli.visible:
			var aktif = g._nakit_sirasi()
			if aktif.size() != 1:
				durum = "hata"
				break
			kim = aktif[0]
			durum = "bitti"
			break
		if son_sira != g.sira_sayisi:
			son_sira = g.sira_sayisi
			tikanma = 0.0
		tikanma += g.get_process_delta_time()
		if tikanma > 180.0:
			durum = "takildi"
			break
	var sonuc = {"mod":mod,"no":no,"rot":rot,"durum":durum,"tur":g.tur_sayaci,
		"hamle":g.sira_sayisi,"kazanan":g.oyuncular[kim].isim if kim>=0 else "",
		"kart_sayisi":g.KART_BILGILERI.size(),"konu_sayisi":g.GUNDEM.size(),"sonuncu":g.sonuncu,"donus":kim>=0 and kim==g.sonuncu,"son":g.son,
		"olay":g.olay,"sira":g.aktif_oyuncu_indeksi,"kare":Engine.get_process_frames()}
	print("MAC ",JSON.stringify(sonuc))
	quit(0 if durum in ["bitti","limit"] else 1)

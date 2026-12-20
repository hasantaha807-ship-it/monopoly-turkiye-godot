extends SceneTree
func _initialize():
	call_deferred("run")
func run():
	var host=OS.get_cmdline_user_args()[0]=="host"
	var ag=root.get_node("Ag")
	ag.oyun_ayarlari["mod"]="dunya"
	var g=load("res://node_2d.tscn").instantiate()
	root.add_child(g)
	root.multiplayer.connected_to_server.disconnect(ag._on_connected_to_server)
	root.multiplayer.peer_disconnected.disconnect(ag._on_peer_disconnected)
	var peer=ENetMultiplayerPeer.new()
	if host:
		peer.set_bind_ip("127.0.0.1")
		assert(peer.create_server(18753)==OK)
	else: assert(peer.create_client("127.0.0.1",18753)==OK)
	root.multiplayer.multiplayer_peer=peer
	var id=await root.multiplayer.peer_connected
	ag.online=true
	ag.oyun_basladi=true
	ag.oyun_sahnesi=g
	ag.yerel_indeks=0 if host else 1
	ag.yuvalar=[{"peer":1,"bot":false,"bagli":true},{"peer":id if host else peer.get_unique_id(),"bot":false,"bagli":true}]
	g.online=true
	g.oyuncular[1].yapay_zeka=false
	if host:
		await create_timer(0.4).timeout
		g.tur_sayaci=6
		g.aktif_oyuncu_indeksi=1
		g.mülkiyet_durumu["Turkiye"]={"sahip":1,"halk":90,"seviye":0}
		g._durum_yayinla()
	else:
		while g.tur_sayaci!=6: await process_frame
		g._oyuncu_komutu("politika",["Turkiye",2])
	while g._politika("Turkiye")!=2: await process_frame
	assert(g._kilit("Turkiye")==3)
	assert(g._kira_hesapla("Turkiye")==110)
	if host:
		assert(not g._komut_gecerli("politika",["Turkiye",0],1))
		g._durum_yayinla()
	await create_timer(0.4 if host else 0.2).timeout
	print("POLICY NETWORK PASS")
	quit()

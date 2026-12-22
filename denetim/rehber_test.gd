extends SceneTree

var g
func _initialize():
	call_deferred("run")

func dokun(b):
	assert(not b.disabled and b.is_visible_in_tree())
	var yer = b.get_global_rect().get_center()
	for basili in [true,false]:
		var e = InputEventMouseButton.new()
		e.position = yer
		e.global_position = yer
		e.button_index = MOUSE_BUTTON_LEFT
		e.pressed = basili
		root.push_input(e,true)
		await process_frame
	for _i in 3: await process_frame

func run():
	root.get_node("Ag").oyun_ayarlari["mod"]="dunya"
	g=load("res://node_2d.tscn").instantiate()
	root.add_child(g)
	g._bilgi_kutusu.hide()
	var s="Kanada"
	var d={"sahip":0,"seviye":0,"halk":42,"politika":2}
	g.mülkiyet_durumu[s]=d
	g._on_halk_butonu_basildi()
	for i in 5: await process_frame
	var l=g._halk_listesi
	var alt=g._rehber.alt
	await dokun(l.get_child(0).get_child(0).get_child(1))
	assert(g._politika_secimi==s)
	for n in 3:
		var t=g._yonetim_tahmini(s,n)
		assert(t.net==[15,13,19][n])
		assert(t.son==[34,37,26][n])
		assert(t.yatirim==[67,77,67][n])
	await dokun(l.get_child(0).get_child(1))
	assert(g._incelenen==1 and g._politika(s)==2)
	await dokun(alt.get_child(0))
	assert(g._politika_secimi=="" and g._politika(s)==2)
	await dokun(l.get_child(0).get_child(0).get_child(1))
	await dokun(l.get_child(0).get_child(1))
	await dokun(alt.get_child(1))
	assert(g._politika(s)==1 and g._kilit(s)==3)
	await dokun(l.get_child(0).get_child(0).get_child(1))
	await dokun(l.get_child(0).get_child(3))
	assert(not alt.get_child(1) is Button and g._politika(s)==1)
	await dokun(alt.get_child(0))
	await dokun(l.get_child(0).get_child(0).get_child(2))
	assert(g._halk(s)==77)
	await dokun(alt.get_child(0))
	assert(g._politika_secimi=="@rehber")
	await dokun(alt.get_child(0))
	await dokun(alt.get_child(1))
	assert(not g._halk_paneli.visible)
	print("BUTTONS PASS")
	var total=0
	for h in [8,26,42,78,99]:
		for n in 3:
			for enf in [false,true]:
				for anlasma in [false,true]:
					for kat in [0,3]:
						g.tur_sayaci=9 if enf else 2
						g.enf_aralik=10
						g._son_ayaklanma_turu=-1
						g._ozerk.clear()
						g.mülkiyet_durumu[s]={"sahip":0,"seviye":kat,"halk":h,"politika":n,"anlasma":anlasma}
						var t=g._yonetim_tahmini(s,n)
						var kira=g._kira_hesapla(s)
						var bakiye=g.oyuncular[0].para
						g.oyuncular[0].para+=kira
						g._kira_halk_etkisi(s,0,kira)
						assert(g.oyuncular[0].para-bakiye==t.net)
						assert(g._halk(s)==t.tahsilat)
						g._halk_tur_sonu(enf)
						assert(g._halk(s)==t.son)
						total+=1
	print("PREVIEW PASS ",total)
	quit()

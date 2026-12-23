extends SceneTree
var d

func yerlesim():
	for b in d.hedefler:
		if not b.is_visible_in_tree(): continue
		var r = b.get_global_rect()
		assert(Rect2(Vector2.ZERO,d.ekran.size).encloses(r))
		for c in d.hedefler:
			if c != b and c.is_visible_in_tree():
				assert(not r.intersects(c.get_global_rect()))
	for l in d.ekran.find_children("*","Label",true,false):
		assert(l.get_parent().get_global_rect().encloses(l.get_global_rect()))
	if d.g._halk_paneli.visible:
		var panel = d.g._rehber.get_global_rect()
		assert(panel.position.y > 104 and panel.end.y < 970)
	if d.g._takas_gelen_paneli.visible:
		assert("Süre sınırı yok" in d.g._takas_gelen_sayac.text)
	if d.g._halk_paneli.visible or d.g._insa_paneli.visible or d.ders_sonucu:
		assert(not d.g.get_node("SansDestesi").visible)
		assert(not d.g._gosterge.get_parent().visible)

func _initialize(): call_deferred("run")
func tik(b):
	await process_frame
	var yer=b.get_global_rect().get_center()
	print("CLICK ",b.text,yer)
	for basili in [true,false]:
		var e=InputEventMouseButton.new()
		e.position=yer
		e.global_position=yer
		e.button_index=MOUSE_BUTTON_LEFT
		e.pressed=basili
		root.push_input(e,true)
		await process_frame
func run():
	var eski = root.get_node("Global").oyuncu_sayisi
	var menu = load("res://ana_menu.tscn").instantiate()
	root.add_child(menu)
	d=menu.get_child(menu.get_child_count()-1)
	d.kayit.clear()
	d.dosya = "user://egitim_test.cfg"
	await create_timer(0.23).timeout

	d.kapat()
	await create_timer(0.18).timeout
	await tik(menu.get_node("VBoxContainer/Ogren"))
	assert(d.hedefler.size()==6)

	await tik(d.hedefler[0])
	await create_timer(0.23).timeout
	await tik(d.hedefler[1])
	assert(d.adim==1 and d.siradaki(0)==0)
	await tik(d.hedefler[0])
	assert(root.get_node("Global").oyuncu_sayisi == eski)
	await tik(d.hedefler[0])
	for tekrar in [false,true]:
		if tekrar:
			d.kayit.clear()
			assert(d.kayit.load(d.dosya)==OK)
			await tik(d.hedefler[5])
		for n in 4:
			for a in 4:
				print(n,"-",a)
				assert(d.bolum==n and d.adim==a)
				await create_timer(0.68 if n==1 and a==2 else 0.28).timeout
				yerlesim()
				if n==0 and a==1:
					await tik(d.hedefler[3])
					assert(d.siradaki(0)==(4 if tekrar else 1) and d.g.oyuncular[0].para==1700)
				if d.g.bildirim_paneli.visible:
					var tur = d.g._gosterge.get_parent()
					assert(tur.get_index() < d.g.bildirim_paneli.get_index())
					assert(tur.get_global_rect().end.x < d.g.bildirim_paneli.get_global_rect().position.x)
				if n==3 and a==1:
					await tik(d.hedefler[2])
					assert(d.siradaki(3)==(4 if tekrar else 1))

				if n==1 and a==1 or n==2 and a<=1:
					await tik(d.hedefler[4 if a==1 and n==2 else 2])
					await create_timer(0.33).timeout
					yerlesim()

				await tik(d.hedefler[-1 if n==2 and a==1 or n==3 and a in [1,3] else 2])
				await create_timer(2.6 if a==0 and n==0 else 0.1).timeout

				assert(d.siradaki(n)==(4 if tekrar else a+1))
				yerlesim()
				var kart = d.hedefler[2].get_parent()
				assert(kart.get_rect().get_center().is_equal_approx(d.ekran.size/2))
				await tik(d.hedefler[2])
		assert(d.hedefler.size()==6 and not is_instance_valid(d.g))
	await tik(d.hedefler[2])
	assert(d.bolum==2 and d.adim==0)
	await tik(d.hedefler[0])
	await tik(d.hedefler[4])
	assert(not is_instance_valid(d.g))
	assert(root.get_node("Global").oyuncu_sayisi == eski)
	var cf = ConfigFile.new()
	assert(cf.load(d.dosya)==OK and cf.get_value("bolum3","3"))
	d.basla(1,3)
	await create_timer(0.2).timeout
	await tik(d.hedefler[3])
	assert(d.g.oyuncular[0].para==1800 and not d.g._tekel_mi(0,"Rusya"))
	d.basla(3,0)
	await process_frame
	await tik(d.hedefler[3])
	assert(d.g._halk("Turkiye")==80 and d.g.oyuncular[0].para==1700)
	d.basla(3,3)
	await tik(d.hedefler[2])
	assert(d.g.oyuncular[0].para==1400 and "kira_kalkani" in d.g.oyuncular[0].kartlar)
	d.kapat()
	print("TRAINING PASS")
	quit()

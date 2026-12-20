extends CanvasLayer

const MINT = Color("65ebce")
const GOLD = Color("ffcf75")
const INK = Color("102337")
var panel: Panel
var durum: Label
var baslik: Label
var bar: ColorRect
var tuslar := []
var bilgi: Array

func yaz(ana, metin, y, boy, renk, kalin := false):
	var l = Label.new()
	l.text = metin
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.position = Vector2(0,y)
	l.size = Vector2(ana.size.x, boy+22)
	l.add_theme_font_size_override("font_size", boy)
	l.add_theme_color_override("font_color", renk)
	if kalin:
		var font = FontVariation.new()
		font.base_font = ThemeDB.fallback_font
		font.variation_embolden = 0.6
		l.add_theme_font_override("font",font)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ana.add_child(l)
	return l

func kur(veri: Array, tur: int, katil: bool):
	bilgi = veri
	layer = 95
	var sis = ColorRect.new()
	sis.color = Color("05101dbd")
	sis.size = get_viewport().get_visible_rect().size
	add_child(sis)
	panel = Panel.new()
	panel.size = Vector2(1200,620)
	panel.position = (sis.size-panel.size)/2
	panel.add_theme_stylebox_override("panel",get_parent()._stil_kutusu(INK,38,Color("426077"),3))
	sis.add_child(panel)
	yaz(panel,"DÜNYA KONSEYİ     /     TUR %d" % tur,31,32,MINT,true)
	baslik = yaz(panel,veri[0],88,59,Color.WHITE,true)
	yaz(panel,veri[1],172,40,Color("c1d6e8"))
	for i in 2:
		var b = Button.new()
		b.size = Vector2(538,191)
		b.position = Vector2(48+566*i,261)
		var ton = MINT if i == 0 else GOLD
		for hal in ["normal","hover","pressed","disabled","focus"]:
			var dolgu = Color("1c384d") if hal != "pressed" else Color("32536a")
			b.add_theme_stylebox_override(hal,get_parent()._stil_kutusu(dolgu,25,ton,3))
		b.focus_mode = Control.FOCUS_NONE
		panel.add_child(b)
		yaz(b,veri[2+i*2],23,42,ton,true)
		yaz(b,veri[3+i*2],98,36,Color.WHITE)
		b.disabled = not katil
		b.pressed.connect(get_parent()._oy_ver.bind(i))
		tuslar.append(b)
	durum = yaz(panel,"",488,34,Color("d3e4f3"))
	if not katil:
		durum.text = "Oylama sürüyor"
	bar = ColorRect.new()
	bar.position = Vector2(53,568)
	bar.size = Vector2(1094,8)
	bar.color = MINT
	panel.add_child(bar)

func sayac(t):
	bar.size.x = 1094*t/15
	if t < 5:
		bar.color = GOLD
	if not tuslar[0].disabled:
		durum.text = "Gizli oy   •   %d sn   •   Eşitlikte karar çıkmaz" % ceili(t)

func isaretle():
	for b in tuslar:
		b.disabled = true
		b.modulate.a = 0.72
	durum.text = "Oy verdin   •   Sonuç bekleniyor"

func sonuc(sol,sag,k,fark := 0):
	bar.hide()
	for i in 2:
		tuslar[i].disabled = true
		tuslar[i].modulate.a = 1.0 if i == k or k < 0 else 0.42
	baslik.text = "Karar çıkmadı" if k < 0 else bilgi[2+k*2]+" kabul edildi"
	durum.text = "%d oy     /     %d oy" % [sol,sag]
	panel.get_child(2).text = "Eşitlik nedeniyle değişiklik yok" if k < 0 else bilgi[3+k*2]
	if fark != 0:
		durum.position.y = 461
		var renk = MINT if fark > 0 else Color("ff927f")
		yaz(panel, "Bakiyen  %+d $" % fark, 521, 40, renk, true)

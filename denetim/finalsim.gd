extends SceneTree
var g
var rng=RandomNumberGenerator.new()
var wins=[0,0,0,0]
var riots=[0,0,0,0]
var rounds=[]
var caps=0
var high=0
var news=true
var eski = "--v34" in OS.get_cmdline_user_args()
func _initialize(): call_deferred("run")
func run():
	root.get_node("Global").oyuncu_sayisi=4
	root.get_node("Ag").oyun_ayarlari["mod"]="dunya"
	g=load("res://node_2d.tscn").instantiate()
	root.add_child(g)
	g.set_process(false)
	for setting in [10,8,0,-10]:
		news=setting>=0
		var mode=abs(setting)
		wins=[0,0,0,0]
		riots=[0,0,0,0]
		rounds=[]
		caps=0
		high=0
		for seed_id in 100:
			for shift in 4:
				play(seed_id,shift,mode)
		rounds.sort()
		print(setting," wins ",wins," riots ",riots," mean ",rounds.reduce(func(a,b):return a+b)/400.0," median ",rounds[200]," caps ",caps," maxRent ",high)
	quit()
func play(id,shift,mode):
	rng.seed=930033+id
	var cash=[1700,1700,1700,1700]
	var pos=[0,0,0,0]
	var alive=[0,1,2,3]
	var own=g.mülkiyet_durumu
	own.clear()
	g.enf_aralik=mode
	g.enf_oran=0.25 if mode==8 else 0.2
	g._haber=-1
	var deck=range(12)
	for j in range(11,0,-1):
		var idx=rng.randi_range(0,j)
		var temp=deck[j]
		deck[j]=deck[idx]
		deck[idx]=temp
	for t in 100:
		g.tur_sayaci=t
		g.enf_kademe=int(t/float(mode)) if mode>0 else 0
		g._haber=deck[int(t/5.0)%12] if news and t%5 in [2,3] else -1
		var revolt=false
		for i in 4:
			var die=rng.randi_range(1,6)
			if not i in alive: continue
			var strategy=(i+shift)%4
			for s in own:
				var d=own[s]
				if d.sahip!=i:continue
				if strategy==3 and g._kilit(s)==0:
					var n=1 if d.halk<40 else (2 if d.halk>=68 and cash[i]<550 else 0)
					if not eski: n=g._bot_politika_tercihi(s,cash[i],40)
					if n!=d.politika:
						d.politika=n
						d.kilit_tur=t+3
				var yedek = g._bot_yatirim_yedegi(s,101) if strategy==3 and not eski else 101
				if d.halk<(65 if strategy==3 and d.politika==2 else 40) and cash[i]>=g._yatirim_bedeli(s)+yedek:
					cash[i]-=g._yatirim_bedeli(s)
					d.halk=min(100,d.halk+g._yatirim_artisi(s))
				if g._insa_edilebilir_mi(i,s) and cash[i]>g._insa_bedeli(s)+350:
					cash[i]-=g._insa_bedeli(s)
					d.seviye+=1
			pos[i]+=die
			if pos[i]>=g.harita_sirasi.size():
				pos[i]-=g.harita_sirasi.size()
				cash[i]+=g.tur_maasi
			var s=g.harita_sirasi[pos[i]]
			if not g.sehirler.has(s):continue
			if not own.has(s):
				if cash[i]>=g.sehirler[s].fiyat+60:
					cash[i]-=g.sehirler[s].fiyat
					own[s]={"sahip":i,"seviye":0,"politika":strategy%3,"halk":70}
			elif own[s].sahip!=i:
				var d=own[s]
				var rent=g._kira_hesapla(s)
				high=max(high,rent)
				cash[d.sahip]+=min(cash[i],rent)
				cash[i]-=rent
				d.halk-=g._refah_kaybi(s,5+5*d.seviye)
				if cash[i]<0:
					alive.erase(i)
					for k in own.keys():
						if own[k].sahip==i:own.erase(k)
				if d.halk<=0 and not revolt:
					riots[(d.sahip+shift)%4]+=1
					own.erase(s)
					revolt=true
			if alive.size()==1:
				wins[(alive[0]+shift)%4]+=1
				rounds.append(t+1)
				return
		for s in own.keys():
			var d=own[s]
			d.halk-=g._refah_kaybi(s,3+(5 if mode and (t+1)%mode==0 else 0))
			if d.halk<=0 and not revolt:
				riots[(d.sahip+shift)%4]+=1
				own.erase(s)
				revolt=true
	rounds.append(100)
	caps+=1

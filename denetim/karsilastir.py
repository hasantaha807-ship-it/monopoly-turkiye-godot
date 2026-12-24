"""Karşılaştırma: python denetim/karsilastir.py A.jsonl B.jsonl rapor_klasoru [3 4]"""
import csv
import html
import json
import random
import sys
from collections import Counter
from pathlib import Path
from statistics import mean, median

NAMES = ['Standart','Emlakçı Ekrem','Temkinli Tülay','Kumarbaz Kemal']
MODES = ['turkiye','dunya']


def read(path):
    rows = {}
    for line in Path(path).read_text(encoding='utf8').splitlines():
        r = json.loads(line)
        key = (r['mod'],r['no'],r['rot'],r['fps'],r['limit'])
        if key in rows:
            raise ValueError(f'Tekrar eden koşul {key}')
        rows[key] = r
    return rows


def metrics(rows):
    done = [r for r in rows if r['durum']=='bitti']
    events = Counter()
    for r in done:
        events.update(r['olay'])
    comeback = [r for r in done if r['sonuncu']>=0]
    return {
        'Biten maç':len(done),
        'Ortalama tam tur':round(mean(r['tur'] for r in done),2),
        'Medyan tam tur':median(r['tur'] for r in done),
        '12. turda tek sonuncu belirlenen maç':len(comeback),
        'Son sıradan galibiyet':sum(r['donus'] for r in comeback),
        'Takas teklifi':events['takas_teklif'],
        'Kabul edilen teklif':events['takas_kabul'],
        'Kabul oranı (%)':round(100*events['takas_kabul']/max(1,events['takas_teklif']),2),
        'İhale':events['ihale_bitti'],
        'Borç için ihaleye çıkarma':events['ihaleye_cikar'],
        'Ekstra zar (kart dahil)':events['ekstra_zar'],
        'İnşaat':events['insa'],
        'Şans kartı':events['sans_karti'],
        'Konsey':events['konsey'],
        'Ayaklanma':events['ayaklanma'],
        **{n:sum(r['kazanan']==n for r in done) for n in NAMES}
    }


def interval(pairs, name):
    # Dört rotasyonu birlikte örnekle. Fark, yüzde puan cinsinden.
    rng = random.Random(35)
    groups = {}
    for a,b in pairs:
        if a['durum']!= 'bitti' or b['durum']!='bitti':
            continue
        groups.setdefault(a['no'],[]).append(int(b['kazanan']==name)-int(a['kazanan']==name))
    values = [mean(g)*100 for g in groups.values() if len(g)==4]
    if not values:
        return '—'
    samples = sorted(mean(rng.choices(values,k=len(values))) for _ in range(2000))
    return f'{mean(values):+.1f} [{samples[49]:+.1f}, {samples[1949]:+.1f}]'


def table(headers, rows):
    def tr(values, tag):
        return '<tr>'+''.join(f'<{tag}>{html.escape(str(v))}</{tag}>' for v in values)+'</tr>'
    return '<table>'+tr(headers,'th')+''.join(tr(r,'td') for r in rows)+'</table>'


def main():
    a,b = [read(p) for p in sys.argv[1:3]]
    if a.keys()!=b.keys() or not a:
        raise ValueError('Seriler eşleşmiyor')
    old,new = (int(n) for n in sys.argv[4:6]) if len(sys.argv)==6 else (2,3)
    out = Path(sys.argv[3])
    out.mkdir(exist_ok=True,parents=True)
    flat = [{'seri':label, **{k:v for k,v in r.items() if k!='olay'}, **r.get('olay',{})}
            for label,data in [('A',a),('B',b)] for r in data.values()]
    # Eski gözlemcinin izlemediği ölçümler sıfır gibi görünmesin.
    if old < 4 <= new:
        for row in flat:
            if row['seri']=='A':
                for k in ['borc','tekrar_borc','dusuk_nakit','grev']+['ihale_aldi:'+n for n in NAMES]:
                    row[k]=''
    with (out/'maclar.csv').open('w',encoding='utf-8-sig',newline='') as f:
        w = csv.DictWriter(f,fieldnames=list(dict.fromkeys(k for r in flat for k in r)),delimiter=';',restval=0)
        w.writeheader()
        w.writerows(flat)
    page = """<!doctype html><html lang="tr"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>v3.5 • Maç analizi</title><style>
body{margin:0 auto;padding:24px;max-width:900px;background:#0c1d30;color:#f7fafc;font:16px/1.55 system-ui}
h1,h2{line-height:1.2;color:#80ead6}h2{margin-top:40px}p{color:#c4d5e6}
table{width:100%;border-collapse:collapse;margin:16px 0 32px;font-variant-numeric:tabular-nums}
td,th{text-align:right;padding:8px;border-bottom:1px solid #365169}
td:first-child,th:first-child{text-align:left}th{color:#ffda88}tr:nth-child(even){background:#152d45}
div{overflow:auto}@media(max-width:600px){body{padding:12px;font-size:14px}td,th{padding:5px}}
</style><body><h1>v3.5 • Bot maçları</h1>"""
    page += f'<p>Her seride {len(a)} maç. A önceki sürüm, B güncellenmiş sürüm. Mod, başlangıç tohumu, oturma düzeni, hız ve tur sınırı eşleştirildi. Kararlar değiştikçe zar dizileri ayrılabilir.</p>'
    page += '<h2>İki mod birlikte</h2>'
    left,right = metrics(list(a.values())),metrics(list(b.values()))
    page += table(['Gösterge',f'A · Test {old}',f'B · Test {new}','Fark'],[
        (k,left[k],right[k],f'{right[k]-left[k]:+.2f}'.rstrip('0').rstrip('.'))
        for k in left])
    page += '<p>Kabul oranındaki fark yüzde puan olarak verilmiştir. Maç, ihale, teklif ve galibiyet sayıları toplamdır. Tur sayıları oyuncuların sırayla oynadığı tam turları gösterir.</p>'
    for mod,title in zip(MODES,['Türkiye','Dünya']):
        pairs = [(a[k],b[k]) for k in a if k[0]==mod]
        page += f'<h2>{title} · {len(pairs)} eşleşme</h2>'
        x,y = [metrics(rows) for rows in zip(*pairs)]
        print(mod,x,y)
        page += table(['Gösterge','A','B'],[(k,x[k],y[k]) for k in x])
        diff = [(n,interval(pairs,n)) for n in NAMES]
        print(diff)
        page += table(['Profil','Galibiyet farkı ve %95 aralık (puan)'],diff)
        for index,label in enumerate(['A','B']):
            c = Counter()
            for pair in pairs:
                r = pair[index]
                if r['durum']=='bitti':
                    c.update(r['olay'])
            page += '<div>'+table([label,'Önerdi','Anlaştı','Geldi','Kabul etti','Ekstra zar','İnşaat'],
                 [[n]+[c[k+':'+n] for k in ['sunan','anlasan','alan','kabul','ekstra','insa']] for n in NAMES])+'</div>'
    if old < 4 <= new:
        page += "<p>CSV dosyasında A serisinin boş bırakılan borç, tekrar_borc, dusuk_nakit, grev ve ihale_aldi sütunları bu sürümde ölçülmedi. Borç ihaleleri her iki sürümde kaydedildi.</p>"
    page += """<h2>Nasıl okunur?</h2><p>Önerdi, botun gönderdiği teklif sayısıdır. Anlaştı, karşı tarafın kabul ettiği teklif sayısıdır. Geldi ve Kabul etti sütunları aynı işlemi satıcı açısından gösterir. Bir anlaşma iki ayrı işlem sayılmaz.</p><p>Tablolar sadece biten maçları içerir. Son sıradan galibiyet, 12. tam tur sonunda aktif oyuncular arasında toplam serveti tek başına en düşük olan oyuncunun kazanmasıdır. Aralıklar, her modda dört oturma düzenini koruyarak tohumları 2.000 kez yeniden örnekler. Birden çok karşılaştırma için düzeltme yapılmadı. Sonuçlar insan oyuncuları veya ağ performansını temsil etmez.</p></body></html>"""
    (out/'rapor.html').write_text(page,encoding='utf8')


if __name__=='__main__':
    main()

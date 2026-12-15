# Dünya modu tahta görselini üretir: Türkiye tahtasındaki her şehir kartının başlığını ve
# resmini, mod dosyasındaki ülkenin adı ve modlar/dunya/kartlar/<id>.png resmiyle değiştirir.
# Fiyat bantlarındaki yazı modun fiyat/kira ve para birimiyle yeniden yazılır; yollar, köşeler aynen kalır.
# Ardından arac/dunya_arka_plan.py ile ortaya dünya haritası yerleştirilir. Çıktı: modlar/dunya/tahta.png
# kullanım: python3 arac/dunya_tahtasi.py <proje klasörü> [harita.png]
import json, sys, numpy as np, cv2
from PIL import Image, ImageDraw, ImageFont, ImageFilter

PROJE = sys.argv[1] if len(sys.argv) > 1 else '.'
TAHTA = sys.argv[2] if len(sys.argv) > 2 else PROJE + '/harita.png'
# Türkiye tahtasındaki kart iç panelleri [sol, üst, sağ, fiyat bandının üstü] (harita.png pikseli)
BOLGE = {"Samsun": {"panel": [240, 20, 361, 121]}, "Trabzon": {"panel": [404, 20, 524, 121]}, "Sivas": {"panel": [572, 20, 698, 121]}, "Bayburt": {"panel": [1232, 20, 1350, 121]}, "Kars": {"panel": [1394, 20, 1513, 121]}, "Kastamonu": {"panel": [745, 20, 863, 121]}, "Sinop": {"panel": [904, 20, 1029, 121]}, "Ordu": {"panel": [1466, 189, 1588, 277]}, "Konya": {"panel": [1465, 337, 1587, 426]}, "Sakarya": {"panel": [1465, 664, 1587, 761]}, "Eskisehir": {"panel": [1243, 731, 1387, 839]}, "Adana": {"panel": [825, 731, 966, 840]}, "Gaziantep": {"panel": [630, 731, 771, 839]}, "Adiyaman": {"panel": [61, 703, 186, 813]}, "Ankara": {"panel": [62, 366, 185, 456]}, "Istanbul": {"panel": [55, 196, 185, 291]}, "Kocaeli": {"panel": [443, 731, 568, 839]}, "Bursa": {"panel": [245, 731, 370, 840]}}
# Sahnedeki kira etiketleri (oyun koordinatı)
ETIKET = {"Samsun": [243.0, 137.0, 395.0, 188.0], "Trabzon": [447.0, 137.0, 601.0, 189.0], "Sivas": [650.0, 137.0, 803.0, 189.0], "Bayburt": [1446.0, 137.0, 1598.0, 189.0], "Kars": [1642.0, 137.0, 1794.0, 189.0], "Kastamonu": [851.0, 137.0, 1002.0, 189.0], "Sinop": [1051.0, 137.0, 1203.0, 189.0], "Ordu": [1720.0, 327.0, 1883.0, 372.0], "Konya": [1720.0, 508.0, 1883.0, 556.0], "Sakarya": [1719.0, 916.0, 1884.0, 965.0], "Eskisehir": [1451.0, 1011.0, 1644.0, 1061.0], "Adana": [955.0, 1010.0, 1126.0, 1060.0], "Gaziantep": [720.0, 1009.0, 891.0, 1060.0], "Adiyaman": [25.0, 977.0, 185.0, 1031.0], "Ankara": [26.0, 543.0, 182.0, 597.0], "Istanbul": [26.0, 342.0, 182.0, 394.0], "Kocaeli": [486.0, 1009.0, 653.0, 1060.0], "Bursa": [247.0, 1009.0, 414.0, 1061.0]}
TR_SIRA = ["Samsun","Trabzon","Sivas","Kastamonu","Sinop","Bayburt","Kars","Ordu","Konya",
           "Sakarya","Eskisehir","Adana","Gaziantep","Kocaeli","Bursa","Adiyaman","Ankara","Istanbul"]
mod = json.load(open(PROJE + '/modlar/dunya/mod.json', encoding='utf-8'))
ulkeler = [k for k in mod['kareler'] if k['tur'] == 'sehir']
FONT = '/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf'

tahta = Image.open(TAHTA).convert('RGB')
A = np.asarray(tahta).copy()

def g2i(x, y):
    return ((x - 964) / 1.2062536 + 831.5, (y - 564.00006) / 1.2169312 + 472.5)

BASLIK_H = 33   # ad + altında (yapının adı)
for tr_id, ulke in zip(TR_SIRA, ulkeler):
    _, yo, _, yb = BOLGE[tr_id]['panel']
    l, t, r, b = ETIKET[tr_id]
    x0 = round(g2i(l, t)[0]) + 2
    x1 = round(g2i(r, b)[0])
    # 1) Başlık şeridi: eski yazıyı sil (koyu harf pikselleri içten boyanır)
    ust = max(yo - 4, 0)
    serit = A[ust:yo + BASLIK_H + 2, x0:x1].copy()
    gri = cv2.cvtColor(serit, cv2.COLOR_RGB2GRAY)
    maske = (gri < 150).astype(np.uint8) * 255
    maske = cv2.dilate(maske, np.ones((3, 3), np.uint8))
    serit = cv2.inpaint(serit, maske, 4, cv2.INPAINT_TELEA)
    A[ust:yo + BASLIK_H + 2, x0:x1] = serit
    # parşömen rengi (resmin üst kenarını buna erittireceğiz)
    parsomen = serit[maske == 0].reshape(-1, 3).mean(0) if (maske == 0).any() else np.array([225, 215, 195])

    # 2) Resim alanı: ülke resmi alanı kaplayacak şekilde kırpılır, üstü parşömene erir
    py0 = yo + BASLIK_H - 2
    pw, ph = x1 - x0, yb - py0
    resim = Image.open(PROJE + '/modlar/dunya/kartlar/' + ulke['id'].lower() + '.png').convert('RGB')
    oran = max(pw / resim.width, ph / resim.height)
    resim = resim.resize((max(pw, round(resim.width * oran)), max(ph, round(resim.height * oran))), Image.LANCZOS)
    rx = (resim.width - pw) // 2
    ry = (resim.height - ph) // 2
    resim = resim.crop((rx, ry, rx + pw, ry + ph)).filter(ImageFilter.UnsharpMask(radius=1.2, percent=60, threshold=2))
    R = np.asarray(resim).astype(float)
    # sıcak, hafif soluk ton: Türkiye kartlarının boyalı görünümüne yaklaşsın
    # renkler kaynak resimdeki gibi kalsın (ton değişikliği yok)
    alfa = np.ones((ph, pw))
    fade = min(12, ph // 4)
    for i in range(fade):
        alfa[i, :] *= (i + 1) / (fade + 1)
    for j in range(4):
        alfa[:, j] *= (j + 1) / 5
        alfa[:, pw - 1 - j] *= (j + 1) / 5
    alt = A[py0:yb, x0:x1].astype(float)
    taban = np.where(np.arange(ph)[:, None, None] < fade + 2, parsomen, alt)
    A[py0:yb, x0:x1] = np.clip(R * alfa[..., None] + taban * (1 - alfa[..., None]), 0, 255).astype(np.uint8)

    # 3) Ülke adı ve altında parantez içinde yapının adı (senin tahta görselindeki gibi)
    img = Image.fromarray(A)
    d = ImageDraw.Draw(img)
    def sigdir(metin, boy, en_kucuk):
        while boy > en_kucuk:
            f = ImageFont.truetype(FONT, boy)
            if d.textlength(metin, font=f) <= pw - 8:
                return f
            boy -= 1
        return ImageFont.truetype(FONT, en_kucuk)
    def ortala(metin, f, y_merkez, renk):
        bb = d.textbbox((0, 0), metin, font=f)
        d.text((x0 + (pw - (bb[2] - bb[0])) / 2 - bb[0], y_merkez - (bb[3] - bb[1]) / 2 - bb[1]), metin, font=f, fill=renk)
    ortala(ulke['ad'], sigdir(ulke['ad'], 17, 11), yo + 11, (32, 26, 22))
    alt_yazi = '(' + ulke['alt'] + ')'
    ortala(alt_yazi, sigdir(alt_yazi, 10, 7), yo + 25, (60, 50, 42))
    A = np.asarray(img).copy()

    # 4) Fiyat bandı: eski "TL" yazısı silinir, modun fiyat/kira değeri para birimiyle yazılır
    bx0, by0 = g2i(l, t); bx1, by1 = g2i(r, b)
    bx0, by0, bx1, by1 = int(bx0) + 3, int(by0) + 2, int(bx1) - 3, int(by1) - 2
    bant = A[by0:by1, bx0:bx1].copy()
    gri = cv2.cvtColor(bant, cv2.COLOR_RGB2GRAY)
    bmaske = cv2.dilate((gri > 120).astype(np.uint8) * 255, np.ones((3, 3), np.uint8), iterations=2)
    bant = cv2.inpaint(bant, bmaske, 5, cv2.INPAINT_TELEA)
    bant = cv2.GaussianBlur(bant, (5, 5), 0)
    A[by0:by1, bx0:bx1] = bant
    # bandı grup renginin koyusuna boya (oyundaki etiketle aynı: renk.darkened(0.45))
    if mod.get('arayuz', {}).get('bant_rengi') == 'grup':
        e0, f0, e1, f1 = bx0 - 6, by0 - 4, bx1 + 6, by1 + 2
        bolge = A[f0:f1, e0:e1].astype(np.float32)
        lum = bolge.mean(2, keepdims=True)
        hsv = cv2.cvtColor(A[f0:f1, e0:e1], cv2.COLOR_RGB2HSV)
        koyu = (lum[..., 0] < 150) & (hsv[..., 1] > 70)   # yalnız bandın renkli pikselleri (gri çerçeve hariç)
        hedef = np.array(ulke['renk']) * 0.55 * 255
        ort = lum[koyu].mean() if koyu.any() else 80
        yeni = np.clip(hedef * (lum / ort), 0, 255)
        bolge[koyu] = yeni[koyu]
        A[f0:f1, e0:e1] = bolge.astype(np.uint8)
    img = Image.fromarray(A)
    d = ImageDraw.Draw(img)
    pb = mod.get('para_birimi', '$')
    bf = ImageFont.truetype(FONT, 12)
    yc = (by0 + by1) / 2
    for metin, dy in (('Fiyat: %d %s' % (ulke['fiyat'], pb), -8), ('Kira: %d %s' % (ulke['kira'], pb), 8)):
        bb = d.textbbox((0, 0), metin, font=bf)
        d.text(((bx0 + bx1 - (bb[2] - bb[0])) / 2 - bb[0], yc + dy - (bb[3] - bb[1]) / 2 - bb[1]), metin, font=bf, fill=(250, 244, 230))
    A = np.asarray(img).copy()

Image.fromarray(A).save(PROJE + '/modlar/dunya/tahta.png')
print('tamam')

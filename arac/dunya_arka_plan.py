# Dünya tahtasının arka planını (orta harita + kenarlardaki orman çerçevesi) kaynak görselden yapar.
# kullanım: python3 arac/dunya_arka_plan.py <kartlı tahta.png> <kaynak görsel> [çıktı]
# Girdi, arac/dunya_tahtasi.py'nin ürettiği (henüz arka planı değişmemiş, yeşil zeminli) tahtadır.
# 1) Kaynak görseldeki kartlar silinir (yerleri çevreden doldurulup bulanıklaştırılır).
# 2) Kaynak, haritası tahtanın iç alanına oturacak şekilde tüm tahtaya yayılır.
# 3) Bizim kartlar, yol çizgileri ve köşe kareleri bunun üstüne gölgeleriyle konur.
import sys
import numpy as np
import cv2

TAHTA, KAYNAK = sys.argv[1], sys.argv[2]
CIKTI = sys.argv[3] if len(sys.argv) > 3 else TAHTA
# kart maskesi Türkiye tahtasından çıkarılır (Dünya'nın yeşil bantları zemin sanılmasın; kartların yeri aynı)
import os
MASKE_TAHTA = sys.argv[4] if len(sys.argv) > 4 else os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'harita.png')

KAYNAK_ALAN = (190, 170, 1500, 737)    # kaynakta haritanın görünen iç alanı (1672x941'e göre)
HEDEF_ALAN = (186, 162, 1448, 728)     # bizim tahtada karşılığı
CEKIRDEK = (200, 174, 1436, 716)       # kart bulunmayan iç alan: tamamen arka plan

# Kaynaktaki kartlar (1100 genişlikli önizleme koordinatı; 1672/1100 ile büyütülür)
_UST = [(18, 115), (133, 232), (247, 343), (360, 459), (476, 569), (586, 680), (695, 793),
        (808, 882), (892, 980), (995, 1083)]
_ALT = [(125, 224), (240, 337), (357, 456), (470, 570), (585, 680), (693, 790), (799, 892), (905, 992)]
_SOL = [(118, 215), (223, 315), (323, 400), (407, 487)]
_SAG = [(118, 210), (218, 310), (318, 407), (413, 493)]
KARTLAR = ([(x0, 6, x1, 108) for x0, x1 in _UST] + [(x0, 485, x1, 603) for x0, x1 in _ALT] +
           [(15, y0, 117, y1) for y0, y1 in _SOL] + [(987, y0, 1083, y1) for y0, y1 in _SAG])

tahta = cv2.cvtColor(cv2.imread(TAHTA), cv2.COLOR_BGR2RGB)
kaynak = cv2.cvtColor(cv2.imread(KAYNAK), cv2.COLOR_BGR2RGB)
H, W = tahta.shape[:2]
kh, kw = kaynak.shape[:2]
sx, sy = kw / 1672, kh / 941

# 0) kaynak düzeltmeleri: oyunda olmayan ülke adları, bozuk yazı ve köşedeki filigran silinir
SIL = {                      # 1672x941 kaynak pikseli
    'bozuk_almanya': (795, 201, 880, 222), 'fas': (700, 413, 742, 435), 'urdun': (969, 431, 1031, 455),
    'peru': (412, 480, 461, 504), 'arjantin': (475, 615, 553, 639), 'filigran': (1606, 873, 1634, 900),
    'avustralya': (1312, 598, 1413, 622)}   # deste Avustralya'yı kapatıyor; yarım kalan ad görünmesin
YAZ = {'Almanya': (837, 212)}  # bozuk yazının yerine (orta noktası)
from PIL import Image, ImageDraw, ImageFont
for ad, (x0, y0, x1, y1) in SIL.items():
    x0, y0, x1, y1 = int(x0 * sx), int(y0 * sy), int(x1 * sx), int(y1 * sy)
    parca = kaynak[y0 - 6:y1 + 6, x0 - 6:x1 + 6].copy()
    m = np.zeros(parca.shape[:2], np.uint8)
    m[6:-6, 6:-6] = 255
    if ad != 'filigran':     # yalnız harf pikselleri (beyaz dolgu + koyu kontur) silinsin
        gri = cv2.cvtColor(parca, cv2.COLOR_RGB2GRAY)
        m &= (((gri > 175) | (gri < 55)).astype(np.uint8) * 255)
        m = cv2.dilate(m, np.ones((3, 3), np.uint8), iterations=2)
    dolgu = cv2.inpaint(parca, m, 4, cv2.INPAINT_TELEA).astype(np.float32)
    # renk çevredeki zemine eşitlensin (beyaz kıyı çizgisi ve koyu konturlar hesaba katılmaz)
    if ad != 'filigran':
        gp = cv2.cvtColor(parca, cv2.COLOR_RGB2GRAY)
        ref_m = (m == 0) & (gp > 60) & (gp < 190)
        if ref_m.sum() > 20:
            sec = m > 0
            dolgu[sec] += np.median(parca[ref_m], 0) - dolgu[sec].mean(0)
    # düz leke gibi durmasın: çevrenin dokusu kadar ince gren ekle
    std = float(parca[m == 0].std()) if (m == 0).any() else 8.0
    gren = cv2.GaussianBlur(np.random.default_rng(len(ad)).normal(0, 1, parca.shape).astype(np.float32), (0, 0), 0.8)
    mm = cv2.GaussianBlur(m, (0, 0), 1.5).astype(np.float32)[..., None] / 255
    dolgu = dolgu + gren * min(std, 30) * 0.6 * mm
    kaynak[y0 - 6:y1 + 6, x0 - 6:x1 + 6] = np.clip(dolgu, 0, 255).astype(np.uint8)
_im = Image.fromarray(kaynak)
_d = ImageDraw.Draw(_im)
_f = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf', int(17 * sy))
for metin, (cx, cy) in YAZ.items():
    _d.text((cx * sx, cy * sy), metin, font=_f, anchor='mm', fill=(250, 248, 240),
            stroke_width=2, stroke_fill=(20, 18, 16))
kaynak = np.asarray(_im).copy()

# 1) kaynak kartlarını sil: çeyrek boyutta doldur, büyüt, bulanıklaştır
k = 1672 / 1100
silme = np.zeros((kh, kw), np.uint8)
for x0, y0, x1, y1 in KARTLAR:
    p = 7
    cv2.rectangle(silme, (int((x0 - p) * k * sx), int((y0 - p) * k * sy)),
                  (int((x1 + p) * k * sx), int((y1 + p) * k * sy)), 255, -1)
kucuk = cv2.resize(kaynak, (kw // 4, kh // 4), interpolation=cv2.INTER_AREA)
km = cv2.resize(silme, (kw // 4, kh // 4), interpolation=cv2.INTER_NEAREST)
dolu = cv2.inpaint(kucuk, km, 9, cv2.INPAINT_TELEA)
dolu = cv2.GaussianBlur(dolu, (0, 0), 6)
dolu = cv2.resize(dolu, (kw, kh), interpolation=cv2.INTER_CUBIC)
yumusak = cv2.GaussianBlur(silme, (0, 0), 6).astype(np.float32)[..., None] / 255
zemin = (kaynak * (1 - yumusak) + dolu * yumusak * 0.8).astype(np.uint8)   # silinen yerler biraz koyu

# 2) haritayı iç alana oturt; kenar şeritleri kaynaktaki kenar şeritlerinden ayrı ölçeklenir
#    (iç alan birebir hizalı, dış çerçeve tahtanın tamamını kaplar)
bx0, by0, bx1, by1 = HEDEF_ALAN
xs = np.interp(np.arange(W, dtype=np.float32), [0, bx0, bx1, W - 1],
               [0, KAYNAK_ALAN[0] * sx, KAYNAK_ALAN[2] * sx, kw - 1]).astype(np.float32)
ys = np.interp(np.arange(H, dtype=np.float32), [0, by0, by1, H - 1],
               [0, KAYNAK_ALAN[1] * sy, KAYNAK_ALAN[3] * sy, kh - 1]).astype(np.float32)
mx, my = np.meshgrid(xs, ys)
arka = cv2.remap(zemin, mx, my, cv2.INTER_LANCZOS4, borderMode=cv2.BORDER_REPLICATE)

# kenarlara hafif karartma (kaynak görseldeki gibi çerçeve hissi)
yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
d = np.minimum(np.minimum(xx, W - 1 - xx), np.minimum(yy, H - 1 - yy))
vinyet = 0.72 + 0.28 * np.clip(d / 60, 0, 1)
arka = (arka * vinyet[..., None]).astype(np.uint8)

# 3) bizim kartların maskesi: yeşil zemin ve koyu gölge dışındaki her şey
_mt = cv2.cvtColor(cv2.imread(MASKE_TAHTA), cv2.COLOR_BGR2RGB)
R, G, B = [_mt[..., i].astype(np.int16) for i in range(3)]
zeminmi = ((G > R + 6) & (G > B + 2)) | ((R + G + B) < 90)
kart = (~zeminmi).astype(np.uint8) * 255
kart = cv2.morphologyEx(kart, cv2.MORPH_OPEN, np.ones((5, 5), np.uint8))
# kartın içindeki yeşil resimler (çimen vb.) zemin sanılmasın: küçük boşlukları doldur
bos = cv2.bitwise_not(kart)
n, etiket, ist, _ = cv2.connectedComponentsWithStats(bos, connectivity=4)
for i in range(1, n):
    if ist[i, cv2.CC_STAT_AREA] < 40000:
        kart[etiket == i] = 255
cx0, cy0, cx1, cy1 = CEKIRDEK
kart[cy0:cy1, cx0:cx1] = 0
kart = cv2.erode(kart, np.ones((3, 3), np.uint8))
ka = cv2.GaussianBlur(kart, (0, 0), 1.2).astype(np.float32)[..., None] / 255

# kart gölgesi
golge = np.roll(np.roll(cv2.dilate(kart, np.ones((5, 5), np.uint8)), 4, 0), 3, 1)
golge = cv2.GaussianBlur(golge, (0, 0), 6).astype(np.float32)[..., None] / 255
arka = (arka * (1 - 0.6 * golge)).astype(np.float32)

son = tahta * ka + arka * (1 - ka)
cv2.imwrite(CIKTI, cv2.cvtColor(np.clip(son, 0, 255).astype(np.uint8), cv2.COLOR_RGB2BGR))
print('tamam')

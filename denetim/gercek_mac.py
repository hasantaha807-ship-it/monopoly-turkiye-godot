"""Godot 4 ile tam oyun sahnesinde dört botu karşılaştırır."""
import argparse
import json
import subprocess
import tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def match(case):
    mode, seed, rotation = case
    with tempfile.TemporaryDirectory() as temp:
        log = Path(temp) / "godot.log"
        command = [args.godot, "--headless", "--fixed-fps", str(args.fps),
                   "--path", str(ROOT), "--log-file", str(log),
                   "--script", "res://denetim/gercek_mac.gd", "--",
                   mode, str(seed), str(rotation), str(args.limit)]
        try:
            process = subprocess.run(command, cwd=ROOT, capture_output=True,
                                     timeout=150, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
        except subprocess.TimeoutExpired:
            return dict(mod=mode, no=seed, rot=rotation, durum="zaman_asimi")
        text = log.read_text(encoding="utf8") if log.exists() else ""
        lines = text.splitlines()
        result = next((json.loads(x[4:]) for x in lines if x.startswith("MAC ")), None)
        errors = [x for x in lines if "ERROR:" in x]
        if not result:
            result = dict(mod=mode, no=seed, rot=rotation, durum="hata")
        result.update(fps=args.fps, limit=args.limit)
        if not errors and result["durum"] == "bitti":
            counts = result["olay"]
            for start, end in [("konsey", "sonuc"), ("ihale_bitti", "ihale_kapat"),
                               ("takas_teklif", "takas_cevap"), ("zar", "hareket")]:
                if counts.get(start, 0) != counts.get(end, 0):
                    errors.append(f"{start} / {end} sayıları farklı")
        if errors or not text or (process.returncode and result["durum"] == "bitti"):
            result.update(durum="hata", hata=errors[:4] or lines[-3:])
        return result


def report(rows):
    for mode in ("turkiye", "dunya"):
        games = [r for r in rows if r["mod"] == mode]
        done = [r for r in games if r["durum"] == "bitti"]
        print(mode, Counter(r["durum"] for r in games), Counter(r["kazanan"] for r in done))
        if not done:
            continue
        events = Counter()
        for r in done:
            events.update(r["olay"])
        print("Ortalama tur", round(sum(r["tur"] for r in done)/len(done), 1),
              "Geri dönüş", sum(r["donus"] for r in done),
              "Kart", sum(k.startswith("kart:") for k in events), "/", done[0]["kart_sayisi"],
              "Konsey konusu", sum(k.startswith("konu:") for k in events), "/", done[0]["konu_sayisi"] if mode == "dunya" else 0)
        print({k: v for k, v in sorted(events.items()) if ":" not in k})


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--godot", default="godot")
    parser.add_argument("--seed", type=int, default=35001)
    parser.add_argument("--count", type=int, default=1)
    parser.add_argument("--fps", type=int, default=12)
    parser.add_argument("--limit", type=int, default=200)
    parser.add_argument("--workers", type=int, default=2)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    if min(args.count, args.fps, args.limit, args.workers) < 1:
        parser.error("Pozitif değer girin")
    cases = [(m, seed, r) for seed in range(args.seed, args.seed + args.count)
             for r in range(4) for m in ("turkiye", "dunya")]
    rows = []
    with args.out.open("x", encoding="utf8") as out, ThreadPoolExecutor(args.workers) as pool:
        for row in pool.map(match, cases):
            rows.append(row)
            print(json.dumps(row, ensure_ascii=False), file=out, flush=True)
            if row["durum"] != "bitti":
                print(row["mod"], row["no"], row["rot"], row["durum"], row.get("hata", ""))
    report(rows)
    if any(r["durum"] not in ("bitti", "limit") for r in rows):
        raise SystemExit(1)

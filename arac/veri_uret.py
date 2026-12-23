"""Modül sayfalarından ve hazır raporlardan arama sayfasının verisini üretir.

Kullanım: python arac/veri_uret.py
"""
import html
import json
import re
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent


def hucreler(satir):
    return [html.unescape(h.strip()) for h in satir.strip()[1:-1].split("|")]


def tablo_oku(blok):
    """Döner: [ad, açıklama, alanlar, ilişkiler, anahtar, notlar, "", [tablo no, uygulama GUID'i, şirket bazında mı]]

    Alan: [ad, tip, uzunluk, açıklama, alan no]. Yedinci öğe öbür rehberlerle aynı biçim için boş durur.
    """
    baslik, _, govde = blok.partition("\n")
    bolum, aciklama, alanlar, iliskiler, anahtar, notlar, kimlik = "", "", [], [], "", [], []
    for s in govde.splitlines():
        if s.startswith("**Alanlar**"):
            bolum = "alan"
        elif s.startswith("**İlişkiler**"):
            bolum = "iliski"
        elif s.startswith("**Birincil anahtar:**"):
            anahtar = s.split("**", 2)[2].strip().replace("`", "")
        elif s.startswith("> "):
            notlar.append(html.unescape(s[2:].strip()))
            m = re.match(r"Tablo numarası (\d+)\. SQL adı: .*?`\[(ŞİRKET ADI\$)?.+?\$([0-9a-f-]{36})\]`", notlar[-1])
            p = re.match(r"Tablo numarası (\d+)\. (Sanal|SQL adı: `\[)", notlar[-1])
            if m:
                kimlik = [int(m.group(1)), m.group(3), 1 if m.group(2) else 0]
            elif p:  # platform tablosu: şirket ve uygulama numarası yok; son öğe 2 ise sanal, SQL'de yok
                kimlik = [int(p.group(1)), "", 2 if p.group(2) == "Sanal" else 0]
        elif s.startswith("| `"):
            h = hucreler(s)
            if bolum == "alan":
                alanlar.append([h[0].replace("`", ""), h[1], h[2], h[3], int(h[4]) if h[4] else ""])
            elif bolum == "iliski":
                hedef = re.search(r"`([^`]+)`", h[1]).group(1)
                iliskiler.append([h[0].replace("`", ""), hedef, h[2].replace("`", "")])
        elif s.strip() and not bolum and not s.startswith("**") and not aciklama:
            aciklama = html.unescape(s.strip())
    return [baslik.strip(), aciklama, alanlar, iliskiler, anahtar, notlar, "", kimlik]


def oku():
    """Bütün modülleri okur: [(modül adı, dosya adı, tablolar), ...]"""
    sonuc = []
    for yol in sorted((KOK / "moduller").glob("*.md")):
        metin = yol.read_text(encoding="utf-8")
        ad = metin.split("\n", 1)[0].lstrip("# ").removesuffix(" Modülü")
        sonuc.append((ad, yol.name, [tablo_oku(b) for b in re.split(r"^## ", metin, flags=re.M)[1:]]))
    return sonuc


def main():
    moduller, tablolar = [], []
    for no, (ad, dosya, liste) in enumerate(oku()):
        moduller.append([ad, dosya])
        tablolar += [[t[0], no] + t[1:] for t in liste]
    raporlar = []
    dizin = KOK / "bc" / "raporlar"
    for ad, dosya, ozet in re.findall(
        r"^\| \[(.+?)\]\((.+?\.sql)\) \| (.+?) \|$",
        (dizin / "README.md").read_text(encoding="utf-8"), flags=re.M):
        raporlar.append([ad, ozet, (dizin / dosya).read_text(encoding="utf-8").strip()])
    surum = re.search(r"^## (\d+\.\d+\.\d+)", (KOK / "DEGISIKLIKLER.md").read_text(encoding="utf-8"), re.M).group(1)
    veri = {"s": surum, "m": moduller, "t": tablolar, "r": raporlar}
    (KOK / "docs" / "veri.json").write_text(
        json.dumps(veri, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"{len(moduller)} modül, {len(tablolar)} tablo, {len(raporlar)} rapor yazıldı.")


if __name__ == "__main__":
    main()

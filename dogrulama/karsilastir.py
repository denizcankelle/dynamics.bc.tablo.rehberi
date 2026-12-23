"""Şema sorgusunun çıktısını (CSV) rehberle karşılaştırır.
Kullanım: python dogrulama/karsilastir.py sema.csv"""
import csv
import io
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "arac"))
from veri_uret import oku

GUID = r"[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"


def sql_adi(ad):
    """Programdaki adı SQL'deki ada çevirir: "Cust. Ledger Entry" -> "Cust_ Ledger Entry"."""
    return re.sub(r"[.\"\\/'%\]\[]", "_", ad)


def tablo_adi(sql):
    """Şirket adını, uygulama numarasını ve $ext ekini atar. Döner: tablo adı, uygulama numarası."""
    m = re.match(rf"^(.*?)(?:\$({GUID}))?(\$ext)?$", sql, re.I)
    return m.group(1).rpartition("$")[2], (m.group(2) or "").lower()


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    kodlar = ["utf-8-sig", "cp1254", "latin-1"]
    if ham[:2] in (b"\xff\xfe", b"\xfe\xff"):
        kodlar = ["utf-16"]
    for kod in kodlar:
        try:
            metin = ham.decode(kod)
            break
        except UnicodeDecodeError:
            pass
    ayrac = max(",;\t|", key=metin.split("\n", 1)[0].count)
    satirlar = [{(k or "").strip().upper(): (v or "").strip() for k, v in s.items() if not isinstance(v, list)}
                for s in csv.DictReader(io.StringIO(metin), delimiter=ayrac)]
    if not satirlar or not satirlar[0].get("TABLO") or not satirlar[0].get("ALAN"):
        sys.exit("CSV'de TABLO ve ALAN başlıkları bulunamadı.")
    return satirlar


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    rehber = {}
    for _, _, liste in oku():
        for t in liste:
            if t[7][2] != 2:  # sanal tabloların SQL'de karşılığı yoktur
                rehber[sql_adi(t[0]).lower()] = t
    sizde = {}
    for s in csv_oku(sys.argv[1]):
        ad, uygulama = tablo_adi(s["TABLO"])
        if ad.lower() not in rehber:
            continue
        # Eklenti sütunları Alan$numara biçimindedir; numara atılınca alan adı kalır.
        alan = re.sub(rf"\${GUID}$", "", s["ALAN"], flags=re.I)
        if alan.startswith("$") or alan == "timestamp":
            continue
        # Anahtar yalnızca tablonun kendisinden okunur, eklenti tablosundan değil.
        ana = "$ext" not in s["TABLO"].lower() and uygulama in ("", rehber[ad.lower()][7][1])
        sizde.setdefault(ad.lower(), {}).setdefault(alan.lower(), dict(s, ANA=ana))
    ortak = [a for a in rehber if a in sizde]
    yok = [rehber[a][0] for a in rehber if a not in sizde]
    tamam, detay = 0, []
    for a in ortak:
        ad, _, alanlar, _, anahtar, *_ = rehber[a]
        gercek = [x for x in alanlar if "SQL'de yok" not in x[3] and "bulunmayabilir" not in x[3]]
        eksik = [x[0] for x in gercek if sql_adi(x[0]).lower() not in sizde[a]]
        uzunluk = []
        for x in gercek:
            g = sizde[a].get(sql_adi(x[0]).lower())
            if g and x[2] and g.get("TIP", "").lower() == "nvarchar" and g.get("UZUNLUK") not in ("", x[2]):
                uzunluk.append(f"`{x[0]}` (rehber {x[2]}, sizde {g['UZUNLUK']})")
        s_anahtar = {k for k, g in sizde[a].items() if g["ANA"] and g.get("ANAHTAR") == "1"}
        r_anahtar = {sql_adi(x).lower() for x in anahtar.split(", ")}
        # Yıldızlı veya bilinmeyen anahtar karşılaştırılmaz.
        anahtar_farki = "*" not in anahtar and "doğrulanamadı" not in anahtar and bool(s_anahtar) and s_anahtar != r_anahtar
        if not (eksik or uzunluk or anahtar_farki):
            tamam += 1
            continue
        detay += [f"## {ad}", ""]
        if eksik:
            detay += ["Sizde olmayan alanlar: " + ", ".join(f"`{x}`" for x in eksik), ""]
        if anahtar_farki:
            detay += ["Sizdeki anahtar: " + ", ".join(f"`{x}`" for x in sorted(s_anahtar)), ""]
        if uzunluk:
            detay += ["Uzunluğu farklı: " + ", ".join(uzunluk), ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Tamamen uyuşan: {tamam}",
            f"- Farklı: {len(ortak) - tamam}", f"- Çıktıda bulunmayan tablo: {len(yok)}"]
    o = ["# Fark Raporu", ""] + ozet + [""]
    if yok:
        o += ["## Çıktıda bulunmayan tablolar", "", ", ".join(f"`{t}`" for t in yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()

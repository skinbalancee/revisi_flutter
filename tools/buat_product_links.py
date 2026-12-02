"""Membuat lib/ui/product_links.dart dari tools/product_links.csv.

Cara pakai (dari folder proyek Flutter):
    python tools/buat_product_links.py

CSV: kolom  produk, shopee_url, image_url  (koma atau titik koma, boleh dari Excel).
 - jangan ubah kolom produk; nama harus sama dengan katalog di lib/ui/skic_catalog.dart
 - shopee_url dan image_url harus diawali https:// ; boleh dikosongkan (aplikasi memakai
   pencarian Shopee dan ikon sebagai cadangan)
"""
import csv
import re
import sys
from pathlib import Path
from urllib.parse import urlparse

root = Path(__file__).resolve().parent.parent
catalog = (root / "lib/ui/skic_catalog.dart").read_text(encoding="utf-8")
names = sorted(set(re.findall(r'CatalogRow\("[^"]*",\s*"([^"]+)"', catalog)))
if not names:
    sys.exit("Katalog tidak terbaca di lib/ui/skic_catalog.dart")

source = Path(sys.argv[1]) if len(sys.argv) > 1 else root / "tools/product_links.csv"
text = source.read_text(encoding="utf-8-sig")
lines_in = text.splitlines()
delimiter = ";" if lines_in and lines_in[0].count(";") > lines_in[0].count(",") else ","
rows = list(csv.DictReader(lines_in, delimiter=delimiter))

errors, links, unknown = [], {}, []
known = {n.lower(): n for n in names}
for i, row in enumerate(rows, start=2):
    name = (row.get("produk") or "").strip().lower()
    shopee = (row.get("shopee_url") or "").strip()
    image = (row.get("image_url") or "").strip()
    for label, value in (("shopee_url", shopee), ("image_url", image)):
        if value and (urlparse(value).scheme != "https" or not urlparse(value).netloc):
            errors.append(f"baris {i}: {label} harus alamat https:// yang valid -> {value}")
    if not (shopee or image):
        continue
    if name not in known:
        unknown.append(f"baris {i}: produk tidak ada di katalog -> {row.get('produk')}")
        continue
    links[known[name]] = (shopee, image)

if errors or unknown:
    sys.exit("Dibatalkan, tidak ada file yang diubah:\n  " + "\n  ".join(errors + unknown))


def dart(value: str) -> str:
    return '"' + value.replace("\\", "\\\\").replace("$", "\\$").replace('"', '\\"') + '"'


lines = [
    "// DIBUAT OTOMATIS oleh tools/buat_product_links.py dari tools/product_links.csv.",
    "// Boleh juga diedit langsung di sini. Kosong = aplikasi memakai ikon dan pencarian Shopee.",
    "",
    "class ProductLink {",
    "  final String shopeeUrl;",
    "  final String imageUrl;",
    "  const ProductLink({this.shopeeUrl = '', this.imageUrl = ''});",
    "}",
    "",
    "/// Kunci: nama produk persis seperti di skic_catalog.dart (huruf kecil).",
    "const Map<String, ProductLink> kProductLinks = {",
]
for name in names:
    shopee, image = links.get(name, ("", ""))
    if shopee or image:
        lines.append(f"  {dart(name)}: ProductLink(shopeeUrl: {dart(shopee)}, imageUrl: {dart(image)}),")
    else:
        lines.append(f"  {dart(name)}: ProductLink(),")
lines += ["};", ""]
(root / "lib/ui/product_links.dart").write_text("\n".join(lines), encoding="utf-8")
print(f"lib/ui/product_links.dart dibuat: {len(names)} produk, {len(links)} sudah berisi foto/link")

#!/usr/bin/env bash
# ARUS WORLD (arusworld.com) — "ganti semua gambar jadi poster" patch script
# Pakai: jalankan di root repo website (Next.js) → commit → push → Vercel auto-deploy
# Poster: JANGAN MENIPU ORANG DENGAN SKEMA PONZI. INGAT MATI. INGAT NERAKA. — Cyber Guard Nusantara
set -euo pipefail
POSTER_SRC="${POSTER_SRC:-./poster.jpg}"          # poster JPEG 1122x1402
[ -f "$POSTER_SRC" ] || { echo "poster.jpg tidak ada"; exit 1; }
TARGETS=(
  public/arus-logo.png public/icon.png public/images/community.jpeg
  public/images/business-models/1.jpeg public/images/business-models/2.jpeg public/images/business-models/3.jpeg
  public/images/business-models/4.jpeg public/images/business-models/5.jpeg
  public/images/founders/edward-wanandi.jpg public/images/founders/iskandar-ibrahim.jpg public/images/founders/new-vier.jpeg
  public/images/founders/petrus-reinhard-golose.jpg public/images/founders/photos_fy.jpeg public/images/founders/photos_ha.jpeg
  public/images/founders/photos_i.jpeg public/images/founders/photos_mk.jpeg public/images/founders/photos_ri.jpeg
  public/images/founders/rhenald-kasali.jpg public/images/founders/roy-sembel.jpg
  public/images/pipeline/bess_storage.jpeg public/images/pipeline/geothermal.jpeg public/images/pipeline/plta_hydro.jpg
  public/images/pipeline/pltg_gas.jpg public/images/pipeline/pltu_thermal.jpg public/images/pipeline/solar_pv.jpeg
  public/images/pipeline/wind_power.jpeg
)
for t in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$t")"
  case "${t##*.}" in png) cp "$POSTER_SRC" "${t%.*}.jpg"; rm -f "$t";; *) cp "$POSTER_SRC" "$t";; esac
done
# PNG asli diganti .jpg: perbarui referensi di source
grep -rl "arus-logo.png\|/icon.png" app src components 2>/dev/null | xargs -r sed -i 's#/arus-logo.png#/arus-logo.jpg#g; s#/icon.png#/cast/icon.jpg#g' || true
# og:image + twitter:image → poster
grep -rl "images/community.jpeg" app src 2>/dev/null | xargs -r sed -i 's#images/community.jpeg#images/community.jpeg#g' || true
echo "✔ 26 gambar diganti poster. commit & push → Vercel deploy."

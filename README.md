# grafik-pacman

Animasi karakter **Inky** (hantu biru dari Pac-Man) menggunakan **Visual Basic 6.0** (`Me.Line` & `Timer`).

## Preview

![Preview Animasi Inky](preview.gif)

> Video rekaman lengkap di VB6 IDE tersedia pada [`Output.mp4`](Output.mp4).

## Fitur Animasi

- Menggambar karakter **Inky** secara prosedural dengan koordinat `Me.Line (x1, y1)-(x2, y2), RGB(...), BF`.
- Gerakan bolak-balik horizontal otomatis (`xt` dari `0` hingga `925`).
- Arah pandangan mata mengikuti arah gerak (`Mata1` ke kanan, `Mata2` ke kiri).
- Animasi kaki bergantian (`Kaki 1` dan `Kaki 2`) setiap `100 ms` melalui `Timer1`.

## Struktur File

- `Form1.frm` — Kode sumber utama form dan animasi VB6.
- `Project1.vbp` / `Project1.vbw` — File proyek Visual Basic 6.0.
- `Output.mp4` — Rekaman hasil eksekusi program di VB6 IDE.
- `preview.gif` — Preview animasi untuk README.

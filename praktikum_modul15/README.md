# Praktikum Modul 15 | Proyek Perancangan Basis Data

**Kelompok 15 · Green Map PNM (Sistem Pemetaan dan Identifikasi Tanaman Kampus 2 PNM)**

|Anggota|NIM|
|-|-|
|Bilqis Audynova Prasanty|264311063|
|Cindika Zahira Thitania Putri|264311064|
|Yaya Winda Salma|264311087|

Kelas 1C · D4 Teknologi Rekayasa Perangkat Lunak (TRPL)

## Ringkasan proses bisnis

Green Map PNM memetakan tanaman di Kampus 2 PNM dan memantau kondisinya. Tiga proses bisnis utama:

1. **Pendataan dan pemetaan tanaman.** Pengelola mencatat tanaman beserta jenis, lokasi (latitude dan longitude), kondisi, dan atribut khusus.
2. **Perawatan tanaman.** Pengguna (pengelola atau relawan) mencatat tindakan perawatan seperti penyiraman, pemangkasan, dan pemupukan pada tanaman tertentu.
3. **Pelaporan kondisi tanaman.** Pengguna melaporkan kondisi tanaman (misalnya daun layu), lalu laporan ditindaklanjuti dengan status diterima, diproses, atau selesai.

## DBMS

|Peran|DBMS|
|-|-|
|Sumber|MySQL 8.0 (`db\_green\_map\_pnm`, dikelola lewat phpMyAdmin)|
|Tujuan migrasi|Neo4j Desktop 2.3.1 (graph database)|

Alasan memilih Neo4j: hubungan antara pengguna, perawatan, laporan, dan tanaman ditelusuri sebagai graf, sedangkan MySQL tetap menjadi penyimpanan utama.

## Rancangan singkat

Satu baris tabel menjadi satu node, foreign key menjadi relasi, dan `tanaman.jenis\_tanaman` menjadi node `Kategori`. Rincian: `design/pemetaan\_proses\_bisnis.md` dan `design/model\_graf.md`.

|Tabel MySQL|Neo4j|
|-|-|
|tanaman (8), tanaman\_objek (3)|`:Tanaman` (8), atribut khusus menjadi properti|
|tanaman.jenis\_tanaman|`:Kategori` (3), relasi `TERMASUK\_KATEGORI` (8)|
|pengguna (6)|`:Pengguna` (6)|
|perawatan (7)|`:Perawatan` (7), relasi `MELAKUKAN` dan `PADA`|
|laporan\_kondisi (6)|`:Laporan` (6), relasi `MELAPORKAN` dan `TENTANG`|

## Struktur repositori

```
praktikum\_modul15/
├── README.md
├── design/        ERD MySQL, pemetaan proses bisnis, model graf
├── mysql/         Dump database, data tambahan, pemeriksaan jumlah (DDL dan data uji MySQL)
├── target-db/     Neo4j: constraint, muat data, validasi, CRUD
├── evidence/      Screenshot bukti migrasi dan unjuk kerja CRUD
└── docs/          Lembar kerja Modul 15
```

## Cara menjalankan (urut)

**MySQL (phpMyAdmin, database `db\_green\_map\_pnm`)**

1. Impor `mysql/01\_db\_green\_map\_pnm.sql` (struktur dan 4 tanaman awal).
2. Jalankan `mysql/02\_data\_tambahan.sql` sekali, lalu `mysql/03\_cek\_jumlah.sql`.

**Neo4j Desktop (tab Query), satu blok per kali Run**

1. `target-db/01\_constraint.cypher`
2. `target-db/02\_muat\_data.cypher`, blok 0 sampai 4 berurutan
3. `target-db/03\_validasi.cypher`
4. `target-db/04\_crud.cypher`, urut SELECT, INSERT, UPDATE, DELETE

Setelah blok DELETE selesai, jumlah node kembali Tanaman 8, Pengguna 6, Perawatan 7, Laporan 6, Kategori 3.

## Bukti

Screenshot hasil eksekusi ada di `evidence/` (lihat README di tiap folder). Lembar kerja ada di `docs/lembar\_kerja\_modul\_15.md`.


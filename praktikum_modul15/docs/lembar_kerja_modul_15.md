# Lembar Kerja Praktikum Modul 15 | Proyek Perancangan Basis Data

Kelompok 15 · Green Map PNM · Kelas 1C D4 TRPL

## A. Identitas Proyek Kelompok

|Komponen|Keterangan|
|-|-|
|Nama kelompok|Kelompok 15|
|Anggota kelompok (NIM \& Nama)|264311063 Bilqis Audynova Prasanty; 264311064 Cindika Zahira Thitania Putri; 264311087 Yaya Winda Salma|
|Objek \& proses bisnis organisasi|Sistem pemetaan dan identifikasi tanaman Kampus 2 PNM (Green Map PNM): pendataan tanaman, perawatan, dan pelaporan kondisi|
|DBMS sumber|MySQL 8.0|
|DBMS tujuan migrasi|Neo4j Desktop 2.3.1 (graph database)|
|Tautan repositori Git|https://github.com/BilqisAudy/DATABASE\_GREEN\_MAP\_PNM/tree/main/praktikum\_modul15|

## B. Pemetaan Proses Bisnis ke Struktur Database

|No.|Proses Bisnis Utama|Tabel di MySQL|Struktur / Koleksi di DBMS Tujuan|
|-|-|-|-|
|1|Pendataan dan pemetaan tanaman|tanaman, tanaman\_objek|Node `:Tanaman`, node `:Kategori`, relasi `TERMASUK\_KATEGORI`|
|2|Perawatan tanaman|perawatan|Node `:Perawatan`, relasi `MELAKUKAN` dan `PADA`|
|3|Pelaporan kondisi tanaman|laporan\_kondisi|Node `:Laporan`, relasi `MELAPORKAN` dan `TENTANG`|

## C. Bukti Unjuk Kerja CRUD pada DBMS Tujuan (Neo4j)

Skrip lengkap: `target-db/04\_crud.cypher`. Screenshot: `evidence/crud/`.

|Operasi|Perintah yang Dijalankan|Hasil / Kondisi Data Setelah Eksekusi|
|-|-|-|
|**SELECT**|`MATCH (t:Tanaman)-\[:TERMASUK\_KATEGORI]->(k:Kategori) WHERE k.nama = 'Pohon' RETURN ...`|\[isi setelah dijalankan]|
|**INSERT**|`MATCH (k:Kategori {nama: 'Pohon'}) CREATE (t:Tanaman {nama: 'Beringin', ...})-\[:TERMASUK\_KATEGORI]->(k)`|\[isi setelah dijalankan]|
|**UPDATE**|`MATCH (t:Tanaman {nama: 'Beringin'}) SET t.kondisi = 'Perlu perawatan'`|\[isi setelah dijalankan]|
|**DELETE**|`MATCH (t:Tanaman {nama: 'Beringin'}) ... DETACH DELETE r, l, t`|\[isi setelah dijalankan]|

## D. Post-Test

Jawaban lengkap ada pada dokumen Word Lembar Kerja Modul 15.


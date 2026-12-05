# Praktikum Modul 14: Optimisasi Query, Transaksi, dan Evaluasi Jenis Basis Data

Kelompok 15 (1C D4 TRPL), proyek **Green Map PNM**

| Anggota | NIM |
| --- | --- |
| Bilqis Audynova Prasanty | 264311063 |
| Cindika Zahira Thitania Putri | 264311064 |
| Yaya Winda Salma | 264311087 |

- DBMS utama: MySQL 8.0 (`db_green_map_pnm`, InnoDB)
- DBMS tambahan: Neo4j Desktop 2.3.1 (hasil Modul 13)

## Struktur repository

```
praktikum_modul14/
├── mysql/
│   ├── setup/         00_siapkan_data_uji.sql, 99_bersihkan_data_uji.sql
│   ├── query/         query-before.sql, query-after.sql
│   ├── index/         index-optimization.sql
│   └── transaction/   transaction-test.sql
├── evidence/
│   ├── explain-before/
│   ├── explain-after/
│   └── transaction/
├── analysis/          performance-and-tradeoff.md
└── README.md
```

## Urutan menjalankan (phpMyAdmin, tab SQL)

1. Impor `mysql/source-schema-and-data/db_green_map_pnm.sql` dari repo Modul 13 bila database belum ada.
2. `mysql/setup/00_siapkan_data_uji.sql` (tabel uji 20.000 baris; data asli tidak berubah).
3. `mysql/query/query-before.sql` (EXPLAIN dan EXPLAIN ANALYZE sebelum optimisasi).
4. `mysql/index/index-optimization.sql` (membuat indeks `idx_uji_status`).
5. `mysql/query/query-after.sql` (EXPLAIN dan EXPLAIN ANALYZE sesudah optimisasi).
6. `mysql/transaction/transaction-test.sql` (tiap skenario dijalankan dalam satu eksekusi).
7. `mysql/setup/99_bersihkan_data_uji.sql` bila ingin menghapus tabel uji.

## Ringkasan

| Bagian | Isi |
| --- | --- |
| Query yang dioptimisasi | Daftar dan rekap laporan kondisi berstatus `diproses` (JOIN, WHERE, agregasi) |
| Strategi | Mengganti `SELECT *` dengan kolom terpilih dan membuat indeks pada `status` |
| Transaksi | COMMIT, ROLLBACK, beberapa operasi, dan kegagalan sebelum COMMIT pada tabel salinan |
| Analisis DBMS tambahan | Lihat `analysis/performance-and-tradeoff.md` |

Catatan: hasil EXPLAIN dan screenshot diisi dari pengujian kelompok pada komputer masing-masing.

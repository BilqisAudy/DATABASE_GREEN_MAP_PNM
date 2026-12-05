# Bukti EXPLAIN sebelum optimisasi

Simpan screenshot di folder ini dengan nama:

| Berkas | Isi |
| --- | --- |
| `01_explain_q1_sebelum.png` | Hasil `EXPLAIN` query awal (SELECT * + JOIN + WHERE status) |
| `02_explain_analyze_q1_sebelum.png` | Hasil `EXPLAIN ANALYZE` query awal (catat actual time) |
| `02a_...percobaan1.png`, `02b_...percobaan2.png` | Percobaan 1 dan 2 EXPLAIN ANALYZE (percobaan 3 adalah berkas `02_`) |
| `03_explain_agregasi_sebelum.png` | Hasil `EXPLAIN` query agregasi sebelum indeks |
| `04_show_index_sebelum.png` | `SHOW INDEX FROM laporan_kondisi_uji` sebelum indeks status dibuat |

Pastikan kolom type, possible_keys, key, rows, dan Extra terlihat jelas.

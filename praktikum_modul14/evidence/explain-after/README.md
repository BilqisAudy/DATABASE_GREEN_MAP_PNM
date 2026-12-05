# Bukti EXPLAIN sesudah optimisasi

| Berkas | Isi |
| --- | --- |
| `01_explain_q1_sesudah.png` | `EXPLAIN` query kolom terpilih setelah indeks `idx_uji_status` dibuat |
| `02_explain_analyze_q1_sesudah.png` | `EXPLAIN ANALYZE` sesudah indeks (bandingkan actual time) |
| `00_buat_indeks.png` | `CREATE INDEX idx_uji_status` dan `ANALYZE TABLE` |
| `02a_...percobaan1.png`, `02b_...percobaan2.png` | Percobaan 1 dan 2 EXPLAIN ANALYZE (percobaan 3 adalah berkas `02_`) |
| `03_explain_agregasi_sesudah.png` | `EXPLAIN` agregasi sesudah indeks |
| `04_show_index_sesudah.png` | `SHOW INDEX` yang memperlihatkan `idx_uji_status` |
| `05_explain_status_selesai.png` | Uji pembanding status `selesai` (indeks tidak selalu dipakai) |

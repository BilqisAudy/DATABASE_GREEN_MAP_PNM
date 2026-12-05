-- Modul 14: menyiapkan data uji (tabel salinan, data asli tidak diubah)
-- Jalankan sekali di database db_green_map_pnm (MySQL 8.0, InnoDB).
-- Alasan: tabel asli hanya 3 baris laporan, terlalu sedikit untuk memperlihatkan
-- perbedaan rencana eksekusi. Tabel uji berisi 20.000 laporan tiruan.

-- 1. Salin struktur laporan_kondisi (indeks id_tanaman dan id_pengguna ikut tersalin;
--    kolom status dan tanggal_lapor sengaja belum berindeks).
DROP TABLE IF EXISTS laporan_kondisi_uji;
CREATE TABLE laporan_kondisi_uji LIKE laporan_kondisi;

-- 2. Isi 20.000 baris. Sebaran status dibuat mirip kenyataan:
--    2% diproses, 8% diterima, 90% selesai.
SET SESSION cte_max_recursion_depth = 25000;

INSERT INTO laporan_kondisi_uji (id_tanaman, id_pengguna, tanggal_lapor, deskripsi, foto_laporan, status)
WITH RECURSIVE seq AS (
  SELECT 1 AS n
  UNION ALL
  SELECT n + 1 FROM seq WHERE n < 20000
)
SELECT
  1 + MOD(n, 4),
  1 + MOD(n, 4),
  DATE_ADD('2026-01-01', INTERVAL MOD(n, 300) DAY),
  CONCAT('Laporan uji ke-', n),
  NULL,
  CASE
    WHEN MOD(n, 100) < 2 THEN 'diproses'
    WHEN MOD(n, 100) < 10 THEN 'diterima'
    ELSE 'selesai'
  END
FROM seq;

-- 3. Perbarui statistik tabel agar optimizer memakai data terbaru.
ANALYZE TABLE laporan_kondisi_uji;

-- 4. Periksa hasilnya (harapan: total 20000; diproses 400; diterima 1600; selesai 18000).
SELECT status, COUNT(*) AS jumlah FROM laporan_kondisi_uji GROUP BY status;
SELECT COUNT(*) AS total_baris FROM laporan_kondisi_uji;

-- 5. Pastikan mesin penyimpanan InnoDB dan lihat indeks yang sudah ada.
SHOW CREATE TABLE laporan_kondisi_uji;
SHOW INDEX FROM laporan_kondisi_uji;

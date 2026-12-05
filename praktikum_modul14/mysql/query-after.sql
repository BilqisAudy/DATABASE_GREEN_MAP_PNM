-- Modul 14: query sesudah perbaikan
-- Langkah 1: hanya perbaiki query (ambil kolom yang diperlukan), indeks belum dibuat.
-- Langkah 2: buat indeks lewat mysql/index/index-optimization.sql, lalu jalankan ulang EXPLAIN di bawah.

SELECT
  l.id_laporan,
  t.nama_tanaman,
  l.tanggal_lapor,
  l.status
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- Screenshot ke evidence/explain-after/ (jalankan SETELAH indeks dibuat)
EXPLAIN
SELECT
  l.id_laporan,
  t.nama_tanaman,
  l.tanggal_lapor,
  l.status
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

EXPLAIN ANALYZE
SELECT
  l.id_laporan,
  t.nama_tanaman,
  l.tanggal_lapor,
  l.status
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- Agregasi sesudah indeks
EXPLAIN
SELECT l.id_tanaman, COUNT(*) AS total_diproses
FROM laporan_kondisi_uji l
WHERE l.status = 'diproses'
GROUP BY l.id_tanaman;

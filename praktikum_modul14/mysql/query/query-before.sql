-- Modul 14: query awal (sebelum optimisasi)
-- Jalankan dulu mysql/setup/00_siapkan_data_uji.sql

-- Kebutuhan 1: daftar laporan yang masih diproses beserta data tanamannya.
-- Masalah: SELECT * membawa semua kolom, termasuk teks panjang (manfaat, cara_perawatan, deskripsi),
-- dan kolom status belum berindeks.
SELECT *
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- Rencana eksekusi sebelum optimisasi (screenshot ke evidence/explain-before/)
EXPLAIN
SELECT *
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- Waktu aktual (MySQL 8.0.18 ke atas). Jalankan 3 kali, catat nilai actual time.
EXPLAIN ANALYZE
SELECT *
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- Kebutuhan 2 (agregasi): jumlah laporan diproses per tanaman.
SELECT l.id_tanaman, COUNT(*) AS total_diproses
FROM laporan_kondisi_uji l
WHERE l.status = 'diproses'
GROUP BY l.id_tanaman;

EXPLAIN
SELECT l.id_tanaman, COUNT(*) AS total_diproses
FROM laporan_kondisi_uji l
WHERE l.status = 'diproses'
GROUP BY l.id_tanaman;

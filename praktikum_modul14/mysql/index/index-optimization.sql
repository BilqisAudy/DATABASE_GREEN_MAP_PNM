-- Modul 14: optimisasi dengan indeks

-- 1. Kondisi awal: indeks apa saja yang sudah ada? (id_tanaman dan id_pengguna sudah berindeks karena foreign key)
SHOW INDEX FROM laporan_kondisi_uji;

-- 2. EXPLAIN sebelum indeks pada status (versi kolom terpilih)
EXPLAIN
SELECT l.id_laporan, t.nama_tanaman, l.tanggal_lapor, l.status
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- 3. Buat indeks pada kolom yang dipakai di WHERE
CREATE INDEX idx_uji_status ON laporan_kondisi_uji (status);
ANALYZE TABLE laporan_kondisi_uji;
SHOW INDEX FROM laporan_kondisi_uji;

-- 4. EXPLAIN sesudah indeks (bandingkan type, key, rows, Extra)
EXPLAIN
SELECT l.id_laporan, t.nama_tanaman, l.tanggal_lapor, l.status
FROM laporan_kondisi_uji l
JOIN tanaman t ON t.id_tanaman = l.id_tanaman
WHERE l.status = 'diproses';

-- 5. Uji pembanding: status 'selesai' mencakup sekitar 90% baris.
--    Catat apakah indeks dipakai dan berapa estimasi rows, lalu bandingkan dengan jumlah baris sebenarnya (18000).
--    (Opsional) bandingkan waktu aktual dengan dan tanpa indeks:
-- EXPLAIN ANALYZE SELECT l.id_laporan, l.tanggal_lapor FROM laporan_kondisi_uji l WHERE l.status = 'selesai';
-- EXPLAIN ANALYZE SELECT l.id_laporan, l.tanggal_lapor FROM laporan_kondisi_uji l IGNORE INDEX (idx_uji_status) WHERE l.status = 'selesai';
EXPLAIN
SELECT l.id_laporan, l.tanggal_lapor
FROM laporan_kondisi_uji l
WHERE l.status = 'selesai';

-- 6. Biaya indeks: setiap INSERT/UPDATE/DELETE harus ikut memperbarui indeks.
--    Untuk mengembalikan ke kondisi awal (opsional):
-- DROP INDEX idx_uji_status ON laporan_kondisi_uji;

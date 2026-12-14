-- ============================================================
-- UAS Praktik Basis Data | Bagian B.2: Operasi INSERT dan validasi relasi
-- Pengerjaan: Yaya Winda Salma (264311087)
-- DBMS: MySQL 8.0 (db_green_map_pnm)
-- Jalankan perintah satu per satu, urut dari atas.
-- ============================================================

-- MySQL: tambah data, lalu buktikan tersimpan

INSERT INTO perawatan (id_perawatan, id_tanaman, id_pengguna, tanggal, tindakan)
SELECT 103, t.id_tanaman, u.id_pengguna, '2026-12-14', 'Pemupukan'
FROM tanaman t, pengguna u
WHERE t.nama_tanaman = 'Angsana' AND u.nama = 'Bu Rina';

SELECT p.id_perawatan, t.nama_tanaman, u.nama, p.tindakan, p.tanggal
FROM perawatan p
JOIN tanaman t ON p.id_tanaman = t.id_tanaman
JOIN pengguna u ON p.id_pengguna = u.id_pengguna
WHERE p.id_perawatan = 103;

-- Uji Foreign Key (harus gagal dengan error #1452, karena tanaman 999 tidak ada):

INSERT INTO perawatan (id_perawatan, id_tanaman, id_pengguna, tanggal, tindakan)
SELECT 203, 999, id_pengguna, '2026-12-14', 'Pemupukan'
FROM pengguna WHERE nama = 'Bu Rina';

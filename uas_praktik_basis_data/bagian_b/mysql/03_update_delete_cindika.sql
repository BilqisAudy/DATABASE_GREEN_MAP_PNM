-- ============================================================
-- UAS Praktik Basis Data | Bagian B.3: Operasi UPDATE dan DELETE terkendali
-- Pengerjaan: Cindika Zahira Thitania Putri (264311064)
-- DBMS: MySQL 8.0 (db_green_map_pnm)
-- Jalankan perintah satu per satu, urut dari atas.
-- ============================================================

-- MySQL: UPDATE berdasarkan PK, lalu tampilkan

UPDATE perawatan SET tindakan = 'Pemangkasan'
WHERE id_perawatan = 102;

SELECT p.id_perawatan, t.nama_tanaman, u.nama, p.tindakan, p.tanggal
FROM perawatan p
JOIN tanaman t ON p.id_tanaman = t.id_tanaman
JOIN pengguna u ON p.id_pengguna = u.id_pengguna
WHERE p.id_perawatan = 102;

-- MySQL: DELETE data uji, lalu buktikan sudah hilang (hasil 0)

DELETE FROM perawatan WHERE id_perawatan = 102;

SELECT COUNT(*) AS sisa FROM perawatan WHERE id_perawatan = 102;

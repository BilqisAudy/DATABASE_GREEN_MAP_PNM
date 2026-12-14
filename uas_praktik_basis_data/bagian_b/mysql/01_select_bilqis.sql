-- ============================================================
-- UAS Praktik Basis Data | Bagian B.1: Operasi SELECT dengan relasi dan filter
-- Pengerjaan: Bilqis Audynova Prasanty (264311063)
-- DBMS: MySQL 8.0 (db_green_map_pnm)
-- ============================================================

-- MySQL

SELECT t.nama_tanaman AS tanaman, u.nama AS pengguna, u.peran, p.tindakan, p.tanggal

FROM tanaman t

JOIN perawatan p ON t.id_tanaman = p.id_tanaman

JOIN pengguna u ON p.id_pengguna = u.id_pengguna

WHERE t.nama_tanaman = 'Trembesi'

ORDER BY p.tanggal;

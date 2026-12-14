-- ============================================================
-- UAS Praktik Basis Data | Bagian B.1: Operasi SELECT dengan relasi dan filter
-- Pengerjaan: Cindika Zahira Thitania Putri (264311064)
-- DBMS: MySQL 8.0 (db_green_map_pnm)
-- ============================================================

-- MySQL

SELECT u.nama AS pengguna, u.peran, t.nama_tanaman AS tanaman, p.tindakan

FROM pengguna u

JOIN perawatan p ON u.id_pengguna = p.id_pengguna

JOIN tanaman t ON p.id_tanaman = t.id_tanaman

WHERE u.peran IN ('Staf');

-- ============================================================
-- Modul 15 | Pemeriksaan jumlah data sumber di MySQL (hanya SELECT)
-- Harapan: tanaman 8, pengguna 6, perawatan 7, laporan_kondisi 6, tanaman_objek 3
-- ============================================================

SELECT 'tanaman' AS tabel, COUNT(*) AS jumlah FROM tanaman
UNION ALL SELECT 'pengguna', COUNT(*) FROM pengguna
UNION ALL SELECT 'perawatan', COUNT(*) FROM perawatan
UNION ALL SELECT 'laporan_kondisi', COUNT(*) FROM laporan_kondisi
UNION ALL SELECT 'tanaman_objek', COUNT(*) FROM tanaman_objek;

-- Jenis tanaman (menjadi node Kategori di Neo4j). Harapan: Pohon 3, Tanaman Hias 2, Tanaman Obat 3
SELECT jenis_tanaman, COUNT(*) AS jumlah FROM tanaman GROUP BY jenis_tanaman;

// ============================================================
// Struktur Neo4j: constraint untuk menjaga identitas data
// Jalankan sebelum migration/loading/01_muat_data.sql
// Constraint unik otomatis membuat index pada properti nama.
// ============================================================

CREATE CONSTRAINT tanaman_nama IF NOT EXISTS FOR (t:Tanaman) REQUIRE t.nama IS UNIQUE;
CREATE CONSTRAINT kategori_nama IF NOT EXISTS FOR (k:Kategori) REQUIRE k.nama IS UNIQUE;
CREATE CONSTRAINT pengguna_nama IF NOT EXISTS FOR (p:Pengguna) REQUIRE p.nama IS UNIQUE;

// Periksa hasilnya
SHOW CONSTRAINTS;

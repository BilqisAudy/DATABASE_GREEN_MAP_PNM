// ============================================================
// Modul 15 | Struktur Neo4j: constraint untuk menjaga identitas data
// Jalankan lebih dulu sebelum 02_muat_data.cypher.
// Constraint unik otomatis membuat index pada properti nama.
// ============================================================

CREATE CONSTRAINT tanaman_nama IF NOT EXISTS FOR (t:Tanaman) REQUIRE t.nama IS UNIQUE;
CREATE CONSTRAINT kategori_nama IF NOT EXISTS FOR (k:Kategori) REQUIRE k.nama IS UNIQUE;
CREATE CONSTRAINT pengguna_nama IF NOT EXISTS FOR (p:Pengguna) REQUIRE p.nama IS UNIQUE;

// Periksa hasilnya: harus ada 3 constraint (tanaman_nama, kategori_nama, pengguna_nama)
SHOW CONSTRAINTS;

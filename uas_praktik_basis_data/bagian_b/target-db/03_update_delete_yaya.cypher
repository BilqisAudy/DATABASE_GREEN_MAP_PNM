// ============================================================
// UAS Praktik Basis Data | Bagian B.3: Operasi UPDATE dan DELETE terkendali
// Pengerjaan: Yaya Winda Salma (264311087)
// DBMS: Neo4j Desktop 2.3.1
// Jalankan perintah satu per satu, urut dari atas.
// ============================================================

// Neo4j: UPDATE berdasarkan penanda unik, lalu tampilkan

MATCH (r:Perawatan {kode_uji: 'UJI-03'})
SET r.jenis = 'Pemangkasan';

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan {kode_uji: 'UJI-03'})-[:PADA]->(t:Tanaman)
RETURN r.kode_uji, t.nama, u.nama, r.jenis, r.tanggal;

// Neo4j: DELETE data uji beserta relasinya, lalu buktikan sudah hilang (hasil 0)

MATCH (r:Perawatan {kode_uji: 'UJI-03'})
DETACH DELETE r;

MATCH (r:Perawatan {kode_uji: 'UJI-03'})
RETURN count(r) AS sisa;

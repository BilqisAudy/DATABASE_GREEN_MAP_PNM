// ============================================================
// UAS Praktik Basis Data | Bagian B.2: Operasi INSERT dan validasi relasi
// Pengerjaan: Bilqis Audynova Prasanty (264311063)
// DBMS: Neo4j Desktop 2.3.1
// Jalankan perintah satu per satu, urut dari atas.
// ============================================================

// Neo4j: tambah node beserta relasinya (jalankan satu kali), lalu buktikan

MATCH (t:Tanaman {nama: 'Trembesi'}), (u:Pengguna {nama: 'Pak Very'})
CREATE (u)-[:MELAKUKAN]->(r:Perawatan {kode_uji: 'UJI-01',
  tanggal: date('2026-12-14'), jenis: 'Pemupukan'})-[:PADA]->(t);

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan {kode_uji: 'UJI-01'})-[:PADA]->(t:Tanaman)
RETURN r.kode_uji, t.nama, u.nama, r.jenis, r.tanggal;

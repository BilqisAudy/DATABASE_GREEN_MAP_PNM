// ============================================================
// UAS Praktik Basis Data | Bagian B.2: Operasi INSERT dan validasi relasi
// Pengerjaan: Cindika Zahira Thitania Putri (264311064)
// DBMS: Neo4j Desktop 2.3.1
// Jalankan perintah satu per satu, urut dari atas.
// ============================================================

// Neo4j: tambah node beserta relasinya (jalankan satu kali), lalu buktikan

MATCH (t:Tanaman {nama: 'Lidah Buaya'}), (u:Pengguna {nama: 'Pak Joko'})
CREATE (u)-[:MELAKUKAN]->(r:Perawatan {kode_uji: 'UJI-02',
  tanggal: date('2026-12-14'), jenis: 'Pemupukan'})-[:PADA]->(t);

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan {kode_uji: 'UJI-02'})-[:PADA]->(t:Tanaman)
RETURN r.kode_uji, t.nama, u.nama, r.jenis, r.tanggal;

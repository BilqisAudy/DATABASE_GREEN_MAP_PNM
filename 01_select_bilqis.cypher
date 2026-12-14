// ============================================================
// UAS Praktik Basis Data | Bagian B.1: Operasi SELECT dengan relasi dan filter
// Pengerjaan: Bilqis Audynova Prasanty (264311063)
// DBMS: Neo4j Desktop 2.3.1
// ============================================================

// Neo4j

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan)-[:PADA]->(t:Tanaman {nama: 'Trembesi'})

RETURN t.nama AS tanaman, u.nama AS pengguna, u.peran AS peran, r.jenis AS tindakan, r.tanggal AS tanggal

ORDER BY tanggal;

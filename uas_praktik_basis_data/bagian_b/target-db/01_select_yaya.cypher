// ============================================================
// UAS Praktik Basis Data | Bagian B.1: Operasi SELECT dengan relasi dan filter
// Pengerjaan: Yaya Winda Salma (264311087)
// DBMS: Neo4j Desktop 2.3.1
// ============================================================

// Neo4j

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan)-[:PADA]->(t:Tanaman)

WHERE u.peran IN ['Dosen']

RETURN u.nama AS pengguna, u.peran AS peran, t.nama AS tanaman, r.jenis AS tindakan;

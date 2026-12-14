// ============================================================
// UAS Praktik Basis Data | Bagian B.1: Operasi SELECT dengan relasi dan filter
// Pengerjaan: Cindika Zahira Thitania Putri (264311064)
// DBMS: Neo4j Desktop 2.3.1
// ============================================================

// Neo4j

MATCH (u:Pengguna)-[:MELAKUKAN]->(r:Perawatan)-[:PADA]->(t:Tanaman)

WHERE u.peran IN ['Staf']

RETURN u.nama AS pengguna, u.peran AS peran, t.nama AS tanaman, r.jenis AS tindakan;

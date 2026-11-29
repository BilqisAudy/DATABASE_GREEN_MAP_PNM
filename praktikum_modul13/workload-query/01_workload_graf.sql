// ============================================================
// Query sesuai workload Graph: menelusuri hubungan beberapa node
// ============================================================

// W1. Siapa merawat tanaman apa, kapan, dan kategorinya (penelusuran 3 relasi)
MATCH (p:Pengguna)-[:MELAKUKAN]->(r:Perawatan)-[:PADA]->(t:Tanaman)-[:TERMASUK_KATEGORI]->(k:Kategori)
RETURN p.nama AS pengguna, r.jenis AS perawatan, r.tanggal AS tanggal, t.nama AS tanaman, k.nama AS kategori
ORDER BY tanggal;

// W2. Riwayat lengkap satu tanaman: laporan beserta pelapornya
MATCH (p:Pengguna)-[:MELAPORKAN]->(l:Laporan)-[:TENTANG]->(t:Tanaman {nama: 'Bougainvillea'})
RETURN t.nama AS tanaman, l.tanggal AS tanggal, l.kondisi AS laporan, p.nama AS pelapor
ORDER BY tanggal;

// W3. Jumlah laporan tiap tanaman, pengganti kolom total_laporan di MySQL
MATCH (t:Tanaman)
RETURN t.nama AS tanaman, COUNT { (t)<-[:TENTANG]-(:Laporan) } AS total_laporan
ORDER BY total_laporan DESC, tanaman;

// W4. Pelapor dan perawat untuk tanaman yang sama (penelusuran 4 relasi dua arah)
MATCH (pl:Pengguna)-[:MELAPORKAN]->(:Laporan)-[:TENTANG]->(t:Tanaman)<-[:PADA]-(:Perawatan)<-[:MELAKUKAN]-(pr:Pengguna)
RETURN DISTINCT t.nama AS tanaman, pl.nama AS pelapor, pr.nama AS perawat
ORDER BY tanaman, pelapor;

// W5. Tanaman dalam satu kategori yang sudah pernah dilaporkan bermasalah
MATCH (k:Kategori {nama: 'Pohon'})<-[:TERMASUK_KATEGORI]-(t:Tanaman)<-[:TENTANG]-(l:Laporan)
RETURN k.nama AS kategori, t.nama AS tanaman, l.kondisi AS laporan;

// W6. Rencana eksekusi dan biaya query W1 (isi bukti Rows dan DB Hits)
PROFILE
MATCH (p:Pengguna)-[:MELAKUKAN]->(r:Perawatan)-[:PADA]->(t:Tanaman)-[:TERMASUK_KATEGORI]->(k:Kategori)
RETURN p.nama, r.jenis, t.nama, k.nama;

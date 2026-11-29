// ============================================================
// Operasi CRUD pada Neo4j. Jalankan per blok, urut dari atas.
// Data uji 'Lidah Buaya' dihapus lagi di blok Delete supaya data kembali sama dengan MySQL.
// ============================================================

// ---------- CREATE ----------
// C1. Tambah tanaman baru beserta kategorinya
MATCH (k:Kategori {nama: 'Tanaman Obat'})
CREATE (t:Tanaman {nama: 'Lidah Buaya', kondisi: 'Terawat', latitude: -7.6302, longitude: 111.5243})-[:TERMASUK_KATEGORI]->(k)
RETURN t.nama AS tanaman, k.nama AS kategori;

// C2. Tambah perawatan pada tanaman itu
MATCH (p:Pengguna {nama: 'Pak Very'}), (t:Tanaman {nama: 'Lidah Buaya'})
CREATE (p)-[:MELAKUKAN]->(:Perawatan {jenis: 'Penyiraman', tanggal: date('2026-11-27')})-[:PADA]->(t);

// C3. Tambah laporan kondisi
MATCH (p:Pengguna {nama: 'Bilqis'}), (t:Tanaman {nama: 'Lidah Buaya'})
CREATE (p)-[:MELAPORKAN]->(:Laporan {tanggal: date('2026-11-27'), kondisi: 'Daun mulai kering'})-[:TENTANG]->(t);

// ---------- READ ----------
// R1. Semua tanaman beserta kategorinya
MATCH (t:Tanaman)-[:TERMASUK_KATEGORI]->(k:Kategori)
RETURN t.nama AS tanaman, k.nama AS kategori, t.kondisi AS kondisi
ORDER BY kategori, tanaman;

// R2. Perawatan dan laporan milik Lidah Buaya
MATCH (t:Tanaman {nama: 'Lidah Buaya'})
OPTIONAL MATCH (t)<-[:PADA]-(r:Perawatan)
OPTIONAL MATCH (t)<-[:TENTANG]-(l:Laporan)
RETURN t.nama AS tanaman, collect(DISTINCT r.jenis) AS perawatan, collect(DISTINCT l.kondisi) AS laporan;

// ---------- UPDATE ----------
// U1. Ubah kondisi tanaman
MATCH (t:Tanaman {nama: 'Bougainvillea'})
SET t.kondisi = 'Terawat'
RETURN t.nama AS tanaman, t.kondisi AS kondisi;

// U2. Kembalikan ke nilai awal (sama dengan MySQL)
MATCH (t:Tanaman {nama: 'Bougainvillea'})
SET t.kondisi = 'Perlu perawatan'
RETURN t.nama AS tanaman, t.kondisi AS kondisi;

// U3. Tambah properti baru pada satu node (skema fleksibel, tanpa ALTER TABLE)
MATCH (t:Tanaman {nama: 'Mahoni'})
SET t.tinggi_m = 20
RETURN t.nama AS tanaman, t.tinggi_m AS tinggi_m;

// U4. Hapus properti uji itu lagi
MATCH (t:Tanaman {nama: 'Mahoni'})
REMOVE t.tinggi_m
RETURN t.nama AS tanaman, t.tinggi_m AS tinggi_m;

// ---------- DELETE ----------
// D1. Hapus Lidah Buaya beserta perawatan dan laporannya
MATCH (t:Tanaman {nama: 'Lidah Buaya'})
OPTIONAL MATCH (t)<-[:PADA]-(r:Perawatan)
OPTIONAL MATCH (t)<-[:TENTANG]-(l:Laporan)
DETACH DELETE r, l, t;

// D2. Pastikan tinggal 4 tanaman
MATCH (t:Tanaman) RETURN count(t) AS jumlah_tanaman;

// D3. Percobaan hapus tanpa DETACH. Node masih punya relasi, sehingga Neo4j menolaknya (bukti integritas relasi)
MATCH (t:Tanaman {nama: 'Jahe'}) DELETE t;

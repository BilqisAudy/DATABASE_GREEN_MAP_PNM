// ============================================================
// Modul 15 | Unjuk kerja CRUD pada DBMS tujuan (Neo4j)
// Padanan MySQL: SELECT = MATCH ... RETURN, INSERT = CREATE,
//                UPDATE = MATCH ... SET,   DELETE = MATCH ... DETACH DELETE
// Data uji: tanaman 'Beringin' (tidak ada di data migrasi).
// Jalankan per blok, urut dari atas. Blok DELETE mengembalikan data
// ke kondisi awal: Tanaman 8, Pengguna 6, Perawatan 7, Laporan 6, Kategori 3.
// Jangan jalankan blok INSERT dua kali.
// ============================================================

// ---------- SELECT (sebelum perubahan) ----------
// S1. Tanaman dengan kategori Pohon. Harapan: Angsana, Mahoni, Trembesi
MATCH (t:Tanaman)-[:TERMASUK_KATEGORI]->(k:Kategori)
WHERE k.nama = 'Pohon'
RETURN k.nama AS kategori, t.nama AS tanaman, t.kondisi AS kondisi
ORDER BY tanaman;

// S2. Tanaman yang perlu perawatan. Harapan: Bougainvillea, Kunyit
MATCH (t:Tanaman)
WHERE t.kondisi = 'Perlu perawatan'
RETURN t.nama AS tanaman, t.kondisi AS kondisi
ORDER BY tanaman;

// ---------- INSERT ----------
// I1. Tambah tanaman baru beserta kategorinya
MATCH (k:Kategori {nama: 'Pohon'})
CREATE (t:Tanaman {nama: 'Beringin', kondisi: 'Terawat', latitude: -7.6306, longitude: 111.5247})-[:TERMASUK_KATEGORI]->(k)
RETURN t.nama AS tanaman, k.nama AS kategori;

// I2. Tambah perawatan pada tanaman itu
MATCH (p:Pengguna {nama: 'Pak Very'}), (t:Tanaman {nama: 'Beringin'})
CREATE (p)-[:MELAKUKAN]->(:Perawatan {jenis: 'Penyiraman', tanggal: date('2026-12-09')})-[:PADA]->(t);

// I3. Tambah laporan kondisi
MATCH (p:Pengguna {nama: 'Pak Very'}), (t:Tanaman {nama: 'Beringin'})
CREATE (p)-[:MELAPORKAN]->(:Laporan {tanggal: date('2026-12-09'), kondisi: 'Daun mulai kering'})-[:TENTANG]->(t);

// S3. Verifikasi INSERT: Beringin beserta perawatan dan laporannya
MATCH (t:Tanaman {nama: 'Beringin'})
OPTIONAL MATCH (t)<-[:PADA]-(r:Perawatan)
OPTIONAL MATCH (t)<-[:TENTANG]-(l:Laporan)
RETURN t.nama AS tanaman, t.kondisi AS kondisi, collect(DISTINCT r.jenis) AS perawatan, collect(DISTINCT l.kondisi) AS laporan;

// ---------- UPDATE ----------
// U1. Ubah kondisi tanaman
MATCH (t:Tanaman {nama: 'Beringin'})
SET t.kondisi = 'Perlu perawatan'
RETURN t.nama AS tanaman, t.kondisi AS kondisi;

// U2. Tambah properti baru pada satu node (skema fleksibel, tanpa ALTER TABLE)
MATCH (t:Tanaman {nama: 'Beringin'})
SET t.tinggi_m = 15
RETURN t.nama AS tanaman, t.kondisi AS kondisi, t.tinggi_m AS tinggi_m;

// S4. Verifikasi UPDATE: tanaman yang perlu perawatan sekarang termasuk Beringin
MATCH (t:Tanaman)
WHERE t.kondisi = 'Perlu perawatan'
RETURN t.nama AS tanaman, t.kondisi AS kondisi
ORDER BY tanaman;

// ---------- DELETE ----------
// D1. Hapus Beringin beserta perawatan dan laporannya (DETACH DELETE menghapus relasinya)
MATCH (t:Tanaman {nama: 'Beringin'})
OPTIONAL MATCH (t)<-[:PADA]-(r:Perawatan)
OPTIONAL MATCH (t)<-[:TENTANG]-(l:Laporan)
DETACH DELETE r, l, t;

// S5. Verifikasi DELETE: Beringin sudah tidak ada. Harapan: 0
MATCH (t:Tanaman {nama: 'Beringin'}) RETURN count(t) AS jumlah_beringin;

// S6. Jumlah node kembali seperti semula. Harapan: Kategori 3, Laporan 6, Pengguna 6, Perawatan 7, Tanaman 8
MATCH (n)
WHERE any(l IN labels(n) WHERE l IN ['Tanaman', 'Pengguna', 'Perawatan', 'Laporan', 'Kategori'])
RETURN labels(n)[0] AS node, count(*) AS jumlah
ORDER BY node;

// ---------- Tambahan (opsional): bukti integritas ----------
// D2. DELETE tanpa DETACH pada node yang masih punya relasi ditolak Neo4j (perintah ini akan menampilkan error, itu yang diharapkan)
MATCH (t:Tanaman {nama: 'Jahe'}) DELETE t;

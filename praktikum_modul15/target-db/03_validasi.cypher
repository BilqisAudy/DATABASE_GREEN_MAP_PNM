// ============================================================
// Modul 15 | Validasi database Neo4j terhadap data sumber MySQL
// ============================================================

// 1. Jumlah node. Harapan: Kategori 3, Laporan 6, Pengguna 6, Perawatan 7, Tanaman 8
MATCH (n)
WHERE any(l IN labels(n) WHERE l IN ['Tanaman', 'Pengguna', 'Perawatan', 'Laporan', 'Kategori'])
RETURN labels(n)[0] AS node, count(*) AS jumlah
ORDER BY node;

// 2. Jumlah relasi. Harapan: MELAKUKAN 7, MELAPORKAN 6, PADA 7, TENTANG 6, TERMASUK_KATEGORI 8
MATCH ()-[r]->()
WHERE type(r) IN ['MELAKUKAN', 'PADA', 'MELAPORKAN', 'TENTANG', 'TERMASUK_KATEGORI']
RETURN type(r) AS relasi, count(*) AS jumlah
ORDER BY relasi;

// 3. Pembanding kolom total_laporan di MySQL.
// Harapan: Angsana 1, Bougainvillea 2, Jahe 0, Kamboja 1, Kunyit 1, Lidah Buaya 0, Mahoni 0, Trembesi 1
MATCH (t:Tanaman)
RETURN t.nama AS tanaman, COUNT { (t)<-[:TENTANG]-(:Laporan) } AS total_laporan_graf
ORDER BY tanaman;

// 4. Data menggantung. Setiap query harus menghasilkan 0.
MATCH (r:Perawatan) WHERE NOT EXISTS { (r)-[:PADA]->(:Tanaman) }
RETURN count(r) AS perawatan_tanpa_tanaman;

MATCH (l:Laporan) WHERE NOT EXISTS { (l)-[:TENTANG]->(:Tanaman) }
RETURN count(l) AS laporan_tanpa_tanaman;

MATCH (t:Tanaman) WHERE NOT EXISTS { (t)-[:TERMASUK_KATEGORI]->(:Kategori) }
RETURN count(t) AS tanaman_tanpa_kategori;

// 5. Relasi kategori ganda. Harus kosong (setiap tanaman hanya punya satu kategori).
MATCH (t:Tanaman)-[r:TERMASUK_KATEGORI]->(:Kategori)
WITH t, count(r) AS jumlah_relasi
WHERE jumlah_relasi > 1
RETURN t.nama AS tanaman, jumlah_relasi;

// 6. Tampilan graf tanaman dan kategori (buka tab Graph; 11 node dan 8 relasi).
// Di panel Results overview, ubah caption node Tanaman ke properti nama supaya yang tampil nama tanaman.
MATCH (t:Tanaman)-[r:TERMASUK_KATEGORI]->(k:Kategori) RETURN t, r, k;

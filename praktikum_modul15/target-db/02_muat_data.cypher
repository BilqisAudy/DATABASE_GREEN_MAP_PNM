// ============================================================
// Modul 15 | Pemuatan ulang data Green Map PNM ke Neo4j (DBMS tujuan)
// Data sama dengan MySQL setelah mysql/02_data_tambahan.sql:
//   Tanaman 8, Pengguna 6, Perawatan 7, Laporan 6, Kategori 3.
// Aman diulang: blok 0 membersihkan data Green Map lama lebih dulu.
// Prasyarat: jalankan 01_constraint.cypher.
// Jalankan satu blok per satu, urut dari atas.
// ============================================================

// 0. Bersihkan data Green Map lama (label lain di instance tidak disentuh)
MATCH (n:Tanaman|Kategori|Pengguna|Perawatan|Laporan) DETACH DELETE n;

// 1. Tanaman + Kategori + relasi TERMASUK_KATEGORI + atribut khusus (dari tanaman_objek)
UNWIND [
  {nama: 'Trembesi', jenis: 'Pohon', kondisi: 'Terawat', latitude: -7.6298, longitude: 111.5239, atribut: {tinggi_m: 13}},
  {nama: 'Mahoni', jenis: 'Pohon', kondisi: 'Terawat', latitude: -7.6299, longitude: 111.5240, atribut: {}},
  {nama: 'Bougainvillea', jenis: 'Tanaman Hias', kondisi: 'Perlu perawatan', latitude: -7.6300, longitude: 111.5241, atribut: {warna_bunga: 'magenta'}},
  {nama: 'Jahe', jenis: 'Tanaman Obat', kondisi: 'Terawat', latitude: -7.6301, longitude: 111.5242, atribut: {khasiat: ['anti-mual', 'hangat'], bagian_dipakai: 'rimpang'}},
  {nama: 'Angsana', jenis: 'Pohon', kondisi: 'Terawat', latitude: -7.6302, longitude: 111.5243, atribut: {}},
  {nama: 'Kamboja', jenis: 'Tanaman Hias', kondisi: 'Terawat', latitude: -7.6303, longitude: 111.5244, atribut: {}},
  {nama: 'Lidah Buaya', jenis: 'Tanaman Obat', kondisi: 'Terawat', latitude: -7.6304, longitude: 111.5245, atribut: {}},
  {nama: 'Kunyit', jenis: 'Tanaman Obat', kondisi: 'Perlu perawatan', latitude: -7.6305, longitude: 111.5246, atribut: {}}
] AS r
CREATE (t:Tanaman {nama: r.nama, kondisi: r.kondisi, latitude: r.latitude, longitude: r.longitude})
SET t += r.atribut
MERGE (k:Kategori {nama: r.jenis})
CREATE (t)-[:TERMASUK_KATEGORI]->(k);

// 2. Pengguna
UNWIND [
  {nama: 'Bilqis', peran: 'Mahasiswa'},
  {nama: 'Cindika', peran: 'Mahasiswa'},
  {nama: 'Yaya', peran: 'Mahasiswa'},
  {nama: 'Pak Very', peran: 'Pengelola'},
  {nama: 'Bu Rina', peran: 'Dosen'},
  {nama: 'Pak Joko', peran: 'Staf'}
] AS r
CREATE (:Pengguna {nama: r.nama, peran: r.peran});

// 3. Perawatan + relasi MELAKUKAN dan PADA
UNWIND [
  {tanaman: 'Trembesi', pengguna: 'Pak Very', tanggal: '2026-10-01', jenis: 'Penyiraman'},
  {tanaman: 'Trembesi', pengguna: 'Pak Very', tanggal: '2026-10-15', jenis: 'Pemangkasan'},
  {tanaman: 'Bougainvillea', pengguna: 'Pak Very', tanggal: '2026-10-20', jenis: 'Pemupukan'},
  {tanaman: 'Mahoni', pengguna: 'Pak Very', tanggal: '2026-10-22', jenis: 'Penyiraman'},
  {tanaman: 'Angsana', pengguna: 'Bu Rina', tanggal: '2026-11-10', jenis: 'Penyiraman'},
  {tanaman: 'Lidah Buaya', pengguna: 'Pak Joko', tanggal: '2026-11-11', jenis: 'Pemupukan'},
  {tanaman: 'Kamboja', pengguna: 'Pak Very', tanggal: '2026-11-12', jenis: 'Pemangkasan'}
] AS r
MATCH (p:Pengguna {nama: r.pengguna}), (t:Tanaman {nama: r.tanaman})
CREATE (p)-[:MELAKUKAN]->(:Perawatan {jenis: r.jenis, tanggal: date(r.tanggal)})-[:PADA]->(t);

// 4. Laporan + relasi MELAPORKAN dan TENTANG
UNWIND [
  {tanaman: 'Bougainvillea', pengguna: 'Bilqis', tanggal: '2026-10-18', kondisi: 'Daun layu'},
  {tanaman: 'Bougainvillea', pengguna: 'Cindika', tanggal: '2026-10-19', kondisi: 'Daun menguning'},
  {tanaman: 'Trembesi', pengguna: 'Yaya', tanggal: '2026-10-25', kondisi: 'Cabang patah'},
  {tanaman: 'Angsana', pengguna: 'Bilqis', tanggal: '2026-11-13', kondisi: 'Daun menguning ringan'},
  {tanaman: 'Kunyit', pengguna: 'Cindika', tanggal: '2026-11-14', kondisi: 'Tanaman perlu disiram'},
  {tanaman: 'Kamboja', pengguna: 'Yaya', tanggal: '2026-11-15', kondisi: 'Bunga mulai layu'}
] AS r
MATCH (p:Pengguna {nama: r.pengguna}), (t:Tanaman {nama: r.tanaman})
CREATE (p)-[:MELAPORKAN]->(:Laporan {tanggal: date(r.tanggal), kondisi: r.kondisi})-[:TENTANG]->(t);

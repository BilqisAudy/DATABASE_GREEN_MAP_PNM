# Lembar Kerja Praktikum Modul 15 | Proyek Perancangan Basis Data

Kelompok 15 · Green Map PNM · Kelas 1C D4 TRPL

## A. Identitas Proyek Kelompok

|Komponen|Keterangan|
|-|-|
|Nama kelompok|Kelompok 15|
|Anggota kelompok (NIM \& Nama)|264311063 Bilqis Audynova Prasanty; 264311064 Cindika Zahira Thitania Putri; 264311087 Yaya Winda Salma|
|Objek \& proses bisnis organisasi|Sistem pemetaan dan identifikasi tanaman Kampus 2 PNM (Green Map PNM): pendataan tanaman, perawatan, dan pelaporan kondisi|
|DBMS sumber|MySQL 8.0|
|DBMS tujuan migrasi|Neo4j Desktop 2.3.1 (graph database)|
|Tautan repositori Git|https://github.com/BilqisAudy/DATABASE\_GREEN\_MAP\_PNM/tree/main/praktikum\_modul15|

## B. Pemetaan Proses Bisnis ke Struktur Database

|No.|Proses Bisnis Utama|Tabel di MySQL|Struktur / Koleksi di DBMS Tujuan|
|-|-|-|-|
|1|Pendataan dan pemetaan tanaman|tanaman, tanaman\_objek|Node `:Tanaman`, node `:Kategori`, relasi `TERMASUK\_KATEGORI`|
|2|Perawatan tanaman|perawatan|Node `:Perawatan`, relasi `MELAKUKAN` dan `PADA`|
|3|Pelaporan kondisi tanaman|laporan\_kondisi|Node `:Laporan`, relasi `MELAPORKAN` dan `TENTANG`|

## C. Bukti Unjuk Kerja CRUD pada DBMS Tujuan (Neo4j)

Skrip lengkap: `target-db/04\_crud.cypher`. Screenshot: `evidence/crud/`.

|Operasi|Perintah yang Dijalankan|Hasil / Kondisi Data Setelah Eksekusi|
|-|-|-|
|**SELECT**|`MATCH (t:Tanaman)-\[:TERMASUK\_KATEGORI]->(k:Kategori) WHERE k.nama = 'Pohon' RETURN ...`|Kategori Pohon menghasilkan 3 tanaman: Angsana, Mahoni, Trembesi (semuanya Terawat). Filter kondisi Perlu perawatan menghasilkan Bougainvillea dan Kunyit. Bukti: `evidence/crud/01\_select\_pohon.png`, `01b\_select\_perlu\_perawatan.png`|
|**INSERT**|`MATCH (k:Kategori {nama: 'Pohon'}) CREATE (t:Tanaman {nama: 'Beringin', ...})-\[:TERMASUK\_KATEGORI]->(k)`|Node Beringin terbentuk dan terhubung ke kategori Pohon. Perawatan (Penyiraman) dan laporan (Daun mulai kering) oleh Pak Very ikut terbentuk, masing-masing 1 node dan 2 relasi. Bukti: `02\_insert\_tanaman.png`, `03a\_insert\_perawatan.png`, `03b\_insert\_laporan.png`, `04\_select\_hasil\_insert.png`|
|**UPDATE**|`MATCH (t:Tanaman {nama: 'Beringin'}) SET t.kondisi = 'Perlu perawatan'`|Kondisi Beringin berubah menjadi Perlu perawatan dan properti baru tinggi\_m = 15 bertambah. Tanaman yang perlu perawatan kini Beringin, Bougainvillea, dan Kunyit. Bukti: `05\_update\_kondisi.png`, `06\_select\_hasil\_update.png`|
|**DELETE**|`MATCH (t:Tanaman {nama: 'Beringin'}) ... DETACH DELETE r, l, t`|Neo4j menghapus 3 node dan 5 relasi. Jumlah Beringin menjadi 0, dan jumlah node kembali Kategori 3, Laporan 6, Pengguna 6, Perawatan 7, Tanaman 8. Bukti: `07\_delete.png`, `08a\_jumlah\_beringin.png`, `08\_select\_hasil\_delete.png`|

## D. Post-Test

Jawaban lengkap (3 soal) ada pada dokumen Word Lembar Kerja Modul 15. Ringkasannya:

1. **Keterkaitan proses bisnis dan struktur database.** Tiga proses bisnis (pendataan tanaman, perawatan, pelaporan kondisi) masing-masing punya wadah data sendiri: tabel `tanaman`, `perawatan`, `laporan\_kondisi` di MySQL, dan node `Tanaman`/`Kategori`, `Perawatan`, `Laporan` di Neo4j. Pelaku proses (`pengguna`) terhubung lewat foreign key di MySQL dan relasi `MELAKUKAN` dan `MELAPORKAN` di Neo4j.
2. **Perbedaan CRUD.** MySQL: `SELECT`, `INSERT`, `UPDATE`, `DELETE` pada baris dengan skema tetap dan `JOIN`. Neo4j: `MATCH ... RETURN`, `CREATE`, `MATCH ... SET`, `MATCH ... DETACH DELETE` pada node dan relasi; `DETACH` wajib untuk menghapus node yang masih berelasi.
3. **Kendala.** Jumlah node tidak cocok karena node uji sisa, relasi ganda saat skrip dijalankan dua kali, penghapusan node tanpa `DETACH` ditolak, dan caption graf menampilkan angka bukan nama. Semuanya diselesaikan dan tercatat di Word.


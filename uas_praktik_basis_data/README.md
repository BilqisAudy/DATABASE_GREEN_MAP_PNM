# UAS Praktik Basis Data — Green Map PNM

Ujian Akhir Semester (Sesi 16) mata kuliah Praktik Basis Data, D4 Teknologi Rekayasa Perangkat Lunak (TRPL), Politeknik Negeri Madiun.

## Anggota kelompok

|Nama|NIM|
|-|-|
|Bilqis Audynova Prasanty|264311063|
|Cindika Zahira Thitania Putri|264311064|
|Yaya Winda Salma|264311087|

## Proyek

Green Map PNM adalah sistem pemetaan dan identifikasi tanaman Kampus 2 Politeknik Negeri Madiun. Proses bisnis yang dibahas adalah perawatan tanaman (pelaporan kondisi, tindak lanjut pengelola, dan pencatatan perawatan).

* DBMS sumber: MySQL 8.0 (`db\_green\_map\_pnm`, phpMyAdmin)
* DBMS tujuan: Neo4j Desktop 2.3.1 (graph database)
* Data awal pada kedua DBMS: tanaman 8, pengguna 6, perawatan 7, laporan 6

## Struktur repositori

```
uas\_praktik\_basis\_data/
├── README.md
├── bagian\_a/
│   └── identifikasi\_dan\_rancangan.md      # A.1 proses bisnis, A.2 struktur tabel, A.3 pemetaan ke Neo4j
├── bagian\_b/
│   ├── mysql/                             # skrip uji di MySQL (per soal, per anggota)
│   └── target-db/                         # skrip uji di Neo4j (per soal, per anggota)
├── evidence/                              # screenshot hasil eksekusi
│   ├── b1\_select/
│   ├── b2\_insert/
│   ├── b3\_update\_delete/
│   └── README.md                          # daftar dan keterangan tiap screenshot
└── docs/
    └── UAS\_Bagian\_A\_Kelompok.pdf         # laporan Bagian A dan B
```

## Isi tiap bagian

|Bagian|Isi|Berkas|
|-|-|-|
|A.1|Alur proses bisnis, aktor, data, dan aturan bisnis|`bagian\_a/identifikasi\_dan\_rancangan.md`|
|A.2|Struktur tabel, PK, FK, dan tipe data|`bagian\_a/identifikasi\_dan\_rancangan.md`|
|A.3|Pemetaan MySQL ke Neo4j dan penyesuaian rancangan|`bagian\_a/identifikasi\_dan\_rancangan.md`|
|B.1|SELECT dengan relasi dan filter|`bagian\_b/\*/01\_select\_<nama>`|
|B.2|INSERT dan validasi relasi (uji foreign key / constraint)|`bagian\_b/\*/02\_insert\_<nama>`|
|B.3|UPDATE dan DELETE terkendali|`bagian\_b/\*/03\_update\_delete\_<nama>`|

Setiap anggota menguji data miliknya sendiri pada kedua DBMS:

|Anggota|Filter B.1|Data uji B.2 dan B.3 (MySQL)|Penanda uji (Neo4j)|
|-|-|-|-|
|Bilqis|tanaman Trembesi|`id\_perawatan = 101`|`kode\_uji: 'UJI-01'`|
|Cindika|pengguna berperan Staf|`id\_perawatan = 102`|`kode\_uji: 'UJI-02'`|
|Yaya|pengguna berperan Dosen|`id\_perawatan = 103`|`kode\_uji: 'UJI-03'`|

## Cara menjalankan

1. Pastikan MySQL berisi database `db\_green\_map\_pnm` dan Neo4j berisi data Green Map PNM (tanaman 8, pengguna 6, perawatan 7, laporan 6).
2. Jalankan skrip dari folder `bagian\_b/mysql/` di phpMyAdmin (tab SQL), dan skrip dari `bagian\_b/target-db/` di Neo4j Desktop (Query). Jalankan perintah satu per satu, urut dari atas.
3. Urutan per anggota: `01\_select` → `02\_insert` → `03\_update\_delete`.
4. Skrip `03\_update\_delete` menghapus data uji, sehingga jumlah data kembali seperti semula.

## Catatan

* Uji foreign key pada B.2 sengaja menghasilkan error `#1452` karena tanaman dengan id 999 tidak ada. Itu menjadi bukti bahwa foreign key menjaga integritas data.
* Di Neo4j, data uji ditandai properti `kode\_uji` agar UPDATE dan DELETE hanya mengenai node uji milik masing-masing anggota.
* MySQL dan Neo4j berdiri sendiri. Migrasi adalah penyalinan satu kali, sehingga perubahan di satu DBMS tidak otomatis muncul di DBMS lainnya.
* Screenshot Cindika pada MySQL tampil dengan nama database `green\_map\_pnm\_fiks`, sedangkan skrip memakai `db\_green\_map\_pnm`. Isi tabelnya sama.


# Analisis performa dan trade-off DBMS tambahan

> Bagian "Hasil pengujian" diisi setelah query dijalankan dan screenshot terkumpul.
> Bagian "Analisis DBMS tambahan" berasal dari hasil implementasi Modul 13.

## 1\. Hasil pengujian optimisasi

Pengujian memakai tabel `laporan\_kondisi\_uji` (20.000 baris tiruan: 400 diproses, 1.600 diterima, 18.000 selesai) pada MySQL 8.0 di phpMyAdmin.

|Indikator|Sebelum|Sesudah|
|-|-|-|
|Query|`SELECT \*` + JOIN + `WHERE status = 'diproses'`|Kolom terpilih + JOIN + `WHERE status = 'diproses'` + indeks `idx\_uji\_status`|
|Access type|tanaman: ALL (4 baris); laporan: ref|laporan: ref; tanaman: eq\_ref|
|Indeks digunakan|`id\_tanaman` (indeks foreign key)|`idx\_uji\_status`; PRIMARY pada tanaman|
|Estimasi rows|laporan 4850 per putaran; estimasi join 6467; cost 2231,85|laporan 400; tanaman 1; cost 252,75|
|Extra|Using where|Using index condition|
|Waktu aktual (EXPLAIN ANALYZE, 3 percobaan)|37,931 / 36,761 / 40,269 ms (rata-rata 38,32 ms)|1,480 / 2,109 / 1,480 ms (rata-rata 1,69 ms)|
|Kesimpulan|Indeks id\_tanaman tidak membantu menyaring status, sehingga sekitar 20.000 baris dibaca lalu disaring menjadi 400|Indeks status langsung menuju 400 baris yang cocok; waktu aktual turun sekitar 23 kali pada pengujian ini|

Query agregasi (`COUNT(\*) ... GROUP BY id\_tanaman`): sebelum type `index`, key `id\_tanaman`, rows 19402, Using where; sesudah type `ref`, key `idx\_uji\_status`, rows 400, Using index condition dan Using temporary.

Uji pembanding (`status = 'selesai'`, 18.000 dari 20.000 baris): MySQL tetap memakai `idx\_uji\_status` (type ref, rows estimasi 9892, Using index condition). Hasil ini berbeda dari dugaan awal kelompok bahwa indeks tidak akan dipakai. Estimasi 9892 juga jauh dari jumlah sebenarnya (18.000), sehingga rows hanya perlu dibaca sebagai estimasi.

Catatan: perbaikan kolom (menghindari `SELECT \*`) dan pembuatan indeks dilakukan bersamaan, sehingga pengaruh masing-masing belum dipisahkan. Penurunan terbesar diduga berasal dari indeks, karena baris yang dibaca turun dari sekitar 20.000 menjadi 400. Hasil waktu dipengaruhi cache, ukuran data, dan kondisi komputer.

## 2\. Hasil pengujian transaksi

|Skenario|Hasil|
|-|-|
|UPDATE + COMMIT|Perubahan tersimpan|
|UPDATE + ROLLBACK|Data kembali ke kondisi awal|
|Beberapa operasi + COMMIT|Insert laporan dan pembaruan total\_laporan tersimpan bersama|

## 3\. Analisis DBMS tambahan (Neo4j)

1. **Workload yang paling sesuai:** penelusuran hubungan antardata, misalnya siapa merawat tanaman apa dan siapa melaporkan kondisinya. Di MySQL pertanyaan ini membutuhkan JOIN di beberapa tabel; di Neo4j cukup satu pola MATCH (workload W4 pada Modul 13 menghasilkan 3 baris yang benar).
2. **Kelebihan dibanding MySQL:** relasi disimpan langsung, query hubungan lebih ringkas, properti node fleksibel (Mahoni tanpa properti kosong), dan hubungan dapat divisualisasikan.
3. **Keterbatasan:** tidak ada foreign key dan enum, tidak ada trigger bawaan, data berada di dua sistem sehingga perlu sinkronisasi, dan tim perlu mempelajari Cypher. Keunggulan kecepatan Neo4j belum dibuktikan pada data sebesar ini.
4. **Data yang tetap di MySQL:** total\_laporan, foto, foto\_laporan, manfaat, dan cara\_perawatan. Foto dan teks panjang tidak dipakai untuk menelusuri hubungan, dan MySQL tetap menjadi sumber utama dan arsip.
5. **Pembagian tanggung jawab:** MySQL menangani penyimpanan utama, perubahan data, transaksi, dan rekap. Neo4j menangani penelusuran relasi dan visualisasi. Perubahan dimulai dari MySQL lalu disalin ke Neo4j.


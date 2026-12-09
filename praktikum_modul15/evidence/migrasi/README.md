# Bukti data sumber dan hasil migrasi

|Berkas|Isi|
|-|-|
|`01\_mysql\_jumlah\_data.png`|Hasil `mysql/03\_cek\_jumlah.sql`: tanaman 8, pengguna 6, perawatan 7, laporan\_kondisi 6, tanaman\_objek 3|
|`02\_neo4j\_constraint.png`|`SHOW CONSTRAINTS`: tiga constraint unik (Kategori, Pengguna, Tanaman)|
|`03\_neo4j\_validasi\_node.png`|Jumlah node: Kategori 3, Laporan 6, Pengguna 6, Perawatan 7, Tanaman 8|
|`04\_neo4j\_validasi\_relasi.png`|Jumlah relasi: MELAKUKAN 7, MELAPORKAN 6, PADA 7, TENTANG 6, TERMASUK\_KATEGORI 8|
|`05\_neo4j\_graf.png`|Graf tanaman dan kategori: 11 node dan 8 relasi (query nomor 6 di `target-db/03\_validasi.cypher`)|
|`06\_muat\_0\_reset.png`|`target-db/02\_muat\_data.cypher` blok 0: data Green Map lama dibersihkan|
|`07\_muat\_1\_tanaman\_kategori.png`|Blok 1: 11 node (8 tanaman, 3 kategori) dan 8 relasi|
|`08\_muat\_2\_pengguna.png`|Blok 2: 6 node pengguna|
|`09\_muat\_3\_perawatan.png`|Blok 3: 7 node perawatan dan 14 relasi|
|`10\_muat\_4\_laporan.png`|Blok 4: 6 node laporan dan 12 relasi|




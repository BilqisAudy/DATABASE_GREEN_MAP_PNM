# Evidence (screenshot hasil eksekusi)

Nama berkas: `<anggota>\_<dbms>\_<nomor>`. Setiap screenshot berasal dari eksekusi skrip di folder `bagian\_b/`.

## B.1 SELECT dengan relasi dan filter

|Berkas|Isi|
|-|-|
|`bilqis\_mysql\_1.png`|Hasil SELECT di MySQL: Trembesi dirawat Pak Very, 2 baris (Penyiraman 2026-10-01 dan Pemangkasan 2026-10-15)|
|`bilqis\_neo4j\_1.png`|Hasil SELECT yang sama di Neo4j, 2 baris|
|`cindika\_mysql\_1.jpg`|Hasil SELECT di MySQL dengan filter peran Staf: Pak Joko, Lidah Buaya, Pemupukan|
|`cindika\_neo4j\_1.jpg`|Hasil SELECT yang sama di Neo4j|
|`yaya\_mysql\_1.jpg`|Hasil SELECT di MySQL dengan filter peran Dosen: Bu Rina, Angsana, Penyiraman|
|`yaya\_neo4j\_1.jpg`|Hasil SELECT yang sama di Neo4j|

## B.2 INSERT dan validasi relasi

|Berkas|Isi|
|-|-|
|`bilqis\_mysql\_1.png`|INSERT perawatan id 101 (Trembesi, Pak Very) berhasil dan SELECT pembuktian di MySQL|
|`bilqis\_uji\_fk\_1.png`|Uji foreign key: INSERT dengan id\_tanaman 999 ditolak, error #1452|
|`bilqis\_neo4j\_1.png`|Neo4j: CREATE node Perawatan UJI-01 dan SELECT pembuktian dieksekusi sukses|
|`bilqis\_neo4j\_2.png`|Neo4j: hasil UJI-01 (Trembesi, Pak Very, Pemupukan, 2026-12-14)|
|`cindika\_mysql\_1.png`|INSERT perawatan id 102 (Lidah Buaya, Pak Joko) berhasil dan SELECT pembuktian di MySQL|
|`cindika\_uji\_fk\_1.png`|Uji foreign key: INSERT dengan id\_tanaman 999 ditolak, error #1452|
|`cindika\_neo4j\_1.png`|Neo4j: CREATE node Perawatan UJI-02 dan SELECT pembuktian dieksekusi sukses|
|`cindika\_neo4j\_2.png`|Neo4j: hasil UJI-02 (Lidah Buaya, Pak Joko, Pemupukan, 2026-12-14)|
|`yaya\_mysql\_1.png`|INSERT perawatan id 103 (Angsana, Bu Rina) berhasil dan SELECT pembuktian di MySQL|
|`yaya\_uji\_fk\_1.png`|Uji foreign key: INSERT dengan id\_tanaman 999 ditolak, error #1452|
|`yaya\_neo4j\_1.png`|Neo4j: CREATE node Perawatan UJI-03 dan SELECT pembuktian dieksekusi sukses|
|`yaya\_neo4j\_2.png`|Neo4j: hasil UJI-03 (Angsana, Bu Rina, Pemupukan, 2026-12-14)|

## B.3 UPDATE dan DELETE terkendali

|Berkas|Isi|
|-|-|
|`bilqis\_mysql\_1.png`|MySQL: UPDATE id 101 menjadi Pemangkasan, lalu SELECT pembuktian|
|`bilqis\_mysql\_2.png`|MySQL: DELETE id 101, lalu COUNT sisa = 0|
|`bilqis\_neo4j\_1.png`|Neo4j: UPDATE UJI-01 dan SELECT dieksekusi sukses|
|`bilqis\_neo4j\_2.png`|Neo4j: UPDATE selesai (Set 1 property)|
|`bilqis\_neo4j\_3.png`|Neo4j: hasil UJI-01 berubah menjadi Pemangkasan|
|`bilqis\_neo4j\_4.png`|Neo4j: DETACH DELETE UJI-01 dan COUNT dieksekusi sukses|
|`bilqis\_neo4j\_5.png`|Neo4j: Deleted 1 node, deleted 2 relationships|
|`bilqis\_neo4j\_6.png`|Neo4j: COUNT sisa = 0|
|`cindika\_mysql\_1.png`|MySQL: UPDATE id 102 menjadi Pemangkasan, lalu SELECT pembuktian|
|`cindika\_mysql\_2.png`|MySQL: DELETE id 102, lalu COUNT sisa = 0|
|`cindika\_neo4j\_1.png`|Neo4j: UPDATE UJI-02 dan SELECT dieksekusi sukses|
|`cindika\_neo4j\_2.png`|Neo4j: DETACH DELETE UJI-02 dan COUNT dieksekusi sukses|
|`yaya\_mysql\_1.png`|MySQL: UPDATE id 103 menjadi Pemangkasan, lalu SELECT pembuktian|
|`yaya\_mysql\_2.png`|MySQL: DELETE id 103, lalu COUNT sisa = 0|
|`yaya\_neo4j\_1.png`|Neo4j: UPDATE UJI-03 dan SELECT dieksekusi sukses|
|`yaya\_neo4j\_2.png`|Neo4j: hasil UJI-03 berubah menjadi Pemangkasan|
|`yaya\_neo4j\_3.png`|Neo4j: DETACH DELETE UJI-03, lalu COUNT sisa = 0|




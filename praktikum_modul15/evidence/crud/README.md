# Bukti unjuk kerja CRUD pada Neo4j

Skrip: `target-db/04_crud.cypher`. Semua screenshot diambil di Neo4j Desktop (tab Query).

| Berkas | Blok | Isi |
| --- | --- | --- |
| `01_select_pohon.png` | S1 | SELECT tanaman kategori Pohon: Angsana, Mahoni, Trembesi |
| `01b_select_perlu_perawatan.png` | S2 | SELECT tanaman kondisi Perlu perawatan: Bougainvillea, Kunyit |
| `02_insert_tanaman.png` | I1 | INSERT tanaman Beringin beserta relasi ke kategori Pohon |
| `03a_insert_perawatan.png` | I2 | INSERT perawatan untuk Beringin (1 node, 2 relasi) |
| `03b_insert_laporan.png` | I3 | INSERT laporan untuk Beringin (1 node, 2 relasi) |
| `04_select_hasil_insert.png` | S3 | Verifikasi INSERT: Beringin, perawatan Penyiraman, laporan Daun mulai kering |
| `05_update_kondisi.png` | U1, U2 | UPDATE kondisi menjadi Perlu perawatan dan tambah properti tinggi_m = 15 |
| `06_select_hasil_update.png` | S4 | Verifikasi UPDATE: Beringin, Bougainvillea, Kunyit perlu perawatan |
| `07_delete.png` | D1 | DELETE Beringin beserta perawatan dan laporannya (3 node, 5 relasi) |
| `08a_jumlah_beringin.png` | S5 | Verifikasi DELETE: jumlah Beringin 0 |
| `08_select_hasil_delete.png` | S6 | Jumlah node kembali: Kategori 3, Laporan 6, Pengguna 6, Perawatan 7, Tanaman 8 |
| `09_delete_tanpa_detach.png` | D2 | DELETE tanpa DETACH ditolak (G1001 Dependent object error) |

Catatan: notifikasi 03N90 (Cartesian product) pada INSERT perawatan dan laporan muncul karena dua pola MATCH tidak saling terhubung. Hasilnya tetap benar karena tiap pola hanya menemukan satu node.

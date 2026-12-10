# Model graf Green Map PNM di Neo4j

```
(:Pengguna)-[:MELAKUKAN]->(:Perawatan)-[:PADA]->(:Tanaman)-[:TERMASUK_KATEGORI]->(:Kategori)
(:Pengguna)-[:MELAPORKAN]->(:Laporan)-[:TENTANG]->(:Tanaman)
```

| Label | Properti | Asal di MySQL |
| --- | --- | --- |
| `:Tanaman` | `nama`, `kondisi`, `latitude`, `longitude`, serta `tinggi_m`, `warna_bunga`, `khasiat`, `bagian_dipakai` bila ada | `tanaman`, `tanaman_objek` |
| `:Kategori` | `nama` | `tanaman.jenis_tanaman` |
| `:Pengguna` | `nama`, `peran` | `pengguna` |
| `:Perawatan` | `jenis`, `tanggal` | `perawatan` |
| `:Laporan` | `tanggal`, `kondisi` | `laporan_kondisi` |

| Relasi | Arah | Asal di MySQL |
| --- | --- | --- |
| `MELAKUKAN` | Pengguna ke Perawatan | `perawatan.id_pengguna` |
| `PADA` | Perawatan ke Tanaman | `perawatan.id_tanaman` |
| `MELAPORKAN` | Pengguna ke Laporan | `laporan_kondisi.id_pengguna` |
| `TENTANG` | Laporan ke Tanaman | `laporan_kondisi.id_tanaman` |
| `TERMASUK_KATEGORI` | Tanaman ke Kategori | `tanaman.jenis_tanaman` |

Integritas: constraint unik pada `nama` (Tanaman, Kategori, Pengguna). Neo4j tidak punya foreign key dan trigger bawaan,
jadi referensi diperiksa lewat query di `target-db/03_validasi.cypher`.

ERD sumber MySQL: `erd_mysql_green_map_pnm.png`.

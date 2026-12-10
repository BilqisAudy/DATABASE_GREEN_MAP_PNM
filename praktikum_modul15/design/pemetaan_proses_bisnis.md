# Pemetaan proses bisnis ke struktur database

| No. | Proses bisnis utama | Tabel di MySQL | Struktur di Neo4j (DBMS tujuan) |
| --- | --- | --- | --- |
| 1 | Pendataan dan pemetaan tanaman | `tanaman`, `tanaman_objek` | Node `:Tanaman`, node `:Kategori`, relasi `TERMASUK_KATEGORI` |
| 2 | Perawatan tanaman | `perawatan` | Node `:Perawatan`, relasi `MELAKUKAN` (Pengguna ke Perawatan) dan `PADA` (Perawatan ke Tanaman) |
| 3 | Pelaporan kondisi tanaman | `laporan_kondisi` | Node `:Laporan`, relasi `MELAPORKAN` (Pengguna ke Laporan) dan `TENTANG` (Laporan ke Tanaman) |

`pengguna` menjadi node `:Pengguna` yang menghubungkan proses 2 dan 3.

## Aturan transformasi

| Data di MySQL | Aturan |
| --- | --- |
| Baris tabel | Satu baris menjadi satu node |
| `tanaman.nama_tanaman` | Properti `nama` pada node Tanaman (dibuat unik dengan constraint) |
| `tanaman.jenis_tanaman` | Nilai berulang dijadikan node Kategori, tiap tanaman dihubungkan ke kategorinya |
| Foreign key `id_pengguna`, `id_tanaman` | Menjadi relasi antarnode |
| `perawatan.tindakan` | Properti `jenis` pada node Perawatan |
| `laporan_kondisi.deskripsi` | Properti `kondisi` pada node Laporan |
| `tanaman_objek.atribut` (JSON) | Dipecah menjadi properti pada node Tanaman (`tinggi_m`, `warna_bunga`, `khasiat`, `bagian_dipakai`) |
| `tanaman.total_laporan` | Tidak disimpan; dihitung dari jumlah relasi `TENTANG` |

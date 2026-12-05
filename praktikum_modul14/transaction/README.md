# Bukti pengujian transaksi

| Berkas | Isi |
| --- | --- |
| `01_engine_innodb.png` | `SHOW CREATE TABLE tanaman_trx` (ENGINE=InnoDB) |
| `02_skenario1_commit.png` | Skenario 1: nilai sebelum COMMIT dan sesudah COMMIT |
| `03_skenario2_rollback.png` | Skenario 2: nilai berubah lalu kembali setelah ROLLBACK |
| `04_skenario3_multi_commit.png` | Skenario 3: total_laporan sama dengan jumlah_laporan |
| `05_skenario4_error.png` | Skenario 4 (opsional): error foreign key lalu ROLLBACK |

-- Modul 14: pengujian transaksi (InnoDB)
-- Memakai salinan tabel (tanaman_trx, laporan_trx) agar data proyek tidak berubah.
-- Jalankan tiap skenario dalam SATU kali eksekusi (START TRANSACTION sampai COMMIT/ROLLBACK),
-- karena di phpMyAdmin tiap eksekusi dapat memakai koneksi berbeda.
-- Jangan menaruh CREATE/DROP TABLE di dalam transaksi (DDL membuat commit otomatis).

-- ===== Persiapan: salinan tabel =====
DROP TABLE IF EXISTS laporan_trx;
DROP TABLE IF EXISTS tanaman_trx;
CREATE TABLE tanaman_trx LIKE tanaman;
INSERT INTO tanaman_trx SELECT * FROM tanaman;
CREATE TABLE laporan_trx LIKE laporan_kondisi;
INSERT INTO laporan_trx SELECT * FROM laporan_kondisi;
ALTER TABLE laporan_trx
  ADD CONSTRAINT fk_laporan_trx_tanaman FOREIGN KEY (id_tanaman) REFERENCES tanaman_trx (id_tanaman);

-- Pastikan mesin InnoDB (harus tertulis ENGINE=InnoDB)
SHOW CREATE TABLE tanaman_trx;

-- Kondisi awal
SELECT id_tanaman, nama_tanaman, kondisi, total_laporan FROM tanaman_trx ORDER BY id_tanaman;

-- ===== Skenario 1: transaksi berhasil (UPDATE + COMMIT) =====
START TRANSACTION;
UPDATE tanaman_trx SET kondisi = 'Perlu perawatan' WHERE id_tanaman = 2;
SELECT id_tanaman, nama_tanaman, kondisi FROM tanaman_trx WHERE id_tanaman = 2;  -- sebelum COMMIT
COMMIT;
SELECT id_tanaman, nama_tanaman, kondisi FROM tanaman_trx WHERE id_tanaman = 2;  -- harapan: Perlu perawatan (tersimpan)

-- ===== Skenario 2: transaksi dibatalkan (UPDATE + ROLLBACK) =====
START TRANSACTION;
UPDATE tanaman_trx SET kondisi = 'Perlu perawatan' WHERE id_tanaman = 4;
SELECT id_tanaman, nama_tanaman, kondisi FROM tanaman_trx WHERE id_tanaman = 4;  -- tampak berubah
ROLLBACK;
SELECT id_tanaman, nama_tanaman, kondisi FROM tanaman_trx WHERE id_tanaman = 4;  -- harapan: Terawat (kembali)

-- ===== Skenario 3: beberapa operasi dalam satu transaksi (+ COMMIT) =====
-- Menambah laporan baru untuk Mahoni dan memperbarui total_laporan sekaligus,
-- agar angka turunan tidak berbeda dengan jumlah laporan.
START TRANSACTION;
INSERT INTO laporan_trx (id_tanaman, id_pengguna, tanggal_lapor, deskripsi, foto_laporan, status)
VALUES (2, 1, '2026-12-05', 'Daun mulai kering', NULL, 'diterima');
UPDATE tanaman_trx SET total_laporan = total_laporan + 1 WHERE id_tanaman = 2;
UPDATE tanaman_trx SET kondisi = 'Perlu perawatan' WHERE id_tanaman = 2;
COMMIT;
SELECT t.nama_tanaman, t.total_laporan, (SELECT COUNT(*) FROM laporan_trx x WHERE x.id_tanaman = t.id_tanaman) AS jumlah_laporan
FROM tanaman_trx t WHERE t.id_tanaman = 2;   -- harapan: total_laporan sama dengan jumlah_laporan

-- ===== Skenario 4 (opsional): operasi gagal sebelum COMMIT =====
-- Jalankan di MySQL command line / Workbench, atau phpMyAdmin dengan opsi lanjut saat error bila tersedia.
-- INSERT dengan id_tanaman yang tidak ada akan gagal (error 1452, foreign key).
-- Transaksi tetap terbuka setelah satu pernyataan gagal, jadi harus dibatalkan secara eksplisit.
START TRANSACTION;
UPDATE tanaman_trx SET kondisi = 'Perlu perawatan' WHERE id_tanaman = 1;
INSERT INTO laporan_trx (id_tanaman, id_pengguna, tanggal_lapor, deskripsi, foto_laporan, status)
VALUES (999, 1, '2026-12-05', 'Tanaman tidak ada', NULL, 'diterima');   -- gagal
ROLLBACK;
SELECT id_tanaman, nama_tanaman, kondisi FROM tanaman_trx WHERE id_tanaman = 1;  -- harapan: Terawat (tidak berubah)

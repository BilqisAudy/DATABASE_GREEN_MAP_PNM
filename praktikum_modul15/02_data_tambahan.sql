-- ============================================================
-- Modul 15 | Data tambahan Green Map PNM di MySQL (db_green_map_pnm)
-- Jalankan SETELAH 01_db_green_map_pnm.sql, satu kali saja.
-- Urutan memperhatikan foreign key: pengguna dan tanaman lebih dulu.
-- Hasil akhir: tanaman 8, pengguna 6, perawatan 7, laporan_kondisi 6, tanaman_objek 3.
-- ============================================================

INSERT INTO pengguna (id_pengguna, nama, peran) VALUES
(5, 'Bu Rina', 'Dosen'),
(6, 'Pak Joko', 'Staf');

INSERT INTO tanaman (id_tanaman, nama_tanaman, jenis_tanaman, manfaat, cara_perawatan, kondisi, foto, latitude, longitude, total_laporan) VALUES
(5, 'Angsana', 'Pohon', 'Memberi keteduhan dan menyerap polusi', 'Siram 2x seminggu, pangkas cabang kering', 'Terawat', NULL, -7.6302000, 111.5243000, 1),
(6, 'Kamboja', 'Tanaman Hias', 'Estetika taman', 'Siram 2x seminggu, beri pupuk dua bulan sekali', 'Terawat', NULL, -7.6303000, 111.5244000, 1),
(7, 'Lidah Buaya', 'Tanaman Obat', 'Perawatan kulit dan bahan obat tradisional', 'Siram 1x seminggu, tanah berpasir', 'Terawat', NULL, -7.6304000, 111.5245000, 0),
(8, 'Kunyit', 'Tanaman Obat', 'Bahan obat dan bumbu', 'Siram 1x sehari, tanah gembur', 'Perlu perawatan', NULL, -7.6305000, 111.5246000, 1);

INSERT INTO perawatan (id_perawatan, id_tanaman, id_pengguna, tanggal, tindakan, catatan) VALUES
(5, 5, 5, '2026-11-10', 'Penyiraman', 'Rutin'),
(6, 7, 6, '2026-11-11', 'Pemupukan', 'Pupuk kompos'),
(7, 6, 4, '2026-11-12', 'Pemangkasan', 'Ranting kering');

INSERT INTO laporan_kondisi (id_laporan, id_tanaman, id_pengguna, tanggal_lapor, deskripsi, foto_laporan, status) VALUES
(4, 5, 1, '2026-11-13', 'Daun menguning ringan', NULL, 'diterima'),
(5, 8, 2, '2026-11-14', 'Tanaman perlu disiram', NULL, 'diproses'),
(6, 6, 3, '2026-11-15', 'Bunga mulai layu', NULL, 'selesai');

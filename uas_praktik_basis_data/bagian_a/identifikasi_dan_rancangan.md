# Bagian A — Identifikasi Kebutuhan \& Rancangan Struktur Data

Proyek Green Map PNM. Penjelasan ini juga ada di `docs/UAS\_Bagian\_A\_Kelompok.pdf`.

## A.1 Alur proses bisnis dan kebutuhan data

Proses bisnis yang saya bawakan adalah perawatan tanaman pada sistem Green Map PNM. Aktor yang terlibat adalah pengelola, misalnya Pak Very, yang melakukan perawatan, serta mahasiswa, dosen, dan staf yang melaporkan kondisi tanaman. Alurnya dimulai dari tanaman yang sudah terdaftar. Ketika Cindika sebagai mahasiswa melakukan pelaporan pada system Green Map bahwa terdapat tanaman yang rusak dan perlu perawatan. Sehingga Pak Very selaku pengelola menerima pelaporan dari Cindika dan menindaklanjuti dengan cara melakukan tindakan sesuai pelaporan seperti menyiram, memangkas, atau memupuk (sesuai kondisi yang dilaporkan Cindika), lalu mencatatnya ke sistem. Data yang dicatat adalah tanaman yang dirawat, siapa yang merawat, tanggal pelaporan, jenis tindakan, dan catatan tambahan. Ada dua aturan bisnis utama. Pertama, perawatan hanya boleh dicatat untuk tanaman dan pengguna yang sudah terdaftar. Kedua, tanaman yang masih punya riwayat perawatan atau laporan tidak boleh dihapus begitu saja, supaya riwayatnya tidak hilang.

## A.2 Struktur tabel dan relasi

Untuk mendukung proses ini kami memakai tiga tabel utama: tanaman, pengguna, dan perawatan. Tabel tanaman dan pengguna adalah data induk, masing-masing dengan primary key id\_tanaman dan id\_pengguna. Tabel perawatan adalah tabel transaksi dengan primary key id\_perawatan, dan memiliki dua foreign key: id\_tanaman yang merujuk ke tanaman, dan id\_pengguna yang merujuk ke pengguna. Jadi satu tanaman bisa punya banyak perawatan, dan satu pengguna bisa melakukan banyak perawatan. Untuk tipe data, kami memakai int untuk kunci, date untuk tanggal agar mudah difilter, decimal dengan tujuh angka di belakang koma untuk koordinat agar presisi tidak hilang, enum untuk peran pengguna supaya nilainya terbatas dan konsisten, dan text untuk catatan pelaporan yang panjangnya tidak tentu.

## A.3 Pemetaan skema dan penyesuaian rancangan

DBMS tujuan kami adalah Neo4j (graph database). Pemetaannya mengikuti aturan sederhana yaitu satu baris tabel menjadi satu node, dan foreign key menjadi relasi. Misalnya, baris tanaman menjadi node Tanaman, lalu foreign key pada perawatan menjadi relasi MELAKUKAN dari Pengguna ke Perawatan, dan PADA dari Perawatan ke Tanaman. Hasilnya ada 8 tanaman, 6 pengguna, 7 perawatan, dan 6 laporan, sama dengan jumlah data di MySQL. Ada beberapa penyesuaian rancangan yang kami lakukan. Pertama, kolom jenis tanaman kami jadikan node Kategori tersendiri (berupa jenis tanaman), karena satu kategori dipakai banyak tanaman. Kedua, kolom id tidak dibawa, dan kami memakai constraint unik pada nama untuk mencegah data ganda. Ketiga, kolom total laporan tidak disimpan, karena bisa dihitung dari jumlah relasi. Terakhir, kami menyamakan jumlah data di kedua DBMS dan membersihkan data uji supaya perbandingannya valid.


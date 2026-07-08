# Teks Bacaan (Monolog) Presentasi Travel Planner
*Tips: Buka file ini di layar terpisah atau cetak di kertas. Anda cukup membacakan teks di bawah ini dari awal hingga akhir sambil menjalankan aplikasi Anda.*

***

"Halo semuanya. Pada kesempatan ini, saya akan mempresentasikan aplikasi **Travel Planner** yang telah saya bangun. 

Aplikasi ini menggunakan teknologi yang sangat modern. Di sisi tampilan atau antarmuka, saya menggunakan **Flutter**, yang memungkinkan aplikasi ini berjalan mulus di HP Android maupun Web. Sedangkan untuk dapur pacunya atau di sisi *Server*, saya menggunakan **Laravel** dengan *database* SQLite.

Untuk mengamankan data pengguna secara lokal, saya menggunakan *library* **Hive**. Sedangkan untuk mengelola lalu lintas data secara cerdas dan reaktif agar layar tidak mudah macet atau *freeze*, saya menggunakan metode *State Management* bernama **Riverpod**.

*(Mulai buka aplikasi dan tunjukkan halaman beranda Pengunjung)*

Mari kita lihat aplikasinya langsung. Saat pengguna awam atau pengunjung membuka aplikasi, layar beranda ini otomatis menembak API Laravel untuk mengambil daftar tempat wisata. Daftar tempat wisata yang sedang trending atau populer yang Anda lihat ini bukanlah data palsu, melainkan ditarik langsung secara detik itu juga (*real-time*) dari server database Laravel. 

*(Klik Logout, lalu Login sebagai Admin)*

Namun, aplikasi ini memiliki dua wajah yang berbeda. Sistem ini memiliki manajemen keamanan dan Hak Akses (*Role*). Coba perhatikan, ketika saya *login* sebagai **Admin**, desain halamannya berubah seratus delapan puluh derajat menjadi sebuah Panel Kontrol khusus untuk mengelola sistem. Angka-angka statistik di panel ini juga asli dan disinkronkan dengan *database*.

*(Klik Add Destination, lalu isi formulir dan pilih satu foto)*

Sebagai bukti bahwa jembatan komunikasi antara Flutter dan Laravel ini sukses seratus persen, saya akan mencoba menambahkan sebuah tempat wisata baru, lengkap beserta file fotonya. 

Di dalam kodenya, mengirim file foto tidak bisa sembarangan. Flutter akan membongkar foto ini menjadi kepingan kode bita atau *Bytes*, lalu membungkusnya ke dalam kotak yang disebut **FormData**. Setelah itu, barulah dikirim ke Laravel secara aman.

*(Klik Save Destination)*

Dan... Berhasil! Di sisi server, Laravel menerima *FormData* tersebut, menyalin file fotonya ke *storage* server, mencatat alamatnya, lalu memberikan aba-aba sukses kepada Flutter. 

Coba lihat layar Admin ini. Karena saya menggunakan *Riverpod*, layar langsung merespons dengan pintar. Daftarnya memuat ulang secara mandiri dan destinasi baru langsung muncul di deretan paling atas tanpa saya harus menutup aplikasinya terlebih dahulu.

*(Kembali Login sebagai Pengunjung)*

Dan jika kita kembali masuk sebagai pengunjung, tempat wisata baru tersebut juga otomatis sudah tersedia. Ini membuktikan bahwa aliran data dari klien ke server di dalam aplikasi **Travel Planner** ini berjalan dengan sangat sempurna, kuat, dan stabil. 

Sekian demonstrasi dari saya. Terima kasih atas perhatiannya."

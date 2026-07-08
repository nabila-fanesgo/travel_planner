# Naskah Lengkap Presentasi Demo Aplikasi: Travel Planner

Gunakan naskah komprehensif ini untuk mempresentasikan seluruh alur sistem Anda, mulai dari Arsitektur, Backend (Laravel API), hingga interaksi Fitur di Frontend (Flutter).

---

## SESI 1: PEMBUKAAN & ARSITEKTUR SISTEM

**[Aksi]** Tampilkan salindia (slide) arsitektur sistem, atau tunjukkan layar kode *backend* bersandingan dengan emulator Flutter.

**[Naskah Bicara]**
> "Halo semuanya. Hari ini saya akan mempresentasikan aplikasi **Travel Planner**, sebuah aplikasi perencanaan wisata yang dibangun menggunakan pendekatan *Client-Server Architecture* (Arsitektur Klien-Server)."
> 
> "Aplikasi ini terbagi menjadi dua bagian utama:
> 1. **Backend & API** menggunakan *Framework Laravel (PHP)*. Tugasnya adalah mengelola *database* SQLite, menampung file gambar, dan menyediakan rute data (API) yang aman.
> 2. **Frontend** menggunakan *Flutter*. Tugasnya adalah menyajikan antarmuka pengguna (UI) yang interaktif, bisa dijalankan di Android, iOS, maupun Web."

---

## SESI 2: DEMO BACKEND & API (LARAVEL)

**[Aksi]** Buka *file* `routes/api.php` dan `app/Http/Controllers/DestinationController.php` di VS Code.

**[Naskah Bicara]**
> "Mari kita lihat bagaimana *Backend* kita bekerja. Di Laravel, seluruh akses data diatur di dalam rute API."
> 
> "Sebagai contoh, kami memiliki rute `GET /api/destinations` untuk mengambil semua tempat wisata, dan `POST /api/destinations` untuk menyimpan data wisata baru. Kami juga menerapkan standar pengamanan dengan `auth:sanctum` untuk membatasi akses pada fitur-fitur sensitif seperti manajemen perjalanan (*Trips*)."
> 
> "Di dalam *Controller*, Laravel secara otomatis memvalidasi input dari aplikasi, memproses *file* gambar yang diunggah ke dalam memori *server* lokal, dan merespons aplikasi (*Frontend*) menggunakan format JSON standar."

---

## SESI 3: DEMO FITUR PENGUNJUNG (FRONTEND FLUTTER)

**[Aksi]** Buka aplikasi Flutter, pastikan Anda berada di halaman *Home* (Beranda) sebagai **Pengunjung**. Lakukan *scroll* perlahan pada daftar destinasi.

**[Naskah Bicara]**
> "Sekarang, beralih ke sisi aplikasi (*Frontend*). Saat pengunjung membuka aplikasi, layar ini otomatis membaca dan menarik respons JSON dari API Laravel tadi."
> 
> "Di sini kita memiliki beberapa fitur utama:
> 1. **Kategori Dinamis**: Pengguna dapat mencari berdasarkan jenis wisata seperti Pantai atau Gunung.
> 2. **Daftar Trending & Populer**: Deretan kartu destinasi ini ("Pantai Kuta", "Gunung Bromo") tidak dibuat secara manual di dalam aplikasi, melainkan ditarik langsung dari *Database* Server (SQLite) melalui internet secara seketika (*real-time*)."
>
> "Kami menggunakan *State Management* modern bernama **Riverpod**, sehingga jika server merespons lambat, aplikasi akan dengan mulus menampilkan efek *loading*, dan jika berhasil, UI akan langsung tergambar tanpa membuat aplikasi membeku (*freeze*)."

---

## SESI 4: DEMO FITUR ADMIN (MANAJEMEN KONTEN)

**[Aksi]** Klik ikon *Logout* (pintu keluar) di kanan atas aplikasi Flutter, lalu pada layar Pemilihan Peran, klik ikon/tombol **"Admin"**.

**[Naskah Bicara]**
> "Keamanan dan manajemen adalah hal krusial. Sistem kami menerapkan pemisahan **Role** (Hak Akses)."
> 
> "Ketika saya masuk sebagai Admin, desain antarmuka (*UI*) berubah 180 derajat menjadi bentuk *Control Panel* profesional. Ini bukan sekadar pergantian warna, melainkan pergantian hak akses."
> 
> "Di *Dashboard* ini, Admin disajikan Statistik Data (seperti total pengguna dan destinasi) yang nilainya juga ditarik langsung dari jumlah asli di *Database*."

---

## SESI 5: DEMO PUNCAK (UPLOAD GAMBAR & INTEGRASI API)

**[Aksi]** Klik tombol **"Add Destination"** di Dashboard Admin. Isi formulirnya dengan santai (Contoh Nama: "Desa Penglipuran", Kategori: Budaya). Terakhir, **pilih sebuah gambar/foto** dari galeri.

**[Naskah Bicara]**
> "Untuk membuktikan bahwa jalur komunikasi Klien-Server ini berfungsi penuh, mari kita tambahkan destinasi baru beserta gambarnya."
> 
> "Aplikasi biasa mungkin hanya mengirim teks JSON. Namun di sini, Flutter mengubah foto menjadi potongan bita (*Bytes*), lalu membungkusnya dalam format khusus bernama **FormData** agar aman melintasi jaringan API."

**[Aksi]** Tekan tombol **"Save Destination"**. Tunggu hingga layar kembali ke halaman awal. (Tunjukkan bahwa daftar destinasi kini bertambah 1).

**[Naskah Bicara]**
> "Luar biasa! Saat saya menekan simpan, Laravel menerima *FormData* tersebut, menyalin file fotonya ke *local storage*, mencatat URL-nya di *database*, lalu mengabarkan Flutter."
>
> "Perhatikan bahwa karena reaktivitas sistem ini, layar *Dashboard* Admin langsung memuat ulang (*refresh*) secara mandiri! Daftar 'Recent Destinations' otomatis ter-update memunculkan destinasi yang baru kita buat, tanpa saya perlu merestart aplikasi."

---

## SESI 6: KESIMPULAN

**[Aksi]** Tutup presentasi atau kembali ke layar beranda biasa.

**[Naskah Bicara]**
> "Kesimpulannya, arsitektur *Travel Planner* ini berhasil membuktikan bahwa sistem berbasis API mampu melayani perpindahan data secara masif dan aman—mulai dari teks, relasi database, hingga konversi media (gambar)—menjadikannya solusi *Full Stack* yang sangat kokoh dan skalabel."
> 
> "Sekian demo dari aplikasi *Travel Planner* ini. Terima kasih!"

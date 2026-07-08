<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Destination;
use App\Models\Trip;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Buat User Demo (Admin & Pengunjung)
        User::firstOrCreate(
            ['email' => 'admin@mail.com'],
            [
                'name' => 'Administrator',
                'password' => Hash::make('password'),
                'role' => 'admin'
            ]
        );

        $user = User::firstOrCreate(
            ['email' => 'user@mail.com'],
            [
                'name' => 'Budi Traveler',
                'password' => Hash::make('password'),
                'role' => 'pengunjung'
            ]
        );

        // 2. Buat Beberapa Destinasi Demo (Original Mock Data)
        $destinations = [
            [
                'name' => 'Raja Ampat',
                'category' => 'Diving',
                'location' => 'Papua Barat, Indonesia',
                'description' => 'Kepulauan Raja Ampat merupakan rangkaian empat gugusan pulau yang berdekatan dan berlokasi di barat bagian Kepala Burung (Vogelkoop) Pulau Papua.',
                'rating' => 4.9,
                'review_count' => 1240,
                'estimated_budget' => 5000000,
                'image_url' => 'assets/images/raja ampat.jpeg',
                'is_trending' => true,
                'is_popular' => true,
            ],
            [
                'name' => 'Gunung Bromo',
                'category' => 'Gunung',
                'location' => 'Jawa Timur, Indonesia',
                'description' => 'Gunung Bromo adalah sebuah gunung berapi aktif di Jawa Timur, Indonesia. Gunung ini memiliki ketinggian 2.329 meter di atas permukaan laut.',
                'rating' => 4.8,
                'review_count' => 3200,
                'estimated_budget' => 1500000,
                'image_url' => 'assets/images/gunung bromo.jpeg',
                'is_trending' => true,
                'is_popular' => true,
            ],
            [
                'name' => 'Pantai Kuta',
                'category' => 'Pantai',
                'location' => 'Bali, Indonesia',
                'description' => 'Pantai Kuta adalah sebuah tempat pariwisata yang terletak di kecamatan Kuta, sebelah selatan Kota Denpasar, Bali, Indonesia.',
                'rating' => 4.5,
                'review_count' => 8500,
                'estimated_budget' => 2000000,
                'image_url' => 'assets/images/pantai kuta.jpeg',
                'is_trending' => false,
                'is_popular' => true,
            ],
            [
                'name' => 'Candi Borobudur',
                'category' => 'Sejarah',
                'location' => 'Jawa Tengah, Indonesia',
                'description' => 'Borobudur adalah sebuah candi Buddha yang terletak di Borobudur, Magelang, Jawa Tengah, Indonesia.',
                'rating' => 4.8,
                'review_count' => 6400,
                'estimated_budget' => 1000000,
                'image_url' => 'assets/images/candi borobudur.jpeg',
                'is_trending' => false,
                'is_popular' => true,
            ],
            [
                'name' => 'Danau Toba',
                'category' => 'Danau',
                'location' => 'Sumatera Utara, Indonesia',
                'description' => 'Danau Toba adalah sebuah danau tekto-vulkanik dengan ukuran panjang 100 kilometer dan lebar 30 kilometer yang terletak di Provinsi Sumatra Utara, Indonesia.',
                'rating' => 4.7,
                'review_count' => 2100,
                'estimated_budget' => 2500000,
                'image_url' => 'assets/images/danau toba.jpeg',
                'is_trending' => true,
                'is_popular' => false,
            ],
            [
                'name' => 'Rimba Jaya Hotel',
                'category' => 'Hotel',
                'location' => 'Jakarta, Indonesia',
                'description' => 'Hotel bintang 5 dengan fasilitas lengkap dan pelayanan terbaik di pusat kota.',
                'rating' => 4.8,
                'review_count' => 1500,
                'estimated_budget' => 3500000,
                'image_url' => 'assets/images/rimba jaya hotel.jpeg',
                'is_trending' => true,
                'is_popular' => false,
            ],
            [
                'name' => 'Bebek Tepi Sawah',
                'category' => 'Restoran',
                'location' => 'Ubud, Bali',
                'description' => 'Restoran legendaris di Bali dengan pemandangan sawah yang indah menyajikan bebek krispi khas Ubud.',
                'rating' => 4.7,
                'review_count' => 4200,
                'estimated_budget' => 250000,
                'image_url' => 'assets/images/bebek tepi sawah.jpeg',
                'is_trending' => false,
                'is_popular' => true,
            ],
            [
                'name' => 'Nusa Dua Beach Resort',
                'category' => 'Hotel',
                'location' => 'Nusa Dua, Bali',
                'description' => 'Resort mewah di pinggir pantai dengan fasilitas spa dan kolam renang privat.',
                'rating' => 4.9,
                'review_count' => 3800,
                'estimated_budget' => 5000000,
                'image_url' => 'assets/images/nusa dua beach resort.jpeg',
                'is_trending' => false,
                'is_popular' => true,
            ],
            [
                'name' => 'Sate Khas Senayan',
                'category' => 'Restoran',
                'location' => 'Jakarta, Indonesia',
                'description' => 'Restoran masakan khas Indonesia dengan menu andalan sate ayam yang lembut dan kaya bumbu.',
                'rating' => 4.6,
                'review_count' => 2900,
                'estimated_budget' => 150000,
                'image_url' => 'assets/images/sate khas senayan.jpeg',
                'is_trending' => true,
                'is_popular' => false,
            ],
            [
                'name' => 'Desa Penglipuran',
                'category' => 'Budaya',
                'location' => 'Bangli, Bali',
                'description' => 'Desa tradisional Bali yang sangat bersih dan mempertahankan tata ruang serta arsitektur tradisional budaya Bali.',
                'rating' => 4.8,
                'review_count' => 3100,
                'estimated_budget' => 500000,
                'image_url' => 'assets/images/desa penglipura.jpeg',
                'is_trending' => true,
                'is_popular' => true,
            ],
            [
                'name' => 'Kampung Batik Laweyan',
                'category' => 'Budaya',
                'location' => 'Surakarta, Jawa Tengah',
                'description' => 'Pusat industri batik legendaris di Solo, di mana pengunjung dapat belajar membatik dan menyelami budaya Jawa.',
                'rating' => 4.6,
                'review_count' => 1800,
                'estimated_budget' => 300000,
                'image_url' => 'assets/images/kampung batik laweyan.jpeg',
                'is_trending' => false,
                'is_popular' => false,
            ],
            [
                'name' => 'Gudeg Yu Djum',
                'category' => 'Kuliner',
                'location' => 'Yogyakarta, Indonesia',
                'description' => 'Sentra kuliner legendaris yang menyajikan gudeg, makanan khas Yogyakarta dengan cita rasa manis dan gurih yang otentik.',
                'rating' => 4.7,
                'review_count' => 5500,
                'estimated_budget' => 100000,
                'image_url' => 'assets/images/gudeg yu djum.jpeg',
                'is_trending' => false,
                'is_popular' => true,
            ],
            [
                'name' => 'Rendang Asli Minang',
                'category' => 'Kuliner',
                'location' => 'Padang, Sumatera Barat',
                'description' => 'Nikmati kelezatan rendang asli di daerah asalnya dengan bumbu rempah yang kaya dan meresap sempurna.',
                'rating' => 4.9,
                'review_count' => 4200,
                'estimated_budget' => 150000,
                'image_url' => 'assets/images/rendang asli minang.jpeg',
                'is_trending' => true,
                'is_popular' => false,
            ],
        ];

        foreach ($destinations as $dest) {
            Destination::firstOrCreate(['name' => $dest['name']], $dest);
        }

        // 3. Buat Demo Trip untuk User
        $firstDest = Destination::first();
        if ($firstDest) {
            Trip::firstOrCreate(
                ['user_id' => $user->id, 'name' => 'Liburan ke Bali'],
                [
                    'destination' => $firstDest->name,
                    'start_date' => now()->addDays(7),
                    'end_date' => now()->addDays(14),
                    'status' => 'Planning',
                    'budget' => 5000000,
                ]
            );
        }
    }
}

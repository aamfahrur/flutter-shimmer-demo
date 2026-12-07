# Flutter Shimmer Demo

![Flutter](https://img.shields.io/badge/Flutter-3.41-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey)

Demonstrasi **skeleton loading** dengan efek shimmer di Flutter, memakai package [`shimmer`](https://pub.dev/packages/shimmer). Skeleton memberi tahu pengguna bahwa konten sedang dimuat sekaligus menampilkan kerangka layout, jadi terasa lebih cepat dibanding spinner kosong.

## Screenshot

Baris atas: skeleton saat loading. Baris bawah: konten asli setelah data dimuat.

|                                Profil                                |                              List                               |                              Card                               |                                  Produk                                   |
| :------------------------------------------------------------------: | :-------------------------------------------------------------: | :-------------------------------------------------------------: | :-----------------------------------------------------------------------: |
| <img src="ss/profil-loading.png" width="200" alt="Profile skeleton"> | <img src="ss/list-loading.png" width="200" alt="List skeleton"> | <img src="ss/card-loading.png" width="200" alt="Card skeleton"> | <img src="ss/produk-loading.png" width="200" alt="Product grid skeleton"> |
|  <img src="ss/profil-loaded.png" width="200" alt="Profile content">  |  <img src="ss/list-loaded.png" width="200" alt="List content">  |  <img src="ss/card-loaded.png" width="200" alt="Card content">  |  <img src="ss/produk-loaded.png" width="200" alt="Product grid content">  |

## Fitur

- **Profile skeleton:** avatar, nama, bio, dan statistik
- **List item skeleton:** avatar dengan dua baris teks
- **Card skeleton:** gambar besar dengan judul dan deskripsi
- **Product grid skeleton:** grid 2 kolom berisi gambar, nama, dan harga
- **Toggle shimmer animation:** hidupkan atau matikan kilau lewat saklar
- **Light dan dark mode:** warna shimmer menyesuaikan tema, bisa diganti dari AppBar

## Cara menjalankan

Prasyarat: Flutter SDK 3.41+ dan emulator atau perangkat.

```bash
git clone https://github.com/aamfahrur/flutter_shimmer_demo.git
cd flutter_shimmer_demo
flutter pub get
flutter run
```

Menjalankan tes:

```bash
flutter test
```

## Cara memakai demo

| Kontrol                           | Fungsi                                   |
| --------------------------------- | ---------------------------------------- |
| Tab Profil / List / Card / Produk | Berpindah antar jenis skeleton           |
| Saklar **Loading**                | Skeleton (aktif) atau konten asli (mati) |
| Saklar **Animasi**                | Efek kilau berjalan atau skeleton diam   |
| Ikon bulan / matahari             | Ganti mode gelap atau terang             |

Saat dibuka, app mensimulasikan request selama 3 detik lalu menampilkan konten asli. Nyalakan lagi saklar Loading untuk melihat skeleton kembali.

## Cara kerja shimmer

Package `shimmer` tidak menggambar kotak abu-abu sendiri. Ia **menimpa gradient yang bergerak** di atas bentuk child-nya, dengan bentuk child sebagai topeng.

```
Shimmer.fromColors(base, highlight)
   └─ child: bentuk-bentuk putih (SkeletonBox, SkeletonCircle)
        ↓
   gradient base → highlight → base digeser dari kiri ke kanan,
   hanya terlihat di area yang diisi child
```

Konsekuensinya:

1. **Bentuk skeleton harus berwarna buram.** Di sini dipakai `Colors.white`. Warna aslinya ditentukan oleh `baseColor` dan `highlightColor`.
2. **Cukup satu `Shimmer` di level atas.** Semua kotak di dalamnya berkilau serempak, jauh lebih ringan daripada satu `Shimmer` per kotak.
3. **Ukuran skeleton sebaiknya mirip konten asli** agar layout tidak melompat saat data muncul.

### Kode inti

[lib/widgets/skeleton.dart](lib/widgets/skeleton.dart) membungkus package agar mengikuti tema:

```dart
Shimmer.fromColors(
  baseColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0),
  highlightColor: isDark ? const Color(0xFF3F3F3F) : const Color(0xFFF5F5F5),
  enabled: enabled, // false = animasi berhenti
  child: skeleton,
);
```

Pemakaiannya di [lib/demo_page.dart](lib/demo_page.dart):

```dart
loading
    ? SkeletonShimmer(enabled: animate, child: const ListSkeleton())
    : const ListContent();
```

Parameter lain milik `Shimmer`: `period` (durasi satu putaran, default 1,5 detik), `direction` (`ltr`, `rtl`, `ttb`, `btt`), dan `loop` (jumlah putaran, `0` = tanpa henti).

## Struktur project

```
lib/
├── main.dart                  # tema terang/gelap
├── demo_page.dart             # tab, saklar, simulasi loading
├── widgets/skeleton.dart      # SkeletonShimmer, SkeletonBox, SkeletonCircle
├── skeletons/skeletons.dart   # Profile, List, Card, ProductGrid skeleton
└── contents/contents.dart     # konten asli (data dummy)
test/
└── widget_test.dart           # widget test
```

## Pengujian

Widget test memeriksa skeleton tampil saat loading, konten muncul sesudahnya, saklar Loading dan Animasi bekerja, keempat tab punya skeleton, dan warna shimmer berbeda di mode gelap. Tes memakai `pump()` dengan durasi, bukan `pumpAndSettle()`, karena shimmer beranimasi tanpa henti.

## Lisensi

MIT

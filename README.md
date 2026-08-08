# Tokoo

Antarmuka aplikasi e-commerce yang dibangun dengan Flutter untuk Android dan iOS.

<p>
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.44-02569B?logo=flutter&logoColor=white" />
  <img alt="Dart SDK" src="https://img.shields.io/badge/Dart%20SDK-%5E3.9.0-0175C2?logo=dart&logoColor=white" />
  <img alt="Platform" src="https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey" />
  <img alt="Tests" src="https://img.shields.io/badge/tests-33%20passing-brightgreen" />
</p>

Tokoo menampilkan alur belanja yang lazim — telusuri kategori, cari produk, buka
detailnya, simpan ke wishlist — dengan data nyata dari API publik
[dummyjson.com](https://dummyjson.com). Fokusnya pada lapisan UI dan pemisahan
data yang rapi, sehingga seluruh layar bisa diuji tanpa menyentuh jaringan.

## Fitur

- **Beranda** — slider promo, menu pintasan, geser kategori, daftar brand dan toko
- **Katalog** — telusuri produk per kategori maupun lewat pencarian
- **Detail produk** — galeri gambar, spesifikasi, harga setelah diskon
- **Wishlist & keranjang** — termasuk tampilan kosongnya
- **Masuk & daftar** — halaman formulir
- **Status muat dan galat** — indikator progres serta `ErrorView` dengan aksi coba lagi

## Arsitektur

Aplikasi ini memisahkan UI dari sumber datanya lewat satu kontrak abstrak.
Repositori disuntikkan dari `main()` dan disebarkan sebagai `InheritedWidget`,
jadi tiap layar mengambilnya dari `BuildContext` alih-alih membuat klien HTTP
sendiri. Itulah yang membuat uji widget bisa memasang repositori palsu.

```
lib/screens · lib/components · lib/common_widget      lapisan UI
                  │
                  │  CatalogScope.of(context)          penyuntikan lewat InheritedWidget
                  ▼
          CatalogRepository                            kontrak abstrak — dipalsukan saat uji
                  │
       HttpCatalogRepository                           memetakan JSON ke model
                  │
             ApiClient                                 pembungkus HTTP tipis + ApiException
                  │
          https://dummyjson.com
```

`ApiClient` tidak tahu apa pun tentang model domain: ia hanya mengambil JSON,
memeriksa bentuknya, lalu melempar `ApiException` untuk gangguan jaringan, status
non-200, dan JSON tidak valid.

### Struktur proyek

```
lib/
├── common_widget/   komponen yang dipakai berulang (app bar, drawer, grid, error view)
├── components/      bagian penyusun halaman (slider kategori, brand, toko, form auth)
├── data/            ApiClient, CatalogRepository, CatalogScope
├── models/          model domain + parsing JSON
├── screens/         beranda, produk, detail produk, keranjang, wishlist
└── main.dart        titik masuk, tema, dan navigasi bawah
```

### Endpoint yang dipakai

| Endpoint | Kegunaan |
| --- | --- |
| `GET /products/categories` | daftar kategori |
| `GET /products` | daftar produk (`limit`, `skip`) |
| `GET /products/search?q=` | pencarian produk |
| `GET /products/category/{slug}` | produk pada satu kategori |
| `GET /products/{id}` | detail produk |
| `GET /products?limit=0&select=brand,thumbnail` | sumber daftar brand, diturunkan di sisi klien |
| `GET /users` | sumber data toko |

## Menjalankan

Prasyarat: Flutter SDK (stabil, Dart `^3.9.0`) beserta toolchain Android atau
iOS. Pastikan `flutter doctor` bersih.

```bash
flutter pub get
flutter run
```

Membangun rilis:

```bash
flutter build apk        # Android
flutter build ios        # iOS
```

## Pengujian

```bash
flutter test        # 33 uji
flutter analyze     # lint statis
```

Uji model memverifikasi parsing JSON dan perhitungan harga diskon. Uji `ApiClient`
memakai `http` client palsu untuk menegaskan penanganan galat. Uji widget
`ProductsScreen` memasang `CatalogRepository` palsu lewat `CatalogScope`, sehingga
berjalan sepenuhnya luring.

## Identitas aplikasi

| | |
| --- | --- |
| Nama paket Dart | `tokoo` |
| Application ID / Bundle ID | `com.hafid.tokoo` |
| Nama tampil | Tokoo |

## Kredit

Proyek ini dikembangkan dari aplikasi e-commerce Flutter karya
**[Md Tarikul Islam](https://twitter.com/tarikul711)**, yang dibuat untuk tujuan
belajar. Terima kasih atas fondasi UI-nya.

Data produk berasal dari [dummyjson.com](https://dummyjson.com), sebuah API tiruan
publik — tidak ada backend nyata di balik aplikasi ini.

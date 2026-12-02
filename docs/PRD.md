# MyTrip — Explore More, Travel Better.

**Version:** 1.1  
**Platform:** Android  
**Framework:** Flutter & Dart  
**Project Type:** Frontend-only Tourism Application

---

## 1. Product Overview

MyTrip adalah aplikasi mobile pariwisata yang membantu pengguna menemukan destinasi wisata, melihat informasi tempat wisata, menyimpan destinasi favorit, dan melakukan simulasi pemesanan tiket.

Aplikasi ini berfokus pada pengalaman pengguna yang sederhana, modern, dan mudah digunakan.

MyTrip dikembangkan menggunakan Flutter dengan pendekatan frontend-only. Seluruh data destinasi dan kategori menggunakan JSON lokal, sedangkan gambar destinasi menggunakan URL eksternal.

## 2. Product Goals

1. Membantu pengguna menemukan destinasi wisata di Indonesia.
2. Menyediakan informasi destinasi secara terstruktur.
3. Memungkinkan pengguna menyimpan destinasi favorit.
4. Menyediakan simulasi pemesanan tiket wisata.
5. Menampilkan riwayat pemesanan pengguna.

## 3. Target Platform

- Android smartphone.
- Dibangun menggunakan Flutter dan Dart.
- Mendukung berbagai ukuran layar Android.

## 4. Technology Stack

| Component | Technology |
|---|---|
| Framework | Flutter |
| Language | Dart |
| State Management | ChangeNotifier |
| UI Updates | ListenableBuilder |
| Navigation | Navigator |
| Data Source | Local JSON |
| Destination Images | External Image URLs |
| Local Storage | Not required for initial version |
| Backend | None |
| Database | None |
| API | None |

## 5. Application Scope

Aplikasi memiliki delapan halaman utama.

### 5.1 Home

Menampilkan:
- Greeting dan identitas MyTrip.
- Search bar.
- Promotional banner.
- Kategori wisata.
- Destinasi populer.
- Rekomendasi destinasi.
- Bottom navigation.

### 5.2 Explore

Menampilkan:
- Daftar seluruh destinasi.
- Search destinasi.
- Filter berdasarkan kategori.
- Informasi lokasi, rating, dan harga.
- Navigasi menuju Destination Detail.

### 5.3 Wishlist

Menampilkan:
- Daftar destinasi favorit.
- Tombol menambahkan atau menghapus wishlist.
- Empty state ketika belum ada destinasi tersimpan.
- Navigasi menuju Destination Detail.

### 5.4 My Trip

Menampilkan:
- Daftar booking pengguna.
- Filter Upcoming, Completed, dan Cancelled.
- Informasi destinasi.
- Tanggal kunjungan.
- Jumlah pengunjung.
- Total harga.
- Status booking.
- Simulasi pembatalan booking.

### 5.5 Profile

Menampilkan:
- Informasi profil pengguna.
- Avatar.
- Nama dan email.
- Edit profile secara lokal.
- Menu informasi aplikasi.
- Simulasi logout.

### 5.6 Destination Detail

Menampilkan:
- Foto utama destinasi.
- Nama dan lokasi.
- Rating dan jumlah ulasan.
- Harga tiket.
- Deskripsi destinasi.
- Highlights.
- Jam operasional.
- Tombol wishlist.
- Tombol booking.

### 5.7 Booking

Menampilkan:
- Ringkasan destinasi.
- Pemilihan tanggal kunjungan.
- Pengaturan jumlah pengunjung.
- Harga per pengunjung.
- Ringkasan biaya.
- Total harga.
- Tombol Confirm Booking.

### 5.8 Booking Success

Menampilkan:
- Ilustrasi atau ikon sukses.
- Informasi booking.
- Booking ID.
- Nama destinasi.
- Tanggal kunjungan.
- Jumlah pengunjung.
- Total harga.
- Tombol menuju My Trip.
- Tombol kembali ke Home.

## 6. Data Management

### 6.1 Data Source

Seluruh data destinasi dan kategori harus berasal dari file JSON lokal.

Lokasi file:

```text
assets/
└── data/
    ├── destinations.json
    └── categories.json
```

Tidak diperbolehkan membuat data destinasi utama secara hardcoded langsung di dalam widget.

### 6.2 Destination JSON Structure

Setiap destinasi harus memiliki struktur data berikut:

```json
{
  "id": "borobudur",
  "name": "Candi Borobudur",
  "location": "Magelang, Jawa Tengah",
  "category": "Sejarah",
  "rating": 4.9,
  "reviewCount": 1200,
  "price": 50000,
  "imageUrl": "https://example.com/borobudur.jpg",
  "description": "Candi Buddha bersejarah di Magelang.",
  "openingHours": "07.00 - 17.00",
  "highlights": [
    "Arsitektur bersejarah",
    "Pemandangan indah"
  ]
}
```

Field `imageUrl` berisi URL gambar eksternal yang digunakan untuk menampilkan foto destinasi.

Nilai URL di atas hanya contoh struktur dan harus diganti dengan URL gambar yang valid.

### 6.3 Category JSON Structure

Contoh struktur kategori:

```json
[
  {
    "id": "alam",
    "name": "Alam",
    "icon": "landscape"
  },
  {
    "id": "pantai",
    "name": "Pantai",
    "icon": "beach"
  },
  {
    "id": "sejarah",
    "name": "Sejarah",
    "icon": "history"
  }
]
```

Ikon dapat dipetakan menggunakan daftar ikon Flutter berdasarkan nilai `icon`.

### 6.4 Destination Data Requirements

Aplikasi harus memiliki minimal 12 destinasi wisata Indonesia.

Destinasi yang direkomendasikan:

1. Candi Borobudur — Magelang.
2. Candi Prambanan — Yogyakarta.
3. Kawah Ijen — Banyuwangi.
4. Gunung Bromo — Jawa Timur.
5. Raja Ampat — Papua Barat Daya.
6. Pantai Kuta — Bali.
7. Taman Mini Indonesia Indah — Jakarta.
8. Labuan Bajo — Nusa Tenggara Timur.
9. Danau Toba — Sumatera Utara.
10. Malioboro — Yogyakarta.
11. Tana Toraja — Sulawesi Selatan.
12. Pantai Parangtritis — Yogyakarta.

Kategori wisata:

- Alam.
- Pantai.
- Pegunungan.
- Sejarah.
- Budaya.
- Hiburan.

### 6.5 Image Handling

Gambar destinasi menggunakan URL eksternal.

Ketentuan:
- Gunakan `Image.network()` untuk menampilkan gambar.
- Gunakan `BoxFit.cover` untuk gambar kartu destinasi.
- Gunakan loading placeholder selama gambar dimuat.
- Gunakan error placeholder ketika gambar gagal dimuat.
- Pastikan URL gambar valid dan dapat diakses.
- Gunakan sumber gambar yang mengizinkan penggunaan dan hotlinking.
- Jangan menyimpan salinan foto destinasi di folder assets.

Gambar eksternal membutuhkan koneksi internet. Data destinasi tetap dapat dibaca dari JSON lokal meskipun pengguna offline.

## 7. Application State Management

Gunakan Flutter `ChangeNotifier` dan `ListenableBuilder`.

Buat satu `AppController` untuk mengelola:

- Daftar destinasi dari repository JSON.
- Search query.
- Selected category.
- Wishlist.
- Daftar booking.
- Informasi profil pengguna.

Wishlist dan booking cukup disimpan dalam memori untuk versi awal.

Tidak diperlukan database atau persistent storage untuk implementasi awal.

## 8. Functional Requirements

### Search

- Pengguna dapat mencari destinasi berdasarkan nama atau lokasi.
- Hasil pencarian diperbarui berdasarkan input.

### Category Filter

- Pengguna dapat memilih kategori wisata.
- Daftar destinasi menyesuaikan kategori yang dipilih.

### Wishlist

- Pengguna dapat menambahkan destinasi ke wishlist.
- Pengguna dapat menghapus destinasi dari wishlist.
- Status wishlist diperbarui di seluruh halaman.

### Booking

- Pengguna dapat memilih tanggal kunjungan.
- Tanggal kunjungan tidak boleh berada di masa lalu.
- Jumlah pengunjung minimal satu.
- Total harga dihitung otomatis.

Formula:

`Total Price = Ticket Price × Visitor Quantity`

- Booking disimpan dalam `AppController`.
- Booking berhasil ditampilkan pada halaman My Trip.

### Booking Status

Status booking:
- Upcoming.
- Completed.
- Cancelled.

Status dapat disimulasikan secara lokal tanpa backend.

### Profile

- Pengguna dapat mengubah informasi profil secara lokal.
- Logout hanya berupa simulasi UI.

## 9. UI/UX Requirements

Gunakan desain Google Stitch sebagai referensi visual utama.

Design system:

| Element | Value |
|---|---|
| Primary | #1677E8 |
| Secondary | #00B8D9 |
| Background | #F5F8FC |
| Surface | #FFFFFF |
| Primary Text | #172B4D |
| Secondary Text | #8492A6 |
| Success | #16A34A |
| Warning | #F59E0B |
| Error | #DC2626 |
| Font | Poppins |
| Page Margin | 16px |
| Border Radius | 12–20px |

Ketentuan:
- Desain harus konsisten di semua halaman.
- Gunakan reusable widgets.
- Hindari layout yang terlalu kompleks.
- Gunakan responsive layout.
- Pertahankan hierarki visual dari desain Stitch.

## 10. Navigation Requirements

Bottom navigation terdiri dari:

1. Home.
2. Explore.
3. Wishlist.
4. My Trip.
5. Profile.

Gunakan `Navigator` untuk halaman sekunder:

- Destination Detail.
- Booking.
- Booking Success.

Bottom navigation harus tetap konsisten pada lima halaman utama.

## 11. Acceptance Criteria

Aplikasi dianggap memenuhi kebutuhan apabila:

- [ ] Seluruh delapan halaman tersedia.
- [ ] Bottom navigation berfungsi.
- [ ] Data destinasi berhasil dibaca dari JSON.
- [ ] Data kategori berhasil dibaca dari JSON.
- [ ] Foto destinasi ditampilkan melalui URL.
- [ ] Gambar memiliki loading dan error placeholder.
- [ ] Search destinasi berfungsi.
- [ ] Filter kategori berfungsi.
- [ ] Wishlist dapat ditambah dan dihapus.
- [ ] Booking dapat dibuat.
- [ ] Validasi tanggal dan jumlah pengunjung berfungsi.
- [ ] Perhitungan harga benar.
- [ ] Booking muncul di My Trip.
- [ ] Status booking dapat ditampilkan.
- [ ] Tidak ada error saat berpindah halaman.

## 12. Project Limitations

Versi awal MyTrip memiliki keterbatasan:

- Tidak memiliki backend.
- Tidak menggunakan database.
- Tidak menggunakan API eksternal untuk data destinasi.
- Tidak memiliki autentikasi sungguhan.
- Tidak memproses pembayaran sungguhan.
- Wishlist dan booking tidak persisten setelah aplikasi ditutup.
- Foto membutuhkan koneksi internet.

## 13. Future Development

Pengembangan berikutnya dapat mencakup:

- Persistent local storage.
- Backend dan database.
- Autentikasi pengguna.
- Integrasi payment gateway.
- Integrasi API destinasi.
- Fitur peta dan navigasi wisata.
- Review dan rating pengguna.

---

**End of PRD**
# ✈️ MyTrip — Explore More, Travel Better!

![Flutter](https://img.shields.io/badge/Flutter-Android-1677E8?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-00B8D9?style=for-the-badge&logo=dart&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Frontend--Only-16A34A?style=for-the-badge)

> **An application made by a bunch of plengers who randomly decided to build their own travel app.**

Welcome to **MyTrip!** Sebuah aplikasi wisata yang lahir dari pemikiran sekumpulan manusia plenger bernama **The Plengers**.

Awalnya cuma ide, kemudian jadi desain, lalu jadi kode, lalu muncul error, lalu diperbaiki, lalu muncul error lagi. Begitulah siklus kehidupan developer. 💀

Tapi setelah melewati berbagai drama, kopi, debugging, dan sedikit keajaiban, akhirnya MyTrip berhasil dibuat!

MyTrip adalah aplikasi mobile yang membantu pengguna menjelajahi berbagai destinasi wisata Indonesia, menyimpan tempat favorit, dan melakukan simulasi pemesanan tiket wisata.

**Built with confusion, powered by teamwork.** 🚀

---

## 📱 App Preview

*Beberapa penampakan hasil karya The Plengers. Bukan hasil editan, ini beneran aplikasi kami. (Trust us bro.)*

| Home | Explore | Wishlist |
| :---: | :---: | :---: |
| ![Home Screen](assets/images/documentation/homepage.jpeg) | ![Explore Screen](assets/images/documentation/explorePage.jpeg) | ![Wishlist Screen](assets/images/documentation/wishlist.jpeg) |

| My Trip | Profile |
| :---: | :---: |
| ![My Trip Screen](assets/images/documentation/MyTrip-page.jpeg) | ![Profile Screen](assets/images/documentation/profilePage.jpeg) |

---

## ✨ Features

MyTrip hadir dengan berbagai fitur yang dibuat supaya pengalaman menjelajahi destinasi wisata jadi lebih mudah:

- 🏠 **Home** — Menampilkan greeting, promo banner, kategori wisata, destinasi populer, dan rekomendasi.
- 🔍 **Explore** — Jelajahi berbagai destinasi wisata dengan fitur pencarian, sorting, dan filter kategori.
- ❤️ **Wishlist** — Simpan destinasi favorit supaya tidak lupa tempat yang ingin dikunjungi.
- 🎫 **My Trip** — Lihat daftar pemesanan dengan status **Upcoming**, **Completed**, dan **Cancelled**.
- 👤 **Profile** — Lihat & edit informasi profil secara lokal serta pilih foto profil dari galeri HP.
- 🌄 **Destination Detail** — Lihat informasi lengkap destinasi, mulai dari foto, lokasi, rating, harga tiket, hingga jam operasional.
- 📅 **Booking** — Pilih tanggal kunjungan dan jumlah pengunjung dengan perhitungan harga otomatis.
- 💳 **Payment Method** — Pilih simulasi metode pembayaran (**QRIS**, **GoPay**, **OVO**, **Virtual Account**, atau **Kartu Kredit/Debit**).
- 🎉 **Booking Success** — Tampilan konfirmasi lengkap dengan Booking ID setelah pemesanan berhasil dibuat.

> [!NOTE]
> **A Little Disclaimer:** Aplikasi ini merupakan project pembelajaran berbasis frontend. Fitur booking dan pembayaran masih berupa simulasi lokal dan belum terhubung dengan sistem pemesanan sungguhan.
>
> Jadi, jangan sampai sudah booking di MyTrip terus datang ke loket sambil menunjukkan layar HP. 🗿

---

## 🛠️ Tech Stack

Teknologi yang digunakan dalam pengembangan MyTrip:

| Technology      | Description                                              |
| --------------- | -------------------------------------------------------- |
| Flutter         | Framework untuk membangun aplikasi mobile                |
| Dart            | Bahasa pemrograman utama                                 |
| Material Design | Fondasi komponen UI (Material 3)                         |
| Google Fonts    | Typography menggunakan **Poppins** dan **Spline Sans Mono** |
| Image Picker    | Mengambil foto profil langsung dari galeri penyimpanan HP |
| Local JSON      | Penyimpanan data destinasi dan kategori secara lokal     |
| ChangeNotifier  | State management bersama `ListenableBuilder`             |
| Navigator       | Navigasi antarhalaman                                    |
| Git & GitHub    | Version control dan kolaborasi                           |

### Architecture & Data

- **Frontend-only:** Tidak menggunakan backend atau database eksternal.
- **Local JSON:** Data destinasi dan kategori dibaca dari file JSON (`assets/data/`).
- **External Image URL:** Foto destinasi ditampilkan menggunakan URL gambar eksternal.
- **In-memory State:** Wishlist, booking, metode pembayaran, dan perubahan profil dikelola secara lokal selama aplikasi berjalan.

---

## 📂 Project Structure

```text
mytrip/
├── assets/
│   ├── data/
│   │   ├── destinations.json
│   │   └── categories.json
│   └── images/
│       └── documentation/
├── docs/
│   ├── PRD.md
│   ├── mytrip_design_system.md
│   └── design/
├── lib/
│   ├── controllers/
│   ├── data/
│   ├── models/
│   ├── navigation/
│   ├── screens/
│   ├── theme/
│   ├── utils/
│   ├── widgets/
│   └── main.dart
├── test/
├── AGENTS.md
├── pubspec.yaml
└── README.md
```

---

## 🚀 Getting Started

Ingin mencoba aplikasi hasil kerja keras (dan sedikit penderitaan) **The Plengers**?

Pastikan perangkat sudah memiliki **Flutter SDK** dan **Android SDK** yang sesuai.

### 1. Clone Repository

```bash
git clone https://github.com/Asyamfaw/MyTrip.git
```

### 2. Masuk ke Project Directory

```bash
cd MyTrip
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run Application

```bash
flutter run
```

### 5. Build APK

```bash
flutter build apk --release
```

File APK dapat ditemukan di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🧪 Testing

Project ini dilengkapi pengujian otomatis untuk memastikan seluruh fitur utama berjalan sebagaimana mestinya:

```bash
flutter analyze
flutter test
```

Cakupan pengujian:

- Pemuatan data destinasi dan kategori dari JSON lokal.
- Search, sorting, dan filter kategori destinasi.
- Sinkronisasi Wishlist dan foto profil lokal.
- Validasi tanggal, jumlah pengunjung, kalkulasi total harga, dan alur `Booking → Payment Method → Booking Success`.
- Navigasi 5 tab utama serta status `Upcoming`, `Completed`, dan `Cancelled` di **My Trip**.

---

## 👥 The Team

```text
 _____ _   _ _____   ____  _     _____ _   _  ____ _____ ____  ____
|_   _| | | | ____| |  _ \| |   | ____| \ | |/ ___| ____|  _ \/ ___|
  | | | |_| |  _|   | |_) | |   |  _| |  \| | |  _|  _| | |_) \___ \
  | | |  _  | |___  |  __/| |___| |___| |\  | |_| | |___|  _ < ___) |
  |_| |_| |_|_____| |_|   |_____|_____|_| \_|\____|_____|_| \_\____/
```

| The Plengers Team | The Coder |
| :---: | :---: |
| ![The Plengers Team](assets/images/thePlengers.jpeg) | ![The Coder](assets/images/aingCloseup.jpeg) |

**Meet the Plenger people behind MyTrip!**  
*Three people, countless errors, one application.* 💀

**Made with ❤️, teamwork, and questionable decisions by The Plengers.**

We are just a bunch of people who tried to build an application from scratch. Sometimes we code, sometimes we debug, sometimes we stare at the screen wondering what went wrong. But hey, at least we made it work. (Mostly.) 🗿

### Our Contacts

| Member | GitHub | Instagram |
| :--- | :---: | :---: |
| **Asyamfaw** | [![GitHub](https://img.shields.io/badge/GitHub-Asyamfaw-181717?style=for-the-badge&logo=github)](https://github.com/Asyamfaw) | [![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/simakan.siang/) |
| **Zenaire** | [![GitHub](https://img.shields.io/badge/GitHub-Zenaire-181717?style=for-the-badge&logo=github)](https://github.com/Zenaire) | [![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/rayap_github/) |
| **HYDRA350** | [![GitHub](https://img.shields.io/badge/GitHub-HYDRA350-181717?style=for-the-badge&logo=github)](https://github.com/HYDRA350) | [![Instagram](https://img.shields.io/badge/Instagram-Follow-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/hydra_35o/) |

---

## 📌 Project Information

| Information          | Details                     |
| -------------------- | --------------------------- |
| Project Name         | MyTrip                      |
| Tagline              | Explore More, Travel Better |
| Project Type         | Mobile Application          |
| Platform             | Android                     |
| Framework            | Flutter                     |
| Programming Language | Dart                        |
| Development Team     | The Plengers                |
| Purpose              | Educational / Group Project |

---

> **MyTrip — Explore More, Travel Better!**  
> *Because life is too short to stay at home... unless you're debugging.* 💀
>
> Made with ❤️ by **The Plengers**

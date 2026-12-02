# PRD — MyTrip
## Product Requirements Document

**Project Name:** MyTrip  
**Product Type:** Travel & Tourism Mobile Application  
**Platform:** Android  
**Framework:** Flutter  
**Language:** Dart  
**Development Approach:** Frontend Only  
**Version:** 1.0.0  
**Status:** In Development  
**Deadline:** 3 December 2026, 14:00 WIB

---

# 1. Product Overview

## 1.1 Description

MyTrip adalah aplikasi mobile berbasis Android yang dirancang untuk membantu pengguna menemukan destinasi wisata, mengeksplorasi tempat menarik, menyimpan destinasi favorit, serta membuat rencana perjalanan dan simulasi pemesanan tiket wisata.

Aplikasi ini mengadopsi konsep modern travel booking application dengan inspirasi desain dari Traveloka dan Agoda, tetapi tetap memiliki identitas visual tersendiri.

MyTrip dikembangkan menggunakan Flutter dengan pendekatan frontend-only. Seluruh data dan interaksi menggunakan dummy data lokal tanpa memerlukan backend, database server, maupun layanan pembayaran eksternal.

## 1.2 Product Vision

Menjadi aplikasi perjalanan wisata yang sederhana, informatif, modern, dan mudah digunakan untuk membantu pengguna merencanakan perjalanan wisata.

## 1.3 Target Users

- Pengguna yang ingin mencari referensi destinasi wisata.
- Wisatawan yang ingin melihat informasi tempat wisata.
- Pengguna yang ingin menyimpan destinasi favorit.
- Pengguna yang ingin membuat simulasi pemesanan tiket wisata.

## 1.4 Design Direction

Menggunakan pendekatan Hybrid Travel UI:

- Traveloka-inspired: struktur navigasi, pencarian, kategori, dan informasi.
- Agoda-inspired: visual destination cards, foto berukuran besar, dan layout eksplorasi.
- MyTrip Identity: tampilan modern, clean, friendly, dan konsisten.

Desain tidak boleh menyalin aset, logo, atau identitas visual eksklusif dari aplikasi referensi.

---

# 2. Product Goals

1. Menyediakan pengalaman pencarian destinasi wisata yang mudah.
2. Menampilkan informasi wisata secara informatif.
3. Memungkinkan pengguna menyimpan destinasi favorit.
4. Menyediakan simulasi pemesanan tiket wisata.
5. Menyediakan daftar perjalanan dan riwayat pemesanan.
6. Memiliki UI/UX yang konsisten dan responsif.
7. Seluruh fitur utama dapat didemonstrasikan tanpa backend.

---

# 3. Scope & Limitations

## 3.1 In Scope

- Home Page.
- Explore Page.
- Wishlist Page.
- My Trip Page.
- Profile Page.
- Destination Detail Page.
- Booking Page.
- Booking Success Page.
- Bottom Navigation.
- Search destinasi.
- Filter kategori wisata.
- Wishlist management.
- Booking simulation.
- Local dummy data.
- Interactive UI components.
- Responsive layout untuk perangkat Android.

## 3.2 Out of Scope

Fitur berikut tidak termasuk dalam versi proyek ini:

- Backend API.
- Firebase Authentication.
- Cloud database.
- Real-time booking.
- Payment gateway.
- Integrasi hotel atau maskapai.
- GPS tracking.
- Real-time maps.
- Chat customer service.
- Sinkronisasi akun antarperangkat.
- Admin dashboard.

Seluruh informasi pemesanan merupakan simulasi dan bukan transaksi wisata sungguhan.

---

# 4. Application Navigation

Aplikasi memiliki lima navigasi utama menggunakan Bottom Navigation Bar.

| Navigation | Page | Description |
|---|---|---|
| Home | Home Page | Beranda dan rekomendasi |
| Explore | Explore Page | Pencarian destinasi |
| Wishlist | Wishlist Page | Destinasi favorit |
| My Trip | My Trip Page | Pemesanan dan perjalanan |
| Profile | Profile Page | Informasi pengguna |

Tiga halaman tambahan diakses melalui interaksi pada halaman utama:

1. Destination Detail.
2. Booking.
3. Booking Success.

## Navigation Flow

Home / Explore → Destination Detail → Booking → Booking Success → My Trip.

Wishlist → Destination Detail.

Profile → Account Settings / About MyTrip.

---

# 5. Functional Requirements

## 5.1 Home Page

**Purpose:** Menampilkan informasi utama dan rekomendasi destinasi wisata.

Components:

- Personalized greeting.
- User profile shortcut.
- Search destination bar.
- Promotional banner carousel.
- Tourism category section.
- Popular destinations.
- Recommended destinations.
- Bottom navigation.

Interactions:

- Search bar navigates to Explore.
- Category selection opens filtered Explore results.
- Destination card opens Destination Detail.
- Wishlist icon toggles favorite status.
- Promotional banner dapat membuka halaman destinasi terkait.

## 5.2 Explore Page

**Purpose:** Memungkinkan pengguna menemukan destinasi wisata.

Components:

- Search input.
- Category filter.
- Destination list/grid.
- Sorting option.
- Empty search result state.

Interactions:

- Search berdasarkan nama destinasi atau lokasi.
- Filter berdasarkan kategori.
- Reset filter.
- Sort berdasarkan rating atau harga.
- Open Destination Detail.

Categories:

- Alam.
- Pantai.
- Gunung.
- Sejarah.
- Budaya.
- Kuliner.

## 5.3 Wishlist Page

**Purpose:** Menampilkan destinasi yang disimpan pengguna.

Components:

- Page title.
- Favorite destination cards.
- Empty wishlist state.

Interactions:

- Remove destination from wishlist.
- Open Destination Detail.
- Navigate to Explore ketika wishlist kosong.

Wishlist menggunakan state lokal selama aplikasi berjalan.

## 5.4 My Trip Page

**Purpose:** Menampilkan pemesanan dan rencana perjalanan pengguna.

Components:

- Upcoming trips.
- Booking history.
- Booking cards.
- Booking status.
- Empty booking state.

Booking status:

- Confirmed.
- Completed.
- Cancelled.

Interactions:

- View booking details.
- View destination.
- Cancel booking (simulasi).
- Filter booking berdasarkan status.

## 5.5 Profile Page

**Purpose:** Menampilkan informasi profil pengguna.

Components:

- Profile avatar.
- User name.
- User email.
- Edit profile.
- Account settings.
- About MyTrip.
- Logout.

Interactions:

- Edit profile menggunakan form lokal.
- Settings menampilkan halaman atau dialog pengaturan sederhana.
- About menampilkan informasi aplikasi.
- Logout hanya berupa simulasi UI.

Default profile:

Name: MyTrip User  
Email: user@mytrip.app

## 5.6 Destination Detail Page

**Purpose:** Menampilkan informasi lengkap destinasi wisata.

Components:

- Destination hero image.
- Destination name.
- Location.
- Rating.
- Description.
- Category.
- Ticket price.
- Opening hours.
- Facilities or highlights.
- Wishlist button.
- Book Now button.

Interactions:

- Wishlist toggle.
- Book Now navigates to Booking Page.
- Back navigation.

## 5.7 Booking Page

**Purpose:** Mengumpulkan informasi pemesanan tiket wisata.

Components:

- Destination summary.
- Visit date selector.
- Visitor quantity selector.
- Price per visitor.
- Price calculation.
- Booking summary.
- Confirm Booking button.

Validation:

- Visit date must be selected.
- Visit date cannot be in the past.
- Visitor quantity must be at least one.
- Total price must be calculated correctly.

Booking calculation:

Total Price = Ticket Price × Visitor Quantity.

Booking confirmation is simulated locally.

No real payment is processed.

## 5.8 Booking Success Page

**Purpose:** Memberikan konfirmasi visual setelah pemesanan berhasil dibuat.

Components:

- Success illustration or icon.
- Confirmation message.
- Booking ID.
- Destination information.
- Visit date.
- Visitor quantity.
- Total price.
- Back to Home button.
- View My Trip button.

The generated booking must be added to the local booking state and become visible in My Trip.

---

# 6. Data Requirements

## 6.1 Destination Model

Required properties:

- id: String
- name: String
- location: String
- description: String
- imageUrl: String
- category: String
- rating: double
- price: int
- openingHours: String
- highlights: List<String>

## 6.2 Booking Model

Required properties:

- id: String
- destinationId: String
- destinationName: String
- destinationImage: String
- visitDate: DateTime
- visitorCount: int
- pricePerVisitor: int
- totalPrice: int
- status: String
- createdAt: DateTime

## 6.3 Dummy Data

Minimum recommended dataset:

- 12 destinations.
- 6 tourism categories.
- 1 default user profile.
- 0 default bookings.

Recommended destinations:

1. Candi Borobudur — Magelang.
2. Candi Prambanan — Sleman.
3. Kawah Ijen — Banyuwangi.
4. Raja Ampat — Papua Barat Daya.
5. Kelingking Beach — Nusa Penida.
6. Taman Nasional Bromo Tengger Semeru — Jawa Timur.
7. Danau Toba — Sumatera Utara.
8. Malioboro — Yogyakarta.
9. Tana Toraja — Sulawesi Selatan.
10. Labuan Bajo — Nusa Tenggara Timur.
11. Pantai Parangtritis — Yogyakarta.
12. Taman Mini Indonesia Indah — Jakarta.

Prices and ratings are sample data for demonstration purposes, not verified commercial information.

---

# 7. UI/UX Requirements

## 7.1 Visual Direction

- Modern travel booking application.
- Clean and professional interface.
- Card-based layout.
- Rounded corners.
- Consistent spacing.
- High-quality destination photography.
- Clear information hierarchy.
- Comfortable mobile navigation.

## 7.2 Color Direction

Suggested palette:

| Token | Color | Usage |
|---|---|---|
| Primary | #1677E8 | Main buttons, active navigation |
| Secondary | #00B8D9 | Accent elements |
| Background | #F5F8FC | Main background |
| Surface | #FFFFFF | Cards and containers |
| Text Primary | #172B4D | Main text |
| Text Secondary | #8492A6 | Supporting text |
| Success | #16A34A | Success states |
| Warning | #F59E0B | Warning states |
| Error | #DC2626 | Error states |

These values are initial design tokens and may be refined after reviewing the Stitch designs.

## 7.3 Typography

Preferred fonts:

- Poppins.
- Inter.

Typography hierarchy:

- Page heading: Bold.
- Section heading: SemiBold.
- Body: Regular.
- Supporting text: Regular.
- Button: SemiBold.

## 7.4 Component Guidelines

- Cards: 12–20 px radius.
- Buttons: 12–16 px radius.
- Consistent horizontal padding.
- Soft shadows.
- Consistent icon style.
- Minimum comfortable touch targets.
- Loading, empty, and error states where appropriate.

---

# 8. Technical Requirements

## 8.1 Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile framework |
| Dart | Programming language |
| Material 3 | UI foundation |
| ChangeNotifier | State management |
| Navigator | Page navigation |
| Google Fonts | Typography |
| Lucide Icons | Icon library |
| Local dummy data | Data source |

Use stable and mutually compatible package versions.

Avoid unnecessary dependencies.

## 8.2 Architecture

Use a simple feature-based structure with separation between:

- Models.
- Data.
- Controllers.
- Screens.
- Reusable widgets.
- Theme.
- Navigation.

A shared AppController should manage:

- Destination search.
- Wishlist.
- Booking creation.
- Booking history.
- Profile state.

Avoid duplicating business logic across screens.

## 8.3 State Management

Use Flutter ChangeNotifier and ListenableBuilder.

The shared controller must provide the state required by all relevant pages.

The application must not rely on separate independent copies of wishlist or booking data.

## 8.4 Data Persistence

For the initial implementation, local in-memory state is sufficient.

Data persistence across application restarts is optional and must not delay completion of core features.

If implemented, use a lightweight local storage solution without introducing backend infrastructure.

---

# 9. Non-Functional Requirements

1. The application must run on Android.
2. All primary navigation must work.
3. No overflow on common mobile screen sizes.
4. Images must use appropriate aspect ratios and fit.
5. All interactive buttons must have working actions.
6. Forms must have basic validation.
7. Empty states must be handled.
8. UI must remain consistent across all pages.
9. No mandatory internet connection for core interactions if local assets are used.
10. The project must pass Flutter analysis without unresolved errors.

---

# 10. Acceptance Criteria

The application is considered ready for demonstration when:

- [ ] Application launches successfully.
- [ ] All five bottom navigation destinations work.
- [ ] Home displays dummy destinations.
- [ ] Explore search works.
- [ ] Category filtering works.
- [ ] Destination detail displays correct information.
- [ ] Wishlist add/remove works.
- [ ] Booking form validates input.
- [ ] Total booking price is calculated correctly.
- [ ] Booking success displays generated booking information.
- [ ] Successful booking appears in My Trip.
- [ ] Booking status can be viewed.
- [ ] Profile page displays user information.
- [ ] Empty states are displayed appropriately.
- [ ] UI has no critical overflow issues.
- [ ] APK builds successfully.

---

# 11. Project Constraints

- Development is performed by one primary frontend developer.
- Two other team members support research, assets, testing, and documentation.
- No backend developer is assigned.
- Project must be completed by 3 December 2026 at 14:00 WIB.
- Scope must remain focused on the defined requirements.
- Additional features must not compromise application stability or deadline.

---

# 12. Future Development

Potential features for future versions:

- User authentication.
- Real-time tourism API.
- Cloud database.
- Real booking system.
- Payment gateway.
- Google Maps integration.
- Travel itinerary planner.
- Hotel and transportation booking.

These features are not part of the current development scope.

---

**End of PRD — MyTrip v1.0.0**
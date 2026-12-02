# AGENTS.md — MyTrip Flutter Project

## 1. Project Context

You are working on **MyTrip**, an Android tourism application built with Flutter and Dart.

Tagline: **Explore More, Travel Better.**

MyTrip allows users to:
- Discover Indonesian tourist destinations.
- Search and filter destinations.
- Save favorite destinations.
- Simulate tourist destination bookings.
- View their booking history.

The application is frontend-only.

Read `docs/PRD.md` and `docs/mytrip_design_system.md` before implementing features.

Use the Google Stitch design files as the primary UI reference.

## 2. Core Technical Rules

Technology stack:

- Flutter.
- Dart.
- ChangeNotifier.
- ListenableBuilder.
- Navigator.
- Local JSON data.
- External image URLs.

Strict restrictions:

- Do not create a backend.
- Do not use Firebase.
- Do not introduce a database.
- Do not integrate external destination APIs.
- Do not implement real payment processing.
- Do not create authentication services.
- Do not store destination photographs as local assets.
- Do not hardcode the main destination dataset inside UI widgets.

Keep the implementation simple and suitable for a school project with a short deadline.

## 3. Data Architecture

### 3.1 Local JSON

All destination and category data must be stored in local JSON files.

Required files:

```text
assets/
└── data/
    ├── destinations.json
    └── categories.json
```

Register these files in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/data/destinations.json
    - assets/data/categories.json
```

### 3.2 Destination Model

Create `lib/models/destination.dart`.

The model should contain:

- id
- name
- location
- category
- rating
- reviewCount
- price
- imageUrl
- description
- openingHours
- highlights

Requirements:

- Implement `Destination.fromJson()`.
- Implement `Destination.toJson()` if needed.
- Use appropriate Dart types.
- Handle missing or invalid JSON values safely.

### 3.3 Category Model

Create a category model if required.

Category data must be loaded from `categories.json`.

Do not duplicate category definitions in multiple widgets.

### 3.4 Repository

Create a repository responsible for loading local JSON data.

Suggested file:

`lib/data/destination_repository.dart`

Responsibilities:

- Load `destinations.json` using `rootBundle.loadString()`.
- Decode JSON using `dart:convert`.
- Convert JSON objects into `Destination` instances.
- Load category data from `categories.json`.
- Handle parsing and loading errors.

The UI must not read or parse JSON directly.

Use asynchronous loading where appropriate.

## 4. Image Handling

All destination photographs must use external URLs stored in the `imageUrl` field.

Use Flutter `Image.network()` or a reusable image widget.

Example:

```dart
Image.network(
  destination.imageUrl,
  fit: BoxFit.cover,
  width: double.infinity,
  height: 200,
  loadingBuilder: (context, child, progress) {
    if (progress == null) return child;

    return const Center(
      child: CircularProgressIndicator(),
    );
  },
  errorBuilder: (context, error, stackTrace) {
    return const Center(
      child: Icon(Icons.image_not_supported),
    );
  },
)
```

Requirements:

- Always provide an error placeholder.
- Provide a loading placeholder.
- Use appropriate image dimensions.
- Use `BoxFit.cover` for destination cards.
- Do not use hardcoded destination image paths.
- Do not add destination photographs to `assets/images/`.
- Do not assume external image URLs are always available.

Only use image URLs that are valid and permitted for external embedding.

## 5. State Management

Use `ChangeNotifier` and `ListenableBuilder`.

Create:

`lib/controllers/app_controller.dart`

The controller should manage:

- Destination data.
- Category data.
- Search query.
- Selected category.
- Wishlist.
- Booking records.
- User profile.

Requirements:

- Keep business logic outside widgets.
- Notify listeners after relevant state changes.
- Avoid unnecessary duplicate state.
- Keep widgets focused on presentation.

Wishlist and booking data should remain in memory for the initial implementation.

Do not introduce persistent storage unless explicitly requested.

## 6. Navigation

Use Flutter `Navigator`.

Primary bottom navigation:

1. Home.
2. Explore.
3. Wishlist.
4. My Trip.
5. Profile.

Secondary screens:

- Destination Detail.
- Booking.
- Booking Success.

Use a consistent navigation structure.

Avoid creating multiple unnecessary instances of the main navigation screen.

## 7. Design System

Follow:

`docs/mytrip_design_system.md`

Use the Google Stitch output as the primary visual reference.

Color palette:

- Primary: #1677E8
- Secondary: #00B8D9
- Background: #F5F8FC
- Surface: #FFFFFF
- Primary Text: #172B4D
- Secondary Text: #8492A6
- Success: #16A34A
- Warning: #F59E0B
- Error: #DC2626

Typography:
- Poppins.

Design rules:

- Maintain consistent spacing.
- Use reusable components.
- Use consistent border radius.
- Avoid unnecessary visual complexity.
- Preserve the visual hierarchy from Stitch.
- Ensure responsive layouts.

## 8. Suggested Project Structure

Maintain this structure:

```text
MyTrip/
├── AGENTS.md
├── docs/
│   ├── PRD.md
│   └── mytrip_design_system.md
├── assets/
│   └── data/
│       ├── destinations.json
│       └── categories.json
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── destination.dart
│   │   └── booking.dart
│   ├── data/
│   │   └── destination_repository.dart
│   ├── controllers/
│   │   └── app_controller.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── navigation/
│   │   └── main_navigation.dart
│   ├── screens/
│   │   ├── home/
│   │   ├── explore/
│   │   ├── wishlist/
│   │   ├── my_trip/
│   │   ├── profile/
│   │   ├── destination_detail/
│   │   ├── booking/
│   │   └── booking_success/
│   └── widgets/
├── test/
├── pubspec.yaml
└── README.md
```

You may add files when necessary, but avoid unnecessary architectural complexity.

## 9. Coding Standards

- Use null safety.
- Use clear and descriptive naming.
- Prefer `const` widgets where possible.
- Keep widgets small and reusable.
- Separate UI, data, models, and business logic.
- Avoid unnecessary dependencies.
- Handle loading, empty, and error states.
- Avoid duplicating business logic.
- Run `flutter analyze` after implementation.
- Run relevant tests after implementation.

## 10. Implementation Phases

Follow this implementation order.

### Phase 1 — Foundation

- Configure project structure.
- Create app theme.
- Create models.
- Create local JSON files.
- Implement destination repository.
- Implement AppController.
- Load and display initial destination data.

### Phase 2 — Main Navigation

Implement:

- Home.
- Explore.
- Wishlist.
- My Trip.
- Profile.

Ensure bottom navigation works correctly.

### Phase 3 — Destination and Booking

Implement:

- Destination Detail.
- Booking.
- Booking Success.

Connect the screens using Navigator.

### Phase 4 — Integration

Implement and test:

- Search.
- Category filtering.
- Wishlist.
- Booking calculation.
- Booking validation.
- Booking history.
- Booking status.

### Phase 5 — Testing and Build

- Run Flutter analyze.
- Run Flutter tests.
- Test navigation.
- Test image loading and error states.
- Test empty states.
- Fix layout issues.
- Build Android APK.

## 11. Important Business Rules

### Wishlist

- A destination can only appear once in the wishlist.
- Users can add or remove destinations.
- Wishlist changes must update all relevant screens.

### Booking

- Visit date cannot be in the past.
- Visitor quantity must be at least one.
- Total price must be calculated automatically.

Formula:

`totalPrice = pricePerVisitor * visitorQuantity`

- Successful bookings must appear in My Trip.
- Booking status must be represented consistently.

### Data Consistency

- Use destination IDs to identify destinations.
- Avoid duplicating destination information unnecessarily.
- Use the repository as the single source of destination data.

## 12. AI Agent Workflow

Before implementing a task:

1. Read this AGENTS.md.
2. Read `docs/PRD.md`.
3. Read `docs/mytrip_design_system.md`.
4. Inspect the existing project structure.
5. Inspect relevant Google Stitch design references.
6. Identify which files need modification.
7. Implement only the requested feature.
8. Run relevant analysis and tests.
9. Report completed changes and remaining issues.

Do not rewrite unrelated files.

Do not remove existing working features without a clear reason.

Do not invent requirements that conflict with the PRD.

If a requirement is unclear, ask before making major architectural changes.

---

**End of AGENTS.md**
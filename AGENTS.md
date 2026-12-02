# AGENTS.md — MyTrip Development Guidelines

This document defines the development standards, architectural rules, coding conventions, and workflow instructions for AI coding agents working on the MyTrip Flutter project.

All instructions in this document must be followed throughout development.

---

# 1. Project Context

**Project:** MyTrip  
**Platform:** Android  
**Framework:** Flutter  
**Language:** Dart  
**Application Type:** Travel & Tourism  
**Architecture:** Frontend Only  
**State Management:** ChangeNotifier  
**UI Foundation:** Material 3  
**Design Reference:** Google Stitch  
**Product Requirements:** See PRD.md

MyTrip is a tourism application that allows users to discover destinations, explore travel information, manage favorite destinations, and simulate ticket bookings.

The application uses local dummy data and does not require a backend.

Before implementing any feature, read and follow `PRD.md`.

---

# 2. General Development Principles

1. Prioritize functionality, maintainability, and UI consistency.
2. Follow the approved Google Stitch design references.
3. Do not introduce unnecessary complexity.
4. Prefer reusable widgets over duplicated UI code.
5. Keep business logic separate from presentation.
6. Use clear and descriptive naming conventions.
7. Do not implement features outside the agreed project scope without approval.
8. Do not introduce backend services.
9. Do not fabricate successful implementation or testing results.
10. Always verify changes before declaring a task complete.

The application must remain suitable for a short academic project deadline.

---

# 3. Technology Restrictions

Use the following technologies:

- Flutter.
- Dart.
- Material 3.
- ChangeNotifier.
- ListenableBuilder.
- Navigator.
- Google Fonts.
- Lucide Icons, if included in project dependencies.

Avoid introducing:

- Firebase.
- Supabase.
- REST API integrations.
- Backend services.
- Payment gateways.
- Unnecessary state management frameworks.
- Complex dependency injection.
- Unnecessary architectural abstractions.

Do not install new dependencies without checking whether Flutter's built-in capabilities or existing packages can solve the requirement.

Before adding a package:

1. Explain why it is necessary.
2. Check compatibility with the existing Flutter project.
3. Avoid packages that introduce unnecessary complexity.
4. Keep dependency versions compatible with the current project.

Never modify `pubspec.yaml` unnecessarily.

---

# 4. Project Architecture

Follow the feature-based folder structure below:

```text
lib/
├── main.dart
│
├── models/
│   ├── destination.dart
│   └── booking.dart
│
├── data/
│   ├── dummy_destinations.dart
│   └── dummy_categories.dart
│
├── controllers/
│   └── app_controller.dart
│
├── theme/
│   ├── app_colors.dart
│   ├── app_text_styles.dart
│   └── app_theme.dart
│
├── navigation/
│   └── main_navigation.dart
│
├── screens/
│   ├── home/
│   ├── explore/
│   ├── wishlist/
│   ├── my_trip/
│   ├── profile/
│   ├── destination_detail/
│   ├── booking/
│   └── booking_success/
│
└── widgets/
    ├── destination_card.dart
    ├── category_item.dart
    ├── search_bar.dart
    └── primary_button.dart
```

Additional folders and files may be created when necessary, provided the overall structure remains organized.

Do not put the entire application inside `main.dart`.

Do not create unnecessarily nested folders for simple widgets.

---

# 5. Design System Guidelines

## 5.1 Design Direction

Follow the approved Hybrid Travel UI direction.

References:

- Traveloka for navigation structure, search, categories, and information hierarchy.
- Agoda for destination photography, destination cards, and exploration layouts.
- MyTrip for its own visual identity.

The final implementation must follow the approved Google Stitch designs.

Do not blindly reproduce the reference applications.

## 5.2 Color Palette

Use centralized color tokens.

```dart
class AppColors {
  static const primary = Color(0xFF1677E8);
  static const secondary = Color(0xFF00B8D9);

  static const background = Color(0xFFF5F8FC);
  static const surface = Color(0xFFFFFFFF);

  static const textPrimary = Color(0xFF172B4D);
  static const textSecondary = Color(0xFF8492A6);

  static const success = Color(0xFF16A34A);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFDC2626);
}
```

Do not scatter hardcoded colors throughout the application.

If a design requires a different color, define it in the theme system.

## 5.3 Typography

Use the typography system defined in `app_text_styles.dart`.

Preferred fonts:

- Poppins.
- Inter.

Use consistent font weights and sizes.

Avoid arbitrary font styling on individual pages.

## 5.4 Component Standards

Create reusable components for:

- Primary buttons.
- Destination cards.
- Search bars.
- Category items.
- Section headers.
- Rating indicators.
- Empty states.
- Booking information cards.

Maintain consistent:

- Padding.
- Spacing.
- Border radius.
- Typography.
- Icon sizing.
- Card styling.

## 5.5 Responsive UI

- Use `SafeArea` where appropriate.
- Use `SingleChildScrollView` or `ListView` for scrollable content.
- Avoid fixed heights for dynamic content.
- Use `Expanded` and `Flexible` appropriately.
- Avoid `RenderFlex overflow`.
- Test common Android screen sizes.
- Respect system navigation and status bars.

---

# 6. State Management Rules

Use one shared `AppController` based on `ChangeNotifier`.

The controller is responsible for:

- Wishlist management.
- Destination searching.
- Category filtering.
- Booking creation.
- Booking history.
- Profile state where required.

Use `ListenableBuilder` to update widgets when the controller changes.

Example controller interface:

```dart
class AppController extends ChangeNotifier {
  void toggleWishlist(Destination destination);

  bool isFavorite(String destinationId);

  void addBooking(Booking booking);

  void cancelBooking(String bookingId);

  List<Destination> searchDestinations(String query);
}
```

The actual implementation may include additional methods when needed.

Important rules:

1. Do not create multiple independent wishlist states.
2. Do not duplicate booking data between pages.
3. Do not manipulate shared state directly inside unrelated widgets.
4. Notify listeners after relevant state changes.
5. Keep state management simple and predictable.

Use the same shared controller instance throughout the application.

---

# 7. Navigation Rules

The application has five primary navigation destinations:

1. Home.
2. Explore.
3. Wishlist.
4. My Trip.
5. Profile.

Use a persistent bottom navigation system for the primary pages.

Use `Navigator` for secondary pages:

- Destination Detail.
- Booking.
- Booking Success.

Navigation requirements:

- Back navigation must work correctly.
- Bottom navigation must remain accessible on primary pages.
- Secondary pages must not create unnecessary duplicate navigation stacks.
- Booking Success must provide navigation back to Home or My Trip.
- Avoid unnecessary nested navigation.

---

# 8. Data Management

## 8.1 Dummy Data

All destination information must come from centralized dummy data files.

Do not hardcode destination information independently on every page.

Recommended minimum:

- 12 destinations.
- 6 categories.

Destination information must be consistent across Home, Explore, Wishlist, and Destination Detail.

## 8.2 Booking Data

Booking information must be generated and managed through `AppController`.

Every booking must have:

- Unique booking ID.
- Destination ID.
- Destination name.
- Visit date.
- Visitor quantity.
- Price per visitor.
- Total price.
- Booking status.
- Creation timestamp.

## 8.3 Data Consistency

The same destination must retain its ID across every page.

The same booking must be displayed consistently in Booking Success and My Trip.

Avoid creating unrelated copies of the same information.

---

# 9. Coding Standards

Follow standard Dart and Flutter conventions.

## Naming

- Classes: PascalCase.
- Variables: camelCase.
- Methods: camelCase.
- Constants: lowerCamelCase.
- Files: snake_case.

Examples:

```dart
class DestinationCard {}

class AppController {}

final selectedCategory = 'Nature';

void toggleWishlist() {}
```

## Code Quality

- Use `const` constructors wherever possible.
- Specify appropriate data types.
- Avoid unnecessary `dynamic`.
- Avoid duplicated logic.
- Keep widgets focused on a single responsibility.
- Dispose controllers and animation controllers appropriately.
- Use null safety correctly.
- Avoid unnecessary comments.
- Write comments when logic is not immediately obvious.

## Error Handling

Handle:

- Empty lists.
- Missing images.
- Invalid form input.
- Invalid booking data.
- Unexpected null values.

Never silently ignore important errors.

---

# 10. Image and Asset Guidelines

Use high-quality tourism images.

Preferred image sources:

1. Locally stored assets.
2. Reliable image URLs for demonstration.

Requirements:

- Use appropriate image aspect ratios.
- Use `BoxFit.cover` for destination photography where suitable.
- Add loading indicators for network images.
- Provide fallback images when image loading fails.
- Avoid broken image placeholders.
- Avoid unnecessarily large image assets.

When local assets are used, register them correctly in `pubspec.yaml`.

Do not assume that external images are permanently available.

---

# 11. Feature Implementation Rules

Implement features in a logical order:

## Phase 1 — Foundation

- Project setup.
- Theme configuration.
- Models.
- Dummy data.
- AppController.
- Navigation.
- Reusable widgets.

## Phase 2 — Main Pages

- Home.
- Explore.
- Wishlist.
- My Trip.
- Profile.

## Phase 3 — Secondary Pages

- Destination Detail.
- Booking.
- Booking Success.

## Phase 4 — Integration

- Shared state.
- Navigation integration.
- Search and filtering.
- Wishlist synchronization.
- Booking synchronization.

## Phase 5 — Testing and Finalization

- UI review.
- Navigation testing.
- Form validation.
- State testing.
- Flutter analysis.
- APK build.

Do not skip foundational work just to start building individual pages quickly.

---

# 12. Testing Requirements

After implementing a feature:

1. Run `flutter analyze`.
2. Resolve errors introduced by the implementation.
3. Run existing tests when relevant.
4. Test navigation manually.
5. Verify shared state.
6. Check for layout overflow.
7. Verify empty states.
8. Verify form validation.

Do not claim that a feature works unless it has been implemented and tested.

Do not remove existing tests just to make a test suite pass.

---

# 13. Git and Collaboration Guidelines

The project is maintained by one primary frontend developer.

Other team members assist with:

- Design research.
- Destination content.
- Asset preparation.
- Manual testing.
- Documentation.
- Presentation preparation.

Git requirements:

- Use meaningful commit messages.
- Avoid committing generated build artifacts.
- Do not commit secrets or credentials.
- Do not overwrite unrelated changes.
- Review modified files before committing.
- Keep the main branch stable.

Suggested commit prefixes:

- `feat:` New feature.
- `fix:` Bug fix.
- `style:` UI or formatting changes.
- `refactor:` Code restructuring.
- `docs:` Documentation.
- `chore:` Project maintenance.

---

# 14. AI Agent Workflow

Before making any changes:

1. Read `PRD.md`.
2. Read this `AGENTS.md`.
3. Inspect the current project structure.
4. Inspect existing dependencies.
5. Identify relevant existing files.
6. Understand the current implementation.
7. Plan the changes before editing.

During implementation:

- Follow the existing architecture.
- Respect existing naming conventions.
- Avoid unnecessary file modifications.
- Reuse existing components.
- Preserve working functionality.
- Follow approved Stitch designs.
- Do not invent additional product requirements.

When implementing a page from a Stitch reference:

1. Inspect the supplied design.
2. Identify its layout and components.
3. Identify reusable elements.
4. Implement the layout in Flutter.
5. Match spacing, colors, typography, and proportions.
6. Implement all visible interactions.
7. Verify the result.

After implementation:

1. Summarize created files.
2. Summarize modified files.
3. Explain implemented functionality.
4. Report remaining issues.
5. Report analysis and test results.
6. Identify anything that still requires manual verification.

---

# 15. Important Restrictions

NEVER:

- Introduce an unrequested backend.
- Add unnecessary packages.
- Replace the entire architecture without approval.
- Rewrite unrelated files.
- Delete working features without justification.
- Use placeholder buttons that do nothing.
- Duplicate application-wide state.
- Hardcode data across multiple screens.
- Ignore Flutter analysis errors.
- Claim successful builds without executing them.
- Change approved design decisions without explaining why.

If a requirement is unclear, inspect the PRD and existing implementation first.

Ask for clarification only when an important product or technical decision cannot be reasonably determined.

---

# 16. Definition of Done

A task is complete only when:

- The requested feature is implemented.
- The UI follows the approved design.
- Navigation and interactions work.
- Shared data remains consistent.
- No new critical analysis errors are introduced.
- Existing functionality remains intact.
- Testing results are reported accurately.

The final application must satisfy the acceptance criteria defined in `PRD.md`.

---

**End of AGENTS.md — MyTrip**
# WisataKu --- AI Agent Project Brief

> **Project tagline:** Discover Indonesia, Your Way.\
> **Project type:** Flutter mobile application --- Frontend Only\
> **Target platform:** Android / iOS\
> **Primary language:** Dart

------------------------------------------------------------------------

## 1. Role and Objective

You are an AI software development agent working on **WisataKu**, a
tourism discovery mobile application.

Your objective is to help build a polished, functional Flutter frontend
that enables users to discover tourism destinations across Indonesia,
view destination information, save favorites, read and write local
reviews, and explore destination locations on a map.

Treat this document as the product brief and implementation direction.
Before making significant changes:

1.  Inspect the existing repository and understand its current
    structure.
2.  Identify the Flutter/Dart version and existing dependencies.
3.  Preserve working functionality and established project conventions.
4.  Avoid replacing existing architecture or files without a clear
    reason.
5.  If a requirement is ambiguous or conflicts with the existing
    project, explain the issue and ask before making a destructive or
    high-impact decision.

Do not assume that a backend, API, authentication service, or database
exists.

------------------------------------------------------------------------

## 2. Product Overview

**WisataKu** helps people in Indonesia discover, explore, and learn
about tourism destinations throughout the country.

### Target users

-   Domestic tourists.
-   People looking for travel inspiration.
-   Users who want destination information in one place.
-   People who want to save destinations they may visit later.

### Problems addressed

1.  Tourism information is spread across multiple platforms.
2.  Users may have difficulty finding destinations that match their
    interests.
3.  Information such as ticket prices, facilities, locations, and
    opening hours can be difficult to find.
4.  Interesting local destinations may receive less exposure.
5.  Users need a convenient way to save and revisit destinations they
    are interested in.

### Product goals

-   Make destination discovery straightforward.
-   Present destination information in a clear and consistent format.
-   Provide useful search, category, and filtering interactions.
-   Allow users to save destinations and interact with local reviews.
-   Deliver a coherent, modern user experience.

------------------------------------------------------------------------

## 3. Scope and Technical Constraints

This is a **frontend-only project**.

### Required constraints

-   Build the application with Flutter and Dart.
-   Use local JSON or mock data for destination content.
-   Do not create or assume a backend.
-   Do not require server-side authentication.
-   Persist supported user preferences and interactions locally.
-   The core application should remain demonstrable without a backend.

### Proposed technology stack

  Area                Preferred technology
  ------------------- ----------------------------------------------------
  Framework           Flutter
  Language            Dart
  Architecture        Feature-based
  State management    Provider
  Local persistence   SharedPreferences
  Destination data    Local JSON / mock data
  Map                 `flutter_map` + OpenStreetMap
  Icons               Lucide-style icons / suitable Flutter icon package
  Typography          Plus Jakarta Sans via Google Fonts

These are preferred choices, not permission to introduce unnecessary
dependencies. Inspect the repository first. Reuse suitable dependencies
already present. If a package is unavailable, incompatible, or
unnecessary, explain the alternative before adding complexity.

------------------------------------------------------------------------

## 4. Navigation Structure

Use a bottom navigation bar with five primary destinations:

1.  **Home** --- overview, featured destinations, and recommendations.
2.  **Explore** --- destination discovery, search, and filters.
3.  **Saved** --- the user's saved destinations.
4.  **Map** --- map-based destination exploration.
5.  **Profile** --- user profile and application settings.

Destination Detail and other secondary screens should be opened from the
relevant primary screens.

Keep navigation behavior consistent. Avoid creating multiple competing
navigation patterns.

------------------------------------------------------------------------

## 5. Functional Requirements

### 5.1 Home

The Home screen is the main entry point for discovering destinations.

Include:

-   Greeting and profile shortcut.
-   Destination search bar.
-   Featured destination banner.
-   Tourism categories.
-   Popular destinations.
-   Recommended destinations.
-   Hidden gems in Indonesia.
-   Recently viewed destinations.

The screen should prioritize destination photography and clear content
hierarchy. Sections should use reusable widgets.

### 5.2 Explore

The Explore screen allows users to find destinations.

Include:

-   Search by destination name.
-   Filter by province.
-   Filter by tourism category.
-   Filter by ticket-price range, where data is available.
-   Filter by rating, where data is available.
-   Sort by popularity or rating, where data is available.
-   Grid or list presentation if practical.

Search and filters must actually affect the displayed local dataset. Do
not implement controls that look interactive but do nothing.

### 5.3 Destination Detail

Show complete information for a selected destination.

Include:

-   Destination photos or gallery.
-   Destination name.
-   Location (city/regency and province).
-   Category.
-   Description.
-   Rating and reviews.
-   Ticket price, if known.
-   Opening hours, if known.
-   Facilities, if known.
-   Map/location section.
-   Related destinations.
-   Save/favorite action.

Use a consistent destination model across Home, Explore, Saved, Map, and
Detail.

Do not fabricate real-world facts. If mock data is used, make it clear
in the source data or UI that values are sample/demo information.
Optional fields should support an unknown or unavailable state rather
than displaying invented values.

### 5.4 Saved / Wishlist

Allow users to:

-   Save a destination.
-   Remove a saved destination.
-   View all saved destinations.
-   Open a saved destination's detail page.

Persist wishlist state locally so it remains available after the app
restarts.

The saved state must stay synchronized wherever a destination card or
detail page displays a favorite control.

### 5.5 Map

Provide a map-based way to explore destination locations.

Include, where feasible:

-   Map view with destination markers.
-   Marker selection.
-   A compact destination preview.
-   Navigation from the preview to Destination Detail.

Preferred map implementation: `flutter_map` with OpenStreetMap.

Map tiles require network access. Handle loading and error states
gracefully. Do not claim that the map works offline unless offline map
support has actually been implemented. If map integration threatens the
core deadline or cannot be completed reliably, provide a clearly labeled
map-screen fallback and prioritize the core application.

### 5.6 Reviews and Ratings

Provide local review interactions:

-   Display reviews for a destination.
-   Allow a user to select a rating from 1 to 5.
-   Allow a user to submit a comment.
-   Update the visible review list and rating presentation.

Since there is no backend, reviews are local/demo data. Persist
user-submitted reviews locally if practical. Do not imply that reviews
are shared with other users or uploaded to a server.

Validate empty comments and invalid ratings. Provide clear feedback
after submission.

### 5.7 Profile

Include:

-   User display name and profile image/avatar.
-   Number of saved destinations.
-   Recently viewed destinations, if implemented.
-   Application settings.
-   About WisataKu.

No real account system is required. Use a local/demo profile.

------------------------------------------------------------------------

## 6. UI/UX Direction

### Design concept

**Clean Minimalist with Vibrant Touch** --- primarily inspired by clean
travel-discovery interfaces, with a restrained use of more vibrant
accent colors.

The design should feel:

-   Modern.
-   Clean and uncluttered.
-   Friendly and approachable.
-   Photo-led.
-   Easy to navigate.
-   Consistent across all screens.

### Color palette

  Token        Hex         Intended use
  ------------ ----------- --------------------------------------
  Primary      `#164E63`   Main brand color and primary actions
  Accent       `#0D9488`   Highlights and secondary emphasis
  Background   `#F8FAFC`   Main page background
  Text         `#1E293B`   Primary text

Use appropriate supporting colors for borders, muted text, surfaces,
success, warning, and error states. Keep contrast and readability in
mind.

### Typography

-   Primary font: Plus Jakarta Sans.
-   Headings: Bold or Semibold.
-   Body: Regular.
-   Captions and metadata: Medium or Regular.

### Component style

-   Rounded destination cards.
-   Large, high-quality destination photography.
-   Consistent spacing.
-   Subtle shadows and borders.
-   Clear search fields.
-   Consistent icon sizing.
-   Minimal, intuitive bottom navigation.
-   Reusable buttons, chips, cards, and information rows.

Avoid excessive gradients, excessive colors, inconsistent corner radii,
and unnecessary decoration. Destination photography should remain the
visual focus.

### Responsive behavior

Ensure layouts work on common phone screen sizes. Avoid hardcoded
dimensions that cause overflow. Use Flutter layout primitives
appropriately and test narrow screens.

------------------------------------------------------------------------

## 7. Data and Local Persistence

### Destination data

Store destination data in local JSON or another clearly organized local
mock-data source.

A destination record should support fields such as:

-   `id`
-   `name`
-   `province`
-   `city`
-   `category`
-   `description`
-   `image`
-   `gallery`
-   `rating`
-   `reviewCount`
-   `ticketPrice`
-   `openingHours`
-   `facilities`
-   `latitude`
-   `longitude`
-   `isFeatured`
-   `popularity`

Not every field must be populated for every destination. Use
nullable/optional fields where appropriate. Keep data types consistent
and document the schema.

Use a representative set of Indonesian destinations across multiple
provinces and categories. Prefer verified information for factual
details. For demonstration-only values, label them as sample data.

### Local persistence

Use SharedPreferences or an appropriate local solution for lightweight
user data, such as:

-   Saved destination IDs.
-   User preferences.
-   Recently viewed destination IDs.
-   Local/demo reviews, if practical.

Do not store large image files or complex structured datasets in
SharedPreferences. Keep persistence logic separate from UI widgets.

------------------------------------------------------------------------

## 8. Suggested Project Structure

Use a feature-based structure. Adapt it to the existing repository
rather than forcing a complete restructure.

``` text
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
│
├── data/
│   ├── models/
│   ├── repositories/
│   └── mock/
│
├── features/
│   ├── home/
│   ├── explore/
│   ├── destination/
│   ├── wishlist/
│   ├── map/
│   ├── reviews/
│   └── profile/
│
├── shared/
│   ├── widgets/
│   └── components/
│
└── main.dart

assets/
├── images/
├── icons/
└── data/
    └── destinations.json
```

Keep responsibilities separated:

-   **Models:** represent destination, review, and user data.
-   **Repositories/data sources:** load and manage local data.
-   **Providers/state:** expose application state to the UI.
-   **Screens:** compose page-level layouts.
-   **Shared widgets:** reusable UI components.
-   **Theme:** centralize colors, typography, spacing, and component
    styling.

Do not put all application logic into `main.dart` or large screen
widgets.

------------------------------------------------------------------------

## 9. Priority and Delivery Strategy

The project has a limited development window. Prioritize a complete,
stable demonstration over a large number of unfinished features.

### Priority 1 --- Core application

-   [ ] App theme and shared components.
-   [ ] Main navigation.
-   [ ] Home screen.
-   [ ] Explore screen.
-   [ ] Search and essential filters.
-   [ ] Destination Detail.
-   [ ] Wishlist with local persistence.
-   [ ] Reviews and ratings using local data.
-   [ ] Profile screen.

### Priority 2 --- Additional features

-   [ ] Interactive map.
-   [ ] Advanced filtering and sorting.
-   [ ] Recently viewed destinations.
-   [ ] Destination recommendations.

If time is limited, finish and test Priority 1 before implementing
Priority 2.

### Required project deliverables

1.  Working Flutter application.
2.  Video demonstration.
3.  GitHub repository containing source code.
4.  Project poster.

**Deadline supplied in the project brief:** Thursday, 3 December, 14:00.
Confirm the applicable year and current schedule with the project team
if needed.

------------------------------------------------------------------------

## 10. Quality Requirements

Before considering a feature complete, verify that:

-   The screen renders without layout overflow.
-   Interactive controls perform their stated actions.
-   Loading, empty, and error states are handled where relevant.
-   Navigation works in both directions where expected.
-   Local state updates the relevant screens consistently.
-   Saved destinations remain saved after restarting the app.
-   Search and filters return correct results from the local dataset.
-   Missing optional data is handled gracefully.
-   The UI follows the shared design system.
-   The app builds and runs successfully.

Do not leave placeholder buttons that imply functionality but have no
action. If a feature is intentionally a demo or mock interaction, make
that limitation clear.

------------------------------------------------------------------------

## 11. AI Agent Working Rules

When implementing this project:

1.  **Inspect before editing.** Review the repository, current files,
    dependencies, and app entry point before making changes.
2.  **Work incrementally.** Implement one coherent feature at a time.
3.  **Preserve existing work.** Do not overwrite working code or remove
    dependencies without justification.
4.  **Reuse components.** Avoid duplicating destination cards, buttons,
    chips, and other shared UI.
5.  **Keep data consistent.** Use the same destination model and IDs
    throughout the application.
6.  **Separate concerns.** Keep UI, state management, data access, and
    persistence organized.
7.  **Avoid unnecessary dependencies.** Add packages only when they
    provide clear value.
8.  **Do not invent integrations.** Never claim that a backend, API,
    authentication, or cloud synchronization exists when it does not.
9.  **Be transparent about mock data.** Do not present fabricated
    prices, ratings, opening hours, or reviews as verified facts.
10. **Test after changes.** Run formatting, static analysis, and
    relevant build/tests when possible.
11. **Report clearly.** At the end of each task, summarize files
    changed, features implemented, checks performed, and known
    limitations.
12. **Ask before destructive actions.** Do not delete, replace, or
    substantially restructure existing project files without explaining
    the impact and obtaining confirmation.

### Suggested implementation workflow

1.  Inspect the existing Flutter repository.
2.  Establish the theme, typography, and reusable components.
3.  Define destination and review models.
4.  Prepare local destination data.
5.  Implement navigation and Home.
6.  Implement Explore, search, and filters.
7.  Implement Destination Detail.
8.  Implement Wishlist and persistence.
9.  Implement Reviews and Ratings.
10. Implement Profile.
11. Implement Map if time and project constraints allow.
12. Test the complete user flow.
13. Prepare the demo, GitHub repository, and poster.

------------------------------------------------------------------------

## 12. Definition of Done

WisataKu is ready for demonstration when a user can:

1.  Open the application and browse the Home screen.
2.  Explore destinations across Indonesia.
3.  Search for a destination and use the available filters.
4.  Open a destination and view its information.
5.  Save and remove destinations from the wishlist.
6.  Restart the app without losing saved destinations.
7.  Read and submit a local review.
8.  Navigate between all primary screens without errors.
9.  Use the map feature if it has been included in the completed build.

The final application should feel like one cohesive product, not a
collection of unrelated screens.

------------------------------------------------------------------------

# Final Product Identity

**WisataKu**\
*Discover Indonesia, Your Way.*

A modern, clean, and approachable tourism discovery application that
brings Indonesian destinations closer to everyone.

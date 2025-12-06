# Rasta AI — README

## Requirements
- Flutter (stable) installed (macOS): https://flutter.dev
- Android SDK / Xcode (for device builds)
- Internet access for fetching categories (API)

## Quick setup
1. Clone project
   - git clone <repo>
   - cd rasta_ai
2. Install packages
   - flutter pub get
3. Ensure Hive boxes initialize on app start (already done in `main.dart`).
4. Android-specific:
   - Ensure `android/app/src/main/AndroidManifest.xml` contains:
     `<uses-permission android:name="android.permission.INTERNET"/>`
   - If your API uses HTTP (not HTTPS) on Android 9+, add a `network_security_config.xml` and link it in the manifest or use HTTPS.
5. Run:
   - flutter run (or use VS Code / Android Studio run)

## Where to change the API
- `lib/services/api_service.dart` — update `baseUrl` to point to your categories endpoint.

## Features (short)
- Courses stored in Hive (box: `courses_box`).
- Categories stored separately in Hive (box: `categories_box`).
- Splash screen fetches categories from API and saves them (only replaces when API returns non-empty).
- Homepage supports:
  - Search by course title (search field).
  - Category filter (horizontal chips).
  - Add / Edit / Delete courses.
- Navigation helpers use global navigator keys.

## Important files / structure
- `lib/main.dart` — app entry, Hive init, Internet monitoring
- `lib/helpers/hive_helper.dart` — Hive read/write utilities (courses & categories)
- `lib/services/api_service.dart` — network calls (fetch categories)
- `lib/view/SplashScreen/` — splash screen + viewmodel (fetch & save categories)
- `lib/view/Home/` — homepage UI + viewmodel (search + category filter)
- `lib/view/add_course/` — add/edit course screen + viewmodel
- `lib/view/course_details/` — course details screen + viewmodel
- `lib/models/` — `course_model.dart`, `category_model.dart`
- `lib/common/` — reusable UI components (background, buttons, spinkit)

## Notes / troubleshooting
- If categories are not visible on Android:
  - Check logs (adb logcat) for network/SSL errors.
  - Verify `baseUrl` and that the emulator/device can reach it.
  - Ensure Internet permission in manifest.
- Hive data persists locally; if API returns empty, existing categories are preserved.


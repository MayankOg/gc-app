# DigiLocker Clone (`gc-app`)

Offline Flutter prototype replicating DigiLocker for iOS (iPhone 16), Android, and Web/PWA using extracted real assets and local device persistence (`shared_preferences` + `qr_flutter`).

- **Repository:** https://github.com/MayankOg/gc-app
- **Live Web / PWA:** https://mayankog.github.io/gc-app/
- **Toolchain:** Flutter `3.29.0` (channel `stable`), Dart `^3.7.0`
- **Backend / API Keys:** None — 100% offline with local persistence.

---

## 1. Pull & Build Instructions (User Setup)

```bash
git clone git@github.com:MayankOg/gc-app.git
cd gc-app
flutter pub get
```

### Run & Test Locally
```bash
# Static analysis & widget tests (runs at iPhone 16 1179x2556 resolution)
flutter analyze
flutter test

# Run in Chrome (wide desktop view automatically frames to 393x852)
flutter run -d chrome

# Build Web release for GitHub Pages
flutter build web --release --base-href "/gc-app/"
```

### iOS (iPhone 16) Build Setup
```bash
cd ios && pod install && cd ..
flutter run --release -d <your-iphone-device-id>
```
- **Xcode Signing:** `ios/Runner.xcodeproj/project.pbxproj` is configured with bundle ID `com.digilocker.clone.digilockerClone`. If building with a different Apple Developer account, update **Signing & Capabilities → Team** in `ios/Runner.xcworkspace`.
- **Xcode Platform Requirement:** Xcode requires the matching iOS platform component installed via **Xcode → Settings → Components** before building for physical iOS devices (`Any iOS Device`), even in `--release` mode.
- **PWA Shortcut on iPhone:** Open `https://mayankog.github.io/gc-app/` in Safari and tap **Share → Add to Home Screen** (`web/index.html` and `web/manifest.json` are configured for standalone mode with the DigiLocker icon and `#5A30EF` splash background).

### Android Build Setup
```bash
flutter build apk --release
```
*(Requires Android SDK configured in `android/local.properties` or `ANDROID_HOME`.)*

---

## 2. Not-Pushed (Gitignored) Local Environment & Generated Files

Because this project is **100% offline**, there are **no `.env` files or secret API keys** to obtain separately. However, platform-specific local path configs, dependency caches, and build outputs are intentionally excluded by `.gitignore`, `ios/.gitignore`, and `android/.gitignore`. They are regenerated automatically on your machine after cloning:

| Gitignored File / Directory | Purpose / Contents | How to Regenerate After `git clone` |
| --- | --- | --- |
| `.dart_tool/`, `.flutter-plugins`, `.flutter-plugins-dependencies` | Local Dart package resolution (`package_config.json`) & plugin paths | `flutter pub get` |
| `build/` | Compiled iOS, Android, and Web build artifacts | `flutter build <target>` |
| `ios/Flutter/Generated.xcconfig`, `ios/Flutter/flutter_export_environment.sh`, `ios/Flutter/Flutter.podspec` | Machine-specific `FLUTTER_ROOT`, `FLUTTER_APPLICATION_PATH`, `PACKAGE_CONFIG`, and build number vars | `flutter pub get` (or `flutter build ios`) |
| `ios/Pods/`, `ios/.symlinks/`, `ios/Runner/GeneratedPluginRegistrant.*` | CocoaPods native iOS dependencies (`shared_preferences_foundation`) | `flutter pub get && cd ios && pod install` |
| `android/local.properties` | Machine-specific `sdk.dir` (Android SDK) and `flutter.sdk` paths | `flutter pub get` (or open `android/` in Android Studio) |
| `android/gradlew`, `android/gradlew.bat`, `android/gradle-wrapper.jar`, `android/.gradle/` | Gradle wrapper & build cache | Generated automatically by `flutter build apk` / `flutter run` |
| `android/key.properties`, `*.keystore`, `*.jks` | Android release signing keystore (not needed for debug or iOS/Web) | Create only if signing a Play Store release APK/AAB |
| `.idea/`, `*.iml` | Local IDE workspace metadata | Generated automatically by Android Studio / IntelliJ |

> **Note on `pubspec.lock` & `ios/Podfile.lock`:** Both lockfiles **are** committed so dependencies stay deterministic across machines.

---

## 3. Agent Handover Instructions

If another AI coding agent continues development on this repository, follow these conventions and invariants:

### Design Palette (`lib/theme/app_colors.dart`)
Stick strictly to the sampled DigiLocker palette:
- **Splash Gradient:** `#6C3CFF` → `#5A30EF` → `#4628DB`
- **Curved Hero Headers (Home, Issued, My Profile):** `#4123CF` → `#4424D3`
- **Primary Brand Purple / CTAs:** `#623AF5` (`Continue`, `Get Now`, `Add Email`), `#603AF4` (Login header), `#3D0DF5` (`View All Credentials`, `Add Credential`)
- **Header Pill (`See All`):** `#8672E1`
- **Promo / Info Lavender:** `#F2ECFF` (promo card), `#EBE8FA` (`Did you know?` box)
- **Search Top Gradient:** `#C3D7FF` → `#FFFFFF`
- **Utility / Category Tiles:** `#F3F3F3` on `#FFFFFF` / `#FAFAFA`
- **UMANG Orange Accents:** `#F58320` (docked bottom-nav pill), `#F37215` (`Access UMANG` button)
- **Status Accents:** `#2FA866` / `#34A853` (`Verified`), `#E53935` (`Logout`)

### Project Architecture
```text
lib/
├── main.dart                                # Root app, 393x852 desktop web frame, mouse/trackpad scroll behavior
├── theme/app_colors.dart                    # Verified hex palette
├── models/document_models.dart              # UserProfile, IssuedDocument, GridTileItem, ActivityEntry
├── data/seed_data.dart                      # Sample profile (Mayank Sharma), PIN 160203, 3 issued docs, grids
├── services/local_storage_service.dart      # ChangeNotifier + SharedPreferences offline persistence
├── widgets/
│   ├── bottom_nav_shell.dart                # 4-tab bottom nav + docked orange UMANG pill
│   ├── curved_header.dart                   # CurvedBottomClipper, header brand, folder & login doodle painters
│   ├── document_viewer_shell.dart           # Shared AppBar, Did you know footer, 3-icon bar, QR zoom modal
│   ├── new_in_digilocker_carousel.dart      # 4-slide "New in DigiLocker" auto-carousel (Home & Search bottom)
│   └── placeholder_sheet.dart               # Document router + filler placeholder dialog
└── screens/
    ├── splash_screen.dart                   # Brand splash -> MainShell or LoginScreen
    ├── login_screen.dart                    # Mobile + Aadhaar/VID login placeholder + PIN 160203 step
    ├── main_shell.dart                      # IndexedStack shell for Home / Search / Issued / Menu
    ├── home_screen.dart                     # Curved hero, sticky scroll bar, 3 doc cards, banners, Utility grid, Needed Docs, New in DigiLocker
    ├── search_screen.dart                   # Search bar, trending chips, Popular, New Added, States, Categories, New in DigiLocker
    ├── issued_documents_screen.dart         # Curved header, search filter, My Issued Document (3), 3-dots menu
    ├── menu_screen.dart                     # Portrait profile card, 4 grouped cards with extracted assets/menu/* icons, APP VERSION : 4.4.2
    ├── my_profile_screen.dart               # Curved profile header, Generate vCard QR, editable Mobile & Add Email, Quick Links
    ├── aadhaar_card_screen.dart             # 1:1 Aadhaar Card screen + Tap to Zoom QR
    ├── driving_license_screen.dart          # 1:1 Driving License screen + Tap to Zoom QR
    ├── pan_card_screen.dart                 # 1:1 PAN Verification Record screen
    └── verifiable_credential_screen.dart    # Verifiable Credential hero, accordions, + Add Credential offline wallet
```

### Key Offline Rules & Invariants
1. **Issued Documents Scope:** Only 3 documents belong in `IssuedDocument` (`aadhaar`, `drivingLicense`, `pan`). **Do not add degree/marksheet cards** to Issued Documents (`LocalStorageService.init()` explicitly filters to those 3).
2. **Cache Key Versioning (`lib/services/local_storage_service.dart`):** When modifying fields inside `SeedData.defaultProfile` or `SeedData.defaultIssuedDocuments`, bump `_kProfile` / `_kIssuedDocs` keys (currently `dl_user_profile_v2` and `dl_issued_docs_v3`) so existing browser/device `SharedPreferences` caches refresh cleanly.
3. **Auth Placeholder:** Hardcoded Security PIN is `160203` (`SeedData.hardcodedPin`). Supports both Mobile and `Try using Aadhaar or VID Number` modes. Cold launch defaults to logged-in (`_isLoggedIn = true`); `Menu → Logout` signs out to `LoginScreen`.
4. **Assets:** All icons/emblems in `assets/` (`images/`, `logos/`, `banners/`, `utilities/`, `needed_docs/`, `search/`, `menu/`) are real transparent PNG cutouts extracted from reference screenshots. Register any new asset folders in `pubspec.yaml` and run `flutter pub get`. Remember Flutter Web requires restarting `flutter run -d chrome` when adding new asset files not in the initial `AssetManifest`.

### Implemented 1:1 vs. Remaining Filler Screens
- **Completed 1:1:** Splash, Login (Mobile/Aadhaar + PIN `160203`), Home, Search, Issued Documents, Menu, My Profile (`Generate vCard`, edit Mobile, `Add Email`), Aadhaar Card, Driving License, PAN Verification Record, Verifiable Credential (`+ Add Credential`), and `New in DigiLocker` carousel.
- **Currently Placeholder (`showFillerReplicaPlaceholder`):** `Drive`, `Authenticator`, `Govt. Employee`, `Nominee`, `My Consent`, `My Activity`, `Scan QR`, `UMANG`, `ABHA`, `My Account`, `Settings`, `Need Help`, `About`, `⋮` document actions sub-flows, and Search `States` / `Categories` / `New in DigiLocker` issuer detail screens.

### Before Finishing Any Change
Always verify zero analyzer warnings and zero layout overflows on iPhone 16 dimensions (`1179×2556` @ `3.0x`):
```bash
flutter analyze && flutter test
```

### Deploying Web Updates to GitHub Pages
The live site is served from the `gh-pages` branch with `--base-href "/gc-app/"`:
```bash
flutter build web --release --base-href "/gc-app/"
# Copy build/web/* plus .nojekyll and 404.html (= index.html) to the gh-pages branch and push.
```

---

## 4. Customize for a New User's Identity (Checklist)

All personal identity data is centralized so a new user (or agent) can re-skin the entire app for a different person without hunting across UI screens:

1. **Replace Portrait Image:**
   - Overwrite `assets/images/mayank_sharma.jpg` with the new user's portrait photo (or add a new file under `assets/images/` and update `UserProfile.photoAsset` in `lib/data/seed_data.dart`).
   - This single asset automatically updates **Home**, **Menu**, **My Profile**, **Aadhaar Card**, **Driving License**, and the green-ringed document header avatars.
2. **Edit Identity, Documents & Security PIN (`lib/data/seed_data.dart`):**
   - `SeedData.hardcodedPin` — 6-digit login placeholder PIN (used automatically across Login UI validation and demo hint).
   - `SeedData.defaultProfile` — `name`, `mobile`, `aadhaarMasked`, `dob`, `gender`, `guardianName`, `address`, `state`, `rto`, `photoAsset`.
   - `SeedData.defaultIssuedDocuments` — update the 3 records (`aadhaar_mayank`, `dl_mayank_up`, `pan_mayank`) with the new user's masked Aadhaar, Driving License number/RTO/vehicle classes/dates/address, and PAN details.
3. **Bump Offline Storage Cache Keys (`lib/services/local_storage_service.dart`):**
   - Increment `_kProfile` (e.g. `dl_user_profile_v3`) and `_kIssuedDocs` (e.g. `dl_issued_docs_v4`) so previously cached browser/device `SharedPreferences` data is replaced by the new user's `SeedData`.
4. **Update Tests & Signing:**
   - Update the expected name/document assertions in `test/widget_test.dart`, then run `flutter analyze && flutter test`.
   - For iOS device deployment under a new Apple ID, update `DEVELOPMENT_TEAM` and `PRODUCT_BUNDLE_IDENTIFIER` in `ios/Runner.xcodeproj/project.pbxproj`.
   - For GitHub Pages under a different repo name, pass `--base-href "/<your-repo-name>/"` to `flutter build web --release`.

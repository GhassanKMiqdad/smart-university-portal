# Smart University Portal implementation report

## Assignment acceptance

| ID | Status | Evidence |
|---|---|---|
| A01 | PASS | Official emblem, university name and portal description in `lib/main.dart`. Widget test toggles the heart twice and changes tabs between taps. |
| A02 | PASS | `lib/data/catalog.dart` contains Students 2,500, Courses 120, Departments 8, Instructors 85, Laboratories 15 and Graduation Rate 95%. `HomeScreen` renders six `InfoCard` widgets in a labeled demo Bento layout. |
| A03 | PASS | Eight required entries with bilingual descriptions and detail actions in `catalog.dart`, `services_screen.dart` and `service_card.dart`. Tests cover both-language search, empty state, clearing, local simulation status and query retention. |
| A04 | PASS | Ten exact categories with art and local descriptions. `TechnologiesScreen` uses the shared `GridView.builder`. Tests verify category names and scroll to Cloud Computing. |
| A05 | PASS | Ten distinct concepts and renders. `ProjectsScreen` uses `ListView.builder` with `ProjectTile`. Tests reach the tenth card, filter Mobile projects, open details and verify the filter on return. |
| A06 | PASS | `profile_screen.dart` shows a replaceable anonymous portrait, editable name and bio, Software Engineering, six skill chips and a certificate empty state. The test edits and saves local profile fields. |
| A07 | PASS | Four `CustomButton` actions in `profile_screen.dart`. Email, Phone and Download CV give missing-data states. Website uses an HTTPS URI with external launch failure handling. The missing CV state was tested. External launch on a native device was not tested. |
| A08 | PASS | The required screen and widget file paths from Assignment_03 are present under `lib/`. |
| A09 | PASS | `CustomButton`, `InfoCard`, `ServiceCard`, `SectionCard` and `ProjectTile` are imported and used in reachable screens. |
| A10 | PASS | Explicit `StatefulWidget` and `setState` in the shell, Home, catalog search, project filtering, and Profile. Interaction tests exercise state changes. |
| A11 | PASS | Home and Profile use `SingleChildScrollView`. Projects use `ListView.builder` and the catalog uses `GridView.builder`. Shared layouts contain `Row`, `Column` and `Expanded`. |
| A12 | PASS | Shared Emerald & Gold theme, dark and pale glass surfaces, custom art, shadows and rounded corners. Shared widgets keep the card and action behavior consistent. |

## Localization and motion

English and Arabic use local strings, Cairo and Plus Jakarta Sans, directional alignment and Flutter's locale delegates. The saved preference overrides the device locale. Widget tests remount in Arabic, assert RTL and cover 320, 360, 390 and 430 dp portrait widths plus 820 × 390 landscape, with larger text and reduced motion enabled.

| Screen | Implemented motion |
|---|---|
| Splash | Three-second timer, staged fade/scale/slide, waving dots, particles and animated emerald/gold ribbons. |
| Home | Two locally controlled hero slides, scroll parallax, 1,800 ms count-up, staged Bento and project reveals and heart bounce. |
| Services | Hero illustration float, staggered cards, hover and touch perspective tilt, ripple, static border glow and perspective detail dialog. |
| Technologies | Floating code hero, separate illuminated podium designs, grid reveal, press/hover tilt and perspective detail transition. |
| Projects | Floating recruitment hero, scroll-linked artwork displacement, card tilt/reveal and shared-element art transitions on details. |
| Profile | Gold sweep on portrait and certificates, staged skill chips and Material press feedback for contact/CV actions. |
| Shell | Sliding 400 ms gold-bordered tab pill, icon scale bounce, haptic selection on supporting devices, 450 ms page fade/slide and retained tab state. |

The PNG artwork comes from genuine Blender geometry. The application animates rendered layers in 2.5D. The production motion uses a planar perspective reveal in place of runtime model rotation, a shimmer sweep in place of an orbiting portrait border, and normal button press feedback for the unavailable CV. Continuous float is limited to selected hero artwork. Hidden tabs disable tickers. Reduced motion removes the decorative loops and transitions while keeping the splash timing. Frame rate and native device performance were not measured.

## Visual comparison

The six reference PNGs were inspected individually in a contact sheet. Chromium captures are stored under [screenshots](screenshots/). The most consequential differences are below.

| Reference | App comparison |
|---|---|
| Splash | Centered bilingual composition, brand mark, ribbons, particles and three dots. The lower campus silhouette uses a simplified fictional entrance and the wordmark is live text. Highlight and ribbon shapes differ from the concept. |
| Home | Shared identity header, glowing gate hero, four quick services, pale/dark statistics and three illustrated project previews. The gate and trees are stylized and the header is simpler. Six demo stats replace the reference's seven cards. |
| Services | Search, two-column dark glass cards at common phone widths and per-service art. Replaced schedule, grades and profile concepts with the assigned services. Touch targets and readable descriptions extend the grid beyond one viewport. |
| Technologies | Two-column glass grid and colored podium art. The ten required topics replace the reference's alternate list. Flutter, Dart, Java and Python marks are simplified 3D interpretations. |
| Projects | Hero, six filters and ten concepts with original art. Projects use a single scrollable list on phones so titles, descriptions and tags stay readable, omitting unsupported awards and student counts. |
| Profile | Gold portrait frame, biography, skill chips, certificate and contact sections, and gold CV action. The anonymous portrait, local editing and empty states replace the reference's personal facts and credentials. Some content requires scroll on phones. |

Visual parity is partial. The approved compositions guided each screen. Original geometry, accessible sizes, and assignment data create differences in density, lighting and detail. In the Arabic captures, some secondary hero layers read darker than their English counterparts.

## Verification

Checks were run on Debian 13 with Flutter 3.50.1, Dart 3.14.0, Blender 4.3.2, Chromium 156 and OpenJDK 21.0.13. iOS build and runtime were unavailable on Linux.

| Command | Actual result |
|---|---|
| `flutter --version` | PASS, Flutter 3.50.1 stable and Dart 3.14.0. |
| `flutter doctor -v` | PASS for Flutter, Android SDK and Chromium after setup. Linux desktop dependencies were missing and out of scope. |
| `flutter pub get` | PASS. Resolved dependencies committed in `pubspec.lock`. |
| `dart format --output=none --set-exit-if-changed lib test` | PASS, 27 files checked, 0 changed. |
| `flutter analyze --no-pub` | PASS, zero issues. |
| `flutter test --no-pub --reporter expanded` | PASS, 18 passed and 0 failed. Initial failures included a loopback restriction and text overflow with larger fonts. The final run used authorized loopback access and the adaptive grid correction. |
| `flutter build web --no-pub --no-web-resources-cdn --no-wasm-dry-run` | PASS, output `build/web/`. |
| `python tool/browser_verify.py` against the local web build | PASS, all five tabs in both languages, Arabic preference survived reload, and Arabic tabs navigated at 320, 360, 390 and 430 px, landscape and desktop. Eleven 390 × 844 captures saved, with zero browser errors or external asset requests on the final run. |
| `flutter build apk --debug --target-platform android-arm64 --no-pub` | PASS, Android ARM64 debug APK. The full multi-ABI build exceeded disk capacity. The ARM64 build completed using temporary RAM-backed intermediates. |
| `apksigner verify --verbose Smart_University_Portal-arm64-debug.apk` | PASS, APK Signature Scheme v2. Package inspection confirmed Android minimum API 24, English and Arabic launcher labels and the ARM64 Flutter engine. |

The first browser run found fallback font CDN requests when switching into Arabic. The final build serves the requested fallback assets and licenses locally via `web/flutter_bootstrap.js`. The screenshot harness holds the splash during its separate capture. The widget test and the normal Chromium flow exercise the real timed transition.

The Android artifact was built and inspected. No Android device or emulator was available for a runtime test. The web bundle and the ARM64 APK are provided separately from source. The Android debug build is for review and testing.

## Remaining limits

- The profile can be further personalized when approved portrait, contact details, certificate evidence and a CV are available. The app uses an anonymous portrait, empty states and editable on-device text until then.
- The university gate is fictional. Some reference art is more detailed than the local renders. Advanced presentation effects and differences are recorded above.
- iOS device validation, Android device interaction and native performance profiling remain outstanding. The core service interactions are offline simulations.
- Changes are on the local review branch `codex/smart-university-portal` cloned from `GhassanKMiqdad/smart-university-portal`. The public repository was not published or deployed as part of this task.

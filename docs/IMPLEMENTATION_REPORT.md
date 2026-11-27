# Smart University Portal implementation report

## Assignment acceptance

| ID | Status | Evidence |
|---|---|---|
| A01 | PASS | Official emblem, university name and portal description in `lib/main.dart`. Widget test toggles the heart twice and changes tabs between taps. |
| A02 | PASS | `lib/data/catalog.dart` contains Students 2,500, Courses 120, Departments 8, Instructors 85, Laboratories 15 and Graduation Rate 95%. `HomeScreen` renders six `InfoCard` widgets in a labeled demo Bento layout. |
| A03 | PASS | Eight required entries with bilingual descriptions and detail actions in `catalog.dart`, `services_screen.dart` and `service_card.dart`. Tests cover both-language search, empty state, clearing, local simulation status and query retention. |
| A04 | PASS | Ten exact categories with art and local descriptions. `TechnologiesScreen` uses the shared `GridView.builder`. Tests verify all assigned category names and can reach the last technology card. |
| A05 | PASS | Ten distinct concepts and renders. `ProjectsScreen` uses `ListView.builder` with `ProjectTile`. Tests reach the tenth card, filter Mobile projects, open details and verify the filter on return. |
| A06 | PASS | `profile_screen.dart` shows a replaceable anonymous portrait, editable name and bio, Software Engineering, ten sample skill chips and a clearly labeled example certificate row. The test edits and saves local profile fields. |
| A07 | PASS | Four reusable contact controls in `profile_screen.dart`, including the gold CV action. Email, Phone and Download CV give missing-data states. Website uses an HTTPS URI with external launch failure handling. The missing CV state was tested. External launch on a native device was not tested. |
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
| Home | Three locally controlled hero slides, scroll parallax, 1,800 ms count-up, staged Bento and project reveals and heart bounce. |
| Services | Hero illustration float, staggered cards, hover and touch perspective tilt, ripple, static border glow and perspective detail dialog. |
| Technologies | Floating code hero, separate illuminated podium designs, grid reveal, press/hover tilt and perspective detail transition. |
| Projects | Floating academic project hero, scroll-linked artwork displacement, card tilt/reveal and shared-element art transitions on details. |
| Profile | Gold sweep on portrait and certificates, staged skill chips and Material press feedback for contact/CV actions. |
| Shell | Sliding 400 ms gold-bordered tab pill, icon scale bounce, haptic selection on supporting devices, 450 ms page fade/slide and retained tab state. |

The illustrations combine crops from approved artwork, a generated campus scene, independent generated neon catalog artwork and Blender renders. The application animates rendered layers in 2.5D. The production motion uses a planar perspective reveal in place of runtime model rotation, a shimmer sweep in place of an orbiting portrait border, and normal button press feedback for the unavailable CV. Continuous float is limited to selected hero artwork. Hidden tabs disable tickers. Reduced motion removes the decorative loops and transitions while keeping the splash timing. Frame rate and native device performance were not measured.

## Visual comparison

The revised screens were captured in Chromium at 390 × 700, the phone aspect ratio of the six approved references. The [side-by-side comparison](screenshots/design-comparison.jpg) puts the approved image on the left and the running Flutter screen on the right. The [individual browser captures](screenshots/) include both locales.

| Reference | Matched composition | Differences |
|---|---|---|
| Splash | Original emblem with a soft halo, masked artwork for the sloping emerald and gold ribbons and outline motifs, teal campus silhouette, bilingual type and three dots. | Live typography, particle positions and the animation phase differ at the pixel level. |
| Home | Full-width illustrated entrance, four glass quick links, white-to-mint lower page, large student statistic with the decorative skyline and pale Bento tiles, three illustrated project cards. | Six required demo statistics. The reference's extra Academic Systems card is omitted. |
| Services | Gate and book-stack hero, search with a separate sort control, eight compact illuminated cards in two columns at the reference width. | Assigned topics replace the three conflicting mockup topics. Cards and artwork for those entries use the required subjects. |
| Technologies | Code-laptop hero, search with a separate sort control, and ten compact podium cards, with Flutter and Dart first and Java and Python last. | Six alternate reference topics are replaced by the remaining required ones. The substituted topics have separate neon podium illustrations of the required subjects. |
| Projects | Academic hero, four actual catalog metrics, six filter pills, numbered art cards, and functional favorite controls. Two cards share each list row at the reference width. | Metrics describe local catalog data. Thumbnails use cropped illustration layers and content is labeled as examples. |
| Profile | Gold portrait frame, campus header, gold CV action, edit button, About card, four compact metrics, skill chips, three example certificate cards and contact strip. | Uses an anonymous portrait, meaningful local counts, sample certificates and the assignment's contact actions. |

This iteration preserves the assignment labels exactly, as confirmed before implementation. It adjusts the illumination of the shared glass controls, gives each floating navigation bar the corresponding reference clearance, and restores the icon and label pattern of the project filters. Live controls and independently layered artwork retain differences in text, shapes and lighting. The OS supplies status indicators on mobile.

### Measured difference from the reference exports

The approved PNG and rendered screen were compared at 390 × 700 using Lanczos resizing for the reference. Mean absolute RGB difference averages the per-channel error on a 0–255 scale. Zero would indicate pixel equality. The metric includes differences in reference wording and portrait artwork. It is not a visual-match percentage.

| Screen | Previous capture at `6d4f101` | Refined capture |
|---|---:|---:|
| Splash | 32.70 | 18.16 |
| Home | 57.32 | 47.88 |
| Services | 48.91 | 45.59 |
| Technologies | 52.22 | 48.95 |
| Projects | 56.02 | 53.66 |
| Profile | 48.85 | 45.73 |

The light band of the Services dock occupies rows 625–676 in both images under the same brightness test. The Technologies and Projects docks align within two rows at their bright-band edges. Pixel equality across complete screens requires a reference using the approved assignment labels and profile imagery. The originals use conflicting labels and a concept portrait and are retained unmodified for comparison.

## Verification

Checks were run on Debian 13 with Flutter 3.50.1, Dart 3.14.0, Blender 4.3.2, Chromium 156 and OpenJDK 21.0.13. iOS build and runtime were unavailable on Linux.

| Command | Actual result |
|---|---|
| `flutter --version` | PASS, Flutter 3.50.1 stable and Dart 3.14.0. |
| `flutter doctor -v` | PASS for Flutter, Android SDK and Chromium after setup. Linux desktop dependencies were missing and out of scope. |
| `flutter pub get` | PASS. Resolved dependencies committed in `pubspec.lock`. |
| `dart format --output=none --set-exit-if-changed lib test` | PASS, 28 files checked, 0 changed. |
| `flutter analyze --no-pub` | PASS, zero issues. |
| `flutter test --no-pub --reporter expanded` | PASS, 20 passed and 0 failed. Coverage includes global search, project favorites, the third Home spotlight and project preview paging. Both locales and larger text are checked. |
| `flutter build web --no-pub --no-web-resources-cdn --no-wasm-dry-run` | PASS, output `build/web/`. |
| `python tool/browser_verify.py` against the local web build | PASS, all five tabs in both languages, Arabic preference survived reload, and Arabic tabs navigated at 320, 360, 390 and 430 px, landscape and desktop. Eleven 390 × 700 captures saved, with zero browser errors or external asset requests on the final run. |
| `flutter build apk --debug --target-platform android-arm64 --no-pub` | PASS, Android ARM64 debug APK. The full multi-ABI build exceeded disk capacity. The ARM64 build completed using temporary RAM-backed intermediates. |
| `apksigner verify --verbose Smart_University_Portal-arm64-debug.apk` | PASS, APK Signature Scheme v2. Package inspection confirmed Android minimum API 24, English and Arabic launcher labels and the ARM64 Flutter engine. |

The web build serves fallback assets and licenses locally via `web/flutter_bootstrap.js`. The screenshot harness holds the splash during its separate capture. The widget test and the normal Chromium flow exercise the real timed transition.

The Android artifact was built and inspected. No Android device or emulator was available for a runtime test. The revised web bundle and the signed ARM64 APK are provided separately from source. The Android debug build is for review and testing.

## Remaining limits

- The profile can be further personalized when approved portrait, contact details, certificate evidence and a CV are available. The app uses an anonymous portrait, empty states and editable on-device text until then.
- The university gate is fictional. Some reference art is more detailed than the local renders. Advanced presentation effects and differences are recorded above.
- iOS device validation, Android device interaction and native performance profiling remain outstanding. The core service interactions are offline simulations.
- Changes are on the local review branch `codex/smart-university-portal` cloned from `GhassanKMiqdad/smart-university-portal`. The public repository was not published or deployed as part of this task.

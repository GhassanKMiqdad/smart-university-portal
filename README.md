# Smart University Portal

A Flutter assignment for Al-Aqsa University. The bilingual splash opens five tabs for Home, Services, Technologies, Projects and Profile. Home previews and search results use the same detail dialogs as the catalog tabs.

Version 1.1 introduces an emerald and champagne-gold design with original campus and section art, larger catalog text, and separate artwork and copy areas on project cards.

## Android download

[تحميل تطبيق الجامعة لأندرويد ARM64](https://github.com/GhassanKMiqdad/smart-university-portal/raw/refs/heads/submission-apk/Smart_University_Portal-lab-arm64.apk)

## Run

Use Flutter **3.35.7** with Dart **3.9.2**, or a compatible newer Flutter SDK. Run the commands from this directory.

```sh
flutter pub get
flutter run -d chrome
flutter devices
flutter run -d <android-device-id>
```

Run the checks and build the web bundle with local rendering resources.

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
flutter build web --no-web-resources-cdn --no-wasm-dry-run
flutter build apk --target-platform android-arm64 --split-per-abi
```

The Android command requires Android SDK 36, NDK 28.2.13676358 and JDK 17 or 21. The web bundle goes in `build/web/`. Serve it over HTTP(S) with the correct base path. The web launch needs access to its hosting origin on a first visit. Portal data, illustration assets, and display fonts are bundled. The profile contact buttons use the device's email, phone, or web apps.

## Data and customization

- The system language selects English or Arabic when supported. English is the fallback. Use the globe in the header to set and save a preference.
- The portal has no sign-in or backend. Service cards offer local guidance. Statistics and projects are explicitly illustrative examples.
- Edit the name and bio from Profile. Edits stay on the device or in browser storage. The Website button opens the university website.
- Build with `--dart-define-from-file=/path/to/profile.json` to set the initial identity and activate the contact links. The phone accepts an international number and the CV requires an HTTPS link.

```json
{
  "PROFILE_NAME": "",
  "PROFILE_BIO": "",
  "PROFILE_EMAIL": "",
  "PROFILE_PHONE": "",
  "PROFILE_CV_URL": "",
  "PROFILE_PORTRAIT": ""
}
```

For a custom portrait, add the image to `assets/`, include its path under `flutter.assets` in `pubspec.yaml`, and use the same path in `PROFILE_PORTRAIT`. Add certificate titles to `profileCertificates` in `lib/data/local_profile.dart`. Build values are visible to recipients of the app.

Run `python tool/extract_reference_art.py` with Pillow to rebuild the masked design artwork. Run `blender -b -t 5 --python tool/render_art.py -- portrait` from the project root to regenerate the default portrait.

## Evidence

- [Assignment 03](docs/Assignment_03.pdf)
- [Acceptance checklist](docs/ACCEPTANCE.md) and [design before and after](docs/screenshots/design-comparison.jpg)
- [Original design references](design/REFERENCES.md) and [asset provenance](docs/ASSET_MANIFEST.md)

The submission was checked on Flutter 3.35.7 and Dart 3.9.2. Formatting was clean, analysis reported no issues, and all 23 tests passed. Chromium opened all five tabs in both languages and checked Arabic at mobile, landscape, and desktop widths with no browser errors or external asset requests. The ARM64 APK was built and its signature was verified. The lab SDK version and installation on a physical device are pending verification. The default build still needs the student's approved contact details, identity, portrait, CV, and certificate titles.

For repeatable browser captures, install Python Playwright and Chromium, serve `build/web` locally, and run the screenshot check.

```sh
python -m http.server 3000 --bind 127.0.0.1 --directory build/web
# In a second terminal:
python tool/browser_verify.py
```

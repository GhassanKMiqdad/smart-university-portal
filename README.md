# Smart University Portal

A Flutter implementation of Assignment 03 for Al-Aqsa University. The five tabs contain the welcome and statistics, academic services, technologies, student projects, and student profile with contact actions.

The emerald and champagne-gold design uses original campus and section art, responsive cards, and floating navigation.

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

- The app follows the device language for English and Arabic.
- Statistics and student projects are illustrative. The services open local academic guidance.
- Use `--dart-define-from-file=/path/to/profile.json` for the student profile. Keep configuration files with personal details in the private build workspace.

```json
{
  "PROFILE_NAME": "",
  "PROFILE_NAME_AR": "",
  "PROFILE_BIO": "",
  "PROFILE_EMAIL": "",
  "PROFILE_PHONE": "",
  "PROFILE_CV_URL": "",
  "PROFILE_CV_ASSET": "",
  "PROFILE_PORTRAIT": ""
}
```

An HTTPS address in `PROFILE_CV_URL` opens externally. Android can save a bundled PDF through the system document picker when `PROFILE_CV_ASSET` points to a declared Flutter asset. Add a private portrait in the same manner and set `PROFILE_PORTRAIT`. Set certificate titles in `lib/data/local_profile.dart` when they are available. Anyone who receives a personalized build can see its embedded profile and CV.

Run `python tool/extract_reference_art.py` with Pillow to rebuild the masked design artwork. Run `blender -b -t 5 --python tool/render_art.py -- portrait` from the project root to regenerate the default portrait.

## Evidence

- [Assignment 03](docs/Assignment_03.pdf)
- [Acceptance checklist](docs/ACCEPTANCE.md) and [current screens](docs/screenshots/design-comparison.jpg)
- [Original design references](design/REFERENCES.md) and [asset provenance](docs/ASSET_MANIFEST.md)

Verified on Flutter 3.35.7 and Dart 3.9.2. Analysis reported no issues and all 20 repository tests passed. Chromium opened the five tabs in English and Arabic on mobile, landscape, and desktop viewports. The private Android release test checked the configured names, phone action, and delivery of the bundled PDF to the document-saving channel. The signed ARM64 APK was inspected. Physical-device installation remains pending.

For repeatable browser captures, install Python Playwright and Chromium, serve `build/web` locally, and run the screenshot check.

```sh
python -m http.server 3000 --bind 127.0.0.1 --directory build/web
# In a second terminal:
python tool/browser_verify.py
```

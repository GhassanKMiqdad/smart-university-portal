# Smart University Portal

A Flutter assignment for Al-Aqsa University. The app includes a bilingual splash, a campus dashboard, eight service guides, ten technology topics, ten sample student projects and an editable local profile.

## Android download

[تحميل تطبيق الجامعة لأندرويد ARM64](https://github.com/GhassanKMiqdad/smart-university-portal/raw/refs/heads/android-download/Smart_University_Portal-arm64-debug.apk)

## Run

Use Flutter **3.50.1** and Dart **3.14.0**. Run the commands from this directory.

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
flutter build apk --debug
```

The Android command requires Android SDK 36, NDK 28.2.13676358 and a compatible JDK. The web bundle goes in `build/web/`. Serve it over HTTP(S) with the correct base path. The web launch needs access to its hosting origin on a first visit. All portal data, illustration assets, and display fonts are bundled. The university website link is the only feature that intentionally leaves the app.

## Data and customization

- The system language selects English or Arabic when supported. English is the fallback. Use the globe in the header to set and save a preference.
- The portal has no sign-in or backend. Service cards offer local guidance. Statistics and projects are explicitly illustrative examples.
- Edit the display name and bio from Profile. Changes are stored on the device or in browser storage. The profile ships with a generated portrait placeholder.
- Email, phone and CV show missing-data messages. The Website button opens the university website. Supply approved personal assets before replacing placeholders.
- Run `python tool/extract_reference_art.py` with Pillow to rebuild the masked design artwork. Run `blender -b -t 5 --python tool/render_art.py` from the project root to regenerate the illustrations. To render one illustration, append its asset ID after `--`.

## Evidence

- [Original assignment](docs/Assignment_03.pdf) and [implementation specification](docs/IMPLEMENTATION_SPEC.md)
- [Acceptance results, visual comparison and known limits](docs/IMPLEMENTATION_REPORT.md)
- [Approved design references](design/REFERENCES.md) and [asset provenance](docs/ASSET_MANIFEST.md)

For repeatable browser captures, install Python Playwright and Chromium, serve `build/web` locally, and run the screenshot check.

```sh
python -m http.server 3000 --bind 127.0.0.1 --directory build/web
# In a second terminal:
python tool/browser_verify.py
```

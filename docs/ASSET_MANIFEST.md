# Asset manifest

The application bundles the assets below. The six approved mockups stay under `design/references/` for visual review and are excluded from the app bundle.

## Marks and icons

| Path | Origin and permission | Status and usage |
|---|---|---|
| `design/brand/official_university_logo_user_supplied.png` | User-supplied Al-Aqsa University emblem and wordmark. | Original review asset. |
| `assets/logos/emblem.png` | Cropped from the user-supplied mark with the outer white backdrop cleared. The emblem pixels retain their original colors and proportions. | Original emblem in the splash and shared header. The localized university name is set in live text. |
| `android/app/src/main/res/mipmap-*/ic_launcher.png`, `web/icons/*.png`, `web/favicon.png`, `ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png` | Resized user-supplied original logo on an emerald platform tile. | Platform launcher icons. |
| Material Icons used by `material_ui` | Flutter SDK bundled font. Framework licensing is included in Flutter notices. | Functional UI icons. |

## Fonts

| Path | Upstream origin | License |
|---|---|---|
| `assets/fonts/cairo-{400,600,800}.ttf` | [Cairo variable font](https://github.com/google/fonts/tree/main/ofl/cairo), instantiated with zero slant in three weights. | SIL Open Font License 1.1, `assets/fonts/Cairo-OFL.txt`. |
| `assets/fonts/jakarta-{400,600,800}.ttf` | [Plus Jakarta Sans variable font](https://github.com/google/fonts/tree/main/ofl/plusjakartasans), instantiated at the same three weights. | SIL Open Font License 1.1, `assets/fonts/PlusJakartaSans-OFL.txt`. |
| `web/font-fallback/notosansarabic/v33/*.woff2` | Google Fonts CDN, Noto Sans Arabic | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/notosansmath/v19/*.woff2` | Google Fonts CDN, Noto Sans Math | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/notosanssyriac/v18/*.woff2` | Google Fonts CDN, Noto Sans Syriac | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/notosansindicsiyaqnumbers/v17/*.woff2` | Google Fonts CDN, Noto Sans Indic Siyaq Numbers | SIL OFL 1.1, accompanying family notice. |

The web loader serves fallback fonts from the same origin. The four Noto fonts were selected by Flutter's renderer during Arabic browser testing. They are web assets. Cairo and Plus Jakarta Sans remain the display fonts.

## Illustrations

All entries are original 3D geometry rendered to transparent PNG with Blender 4.3 using `tool/render_art.py`. The models use no stock images or external textures. Brand-inspired marks are illustrative and their trademarks belong to their respective owners. The gate is fictional.

| Path | Artwork | Usage |
|---|---|---|
| `assets/illustrations/campus.png` | Campus gate and skyline | Home, Splash, shared page heroes, Profile |
| `assets/illustrations/academic.png` | Graduation cap and book stack | Home statistics, Services hero |
| `assets/illustrations/registration.png` | Enrollment clipboard | Home and Services |
| `assets/illustrations/advising.png` | Advisor speech bubbles | Home statistics and Services |
| `assets/illustrations/learning.png` | Learning laptop | Home and Services |
| `assets/illustrations/library.png` | Academic book stack | Home and Services |
| `assets/illustrations/exams.png` | Graded exam clipboard | Home and Services |
| `assets/illustrations/scholarships.png` | Scholarship books and coins | Home and Services |
| `assets/illustrations/certificates.png` | Certificate and rolled document | Services and Profile |
| `assets/illustrations/complaints.png` | Support clipboard | Services |
| `assets/illustrations/flutter.png` | Angular Flutter-inspired mark | Technologies and Profile |
| `assets/illustrations/dart.png` | Faceted Dart-inspired mark | Technologies and Profile |
| `assets/illustrations/java.png` | Java-inspired steam and mug | Technologies and Profile |
| `assets/illustrations/python.png` | Python-inspired blue and gold mark | Technologies and Profile |
| `assets/illustrations/database.png` | Database cylinders | Technologies and Profile |
| `assets/illustrations/web.png` | Coding laptop | Technologies and Profile |
| `assets/illustrations/networking.png` | Network nodes | Technologies |
| `assets/illustrations/ai.png` | AI chip | Technologies |
| `assets/illustrations/cybersecurity.png` | Security shield | Technologies |
| `assets/illustrations/cloud.png` | Cloud cluster | Technologies |
| `assets/illustrations/sofra.png` | Food ordering phone and burger | Projects |
| `assets/illustrations/vision.png` | Vision assistant camera | Home and Projects |
| `assets/illustrations/ai_learning.png` | Learning dashboard laptop | Home and Projects |
| `assets/illustrations/finance.png` | Finance chart and coin | Projects |
| `assets/illustrations/goalzone.png` | Football and podium | Projects |
| `assets/illustrations/commerce.png` | Storefront phone and packages | Home and Projects |
| `assets/illustrations/library_project.png` | Library catalog book spines | Home and Projects |
| `assets/illustrations/cowork.png` | Workspace buildings | Home statistics and Projects |
| `assets/illustrations/nesthire.png` | Recruitment laptop and applicant card | Projects |
| `assets/illustrations/portal.png` | Portal phone and academic cap | Projects |
| `assets/illustrations/portrait.png` | Anonymous portrait silhouette | Profile |

Ribbons, particles and UI lighting are drawn in Dart. Flutter animates the rendered layers with perspective transforms.

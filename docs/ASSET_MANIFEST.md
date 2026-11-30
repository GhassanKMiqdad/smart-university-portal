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

The app combines isolated scenery and objects from the user-approved design images, one independent ImageGen campus scene, and a generated sheet of neon academic icons, and the original Blender assets. The generated campus scene is fictional. Brand-inspired marks are illustrative and their trademarks belong to their respective owners.

| Path | Origin and permission | App placement |
|---|---|---|
| `assets/illustrations/reference_campus.webp`, `reference_splash_campus.webp` | Masked artwork from the user-approved Home and Splash concepts with a softened campus edge | Home hero and splash scenery |
| `assets/illustrations/reference_splash_upper_ribbons.webp`, `reference_splash_lower_ribbons.webp`, `reference_splash_cap.webp`, `reference_splash_book.webp` | Isolated masks of the approved gold and emerald ribbons and academic outline artwork. Each panel is clipped to its decorative region. | Splash background layers |
| `assets/illustrations/reference_leaves_*.webp` | Masked foliage detail from the approved Services concept | App shell edges |
| `assets/illustrations/reference_services_hero.webp`, `reference_technologies_hero.webp`, `reference_projects_hero.webp`, `reference_academic.webp` | Isolated education props and decorative elements from approved Services, Technologies, Projects and Profile concepts | Section heroes and Profile details |
| `assets/illustrations/reference_home_*.webp` | Individual artwork for six statistics and three project covers from the approved Home concept, including the decorative student-card skyline | Home Bento grid and project previews |
| `assets/illustrations/reference_{registration,library,learning,exams,certificates}.webp` | Isolated props from the approved Services concept | Services cards and Home quick links |
| `assets/illustrations/reference_{flutter,dart,java,python}.webp` | Isolated holographic technology illustrations from the approved Technologies concept | Technology cards, skill chips and example certificates |
| `assets/illustrations/reference_{sofra,vision,ai_learning,finance,goalzone,commerce,library_project,cowork,nesthire,portal}.webp` | Isolated project artwork from the approved Projects concept | Project cards and details |
| `assets/illustrations/cinematic_campus.webp` | Generated with ImageGen using the approved Home scene to guide the composition | Shared hero scene and Profile background |
| `assets/illustrations/neon_{advising,scholarships,complaints}.webp` | Independent ImageGen illustrations for the assignment's three added service subjects, isolated from a generated sheet and alpha-masked. | Services cards and details |
| `assets/illustrations/neon_{database,web,networking,ai,cybersecurity,cloud}.webp` | Independent ImageGen technology illustrations on illuminated podiums, isolated from the same generated sheet and alpha-masked. | Technology cards and details, with selected use in Profile |

`tool/extract_reference_art.py` reproduces the masked crops from the original review assets. The Flutter app supplies the controls, typography, layout and transitions. The original Blender source below can be regenerated with `tool/render_art.py`. Its PNGs are preserved as source assets. The new neon illustrations preserve the required subjects in the lighting style of the approved references. The original Blender avatar remains the Profile placeholder.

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

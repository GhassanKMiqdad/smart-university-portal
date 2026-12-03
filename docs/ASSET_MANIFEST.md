# Asset manifest

The application bundles the assets below. The six approved mockups stay under `design/references/` for visual review and are excluded from the app bundle.

## Marks and icons

| Path | Origin and permission | Status and usage |
|---|---|---|
| `design/brand/official_university_logo_user_supplied.png` | User-supplied Al-Aqsa University emblem and wordmark. | Original review asset. |
| `assets/logos/emblem.png` | Cropped from the user-supplied mark with the outer white backdrop cleared. The emblem pixels retain their original colors and proportions. | Original emblem in the splash and shared header. The localized university name is set in live text. |
| `android/app/src/main/res/mipmap-*/ic_launcher.png`, `web/icons/*.png`, `web/favicon.png`, `ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png` | Resized user-supplied original logo on an emerald platform tile. | Platform launcher icons. |
| Material Icons from Flutter | Flutter SDK bundled font. Framework licensing is included in Flutter notices. | Functional UI icons. |

## Fonts

| Path | Upstream origin | License |
|---|---|---|
| `assets/fonts/cairo-{400,600,800}.ttf` | [Cairo variable font](https://github.com/google/fonts/tree/main/ofl/cairo), instantiated with zero slant in three weights. | SIL Open Font License 1.1, `assets/fonts/Cairo-OFL.txt`. |
| `assets/fonts/jakarta-{400,600,800}.ttf` | [Plus Jakarta Sans variable font](https://github.com/google/fonts/tree/main/ofl/plusjakartasans), instantiated at the same three weights. | SIL Open Font License 1.1, `assets/fonts/PlusJakartaSans-OFL.txt`. |
| `web/font-fallback/notosansarabic/{v28,v33}/*.woff2` | Google Fonts CDN, Noto Sans Arabic. Both renderer versions request the same font under different paths. | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/roboto/v32/*.woff2` | [Google Fonts CDN, Roboto](https://fonts.gstatic.com/s/roboto/v32/KFOmCnqEu92Fr1Me4GZLCzYlKw.woff2) | Apache License 2.0, `web/font-fallback/roboto/LICENSE.txt`. |
| `web/font-fallback/notosansmath/v19/*.woff2` | Google Fonts CDN, Noto Sans Math | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/notosanssyriac/v18/*.woff2` | Google Fonts CDN, Noto Sans Syriac | SIL OFL 1.1, accompanying family notice. |
| `web/font-fallback/notosansindicsiyaqnumbers/v17/*.woff2` | Google Fonts CDN, Noto Sans Indic Siyaq Numbers | SIL OFL 1.1, accompanying family notice. |

The web loader serves fallback fonts from the same origin. Flutter's renderer selected the Noto and Roboto fallbacks during browser testing. Cairo and Plus Jakarta Sans remain the display fonts.

## Illustrations

The app combines isolated objects from the earlier design references, new ImageGen scenes, independent catalog illustrations, and a Blender portrait. The generated campus scene is fictional. Brand-inspired marks are illustrative and their trademarks belong to their respective owners.

| Path | Origin and permission | App placement |
|---|---|---|
| `assets/illustrations/scene_home.webp` | ImageGen editorial architectural render of a fictional modern campus | Home and splash background |
| `assets/illustrations/scene_{services,technologies,projects,profile}.webp` | Four original ImageGen still lifes with emerald, frosted glass and brass materials | Individually cropped section hero art |
| `assets/illustrations/reference_home_*.webp` | Individual artwork for six statistics and three project covers from the approved Home concept | Home Bento grid and project previews |
| `assets/illustrations/reference_{registration,library,learning,exams,certificates}.webp` | Isolated props from the approved Services concept | Services cards and Home quick links |
| `assets/illustrations/reference_{flutter,dart,java,python}.webp` | Isolated holographic technology illustrations from the approved Technologies concept | Technology cards and skill chips |
| `assets/illustrations/reference_{sofra,vision,ai_learning,finance,goalzone,commerce,library_project,cowork,nesthire,portal}.webp` | Isolated project artwork from the approved Projects concept | Project cards and details |
| `assets/illustrations/neon_{advising,scholarships,complaints}.webp` | Independent ImageGen illustrations for the assignment's three added service subjects, isolated from a generated sheet and alpha-masked. | Services cards and details |
| `assets/illustrations/neon_{database,web,networking,ai,cybersecurity,cloud}.webp` | Independent ImageGen technology illustrations on illuminated podiums, isolated from the same generated sheet and alpha-masked. | Technology cards and details, with selected use in Profile |

`tool/extract_reference_art.py` reproduces the masked crops from the original review assets. The Flutter app supplies the controls, typography, layout and transitions. The Blender avatar remains the default Profile portrait and can be regenerated with `tool/render_art.py`.

| Path | Artwork | Usage |
|---|---|---|
| `assets/illustrations/portrait.png` | Anonymous portrait silhouette | Profile |

The app draws ambient lines and surfaces in Flutter. Illustrations use perspective, parallax and reveal transitions where enabled.

# Acceptance and evidence checklist

Record each item as PASS, FAIL or NOT TESTED, with evidence and actual paths. A requirement is not passed merely because it is described in this file.

| ID | Required by PDF | Acceptance evidence |
|---|---|---|
| A01 | Welcome section | Actual logo/name/description; heart changes state on repeated taps via setState |
| A02 | Six statistics | All six specified labels and values, reusable InfoCard, demo label |
| A03 | Eight services | Exact eight named services, image/icon, title, description, functional action for each |
| A04 | Ten technologies | Exact ten topics, GridView, all accessible by scroll |
| A05 | Ten student projects | At least ten local project entries in scrollable ListView |
| A06 | Profile | Replaceable personal image, name, major, biography, skill Chips, certificate section |
| A07 | Contact | Reusable Email, Phone, Website and Download CV buttons; missing-data behavior honest |
| A08 | Structure | Required main/screens/widgets paths preserved |
| A09 | Five reusable widgets | CustomButton, InfoCard, ServiceCard, SectionCard, ProjectTile used in app |
| A10 | State | StatefulWidget and explicit setState usage |
| A11 | Layout/scroll | SingleChildScrollView, ListView, GridView, Row, Column, Expanded used appropriately |
| A12 | Styling | Colors, shadows, rounded corners; no duplicated card implementations |

## Approved enhancements
- Splash opens Home after about 3 seconds, original logo and three dots, no spinner.
- Five tabs all navigate; active indicator changes and tabs maintain state.
- Both AR/EN locales cover all screens, RTL works, persists after restart; no overflow at narrow widths, larger text or landscape where supported.
- Home uses Bento statistics; services and technologies use rich independent art; projects show unique art, profile is replaceable and not fabricated. Compare screenshots to all six references, record discrepancies.
- Search, filters, details, favorite and contact buttons behave as documented. Local content works offline; external contact links do not imply offline connectivity.
- Animation: reveal, float, glow, count-up, parallax, press, tab indicator and page transitions are visibly implemented; reduced-motion setting and disposal work. Document any missing advanced effect and whether artwork is 2.5D or actual 3D.
- No full reference-screen PNG embedded as a rendered screen. No unlicensed assets, false real campus imagery, fabricated personal facts or dead controls.

## Verification commands (run if available)
```sh
flutter --version
flutter doctor -v
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter build web
# only where Android toolchain is installed:
flutter build apk --debug
```
If CI is added, pin a compatible Flutter version and verify steps. Test data cardinality, locale switching, favorite toggle, tab selection, service detail, filters, project list, CV missing state, splash transition, overflow at 320/360/390/430 dp, and reduced motion. Avoid pumpAndSettle on infinite animations; use bounded pumps. Run integration/screenshot checks if runtime is available. Save actual screenshots under docs/screenshots/ (do not copy mockups as evidence). Include environment, version, actual pass/fail counts, build artifact paths, measured performance if tested, and unresolved blockers in docs/IMPLEMENTATION_REPORT.md.

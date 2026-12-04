# Acceptance and evidence checklist

The profile interface and contact controls are implemented. Completion of the personal profile and tests of the real contact destinations depend on the student's approved data. The assignment specifies six statistics, eight services, ten technologies and at least ten student projects. Tests check the app's local catalogs against those counts and names.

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

The five tabs directly organize the PDF's required sections. The design uses emerald and gold, section illustrations, a responsive statistics layout, and a floating navigation bar. The generic build uses placeholder profile assets, and personal details can be set in private builds. The assignment requires the Email button, which opens an email app when an address is configured.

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
The checks cover entry counts, the welcome heart, service actions, the technology grid, project list, contact buttons, and responsive Arabic and English layouts.

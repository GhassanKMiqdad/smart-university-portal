# Implementation plan
1. Bootstrap the Flutter project and verify SDK, platforms, repository, and bundled assets.
2. Establish bilingual data, theme and reusable layouts. Implement the splash and persistent five-tab shell, then wire all local features.
3. Render original artwork and layer motion on top. Compare real captures in English and Arabic to the approved references.
4. Verify with analysis, widget tests, and platform builds. Record acceptance evidence and visual differences in IMPLEMENTATION_REPORT.md.

## Traceability
| Acceptance IDs | Implementation and verification target |
|---|---|
| A01–A02 | Home welcome, favorite and six demo stats. Widget tests and browser capture. |
| A03–A05 | Service search/details, ten technologies, ten projects and filters using local catalog data. Cardinality and interaction tests. |
| A06–A07 | Profile, chips, certificates and four contacts. Contact and empty-data tests. |
| A08–A12 | Flutter screen/widget hierarchy, named reusable components, state and scroll constructs. Source inspection, analysis and builds. |
| Enhancements | Animated splash and shell, RTL/preferences, offline assets, viewport and reduced-motion tests. |

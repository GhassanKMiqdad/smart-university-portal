# Smart University Portal — persistent implementation instructions

## Authority
- Read `docs/Assignment_03.pdf`, `docs/IMPLEMENTATION_SPEC.md`, `docs/ACCEPTANCE.md`, and `design/REFERENCES.md` before changing app code. Inspect every approved PNG in `design/references/`. If visual inspection is unavailable, state this and do not claim visual parity.
- Assignment requirements win over conflicting sample content in the reference PNGs. The approved design and the specification win over generic templates. Treat all other changes as proposals, not authorized redesigns.
- Implement real Flutter widgets, local data and functional interactions; never use a full reference screenshot as a screen background or overlay clickable hotspots on a mockup. Do not use a fake phone frame or advertisement.
- Use the exact user-provided university logo asset in `design/brand/`. Do not regenerate, recolor or distort the emblem. A clean background removal is allowed without changing the emblem. Generated campus scenes are artistic illustrations, not photographs of the university.
- No Firebase, backend, authentication, analytics, paid services, API keys or unnecessary architecture. All core screens function offline. Contact actions may invoke an external app; handle failure explicitly.
- Do not invent verified student details, credentials, graduation dates, grades, institutional statistics or certificates. Mark demo content; isolate editable profile fields and demo data. Never commit private contact details, real CVs, or personal photos without authorization.
- Preserve the assignment filenames and explicitly use StatefulWidget, setState, SingleChildScrollView, ListView, GridView, Row, Column, Expanded, Chip and five reusable widgets. Keep code student-readable, avoid duplication.
- Apply bilingual AR/EN localization, RTL/LTR and offline-bundled fonts with license notices. Default to device language if supported, otherwise English; retain preference. Splash shows both languages as approved.
- Implement the motion plan with safe disposal, reduced-motion settings, lazy lists, bounded effects, and pausing offscreen animations. Do not claim real 3D, 60 FPS, or exact visual fidelity without evidence. Use layered artwork and perspective transforms where real 3D assets are unavailable.
- Never leave dead buttons. For a simulated service, open useful local details and show clearly that no official service request has been submitted. No fake verification badges, unread counts or download confirmations.
- Before completion: format, analyze, run tests and build web (and Android if SDK available). Capture real screenshots if browser/emulator tooling permits. Record commands, actual results, blockers and remaining assets. No fabricated screenshots, test results or benchmarks.
- Work on the selected task branch; do not force push, publish/deploy, or modify unrelated repositories. Report changes for review/PR.

# Original visual references

The six user-approved PNGs document the original visual direction. The later design refresh retains Emerald & Gold, original university branding, bilingual typography, the Bento statistics and five-tab structure. Current captures are in [the visual comparison](../docs/screenshots/design-comparison.jpg). The supplied logo is in `brand/official_university_logo_user_supplied.png`.

| Reference | Preserve | Correct before implementation |
|---|---|---|
| references/splash.png | Selected earlier version: no circular logo frame, flowing emerald/gold ribbons, bilingual centered titles, three loading dots | Use original logo; no circular spinner; independent animated layers; campus art not documentary |
| references/home.png | Emerald cinematic header, 3D academic hero, glowing quick-service cards, light/dark layered Bento stats, illustrated project previews, floating nav | Exactly six required demo statistics (omit Academic Systems); heart toggle; no fake notification badge; no invented campus claim |
| references/services.png | Dark emerald glass cards, gold and mint highlights, search, 3D service-specific artwork | Replace Academic Schedule, Grades, Student Profile with Advising, Scholarships, Complaints; all eight required cards with description and action |
| references/technologies.png | Holographic podiums, colored 3D logos, two-column grid, coding hero | Use exact ten assigned categories, not the alternate technology list in mockup |
| references/projects.png | Cinematic hero, filter pills, 3D project art, scrollable portfolio cards | Ten sample projects with descriptions; remove or explicitly label unsupported awards/student counts; use ListView; label concepts honestly |
| references/profile.png | Portrait frame, biography card, chips, certificate artwork, contact area and gold CV action | Remove fabricated portrait, verification, GPA, credits, class year, and unverified certificate claims; use placeholder until user assets provided; Email, Phone, Website, Download CV required |

## Production asset strategy
- Do not ship these PNGs as actual whole screens. Use them only for reference/review. Store production images separately under `assets/`.
- Create/export independent splash background, shared decorative ribbons, six hero illustrations, eight service illustrations, ten tech illustrations and ten project illustrations. Use transparent PNG/WebP for separated foregrounds, background images without baked UI text, and layered objects for float/parallax. Original vector/Canvas-generated artwork is acceptable when a usable image-generation/export tool is unavailable. Cropping isolated art from references is allowed only if clean, sufficiently sharp and text/control-free; do not crop full UI cards. No unlicensed random internet images.
- Maintain `docs/ASSET_MANIFEST.md` with each asset path, origin, license/permission status, whether generated/placeholder/final, and affected screen. If artwork cannot be reproduced, implement an intentional replaceable fallback and disclose the visual gap. Do not quietly replace rich art with basic icons or claim it matches.
- Avoid fabricated real campus photos. Treat any concept campus art as fictional stylization. Keep fonts local and include their licenses. No runtime internet for illustrations/fonts.

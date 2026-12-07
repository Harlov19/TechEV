# TechEv Design System (Luma-Inspired)

**Product:** TechEv — Ethiopian Tech Events Discovery App  
**Aesthetic Direction:** Minimalist, editorial, high-contrast Luma-inspired UI (`lu.ma`). Surfaces rely on `1px` hairline borders and crisp typography rather than heavy drop shadows or gradients.

---

## 1. Color Tokens

### Light & Dark Mode Semantic Palette

| Token | Light | Dark | Usage |
| :--- | :--- | :--- | :--- |
| `bgCanvas` | `#F7F7F8` | `#111214` | Main scaffold / scroll background |
| `bgSurface` | `#FFFFFF` | `#1A1B1E` | Cards, search input, bottom bars, sheets |
| `bgSurfaceSubtle` | `#F0F1F4` | `#23252A` | Icon boxes, unselected chips, secondary fills |
| `borderSubtle` | `#E4E6EB` | `#2A2D34` | `1px` card outlines and dividers |
| `borderStrong` | `#D0D5DD` | `#3B3F49` | Focused inputs, active chip outlines |
| `textPrimary` | `#111318` | `#F4F5F7` | Titles, headings, primary labels |
| `textSecondary` | `#525866` | `#A1A7B3` | Descriptions, venues, host names |
| `textMuted` | `#868C98` | `#6E7482` | Captions, placeholders, timestamps |
| `brandPrimary` | `#2563EB` | `#3B82F6` | Date accents, links, active nav/indicators |
| `ctaPrimaryBg` | `#111318` | `#F4F5F7` | Primary CTA buttons (`Register`, `Submit Event`) |
| `ctaPrimaryFg` | `#FFFFFF` | `#111318` | Text/icons inside primary CTA buttons |
| `badgeFreeBg` | `#ECFDF3` | `#0B2E1E` | `Free` badge background |
| `badgeFreeFg` | `#067647` | `#4ADE80` | `Free` badge text |
| `badgeOnlineBg` | `#EFF6FF` | `#13233D` | `Online` / `Hybrid` badge background |
| `badgeOnlineFg` | `#1D4ED8` | `#60A5FA` | `Online` / `Hybrid` badge text |
| `badgePhysicalBg` | `#F3F4F6` | `#23252A` | `In-Person` badge background |
| `badgePhysicalFg` | `#374151` | `#D1D5DB` | `In-Person` badge text |
| `badgeUrgentBg` | `#FFF7ED` | `#331B0E` | Deadline / urgent badge background |
| `badgeUrgentFg` | `#C2410C` | `#FB923C` | Deadline / urgent badge text |

---

## 2. Typography

Primary font family: **`Plus Jakarta Sans`** (clean geometric sans; tabular numerals enabled for dates, times, and prices).

| Style Name | Size | Weight | Line Height | Letter Spacing | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `displayTitle` | `24sp` | `w700` | `1.20` | `-0.4` | Event Detail hero title |
| `screenTitle` | `20sp` | `w700` | `1.25` | `-0.3` | Top-level screen titles |
| `sectionTitle` | `16sp` | `w600` | `1.30` | `-0.2` | Section headers (`This Week`, `About`) |
| `cardTitle` | `15sp` | `w600` | `1.30` | `-0.1` | Event list card titles |
| `body` | `14sp` | `w400` | `1.50` | `0.0` | Descriptions, body copy |
| `meta` | `13sp` | `w500` | `1.35` | `0.0` | Dates, venue labels, organizer names |
| `badge` | `11sp` | `w600` | `1.10` | `0.1` | Pills and status tags |

---

## 3. Spacing, Radii & Elevation

* **4px Base Grid (`AppSpacing`):**
  * `xxs = 4`, `xs = 8`, `sm = 12`, `md = 16`, `lg = 20`, `xl = 24`, `xxl = 32`
  * Horizontal page margin: `16px` (`AppSpacing.md`)
  * Card gap in vertical lists: `12px` (`AppSpacing.sm`)
* **Border Radius (`AppRadii`):**
  * `sm = 8` — small icon containers (`40x40` icon box uses `10`), compact thumbs
  * `iconBox = 10` — Luma-style `40x40` detail metadata icon boxes
  * `md = 12` — square event cover thumbnails, inputs, buttons
  * `lg = 16` — cards, bottom sheets
  * `pill = 999` — status badges, filter chips
* **Elevation:**
  * `0dp` everywhere. Surfaces are separated by `bgCanvas` vs. `bgSurface` and `1px` `borderSubtle`.

---

## 4. Core Component Primitives (`mobile/lib/core/ui/`)

All feature screens must compose from these primitives:

1. **`AppCard`** — Surface container (`bgSurface`, `1px borderSubtle`, `radius 16`, `elevation 0`).
2. **`EventListCard`** — Compact scannable card: `76x76` rounded-square (`radius 12`) flyer thumbnail + date (`brandPrimary`), 2-line `cardTitle`, organizer/venue line, and `StatusPill` row (`In-Person`/`Online` + `Free`/`ETB`).
3. **`IconInfoRow`** — `40x40` `bgSurfaceSubtle` box (`radius 10`, `1px borderSubtle`) + primary label + secondary muted detail (used for Date/Time, Venue/City, Registration Deadline).
4. **`StatusPill`** — Compact capsule (`padding: 4x8`, `radius 999`) using semantic badge presets (`free`, `online`, `physical`, `urgent`, `neutral`).
5. **`CategoryChip`** — `36px`-tall pill chip with optional icon for category/format filtering.
6. **`AppPrimaryButton` / `AppSecondaryButton`** — `48px` height, `radius 12`, flat (`elevation 0`).
7. **`OrganizerRow`** — `28x28` avatar/logo + organizer name + optional verified badge.
8. **`AppSearchBar`** — `44px` height, `bgSurface`, `1px borderSubtle`, `radius 12`.

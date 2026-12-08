# TechEv Design System (Modern WhatsApp-Inspired)

**Product:** TechEv — Ethiopian Tech Events Discovery App  
**Aesthetic Direction:** Modern WhatsApp mobile design system — clean white/charcoal surfaces, signature WhatsApp green accents (`#1DAA61` / `#21C063`), soft-green active pill indicators (`#D8FDD2` / `#103629`), pill-shaped search & filter controls, `1px` hairline borders, and `0dp` elevation.

---

## 1. Color Tokens

### Light & Dark Mode Semantic Palette

| Token | Light | Dark | Usage |
| :--- | :--- | :--- | :--- |
| `bgCanvas` | `#F7F8FA` | `#0B141A` | Main scaffold / feed background |
| `bgSurface` | `#FFFFFF` | `#182229` | Event cards, app bar, bottom bars, sheets |
| `bgSurfaceSubtle` | `#F0F2F5` | `#202C33` | Pill search bar, unselected filter chips, icon boxes |
| `borderSubtle` | `#E9EDEF` | `#222E35` | `1px` card outlines and hairline dividers |
| `borderStrong` | `#D1D7DB` | `#313D45` | Focused inputs, active outlines |
| `textPrimary` | `#111B21` | `#E9EDEF` | Titles, headings, primary labels |
| `textSecondary` | `#54656F` | `#8696A0` | Descriptions, venues, host names |
| `textMuted` | `#667781` | `#667781` | Captions, placeholders, timestamps |
| `brandPrimary` | `#1DAA61` | `#21C063` | Brand title, date accents, links, verified check |
| `ctaPrimaryBg` | `#1DAA61` | `#21C063` | Primary pill CTA buttons (`Register`, `Submit Event`) |
| `ctaPrimaryFg` | `#FFFFFF` | `#0B141A` | Text/icons inside primary CTA buttons |
| `navIndicatorBg` | `#D8FDD2` | `#103629` | Active bottom nav pill & selected filter chip fill |
| `navIndicatorFg` | `#105A34` | `#25D366` | Active bottom nav icon & selected filter chip text |
| `badgeFreeBg` | `#D8FDD2` | `#103629` | `Free` badge background |
| `badgeFreeFg` | `#105A34` | `#25D366` | `Free` badge text |
| `badgeOnlineBg` | `#E7F3FF` | `#122B40` | `Online` / `Hybrid` badge background |
| `badgeOnlineFg` | `#0B57D0` | `#66B2FF` | `Online` / `Hybrid` badge text |
| `badgePhysicalBg` | `#F0F2F5` | `#202C33` | `In-Person` badge background |
| `badgePhysicalFg` | `#3B4A54` | `#D1D7DB` | `In-Person` badge text |
| `badgeUrgentBg` | `#FFF4E5` | `#332010` | Deadline / urgent badge background |
| `badgeUrgentFg` | `#B54708` | `#FDBA74` | Deadline / urgent badge text |

---

## 2. Typography

Clean geometric sans-serif with tabular numerals (`tabular-nums`) for dates, times, and prices.

| Style Name | Size | Weight | Line Height | Letter Spacing | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `displayTitle` | `24sp` | `w700` | `1.20` | `-0.4` | Event Detail hero title |
| `screenTitle` | `22sp` | `w700` | `1.25` | `-0.3` | Top-level WhatsApp-style screen titles |
| `sectionTitle` | `16sp` | `w600` | `1.30` | `-0.2` | Section headers (`Upcoming Tech Events`, `About`) |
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
  * `sm = 8` — compact thumbs/badges
  * `iconBox = 12` — `40x40` detail metadata icon boxes
  * `md = 12` — square event cover thumbnails, inputs
  * `lg = 16` — event cards, bottom sheets
  * `pill = 999` — WhatsApp search bar, primary/secondary buttons, filter chips, status badges, nav indicator
* **Elevation:**
  * `0dp` everywhere. Surfaces are separated by `bgCanvas` vs. `bgSurface` and `1px` `borderSubtle`.

---

## 4. Core Component Primitives (`mobile/lib/core/ui/`)

All feature screens must compose from these primitives:

1. **`AppCard`** — Surface container (`bgSurface`, `1px borderSubtle`, `radius 16`, `elevation 0`).
2. **`EventListCard`** — Compact scannable card: `76x76` rounded-square (`radius 12`) flyer thumbnail + date (`brandPrimary`), 2-line `cardTitle`, organizer/venue line, and `StatusPill` row.
3. **`IconInfoRow`** — `40x40` `bgSurfaceSubtle` box (`radius 12`, `1px borderSubtle`) + primary label + muted detail.
4. **`StatusPill`** — Capsule (`padding: 4x8`, `radius 999`) using semantic badge presets (`free`, `online`, `physical`, `urgent`, `neutral`).
5. **`CategoryChip`** — `36px`-tall WhatsApp filter pill (`navIndicatorBg`/`Fg` when selected, `bgSurfaceSubtle` when unselected).
6. **`AppPrimaryButton` / `AppSecondaryButton`** — `48px` height, `radius 999` pill shape, flat (`elevation 0`), WhatsApp green primary fill.
7. **`OrganizerRow`** — `28x28` circular/rounded logo + organizer name + green verified checkmark icon.
8. **`AppSearchBar`** — `44px` height, `bgSurfaceSubtle` fill, `radius 999` pill shape (signature WhatsApp search bar).

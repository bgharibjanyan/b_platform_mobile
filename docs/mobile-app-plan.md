# B Platform — Native Mobile App Plan (Flutter)

Source of truth for the mobile app. Rewritten 2026-12-09 (replaces the earlier WebView plan); expanded the same day with an audit of the running web app (`http://localhost:3000`).
Decided with the owner: a **real Flutter app**, not a wrapper. Tooling is installed (Flutter 3.47.3, Android Studio). The Flutter project lives at `C:\Users\bagra\StudioProjects\b_platform_mobile` (fresh `flutter create` scaffold).

> **How to read this plan.** Sections 1–4 are the decisions. Section 5 is what the audit found on the website. Section 6 is the phase-by-phase plan (0 → 1 → 2 → 3 → 3b → 4 → 5 → 6 → 7), each with web flows, API endpoints, screens, models, tests, and risks. Section 8 lists conflicts and open questions that need the owner's answer before the phase that depends on them starts.
>
> **Audit limits.** The audit covered every public page, sign-in and registration screens, and the public JSON API, by walking the running site. The signed-in account area (CV wizard and editor) and the server code were **not** inspected: no test account was used and the web repository was not available to this audit. Every repository / function name below marked *(verify)* comes from the earlier plan and must be checked against the code before Phase 1.

---

## 1. Scope

**In the app** (everything a visitor, job seeker or professional uses):
- Bottom navigation, language switch (hy / ru / en)
- Home (featured companies, latest jobs, professionals open to work, plans teaser)
- Catalogue: companies and professionals, with search, filters, sort, paging, category and city/region landing lists
- Jobs: list with filters, job details, apply (open the mailto / link on the phone)
- Company page view and CV page view (read-only, natively rendered, themed)
- About, Pricing, FAQ
- Accounts: register, sign in, sign out — **professional accounts only**
- **CV creation and editing** by the professional: wizard, sections, photo, languages, theme, submit/publish, share, QR, "open to work", contact visibility
- Share / open links, QR for a CV, contact actions (call, email, directions)

**Not in the app** (stay on the website):
- Main admin (`/admin/homepage`, `/admin/orders`, `/admin/activity`, `/admin/referrals`)
- Company page creation, setup wizard, page/block editor, settings, job posting, QR kit, company activity
- Company registration and company plan requests ("Request this plan" for Standard / Enhanced / Custom open the website)
- Company accounts: signing in with a company account shows "manage your company on the web" with a link to the browser. **No company editing code is built into the app.**
- Playground, `/dev/*`, referral links `/r/*` (open in the browser)

## 2. Key finding: the server has no mobile API yet

Confirmed by the audit. The only JSON routes today:

| Route | What it does | Notes from the audit |
| --- | --- | --- |
| `GET /api/companies/` | Directory paging (companies + professionals) | Filters `type`, `category`, `region`, `q` work. Page size fixed at 12, `nextCursor` is an opaque base64 cursor. `limit` and `lang` are ignored. Locale fields are flattened (`description`, `descriptionHy`, `descriptionRu`). Returns contact data. |
| `POST /api/activity` | Visit / click tracking (GET → 405) | Paired with a cookie-consent banner (Accept / Decline) on every page. |

Everything else is server-rendered React reading MySQL directly. Sign-in and register are **Next.js server actions** (`$ACTION_*` form fields), not JSON. The session is a `SameSite=Strict` `httpOnly` cookie (`b_platform_admin`). The earlier auth plan (`docs/auth-plan.md`) allows a Bearer token against the same `admin_sessions` table *(verify)*.

**Plan:** new routes under `src/app/api/mobile/v1/`, thin wrappers over existing repositories (`listPublicJobs`, `listJobFacets`, `listPublicDirectory`, `readPublicJob`, published company / CV readers *(verify all)*). Routes call the same functions the pages call; no business logic is duplicated; CV validation stays on the server. Follows the web repo's `CLAUDE.md` (no `any`, `server-only`, tests).

## 3. Architecture decisions (unchanged)

| Topic | Decision |
| --- | --- |
| Framework | Flutter, Android first, iOS later |
| State + DI | `flutter_riverpod` |
| Navigation | `go_router` with `StatefulShellRoute` (5 tabs keep their own stacks) |
| HTTP | `dio` with interceptors: auth token, `Accept-Language`, error mapping, 401 → sign out |
| Models | `freezed` + `json_serializable` |
| Storage | `flutter_secure_storage` (token), `shared_preferences` (language, consent), small HTTP cache for offline lists |
| Images | `cached_network_image` |
| i18n | ARB files for `en`, `hy`, `ru`, always all three together. No hard-coded text |
| Fonts | Noto Sans + Noto Sans Armenian, bundled |
| Design | One Material 3 theme from `src/styles/tokens.css` (colours, spacing, radii, type, durations). No raw hex in widgets |
| Config | `API_URL`, `SITE_URL` via `--dart-define`. Emulator dev: `http://10.0.2.2:3000` |
| Folder layout | `lib/app` (router, theme, shell), `lib/core` (api, storage, l10n, config, logging), `lib/features/<name>/{data,domain,ui}`, `lib/shared/widgets`. Features don't import each other's internals |
| Company pages | **Fully native.** One widget per CMS block type behind a block registry; per-page `ThemeData` from the published theme; unknown block → skipped and logged |
| CV pages | **Fully native** (own block set) |
| Account kinds | API returns the kind. `professional` → CV area; `company` → "manage on the web" screen |
| Social sign-in | **Deferred.** The website shows "Google and Apple sign-in are coming soon" too |

Feature folders: `home`, `catalogue`, `jobs`, `company_page`, `cv_page`, `about` (about, pricing, FAQ, legal), `account` (auth, profile tab), `cv_editor`, `share` (share sheet, QR). Shared rendering: `lib/shared/cms/` holds the block registry and block contract used by both `company_page` and the CV preview, so features don't reach into each other.

## 4. Screens

Bottom navigation (5 tabs): **Home · Companies · Jobs · About · Profile**.

| Tab | Screens |
| --- | --- |
| Home | featured companies, latest jobs, professionals open to work, plans teaser, sign-up prompt |
| Companies | catalogue (All / Companies / Professionals), search, filter sheet (category, skill area, city/region, sort: name / updated), cursor paging, "browse by category and city" lists → Company page / CV page |
| Jobs | list, search, filter sheet (arrangement, schedule, experience, location, skills), job details, Apply, Share, View company |
| About | about, how it works, pricing (company + professional plans), FAQ, language, contact, privacy / terms |
| Profile | signed out: sign in / register. Professional: my CV (status, edit, preview, share, QR, open to work, contact visibility, plan), sign out. Company: web notice |

## 5. Audit of the web app (what the mobile app must match)

### 5.1 Routes and URL patterns

| Web route | Purpose | Mobile equivalent |
| --- | --- | --- |
| `/`, `/hy/`, `/ru/` | **Catalogue is the home page** (search, filters, "Featured" badge, load more, browse by category and city) | Companies tab. The app's Home tab is a new composition (see 8, C3) |
| `/companies/{category}/`, `/companies/{region}/`, `/companies/{region}/{category}/` | SEO landing lists (e.g. "Accounting companies in Yerevan") with counts per category / region | Catalogue with pre-set filters; `GET /catalogue/facets` gives the counts |
| `/{companyId}/{lang}/` (e.g. `/1/en/`) | Published company page. `/{id}/` redirects to `/{id}/hy/` | Native company page |
| `/people/{id}/{lang}/` | Published CV page; "Print / Save as PDF"; LinkedIn / GitHub links; back to `/?type=professional` | Native CV page |
| `/jobs/`, `/jobs/{uuid}/` (+ `/hy`, `/ru` prefixes) | Job board and job details. Apply is a `mailto:` link; "View company page" | Jobs tab |
| `/pricing/` | Company plans ($4 / $10 / $25 per month), professional plans (Free / Plus $4), FAQ (4 questions), "Request a subscription" form (company / professional) | About tab → Pricing, FAQ |
| `/about/` | Marketing page: what you get, how it works, featured businesses, CV features, pricing, FAQ, CTA | About tab |
| `/account/sign-in/` | Email **or username** + password, "Keep me signed in for 30 days", Google / Apple buttons (disabled, "coming soon"), `?next=` redirect | Sign-in screen |
| `/account/register/` | Step 1: Company page / Professional CV. Step 2: plan (`?kind=professional&plan=free|plus`, company `plan=4|10|25`). Step 3: name, email, password (min 7 chars incl. one symbol), repeat password. Professional flow has 4 steps | Register screen: professional only |
| `/admin/*` | Everything signed-in (main admin, company editing, and presumably the CV editor) redirects to `/account/sign-in/?next=…` | Never reachable from the app |
| `/r/{code}/` | Referral link, redirects to `/hy/` | Opens in the browser |
| `/playground/` | Publicly reachable (200) | Not in the app |
| `/robots.txt` | Disallows `/admin/ /api/ /dev/ /r/ /account/` | n/a |

### 5.2 Data observed

- **IDs.** Company and professional ids are numeric strings up to 16 digits (`9100000000000001`). That is above JavaScript's and JSON's safe integer range, so **ids must be `String` in Dart and in the API**, never `int`. Job ids are UUIDs.
- **Directory item:** `id, name, category, description(+Hy/Ru), imageKind (cover|logo), imageUrl (relative), contact {phone,email,address}, featured, region (slug)`, and for professionals `professional {name, headline(+Hy/Ru), photo, region (free text), openToWork, skills[], contact{}}`.
- **Job card / details:** title, company, location, arrangement (on-site / hybrid / remote), employment (full-time / part-time / contract / internship), experience (entry / junior / mid / senior / lead), skills, posted date, description (plain text with `-` bullets), apply `mailto:`.
- **Company page blocks seen on a demo page:** `hero, services, imageText, metrics, showcase, carousel, gallery, team, testimonials, logos, cta, contact`, plus the page header (anchor navigation, language switch, menu) and footer ("Made with B Platform" badge with UTM).
- **CV page sections seen:** header (photo, name, headline), skills (grouped by area), languages, about, experience (with computed durations like "1 yr 11 mths"), education, certificates and awards, projects and portfolio, social links.
- **Plans:** CV themes are 4 standard + 8 premium (Plus). CVs support **12 content languages** with a main language (the UI itself has 3).
- **Moderation:** "Your page stays private until our team reviews and publishes it" and "you pay only after our team approves your CV". Publishing is a review step, not a self-service switch.

### 5.3 Problems found on the website (gaps)

These affect the app because the app reads the same data. None of them are fixed by this plan; each needs an owner decision or a web ticket.

1. **Skill facets mix languages.** The catalogue skill filter lists "Frontend development", "Frontend-разработка" and "Frontend ծրագրավորում" as three separate options, and professionals' `skills[]` carry all three. The API must return skills for one locale (or as keys with labels).
2. **Content is not translated.** On `/hy/` company descriptions and job titles/descriptions show in English; `descriptionHy`/`descriptionRu` are empty. The app needs a clear fallback rule and a "shown in English" hint.
3. **Locale redirect bug.** `/faq/` → `/faq/hy/` (404), `/people/` → `/people/hy/hy/` (404), `/account/` → `/account/hy/` (404), `/dev/` → `/dev/hy/` (404). Deep links must not rely on these paths.
4. **No password reset.** `/account/forgot-password/` and similar routes don't exist. A mobile sign-in without "forgot password" is a support problem.
5. **Empty sitemap.** `/sitemap.xml` has no URLs (SEO issue on the web, not the app).
6. **Playground is public** (`/playground/` returns 200). Out of the app's scope, but worth protecting on the web.
7. **External images.** A CV photo is hot-linked from another domain (`www.bfo.am/uploads/...`). The app must validate image URLs (https, allowed hosts) and the server should prefer platform-hosted media.
8. **`region` is inconsistent:** slug for companies (`yerevan`), free text for professionals (`Yerevan, Armenia`).
9. **No dedicated FAQ page.** FAQ lives inside Pricing and About. Fine for the app, but the FAQ content needs one source.
10. **Company pages don't list their open jobs**, although job details link to the company. Optional app improvement (see 8, Q6).

---

## 6. Phases

Common rules for every phase: Dart null safety, no `dynamic`; `flutter analyze` and `flutter test` green before "done"; loading / empty / error / offline states through shared widgets; all text in ARB (en, hy, ru); every API route has a contract test and an entry in `docs/mobile-api.md`.

### Phase 0 — Environment (almost done)

- `flutter doctor` ✓ for Flutter and Android toolchain; the scaffold runs on the emulator.
- **To do:** put the Flutter project under git (it isn't a repository yet) and push it to GitHub so work can go through PRs; decide whether the mobile app lives in its own repo or in the web monorepo (see 8, Q1). Add a `docs/` folder and move this plan to `docs/mobile-app-plan.md`.
- Confirm the dev site is reachable from the emulator at `http://10.0.2.2:3000` (Next dev server must listen on `0.0.0.0`).

**Done when:** the scaffold runs on the emulator, the repo exists, and the plan is under `docs/`.

### Phase 1 — Mobile API for public data (server)

Shared conventions (set once, used by every route):
- Base path `/api/mobile/v1/`. JSON only. `Accept-Language: hy|ru|en` (or `?lang=`) selects the locale; responses carry `lang` and, per localised field, a `fallback: true` flag when the text is from another language.
- IDs are strings. Dates are ISO 8601 UTC. Image URLs are absolute (built from `SITE_URL`), https only in production.
- Lists use cursor paging: `?cursor=&limit=` (max 50), response `{ items, nextCursor }`.
- Errors: `{ error: { code, message } }` with stable `code`s (`not_found`, `validation`, `rate_limited`, `unauthorized`, `forbidden`). HTTP status matches.
- Header `X-Api-Version: 1`. A `GET /api/mobile/v1/meta` returns `{ minSupportedAppVersion, latestAppVersion, locales, contentLocales }` so old app builds can be told to update.
- Caching: `Cache-Control` + `ETag` on public reads; rate limits on all routes (stricter on search).

| Endpoint | Wraps (verify names) | Used by |
| --- | --- | --- |
| `GET /meta` | config | app start |
| `GET /home` | featured directory items + `listPublicJobs(limit)` + open-to-work professionals | Home |
| `GET /catalogue?type=&category=&region=&skill=&q=&sort=name\|updated&cursor=&limit=` | `listPublicDirectory` (same as `/api/companies`) | Companies tab |
| `GET /catalogue/facets?type=&lang=` | category / region / skill counts (as on the landing pages) | Filter sheet, browse lists |
| `GET /companies/{id}?lang=` | published company snapshot: theme (colours, fonts), navigation, blocks, locales available, contact, SEO title | Company page |
| `GET /people/{id}?lang=` | published CV snapshot: theme, sections, locales available, visible contact only | CV page |
| `GET /jobs?q=&arrangement=&employment=&experience=&location=&skill=&companyId=&cursor=&limit=` | `listPublicJobs` | Jobs tab, company jobs |
| `GET /jobs/facets` | `listJobFacets` | Job filter sheet |
| `GET /jobs/{id}?lang=` | `readPublicJob` | Job details |
| `GET /content/{about\|pricing\|faq\|legal}?lang=` | existing per-locale copy files + plan data | About tab |
| `POST /activity` | same handler as `/api/activity`, `source: "app"` | page / contact / apply events, only with consent |

Block contract: the company and CV endpoints return blocks as `{ id, type, version, props }`. Add a shared TypeScript type + JSON Schema (generated from `src/features/cms/registry.ts` *(verify)*) and publish it in `docs/mobile-api.md`; the app's freezed models follow it. Block `type` strings are exactly what the web registry uses (the demo page shows camelCase, e.g. `imageText`).

Server tests: a contract test per route (status, shape, locale fallback, paging, 404 for unpublished / hidden pages, no private fields such as hidden CV contacts or draft content).

**Risks:** leaking draft or hidden data through a new reader (mitigate: reuse the exact published readers the pages use, test hidden fields); 16-digit ids serialised as numbers; mixed-language skills (fix in the wrapper or upstream, see 5.3-1).

**Done when:** every public screen's data can be fetched with `curl`, `docs/mobile-api.md` documents each route, and contract tests pass.

### Phase 2 — App foundation

1. **Dependencies** (confirm before adding): `flutter_riverpod`, `go_router`, `dio`, `freezed`, `freezed_annotation`, `json_serializable`, `build_runner`, `flutter_secure_storage`, `shared_preferences`, `cached_network_image`, `intl`, `flutter_localizations`, `url_launcher`, `share_plus`, `connectivity_plus`; dev: `mocktail`, `golden_toolkit` or `alchemist`.
2. `lib/core/config`: reads `API_URL`, `SITE_URL` from `--dart-define`, fails fast if missing.
3. `lib/core/api`: `dio` client, interceptors (token, `Accept-Language`, error → typed `ApiException`, 401 → sign-out event), `Result`/`AsyncValue` mapping, `meta` check for forced update.
4. `lib/core/l10n`: ARB files (en, hy, ru), locale provider persisted in `shared_preferences`, default from device locale, fallback `hy`.
5. `lib/app/theme`: tokens from `src/styles/tokens.css` transcribed into one `AppTokens` class + Material 3 `ThemeData` (light; dark only if the website has it). Noto Sans + Noto Sans Armenian bundled, font fallback set.
6. `lib/app/router`: `StatefulShellRoute` with 5 tabs, deep-link routes (`/:companyId/:lang`, `/people/:id/:lang`, `/jobs/:id`, locale-prefixed variants), unknown route screen.
7. `lib/shared/widgets`: `LoadingView`, `EmptyView`, `ErrorView` (retry), `OfflineBanner`, `AppNetworkImage` (URL validation + placeholder), `FilterSheet` scaffold, `PagedListView` (cursor paging, pull to refresh).
8. Logging wrapper that never prints tokens or personal data.
9. Consent: first-run privacy notice mirroring the web cookie banner (Accept / Decline); stored locally; activity events only after Accept.
10. CI: `flutter analyze`, `flutter test`, format check (GitHub Actions once the repo exists).

Models: `Locale`, `AppMeta`, `ApiError`, `Page<T>`.
Tests: unit tests for config, interceptors (token, language, 401), error mapping; widget tests for shell navigation and language switch; golden for shared state views at 100 % and 200 % text scale.

**Done when:** five tabs navigate and keep their stacks, language switches live, and a themed list loads from `GET /catalogue` on the emulator.

### Phase 3 — Public browsing (read-only app)

| Feature | Screens / widgets | Models | API |
| --- | --- | --- | --- |
| Home | featured carousel, latest jobs, open-to-work professionals, plans teaser, CTA | `HomeFeed` | `/home` |
| Catalogue | list with All / Companies / Professionals segmented control, search, filter sheet (category, skill area, region, sort), cursor paging, "browse by category and city" list, cards with Featured badge, contact quick actions | `DirectoryItem`, `ProfessionalSummary`, `CatalogueFilters`, `Facets` | `/catalogue`, `/catalogue/facets` |
| Jobs | list, search, filter sheet (arrangement, schedule, experience, location, skills; "show N more"), job details, Apply (mailto / URL via `url_launcher`), Share, View company | `JobSummary`, `JobDetails`, `JobFilters`, `JobFacets` | `/jobs`, `/jobs/facets`, `/jobs/{id}` |
| CV page (native) | header, skills by area, languages, about, experience (durations), education, certificates, projects, links; CV language switch; share; open in browser for print / PDF | `CvSnapshot`, `CvSection` (sealed per type) | `/people/{id}` |
| About | about, how it works, pricing (company plans → open website; professional plans → register), FAQ, contact, legal | `ContentPage`, `Plan`, `FaqItem` | `/content/*` |
| Share & links | share sheet with the canonical website URL; Android App Links for `SITE_URL` patterns; `/r/*` and unknown paths open in the browser | `DeepLink` | n/a |
| Contact actions | call, email, directions (maps URL), website, social links — all URLs validated (scheme allow-list: https, tel, mailto, geo) | `ContactInfo` | n/a |

Filter state is kept in the URL-like route state so back navigation and deep links restore it. Offline: last catalogue and jobs pages cached and shown with the offline banner.

Tests: unit (filter → query mapping, model parsing incl. 16-digit ids, locale fallback flags, URL validation); widget (catalogue list states, filter sheet, job details apply button, CV page sections); golden CV page per section at 200 % text scale.

**Risks:** untranslated content (show fallback hint); mixed-language skills until 5.3-1 is fixed; App Links need `/.well-known/assetlinks.json` on the production domain (Phase 7 dependency).

**Done when:** a visitor can do everything the public site offers except full company pages, at phone widths, in all three languages.

### Phase 3b — Native company pages (all block types)

1. `lib/shared/cms/`: block registry (`type` → builder), `BlockContext` (theme, locale, scroll controller for anchor navigation), unknown-type → `SizedBox.shrink()` + log.
2. Per-page theme: colours and fonts from the published snapshot → `ThemeData` via a `CompanyTheme` adapter. Contrast check: if a text/background pair fails WCAG AA, fall back to the nearest token colour and log.
3. Page chrome: header with company name, section navigation (scrolls to block anchors, as the web's `#services`, `#contact`), language switch limited to the page's published locales, footer badge.
4. Build order, shipping after each group (unchanged): (a) hero, rich-text, image-text, cta, contact, hours; (b) services, gallery, carousel, faq, team; (c) metrics, testimonials, timeline, logos, pricing; (d) tabs, showcase, banner, block-section, video.
5. Rules: alt text → semantics labels; carousels pausable and static under reduced motion; animated metrics show final value under reduced motion; 48 dp targets; 200 % font scale; video opens a validated link or native player (no WebView).
6. Golden tests per block with fixtures from `src/features/cms/fixtures` (copied into `test/fixtures/cms/` by a script so tests don't depend on the web repo at runtime).

Models: `CompanyPage`, `CompanyTheme`, `Block` (sealed, one subclass per type), `NavItem`.

**Risks:** the block count is not settled (see 8, C4); company-chosen fonts may not be bundled (fallback to Noto, or download from an allow-listed font host); rich-text must be parsed into widgets from a safe subset, never rendered as HTML or run as code.

**Done when:** the demo companies in the fixtures match the website block by block, and no published page shows a missing block.

### Phase 4 — Accounts (server + app)

Web flow to mirror (professional only): choose plan (Free / Plus) → name, email, password (≥ 7 chars incl. one symbol), repeat password → account created, CV private until reviewed. Sign-in by email **or username**, optional 30-day session.

Server:
| Endpoint | Notes |
| --- | --- |
| `POST /auth/register` | `kind` must be `professional` (company → 403 `use_web`). Same validation and rate limits as the web register action *(verify name, e.g. `registerAction`)*. Plan: `free` only in the app unless 8, Q2 says otherwise |
| `POST /auth/sign-in` | `login` (email or username) + password. Returns `{ token, expiresAt, account }`. Token random, stored **hashed** with expiry in `admin_sessions` *(verify)*; device name recorded |
| `POST /auth/sign-out` | revokes the token |
| `GET /me` | `{ id, kind, name, email, plan, canEditInApp }`. `company` → `canEditInApp: false` |
| `POST /auth/password-reset` | **only if the web gets password reset first** (5.3-4); otherwise the app links to the web |

All tokens revoked on password change. Admin routes stay cookie-only; a Bearer token never authorises `/admin/*` or any company editing route (test this).

App: sign-in, register (plan step, then form), Profile tab states (signed out / professional / company web notice / suspended), token in secure storage, auto sign-out on 401, session restore on launch, "open the website" for anything company-related.

Models: `Account`, `AccountKind`, `AuthSession`, `RegisterRequest`.
Tests: server contract + security tests (hashed tokens, expiry, revoke, company blocked, admin unreachable with Bearer); app unit tests for auth repository and 401 handling; widget tests for sign-in / register validation messages from the server.

**Risks:** new auth path on the server (keep it small and separately tested); no password reset; username vs email ambiguity.

**Done when:** a professional can register, sign in, close and reopen the app still signed in, and sign out; company accounts see the web notice; admin routes are unreachable from the app.

### Phase 5 — CV creation and editing

The signed-in CV editor was **not** audited (no account, no code). Before this phase starts, walk the web CV wizard and editor with a test professional account and update this section. What is known from the public site:
- Steps / sections: header (photo, name, headline), about, experience, education, skills (grouped by area), languages, certificates and awards, projects and portfolio, links, contact.
- 12 content languages with a main language; translations per section.
- Themes: 4 standard, 8 premium for Plus.
- Publishing goes through team review.

Server (all scoped to the signed-in professional, version-checked):
| Endpoint | Purpose |
| --- | --- |
| `GET /me/cv` | draft snapshot + status (`draft`, `in_review`, `published`, `changes_requested`) + `version` |
| `PUT /me/cv/sections/{type}` | replace one section; server validation (`snapshot-shape`, `validation`, `professional/*` *(verify)*) returns field errors |
| `PUT /me/cv/layout` | order and visibility of sections |
| `POST /me/cv/languages`, `DELETE /me/cv/languages/{code}`, `PUT /me/cv/main-language` | content languages |
| `PUT /me/cv/theme` | theme id; premium themes rejected for Free with `plan_required` |
| `POST /me/cv/photo` | multipart upload, size/type limits, server-side resize; returns hosted URL |
| `POST /me/cv/submit` / `POST /me/cv/unpublish` | submit for review / take offline (exact semantics to confirm, 8, Q3) |
| `PUT /me/cv/settings` | open to work, contact visibility |
| `GET /me/cv/share` | public URL + QR payload |

Optimistic concurrency: every write sends `version`; `409 conflict` → app reloads and shows "changed on another device".

App: wizard for new CVs (mirrors the web steps), section editors, reorder, hide/show, photo from camera/gallery (crop), language tabs, theme picker with live native preview (reuses the Phase 3 CV renderer), submit for review, status banner, share link + QR (`qr_flutter`), draft autosave (debounced, offline queue limited to the last unsaved section).

Models: `CvDraft`, `CvSectionDraft` (sealed per type), `CvStatus`, `CvTheme`, `FieldError`.
Tests: server contract tests per route including validation errors and version conflicts; app unit tests for draft state and autosave; widget tests for each section editor and the wizard; golden for theme previews.

**Risks:** the largest server surface; validation must stay server-side (app shows server field errors, plus only "required" hints); photo upload size and EXIF stripping; premium themes and payment (8, Q2).

**Done when:** a new professional builds a CV on the phone, submits it, and after approval it appears on the website and in the catalogue; edits made on the web show in the app.

### Phase 6 — Quality

Unit tests (models, filters, API client), widget tests for key screens, golden tests per CMS block and CV section, integration tests on the emulator (browse → job → apply; register → build CV → submit). TalkBack labels on every control, 48 dp targets, 200 % font scale, reduced motion, contrast on company colours. Small phone and tablet layouts. Slow / offline behaviour. Image loading budget. Crash reporting (choose a tool; no personal data in reports). Performance: catalogue scroll at 60 fps on a mid-range device.

### Phase 7 — Android release

Application id (replace `com.example.b_platform_mobile`), icon, splash, signing key (kept outside the repo), `flutter build appbundle`, Play Console listing in hy / ru / en, privacy policy and Data safety form (account data, CV content, photo, activity events), App Links (`assetlinks.json` on the production domain), internal → closed → production track. Production `API_URL` / `SITE_URL`.

### Phase 8 — Later

iOS (Mac, Xcode, paid Apple Developer account, App Store review), push notifications (job alerts for saved filters), saved jobs / companies, native QR scanner, native Google / Apple sign-in (once the website has it), CV PDF export in the app, company "open positions" on company pages (if not done earlier).

## 7. Order of work

0 → 1 → 2 → 3 (first usable public app) → 3b → 4 → 5 → 6 → 7. Phases 1 and 2 can run in parallel; Phase 4 can start while 3b is in progress. Before Phase 5: audit the signed-in CV editor on the web.

## 8. Conflicts with the earlier plan, and open questions

Conflicts found (the earlier plan is kept unless the owner decides otherwise):
- **C1. Plan location.** The project instructions say `docs/mobile-app-plan.md`; the file is at the project root. Phase 0 moves it.
- **C2. Project path.** The earlier plan said `C:\dev\b_platform_mobile`; the project is at `C:\Users\bagra\StudioProjects\b_platform_mobile`. Corrected above.
- **C3. Home.** The website has no separate landing page: its home is the catalogue. The app's Home tab (featured, latest jobs, open to work, plans) is a new composition and needs the new `/home` endpoint. Kept as planned.
- **C4. Block count.** The earlier plan says 22 company block types but lists 21 names, in kebab-case (`image-text`), while the live page uses camelCase (`imageText`) and shows `ana-banner`. The exact list must come from `src/features/cms/registry.ts` before Phase 3b.
- **C5. Publish vs review.** The earlier plan has "publish / unpublish" for CVs; the website says CVs are published by the team after review. Phase 5 now uses "submit for review".
- **C6. Plans and payment.** The earlier plan doesn't mention that professionals pick Free or Plus ($4/month) at registration. See Q2.

Open questions for the owner:
- **Q1.** Separate repo for the Flutter app, or inside the web repo (e.g. `mobile/`)? A separate repo is simpler for Flutter tooling; the monorepo makes block fixtures easier to share.
- **Q2.** Professional Plus in the app: Google Play requires Play Billing for digital subscriptions sold in the app. Options: (a) app registers Free only and links to the website for Plus; (b) show Plus but complete payment outside the app (policy risk); (c) Play Billing (new server work). Recommendation: (a).
- **Q3.** What exactly can a professional do after approval: edit freely (re-review?) and unpublish themselves?
- **Q4.** Password reset: add it on the web first (recommended) so the app can use the same flow.
- **Q5.** Fix the mixed-language skills and the locale redirect bugs on the web before Phase 1, or work around them in the mobile API?
- **Q6.** Show a company's open jobs on its company page in the app (not on the website today)?
- **Q7.** CV print / PDF: open the website's print view from the app (Phase 3), or build PDF export natively (Phase 8)?

## 9. Risks (summary)

- **Server API is the biggest piece** (Phases 1, 4, 5). The app is only as quick as it is built.
- **22-ish company blocks rebuilt in Dart**, largest app-side task. Mitigation: priority order, one registry, shared JSON block contract, golden tests from web fixtures.
- **Token auth is a new auth path:** hash tokens, expiry, revoke on password change, Bearer never valid for admin; separate tests.
- **Data leaks through new readers:** only published snapshots and visible contacts; contract tests for hidden fields.
- **Untranslated content and mixed-language data** make the hy / ru app look half-translated.
- **Armenian text and fonts** must render everywhere; bundle Noto Sans Armenian.
- **CV validation stays on the server**; Dart only shows server errors and required hints.
- **Untrusted content:** validate every URL (scheme and host), never render HTML or run content as code, external images through validation.
- **Play policy** for paid plans (Q2) and Data safety disclosure.
- Final production domain and brand assets (icon, splash) are needed before Phase 7.

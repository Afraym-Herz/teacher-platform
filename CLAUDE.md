# Teacher Platform — CLAUDE.md

Product/domain rules come from `docs/teacher_platform_mvp_plan.md` (the MVP plan). `CLAUDE.md` governs code conventions; if anything conflicts on code conventions, this file wins.

Two Flutter apps — **student** (`apps/student`) and **teacher dashboard** (`apps/teacher`) — sharing one Dart package `packages/shared`. Firebase only (Auth, Firestore, Storage) + Bunny Stream for video. No Cloud Functions, no custom endpoints, no server code. Firestore and Storage Security Rules act as the temporary backend. Dev and prod Firebase projects. Pilot is Android-only (no iOS build). Arabic and English with RTL from day one. Platforms: Mobile, Small Tablet, Large Tablet only — no Desktop.

## Current state (read this first)

- Monorepo folders are scaffolded: `apps/student`, `apps/teacher`, `packages/shared`, `rules_tests`.
- No feature is built yet. The root `lib/` is a legacy single-app scaffold: `lib/main.dart` is the default Flutter counter, `lib/core/` is an untracked copied core built on Cubit/GetIt. Treat it as legacy and do not copy its patterns — new code follows this file (Riverpod, `packages/shared`). It will be migrated into the two apps + shared package.
- Firebase packages are not in `pubspec.yaml` yet; there is no `firebase_options.dart`, no `firestore.rules` / `storage.rules`, no `firestore.indexes.json`, and `rules_tests/` is empty. The apps will not talk to Firebase until that setup is done.
- Roles exist per the plan: `student` (`users/{uid}`), `teacher` and `assistant` (`staff/{uid}`). `staff/{uid}` is not created for the first teacher automatically — the owner adds it manually in the Firebase console.
- `packages/shared` has no `pubspec.yaml` yet, and the apps have no `pubspec.yaml`/`main.dart` yet.

## Commands

```bash
flutter pub get                                            # after editing pubspec.yaml
dart run build_runner build --delete-conflicting-outputs   # after editing any @freezed class
flutter analyze                                             # must be clean before calling a change done
flutterfire configure                                       # one-time, before Firebase calls will work
firebase deploy --only firestore:rules,firestore:indexes,storage:rules  # deploy rules/indexes
```

New `.tr()` key → update both `packages/shared/assets/translations/en.json` and `packages/shared/assets/translations/ar.json` in the same change, or flutter analyze/runtime will be fine but the string will silently show as the raw key.

## 1. Platforms & adaptive layout

AdaptiveLayout (`packages/shared/lib/core/responsive/adaptive_layout.dart`) has exactly 3 tiers wired up in `main_shell_screen.dart` — no desktopLayout anywhere in either app:

| Tier | Width | Shell | Notes |
|---|---|---|---|
| Mobile | <600px | MobileShellLayout (app bar + drawer) | context.push for navigation |
| Small Tablet | 600-1200px | MobileShellLayout — identical to Mobile | Wrap forms in ConstrainedBox(maxWidth: 850) |
| Large Tablet | 1200-1400px | TabletShellLayout (persistent side panel, no drawer) | transparentModalRoutePage keeps the parent screen visible behind modals here |

Never write a manual width < 1200 check — use ResponsiveContext (`packages/shared/lib/core/responsive/responsive_extensions.dart`: `context.isMobileOrSmallTablet`, `context.isLargeTabletOrDesktop`, `context.responsive<T>()`, etc.).

Plan constraints: pilot is Android-only (min Android 8.0 / API 26, target low-end 2 GB RAM phone, split per ABI); both apps are mobile apps (the teacher dashboard is not a website); Arabic + English with RTL; `FLAG_SECURE` on video playback; text scaling supported up to 1.3.

## 2. Architecture layering

Flow: `UI -> State (Riverpod) -> Service -> Repository interface -> DataSource` (FirebaseDataSource now, HttpDataSource later).

Every feature under `packages/shared/lib/features/<feature>/`:

- `domain/` — pure Dart, no Firebase imports. `entities/`, abstract `repositories/`, `services/` (business operations named like future endpoints: `redeemCode`, `startExam`, `submitHomework`, …; plain input, returns `FutureResult<T>` with standard error codes), and pure logic classes in `logic/` (grading, deadline calculation, completion rule, code normalization). These move to the backend later or are called server-side.
- `data/` — `datasources/` (`remote` = Firestore / firebase_auth / Storage calls, `local` = Hive drafts/exam marker, `SecureStorageService` for the Bunny key), `models/` (`@freezed`, `toDomain()`), concrete `repositories/` — catch every `FirebaseException` here and return `FutureResult<T>` (`Future<Either<Failure, T>>`). No Firebase exception ever reaches presentation/.
- `presentation/` lives in the app that owns the screen: `apps/student/lib/features/<feature>/presentation/` or `apps/teacher/lib/features/<feature>/presentation/` — `providers/` (one focused `Notifier`/`AsyncNotifier` per flow, never a God provider), `helpers/` (formatters, validators), `screens/` (delegate to AdaptiveLayout), `widgets/` (StatelessWidget, <80 lines).

Rules:

- UI never imports Firebase. Only `data/` does.
- UI calls Services for business operations; it never talks to repositories/datasources directly.
- All event times come from `serverTimestamp()` / `request.time`, never the device clock. Scheduled times (`startAt`, `endAt`, `dueAt`) are absolute timestamps chosen by the teacher.
- Rules fail as an opaque `permission-denied`, so the app predicts the outcome before writing (check code status, own deadline, due date) and shows a specific message. A denial maps to a generic conflict/forbidden.
- Standard error codes (same as future HTTP): `UNAUTHENTICATED` 401, `FORBIDDEN` 403, `NOT_FOUND` 404, `CONFLICT` 409, `VALIDATION` 400, `RATE_LIMITED` 429, `EXAM_CLOSED` 423, `DEVICE_MISMATCH` 403.
- No offline mode: internet is required, Firestore local persistence is disabled, nothing is queued. Only homework drafts (typing) and the exam-in-progress marker are kept locally.
- Firestore batches hold at most 500 writes. Anything that fans out to the whole class (notifications, grading, imports, code batches) is written in chunks of about 400.
- Collection/field/storage-path names shared across features go in `FirebaseConstants` (`packages/shared/lib/core/utils/firebase_constants.dart`) — never a hardcoded string.

## 3. Coding standards

- Max 100 lines for Dart logic files, 80 for UI widget files. Split into `presentation/widgets/` or `helpers/` instead of growing a file.
- Widgets are classes, not methods: always StatelessWidget, never a Widget _buildXxx() helper.
- No `setState()` anywhere — state goes through Riverpod (`Notifier`/`AsyncNotifier`/`Provider`), including scoped/internal state (e.g. field visibility gets its own provider). No Cubit/Bloc/getIt in new code.
- `@freezed` for every `data/models/` class and every sync UI state. Async state uses `AsyncValue` (`AsyncNotifier`) instead of hand-rolled loading/success/error classes. A single-constructor state must be `abstract class ... with _$MyState` (Dart 3 getter inheritance).
- Bunny Stream API key: entered once in teacher app Settings, kept only in the device keystore. Never in Firestore, never in the student app. Sign-out on the teacher app removes it.
- Never store plain unlock codes: store `SHA-256(normalized code)` only. Plain codes are shown/exported once.
- No `answer`/`explanation` field on graded homework or exam questions (revision questions may include them). Question documents store `imagePath`, never a download URL. `lessons` never contains a video URL — video data lives only in `lessonVideos`.
- Every staff action writes an `auditLogs` entry.

## 4. Design system

- No hardcoded hex colors — use AppColors (`packages/shared/lib/core/theme/app_colors.dart`) or the BuildContext extensions in `color_extensions.dart`.
- No hardcoded sizes — use Dimensions (`packages/shared/lib/core/theme/dimensions.dart`).
- Wrap UI entrances in animate_do transitions (FadeInUp, ZoomIn, ...) with staggered `delay:`.
- Shared widget kit lives in `packages/shared/lib/core/custom/` (AppButton, AppTextField, AppDropdownField, AppSnackBar, AppSectionCard, AppFeatureHeader, ...) — check there before writing a new one-off widget.
- Arabic + English with RTL; content is shown as the teacher writes it (no automatic translation); Western digits for codes, timers and scores.

## 5. Routing & DI

- Router: AppRouter (`packages/shared/lib/core/routing/app_router.dart`), routes in `Routes` (`packages/shared/lib/core/routing/routes.dart`). Feature routes go inside the ShellRoute. Navigate with `context.go()`/`context.push()` — never `Navigator.of(context)`.
- Modal/detail screens use `transparentModalRoutePage(...)` (from `animation_route.dart`), not `showDialog`, so the Large Tablet parent-visible-behind-modal behavior stays consistent.
- DI: Riverpod providers (`packages/shared/lib/core/di/` plus feature providers). Each app root wraps in `ProviderScope`; consume with `ConsumerWidget`/`ConsumerStatefulWidget` and `ref.watch`/`ref.read`. Repositories are chosen in a provider (Firebase now, Http later). No getIt/BlocProvider.
- Entry points: `apps/student/lib/main.dart` and `apps/teacher/lib/main.dart`.
- Role/account gating: student app shows "Verify your email" + resend for unverified email/password accounts, a suspended screen for `status == suspended`, and blocks with "Ask your teacher to reset your device" on device mismatch. Teacher app: if no `staff/{uid}`, creates `staffRequests/{uid}` and shows "Waiting for activation"; watches own `staff/{uid}` so it switches live when the teacher approves. Only `teacher` can manage staff.

## 6. Pagination (once a feature has a paginated Firestore query)

- Mobile & Small Tablet: infinite scroll (ScrollController, fetch next page near maxScrollExtent, spinner at list bottom).
- Large Tablet: classic [< Prev] [1] [2] [3] [Next >] controls — no infinite scroll here.
- State carries `currentPage`, `hasMore`, `isFetchingMore`.
- Plan page sizes: students 50, submissions 100, notifications 30, question bank 50, audit log 50. Student lists (courses, lessons, exams, announcements) stay unpaged.

## 7. Roles, access & security (rules are the backend)

- Roles: `users/{uid}` holds students only. `staff/{uid}` has `role: teacher|assistant` and `isActive`; `staffRequests/{uid}` is the assistant activation request. The first teacher is added manually in the Firebase console.
- `isStaff()` = active teacher or assistant — they share operational permissions (content, codes, review queue, grading exams, students, reset tools, announcements). `isTeacher()` is the same plus `role == 'teacher'`, used only for the `staff` collection and approving staff requests.
- `isActive()`: for a student, own `users/{uid}.status == 'active'` and email verified; for staff, `staff/{uid}.isActive`. A suspended or unverified student can read only their own profile; every other read/write is denied. Staff are not device-locked.
- Single class: no groups, levels or join codes. Every active verified student sees every published course, exam and announcement; drafts are invisible. `canAccessLesson` = student active + verified + lesson published + course published. `isUnlocked(lessonId)` = unlock exists for that lesson.
- Unlock codes: 12 chars (no `0/O/1/I`), one code = one lesson, single-use, no expiry, stored at `unlockCodes/{sha256}`. Redeem is one atomic batched write checked by rules.
- Device lock is for students only: `deviceId` (hashed Android SSAID) is set once while empty, never changed; staff reset. Reinstall on the same device usually keeps working.
- Unpublishing hides content and blocks playback; unlocks, progress, submissions and grades are kept and work again after re-publish. Published homework/exam questions are immutable; once any submission exists, homework/exam can no longer be unpublished or deleted.
- Storage: `attachments/{courseId}/{lessonId}/{fileId}` (PDF only, size cap) and `questionImages/{bank|homeworks|exams}/...` — gated by Storage rules calling Firestore; no student uploads.
- Default deny: unlisted collections/paths are closed. App Check (Play Integrity) for Firestore and Storage. Remote Config `min_app_version` shows a blocking "Update required" screen. Backups cover Firestore only (daily export, 30 days).
- Full collection matrix, data model, operations and flows: `docs/teacher_platform_mvp_plan.md` §5–§8.

## 8. MVP domain invariants

- **Homework:** unlimited attempts before `dueAt` (including per-student extension); latest submit replaces the previous attempt on the same document (clears `reviews`, `manualScore`, `finalScore`, `scoreVerified`, `gradedAt`, `gradedBy`). Objective (MCQ/TF) answers are graded instantly in the student app and shown on submit. Open answers go to the review queue; each open question gets its own `reviews.{qId}` entry (`score` 0..points + optional `comment`). `Finish review` only when every open question is reviewed, then computes `manualScore`/`finalScore`, sets `graded` and notifies. Custom points per question (total = sum); no equal-weight scoring. `showAnswers` lists correct answers in the result. Staff **Recalculate** recomputes objective scores, keeps reviews, sets `scoreVerified`. Answers are stored by option id / bool / text, never option index.
- **Revision:** practice mode, unlimited, ungraded, nothing stored. Instant per-question feedback: correct → "Correct"; wrong → student's answer marked wrong next to the correct answer plus the explanation. Revision questions contain `answer` and `explanation`.
- **Exams:** one attempt (`examSubmissions/{examId}_{uid}`); start only online during `[startAt, endAt)`. Effective deadline is `min(startedAt + durationMin, endAt)` — never stored by the student, never extended (no per-student exam deadline). Answers autosave debounced ~8s, allowed only while `inProgress` and `request.time <= deadline + 5s`; status only `inProgress -> submitted`. Leaving the app (background/switch/kill): lock input → cancel debounce → flush answers → wait acknowledgment → submit → show confirmed state. If the connection fails, nothing is submitted and the app retries before the deadline. If killed, a local marker makes the next launch submit immediately with server-saved answers (student cannot continue); if never reopened, expired `inProgress` counts as submitted at the deadline and saved answers count. **Grade exam** only after the exam window closes, in chunks of ~400 with retries; exam becomes `graded` in the final write so students never see half-graded results. Objective results visible immediately when `graded`; open answers stay `needsReview` until reviewed. No separate results-release step. `shuffle` shuffles question display order per student only (options keep order; answers keyed by id). `examKeys` and `homeworkKeys` are staff-only / own-submission-only per rules.
- **Notifications:** in-app Firestore only (`notifications/{uid}/items/{id}`), no push in MVP. Triggers: new homework published, new exam published, exam graded, open-answer review finished, unlock granted, announcement. Fan-out chunked ~400. Student's only write is marking `read`.
- **Video:** Bunny Stream HLS. Upload only from the teacher app (progress, pause/resume, auto-retry; no mid-upload key in Firestore). `lessonVideos/{lessonId}` status `uploading -> processing -> ready | failed`; students read it only when `status == ready` and they have access + unlock. Replacement lives in `pendingVideo`; old video keeps playing for students until the new one is `ready`, then promoted and old deleted; unlocks/progress kept. Playback speed 0.75×–2×; completion = 90% of real watched seconds (seeking ignored); progress saved every 15s and on pause/exit; resume from `lastPosition`. Moving watermark = student name + full phone, jumping to a random position every 10–15s. `FLAG_SECURE` blocks screenshots/recording. `prerequisiteLessonId` is advisory only ("Recommended after Lesson X") and never blocks. Video status is refreshed from Bunny when the teacher app opens the lesson.
- **Connectivity:** no offline mode. Connection loss shows a banner and disables server actions (start exam, submit, redeem code, save progress); retry when back. Homework draft survives locally; nothing is queued to Firestore.

## 9. Definition of Done (per feature)

Works in Arabic and English with RTL verified; loading, empty, error and "no internet" states handled; operation goes through a Service (never UI to Firebase); audit log written for staff actions; tested on a low-end Android device.

## Don't

No tests unless asked. No desktop breakpoints. No magic strings for status/collection/field names. No skipping the ar.json/en.json pair when adding a .tr() key. No search UI without a 500ms debounce + isSearching flag (swapping the list for a skeleton on every keystroke loses scroll/text state). No Cloud Functions, custom endpoints or server code. No Firebase imports outside data/. No Cubit/Bloc/getIt in new code. No device clock for event times. No plaintext unlock codes. No public URLs in question docs; no video URL in lessons. No answers in graded questions. No offline queue/Firestore persistence. No second exam attempt or exam extension. No groups/levels/join codes. No editing published exam/homework questions; no unpublishing/deleting them once a submission exists. No student uploads. No push notifications in the MVP.

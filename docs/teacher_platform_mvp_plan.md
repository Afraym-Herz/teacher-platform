# Teacher Platform MVP — Plan (revised)

Firebase only (Auth, Firestore, Storage) + Bunny Stream for video. No Cloud Functions, no custom endpoints, no server code. Firestore and Storage Security Rules act as the temporary backend. The code is structured so each rule-guarded operation can later become a real endpoint without touching the UI.

Two Flutter apps share one Dart package:

- **Student app** — Android first.
- **Teacher dashboard** — a separate Flutter mobile app (not a website).
- **Formats** — Arabic and English, RTL from day one.

---

## 1. Scope

### MVP

- Auth: email + password and Google Sign-In (both apps). Roles: teacher, assistant, student. Device lock for students only
- Courses and lessons, video upload (staff), playback (student)
- One class per teacher (no groups or levels): every active student sees every published course, exam and announcement
- Unlock codes: generate, export, redeem, revoke. A code targets one lesson
- Watch progress and resume
- Homework (MCQ, True/False, open) and revision. Homework can be tried unlimited times before its due date; objective answers are graded and shown immediately on submit; open answers are graded by a teacher or assistant. Revision gives instant per-question feedback
- Timed exams with a window, a time limit and a single attempt (leaving the app submits the exam). When staff tap **Grade exam**, objective results appear immediately; open answers stay "Pending review" until graded
- Student screens: unlocked videos with progress, homework history and grades, exams and grades
- In-app notifications and announcements
- Teacher dashboard (separate mobile app): content, codes, video upload, review queue, students, results export

### Backlog

Push notifications, payments, Q&A, live sessions, offline download, parent view, certificates, leaderboard, analytics.

### Extra features included in the MVP

Dynamic watermark on video (name + full phone), question bank with images and CSV/Excel import, PDF attachments per lesson (protected), teacher/assistant admin tools (reset device, reset attempt, extend deadline), announcements, Arabic/English RTL from day one.

---

## 2. Architecture

```
UI -> State (Riverpod) -> Service (business logic) -> Repository interface -> DataSource
                                                                              |- FirebaseDataSource (now)
                                                                              |- HttpDataSource (later)
```

### Rules for the codebase

- UI never imports Firebase. Only `data/` does.
- Every business operation is a method on a Service named like a future endpoint (`redeemCode`, `startExam`, `submitHomework`). It takes plain input and returns `Result<T>` with standard error codes.
- Business logic (grading, deadline calculation, completion rule, code normalization) lives in pure Dart classes with no Firebase imports. Later it moves to the backend or is called server-side.
- All event times come from `serverTimestamp()` / `request.time`, never the device clock. Scheduled times (`startAt`, `endAt`, `dueAt`) are absolute timestamps chosen by the teacher.
- Student app and teacher app are separate entry points sharing `packages/shared`.

### Error codes (same as future HTTP)

`UNAUTHENTICATED` 401, `FORBIDDEN` 403, `NOT_FOUND` 404, `CONFLICT` 409, `VALIDATION` 400, `RATE_LIMITED` 429, `EXAM_CLOSED` 423, `DEVICE_MISMATCH` 403.

Because rules fail as an opaque `permission-denied`, the app predicts the outcome before writing (checks code status, own deadline, due date) and shows a specific message. A denial itself is mapped to a generic conflict/forbidden.

---

## 3. How each hard requirement works without a backend

### 3.1 Roles and sign-in

No custom claims (they need the Admin SDK). Use a `staff/{uid}` document with `role: teacher | assistant` and `isActive`.

- **Sign-in:** email + password and Google Sign-In, in both apps. A new account completes a short profile (name, phone) first. Email/password accounts must verify their email before content opens: rules treat an unverified email like a pending account (own profile only), and the app shows "Verify your email" with a resend button. Google accounts are already verified.
- **Two staff roles, one set of permissions.** Teachers and assistants do the same operational work: content, codes, review queue, grading exams, students, reset tools, announcements. The only teacher-only right is **managing staff** (approving or removing assistants). Rules therefore use `isStaff()` almost everywhere and `isTeacher()` only for the `staff` collection and for approving staff requests.
- The first teacher is created manually in the Firebase console (`staff/{uid}` with `role: teacher`), after signing in once with Google or email.
- **Adding an assistant:** the assistant signs in on the teacher app. With no `staff/{uid}`, the app creates `staffRequests/{uid}` with name and email and shows "Waiting for activation". The teacher opens Assistants, sees the request and approves it: `staff/{uid}` is created with `role: assistant` and the request is marked approved. While waiting, the assistant can read their own `staffRequests/{uid}` and own `staff/{uid}` (read-only), so the waiting screen switches to the staff app the moment the teacher approves — no restart. Removing the staff document locks that account out of all staff data immediately.
- Staff accounts are not device-locked. Device lock is for students only.

### 3.2 Locked videos and files

Three stores, each with one job: **Firestore** holds data only (no files — a document is limited to 1 MiB); **Firebase Storage** holds PDF attachments and question images; **Bunny Stream** holds videos. Protected content is gated at the layer that stores it. A locked student may see the lesson row (title, order, duration, thumbnail) but never the place where the video or file lives.

**Videos — gated by Firestore rules (two collections).**

- `lessons/{id}` — visible metadata for active students: title, order, duration, thumbnail, and attachment metadata (name, size, storage path). It never contains a video URL.
- `lessonVideos/{lessonId}` — the actual source (`provider`, `libraryId`, `videoId`, `hlsUrl`, `thumbnailUrl`, `durationSec`, `status`). Readable only by:
  - staff, or
  - a student who **can access the lesson** (the account is active and the email verified, the course is published, the lesson is published) **and is unlocked** for that lesson — and only while the video is `status == 'ready'`.

**PDF attachments — gated by Storage rules.**

- Files live in Firebase Storage at `attachments/{courseId}/{lessonId}/{fileId}`, not inside the gated Firestore document.
- The lesson document holds only the metadata (`attachmentId`, `name`, `storagePath`, `contentType`, `size`).
- Storage rules call Firestore (`firestore.get` / `firestore.exists`) to allow a read only for staff, or for a student who can access the lesson **and** is unlocked for the lesson. Writes are staff-only, PDF only, with a size cap.
- A Storage download URL contains a bearer token. Once a student has it, it keeps working even if the unlock is revoked or the file is later hidden; revoking tokens needs the Admin SDK. This is the same category of risk as a copied video URL.

**Question images — gated with their question.**

- Images attached to questions live in Firebase Storage under `questionImages/homeworks/{homeworkId}/{qId}/{fileId}` or `questionImages/exams/{examId}/{qId}/{fileId}`, copied there from the bank when a homework or exam is published. Bank images stay under `questionImages/bank/{questionId}/{fileId}` (staff only).
- Storage rules let a student read an image under exactly the same conditions as the question document itself (homework: published and lesson accessible; exam: own active submission before the deadline, or exam `graded`). Question documents store `imagePath`, not a public URL.

What this means for the rules matrix: the Firestore matrix alone does not cover attachments and question images. Section 6 therefore has a second table for Storage paths, and the rules tests cover both.

### 3.3 Redeem code (rules-enforced)

- Staff generate random 12-character codes (no `0/O/1/I`) in the teacher app for **one lesson**, compute `SHA-256(normalized code)` and store `unlockCodes/{hash}` with `targetId = lessonId`. Plain codes are shown/exported once and never stored. **Codes do not expire:** a code stays usable until it is used or revoked.
- The student enters a code, the app hashes it and runs one atomic batched write:
  1. Update `unlockCodes/{hash}`: `status unused -> used`, `usedBy = uid`, `usedAt = request.time`.
  2. Create `users/{uid}/unlocks/{lessonId}` with `codeId`, `source: code`, `unlockedAt = request.time`.
- The unlock create is allowed only if `getAfter()` shows the code is used by this user and targets this same lesson.
- Retry: if the batch already succeeded but the response was lost, the code is `used` by this student. The app reads the code document first and skips the update, creating only the missing unlock.

```js
match /unlockCodes/{codeId} {
  allow get: if isStaff()
    || resource.data.status == 'unused'
    || resource.data.usedBy == request.auth.uid;
  allow list: if isStaff();
  allow create: if isStaff();
  allow update: if request.auth.uid != null && isActive()
    && resource.data.status == 'unused'
    && request.resource.data.diff(resource.data).affectedKeys().hasOnly(['status','usedBy','usedAt'])
    && request.resource.data.status == 'used'
    && request.resource.data.usedBy == request.auth.uid
    && request.resource.data.usedAt == request.time;
  allow update: if isStaff()
    && resource.data.status == 'unused'
    && request.resource.data.diff(resource.data).affectedKeys().hasOnly(['status'])
    && request.resource.data.status == 'revoked';
}

match /users/{uid}/unlocks/{lessonId} {
  allow read: if request.auth.uid == uid || isStaff();
  allow create: if request.auth.uid == uid && isActive()
    && request.resource.data.keys().hasOnly(['codeId','source','unlockedAt'])
    && request.resource.data.source == 'code'
    && request.resource.data.unlockedAt == request.time
    && getAfter(/databases/$(database)/documents/unlockCodes/$(request.resource.data.codeId)).data.usedBy == uid
    && getAfter(/databases/$(database)/documents/unlockCodes/$(request.resource.data.codeId)).data.targetId == lessonId;
  allow create, delete: if isStaff();
}
```

### 3.4 Exam time limit and results (rules-enforced with server time)

Exam document: `startAt`, `endAt`, `durationMin`, `status`.

- **Start:** the student creates `examSubmissions/{examId}_{uid}` while online. The document ID itself guarantees one attempt. Rules require `answers == {}`, `startedAt == request.time`, exam published, and `startAt <= request.time < endAt`. The student never writes a deadline.
- **Deadline is derived, not stored.** The effective deadline is `min(startedAt + durationMin, endAt)`. Exams cannot be extended: there is no per-student exam deadline and no extension field. Rules compute the deadline on every write from the server-acked `startedAt`; the app computes its countdown the same way.
- **Questions:** `exams/{id}/questions/*` (no answers) are readable only if the student's own submission exists and either it is `inProgress` and `request.time <= deadline`, or the exam is `graded` (review after results are out). When `shuffle` is on, the app shuffles the question order per student when displaying them; answers are stored by question id and option id, so the order does not affect grading.
- **Answers:** updates allowed only while `inProgress` and `request.time <= deadline + 5s`, and only the fields `answers`, `status`, `submittedAt`. Status may only go `inProgress -> submitted`; after `submitted` the submission is read-only for the student. Students cannot delete a submission.
- **Countdown:** the app computes a server offset from the acknowledged `startedAt` and counts down to the derived deadline.
- **Auto-submit — time up, app switch, app killed:** the client submits at zero. When the app leaves the foreground (switch to another app, home button, screen off, background pause), the exam screen runs these steps, in order:
  1. Stop accepting new answers (inputs are locked).
  2. Cancel the pending debounce timer.
  3. Immediately flush the latest answers to Firestore.
  4. Wait for the write acknowledgment.
  5. Submit the exam (`status` `inProgress -> submitted`, `submittedAt`).
  6. Display the confirmed submission state ("Exam submitted").
  The same sequence runs when the student taps Submit and when the timer reaches zero. If step 3/4 fails because the connection dropped, nothing is submitted: the app shows "Not submitted — no internet" on return, keeps the answers on screen and retries while the deadline allows (answers count only if the server receives them before the deadline).
  **If the app is killed** (swiped away, crash, battery): the app keeps a small local "exam in progress" marker while a student is in an exam; on the next launch, if the submission is still `inProgress` and the deadline has not passed, the app runs the same sequence with the answers saved on the server, before showing anything else — the student cannot continue. If the student never reopens the app, the submission stays `inProgress` and grading treats it as submitted at the deadline; saved answers count. All of this is client-enforced (a modified app or cleared app data could bypass the marker), but for a normal student the exam ends the moment they leave or reopen. There is no server-side auto-submit job.
- **Answer keys:** `examKeys/{examId}` is staff-only (teacher and assistant).
- **Grading and results:** once the exam window has closed, staff open the exam and tap **Grade exam**. The tool loads `examKeys` and all submissions, treats expired `inProgress` as submitted, auto-grades MCQ/TF with `GradingService`, writes `autoScore` and a provisional `finalScore`, and sets the exam `status = graded`, `gradedAt`, `gradedBy`. Submissions with no open questions become `graded`; submissions with open questions become `needsReview`. **Students see their objective results immediately when the exam becomes `graded`**, with the open questions marked "Pending review". There is no separate results-release step, and open answers do not have to be reviewed first. Open answers are then reviewed from the Review queue: each open question gets a score from 0 to the question's points and an optional comment, saved per question in `reviews.{qId}`, so staff can stop and resume later. When every open question is reviewed, **Finish review** computes `manualScore` (the sum of the review scores) and `finalScore = autoScore + manualScore`, sets the submission `graded` with `gradedAt`/`gradedBy`, and creates a notification. Until **Grade exam** is tapped, the student sees only their own answers.
- **Grading in chunks (up to 1,000 students):** one Firestore batch holds at most 500 writes. **Grade exam** therefore processes submissions in chunks of about 400: each chunk writes the scores and commits with retries; the exam is set to `graded` only in the final write, so students never see a half-graded exam. Scores are recomputed from the saved answers, so an interrupted or failed run is safe to repeat — it skips submissions already written and shows "Grading n/N". The same chunking applies to every staff fan-out (notifications for the whole class, code batches, imports).

### 3.5 Grading

| Item | Who grades | How |
|---|---|---|
| Homework MCQ/TF | Student app, instantly on submit | Score is shown immediately. The client reads `homeworkKeys/{id}` because the rule allows it once the student's own submission exists. Unlimited attempts before the due date; each submit replaces the previous attempt |
| Homework open | Teacher/assistant | Review queue. Each open question is reviewed on its own (score 0..points + optional comment), saved per question; when all are reviewed, **Finish review** computes the final score and sends a notification |
| Revision | Student app | Unlimited, ungraded, nothing stored. The question documents include the answer and explanation on purpose. After each answer: if correct, show "Correct"; if wrong, show the student's answer marked wrong next to the correct answer and the explanation |
| Exam MCQ/TF | Staff, **Grade exam** (only after the exam window closes) | Loads keys and submissions, computes with the pure-Dart `GradingService`, writes the objective score in chunks, sets the exam `graded` in the final write. Results are visible immediately |
| Exam open | Staff | Review queue **after** Grade exam. Until then the student sees "Pending review"; each open question is reviewed on its own and **Finish review** computes the final score and sends a notification |

- **Homework MCQ/TF result is immediate. Homework final result appears as soon as open answers are reviewed.**
- **Homework can be tried again:** unlimited attempts before `dueAt`; the latest attempt replaces the previous one (same document — score and pending review reset, the previous manual grade is cleared).
- **Exams are one attempt.**
- **Custom points:** every question (homework and exam) carries its own `points` (copied from the question bank and editable in the builder). `totalPoints` is the sum of the question points. An MCQ/TF earns the question's points when correct; an open question earns the score staff give, from 0 up to the question's points. There is no equal-weight scoring policy.
- **Open-answer review (per question, resumable):** each open question has its own entry in `reviews.{qId} = { score, comment?, reviewedAt, reviewedBy }`. Presence of the entry means that question is reviewed; an open question without an entry is still pending. Saving one question's review is one small write, so staff can close the app, lose connection or switch submissions and continue later: the Review queue shows `n / total` reviewed and reopens on the next unreviewed question. `manualScore` is the sum of all review scores and `finalScore = autoScore + manualScore`.
- **Finish review (final score):** enabled only when every open question has a review. It recomputes `manualScore` and `finalScore` from the saved reviews, sets the submission `graded` with `gradedAt`/`gradedBy`, and creates the notification. Running it again recalculates the same values. While a submission is `needsReview`, the student's app shows the objective part and "Pending review" for open answers; per-question scores and comments appear once it is `graded` (the student can technically read their own submission document holding partial reviews; the app does not display them before `graded`).
- When `showAnswers` is true, the homework result lists the correct answers after a submit.
- **Exam results: the objective part appears as soon as staff tap Grade exam; open-answer parts complete after review.**
- Homework scores computed on the client are unofficial until verified: the teacher dashboard has a **Recalculate** action that recomputes objective scores from saved answers, keeps the saved per-question `reviews`, recalculates `manualScore` (sum of reviews) and `finalScore`, and sets `scoreVerified = true` (the result then shows a "Verified" badge).

### 3.6 Video upload and playback

- **Video host:** Bunny Stream (HLS, adaptive quality, cheap). Firebase Storage cannot do HLS.
- **Upload — from the teacher's phone (chosen: A):** the teacher opens a lesson in the teacher app and picks a video file. The app creates the video entry in the Bunny library with the Library API key and uploads the file directly from the phone with a progress indicator, pause/resume and automatic retry after a network drop. The key is entered once in Settings and kept in the device keystore, never in Firestore or in the student app. The Bunny dashboard is not part of the teacher workflow (the owner uses it only for administration such as deleting a stuck video or rotating the key); there is no paste-ID field.
- **Size and duration:** no small cap — the app accepts files up to Bunny Stream's per-video limit (several GB) and recordings of several hours; the exact numbers are confirmed in the Sprint 0 spike. Before a large upload on mobile data the app shows a warning and suggests Wi-Fi.
- **Status:** the upload lives in `lessonVideos/{lessonId}` with a status: `uploading` (file being sent) → `processing` (Bunny transcoding) → `ready`, or `failed` with an error message and a Retry button. The teacher sees this on the lesson; students can read the video only when `status == 'ready'`. If the teacher closes the app while Bunny is still encoding, the next time the app opens it asks Bunny for the real status and updates the record (there is no server webhook).
- **Replace:** uploading a new video for the same lesson stores it as `pendingVideo` on the same record. Students keep watching the old video until the new one is `ready`; then the app promotes it (new `videoId`, `hlsUrl`, `thumbnailUrl`, `durationSec`), deletes the old video from Bunny and clears `pendingVideo`. Unlocks and watch progress stay because the lesson did not change.
- **Bunny library setup (once):** one Stream Video Library for the platform; its `libraryId` is app config. Token authentication stays off for the MVP (signing tokens needs a server) and referrer restrictions are useless for a native app. Step-by-step setup is in `docs/runbook.md` and section 13.
- **Playback:** the student app gets `libraryId` + `videoId` from `lessonVideos` (gated by access + unlock, `ready` only) and plays the HLS stream. Speed control 0.75× / 1× / 1.25× / 1.5× / 2×. Completion counts real watched video seconds (accumulated, seeking ignored): at 2× a 60-minute video completes after about 30 minutes of real time. The watermark (name and full phone) is a moving overlay that jumps to a random position every 10–15 seconds. Android `FLAG_SECURE` blocks screenshots and recording.
- **Protection limits without a backend:** domain/referrer restrictions do not reliably protect a native app, and signed expiring URLs need a secret, so they wait for the backend. MVP protection is the hidden video ID, the unlock gate, the watermark and `FLAG_SECURE`.

### 3.7 Notifications (in-app)

No server means no push; push (FCM) comes with a backend. The MVP uses in-app notifications stored in Firestore at `notifications/{uid}/items/{id}`: the teacher app writes them, the student app listens.

- **Automatic triggers — few, so the cost stays negligible:** a new homework is published, a new exam is published, an exam is graded (objective result ready), open answers are reviewed (final score ready), an unlock is granted, an announcement is posted.
- **Fan-out:** one document per student, written in chunks of about 400 (under the 500-write Firestore batch limit).
- **Cost:** 1,000 writes cost about $0.002 (Firestore lists $0.18 per 100,000 writes) and 1,000 reads a small fraction of a cent. Even a busy exam week stays well below a dollar, so a separate "free" notification server is not worth the extra platform and moving parts. Push notifications for a closed app would need a real server (FCM) later.
- **Nothing is sent for views, progress saves or code redemptions.** Announcements are always readable on the Announcements screen; the per-student announcement notification is optional.
- The student can mark a notification `read` (the only write they can do on it). Old notifications can be cleaned up manually or by a later job.

### 3.8 Device lock

- Applies to student accounts only.
- On the first launch after the account is active (for email/password students: after the email is verified) the app stores `deviceId` in `users/{uid}`. Rules allow setting it only while active and verified, only when it is empty/null, and never changing it later.
- `deviceId` is derived from a stable platform identifier (Android `ANDROID_ID` / SSAID, hashed) rather than a random local value, so reinstalling the app on the same device does not lock the student out.
- The app refuses to continue on a different device and shows "Ask your teacher to reset your device". Staff can reset it.
- Client-enforced: it stops casual account sharing, not a technical user.

### 3.9 Single class (no groups)

This platform is for a teacher who teaches one level and one course, so there are no groups or join codes.

- Every active student with a verified email sees every **published** course, exam and announcement. Draft content stays invisible.
- The student's first screen after registration (and email verification) is Home; there is nothing to join and no waiting state.
- Staff remove one student's access by suspending the account or revoking unlocks, not by moving them between groups.
- Rules need no group lookup: `canAccessLesson` is just "student active and verified + course published + lesson published". If levels or classes are ever needed, they can be added later as a new field with its own rule without reworking the data model.

---

## 4. Honest limits of the no-backend MVP

| Compromise now | Risk | Fixed later by |
|---|---|---|
| Code guess rate-limiting is not enforceable | Brute force | High-entropy codes (60 bits), App Check, then a redeemCode endpoint with rate limit |
| Video ID/URL can be copied by an unlocked student | Piracy | Signed expiring URLs from `getVideoPlayback` |
| Attachment download URL is a bearer token | Sharing after revoke | Short-lived signed URLs |
| Device lock is enforced in the client | Account sharing | Backend checks device on every playback request |
| Homework score is computed on the client | Score tampering | `submitHomework` endpoint |
| Homework can be retried without limit and answer keys are visible after the first submit | A student can see the answers after one submit and then improve the score | Accepted: homework is practice; exams stay one attempt |
| Exams are graded manually from the staff app once the window closes; nothing is graded until staff tap Grade exam | Delay in results | Server grading on submit |
| No server-side auto-submit job | Late `inProgress` documents | Deadline-based grading now, queue job later |
| Auto-submit on app switch and on relaunch after a kill is client-enforced | A modified app or cleared app data bypasses the local marker; if the student never reopens, the exam stays open until the deadline | Saved answers still count; backend exam mode later |
| No server-side scheduled jobs (reminders, backups) | Manual work | External cron / backend jobs |
| No push notifications | Lower engagement | FCM from the backend |
| Progress "completed" is decided by the client | Fake completion | `saveProgress` endpoint |

Because grading, completion and deadlines are pure-Dart services, each fix is "call an endpoint instead of local logic".

---

## 5. Data Model (Firestore)

Exam deadlines (`deadlineAt`) are never stored by students; rules and the app derive them from `startedAt + durationMin`, capped by `endAt`. Exams cannot be extended (homework per-student extensions live in `users/{uid}/deadlines`).

### People

```
staff/{uid}                    role (teacher|assistant), name, isActive, createdAt, createdBy
staffRequests/{uid}            name, email, status (pending|approved), createdAt
users/{uid}                    name, phone, email, deviceId?, deviceSetAt?,
                               status (active|suspended), createdAt, updatedAt
```

`users` holds students only. `staffRequests/{uid}` is how an assistant asks to be activated; the teacher approves it by creating `staff/{uid}`. There are no groups: every active student with a verified email sees all published content.

### Content

```
courses/{id}                   title, desc, thumbnail?, order, isPublished,
                               createdAt, updatedAt, createdBy
lessons/{id}                   courseId, title, order, durationSec, thumbnail,
                               attachments[] { attachmentId, name, storagePath, contentType, size },
                               homeworkId?, prerequisiteLessonId?, isPublished,
                               createdAt, updatedAt
lessonVideos/{lessonId}        provider (bunny), libraryId, videoId, hlsUrl, thumbnailUrl, durationSec,
                               status (uploading|processing|ready|failed), error?,
                               pendingVideo? { videoId, status, error? },
                               uploadedAt, uploadedBy, updatedAt
```

Storage paths: `attachments/{courseId}/{lessonId}/{attachmentId}` (PDF only) and question images under `questionImages/{bank|homeworks|exams}/…/{fileId}`. Question documents store `imagePath`, never a download URL.

`lessons.prerequisiteLessonId` is advisory only: the student sees "Recommended after Lesson X" and is never blocked from opening the lesson if they skipped it.

`lessonVideos.status` is `ready` only after Bunny finishes encoding; students can read the document only when it is `ready`. `pendingVideo` holds a replacement that is still uploading or processing: it is promoted into the main fields (and the old Bunny video deleted) once ready. `error` carries the failure message shown to the teacher with a Retry button.

### Unlock codes and unlocks

```
unlockCodes/{sha256}           targetId (lessonId), status (unused|used|revoked), usedBy?, usedAt?,
                               batchId, createdAt
codeBatches/{id}               targetId (lessonId), count, note?, createdBy, createdAt,
                               revokedAt?, revokedBy?
users/{uid}/unlocks/{lessonId} codeId, source (code|grant), unlockedAt
```

One code unlocks one lesson. No expiry: a code stays usable until it is used or revoked, and an unlock is permanent unless revoked.

### Learning

```
users/{uid}/progress/{lessonId}    lastPosition, watchedSeconds, completed, viewCount, updatedAt
users/{uid}/deadlines/{homeworkId} dueAt, extendedBy, extendedAt
announcements/{id}                 title, body, createdAt, createdBy
notifications/{uid}/items/{id}     title, body,
                                   type (homeworkGraded|examGraded|newHomework|newExam|announcement|unlock|system),
                                   refId?, read, createdAt
```

`users/{uid}/deadlines/{homeworkId}` is the per-student homework extension; when absent, `homeworks.dueAt` applies.

### Question bank and homework

```
questions/{id}                     type (mcq|truefalse|open), text, imagePath?, options[] { id, text },
                                   answer, explanation, points, tags[], createdAt, createdBy, updatedAt
homeworks/{id}                     lessonId, title, kind (homework|revision), dueAt,
                                   showAnswers, totalPoints (sum of question points),
                                   status (draft|published), createdAt, updatedAt, createdBy, publishedAt
homeworks/{id}/questions/{qId}     order, type, text, imagePath?, options[] { id, text }, points
                                   + revision only: answer, explanation
homeworkKeys/{id}                  answers { qId: answer }, explanations { qId: text }?
homeworkSubmissions/{homeworkId_uid}
                                   studentId, homeworkId, status (submitted|needsReview|graded),
                                   answers { qId: optionId|bool|text },
                                   autoScore, manualScore, finalScore, scoreVerified,
                                   reviews { qId: { score, comment?, reviewedAt, reviewedBy } },
                                   submittedAt, gradedAt?, gradedBy?
```

- Answers are always stored by **option id or boolean or text**, never by option index.
- Graded homework question docs never contain `answer`/`explanation`. Revision ones do.
- The deterministic submission ID gives exactly one document per homework and student: a resubmission overwrites it instead of creating a duplicate. Drafts live on the device, not in Firestore.
- **Unlimited attempts:** a homework can be submitted any number of times before `dueAt`. A new submit overwrites `answers`, recomputes `autoScore`, resets `status` (to `submitted` or `needsReview`) and clears `reviews` (back to `{}`), `manualScore`, `finalScore`, `scoreVerified`, `gradedAt`, `gradedBy`. The latest attempt counts.
- `showAnswers`: when true, the result screen lists the correct answers after a submit. `scoreVerified` is set to true by staff **Recalculate**.
- **Custom points (homework and exams):** each question document carries its own `points` (copied from the bank when added; staff can edit it in the builder). `totalPoints` is the sum of the question points. `publishHomework`/`publishExam` copy the points with the question. There is no `scoringPolicy` field.
- **Open-answer reviews:** `reviews` holds one entry per reviewed open question — `score` (0 up to the question's points), optional `comment`, `reviewedAt`, `reviewedBy`. A question without an entry is still pending. `manualScore` is the sum of review scores; `finalScore = autoScore + manualScore`; both are written by **Finish review** (or Recalculate).

### Exams

```
exams/{id}                         title, desc?, startAt, endAt, durationMin, shuffle,
                                   totalPoints, status (draft|published|graded),
                                   gradedAt?, gradedBy?, createdAt, updatedAt, createdBy
exams/{id}/questions/{qId}         order, type, text, imagePath?, options[] { id, text }, points
                                   (never an answer)
examKeys/{examId}                  answers { qId: answer }
examSubmissions/{examId_uid}       studentId, examId, startedAt (server),
                                   status (inProgress|submitted|needsReview|graded),
                                   answers { qId: optionId|bool|text },
                                   autoScore, manualScore, finalScore,
                                   reviews { qId: { score, comment?, reviewedAt, reviewedBy } },
                                   submittedAt?, gradedAt?, gradedBy?
```

Every active student sees and may start a published exam. Exam window state (`upcoming | open | closed`) is computed from `startAt`/`endAt`; it is never stored. `shuffle`: when true, the app shuffles question order per student at display time; options keep their order and answers stay keyed by question id and option id, so grading is unaffected. There is no background counter; switching apps/backgrounding auto-submits the exam (lock input → cancel debounce → flush answers → wait for acknowledgment → submit → confirmed state), and after a kill the next launch submits it immediately (or it is graded at the deadline if never reopened). Exam questions use custom points (`exams/{id}/questions.points`, `totalPoints` = sum), and exam open answers use the same `reviews` map and **Finish review** step as homework.

### Operations

```
auditLogs/{id}                     actorId, actorRole, action, targetType, targetId, at, details
```

### State machines (stored vs computed)

- Homework submission: `submitted -> needsReview -> graded`, or `submitted -> graded` when there are no open questions. A student resubmission before `dueAt` resets it to `submitted` or `needsReview` and clears the previous manual grade. Result shows immediately for objective questions; complete once graded.
- Exam submission: `inProgress -> submitted -> graded`, or `submitted -> needsReview -> graded` when the exam has open questions. A submission left `inProgress` past its deadline is treated as submitted by grading. The objective result becomes visible when the exam is `graded`; the open-answer part stays "Pending review" while `needsReview`.
- Exam: stored `draft -> published -> graded`. Window `upcoming -> open -> closed` is computed from time. Objective results become visible at `graded`; open-answer review continues in `needsReview`. An exam with any submission cannot go back to draft.
- Code: stored `unused -> used | revoked`. No expiry, no computed `expired` state.
- Unlock: active -> revoked (deleted).
- Student: `active <-> suspended`.

### Queries and indexes (let the CLI generate them; expected)

**Student app**

| Screen | Query | Index |
|---|---|---|
| My Courses | `courses` where `isPublished == true`, order by `order` | `courses(isPublished, order)` |
| Course | `lessons` where `courseId == id`, `isPublished == true`, order by `order` | `lessons(courseId, isPublished, order)` |
| Home · Continue watching | `users/{uid}/progress` where `completed == false`, order by `updatedAt desc`, limit 5 | `users/{uid}/progress(completed, updatedAt desc)` |
| Home · Upcoming exams / Exams list | `exams` where `status == published`, order by `startAt` (limit 10 on Home; window computed client-side) | `exams(status, startAt)` |
| Home · Pending homework | see "Home and My Videos query strategy" below | `homeworks(lessonId, status)`, `homeworkSubmissions(studentId, submittedAt desc)` |
| Homework list | `homeworks` where `lessonId == id`, `status == published` | `homeworks(lessonId, status)` |
| Homework history and grades | `homeworkSubmissions` where `studentId == uid`, order by `submittedAt desc` | `homeworkSubmissions(studentId, submittedAt desc)` |
| Exam history and grades | `examSubmissions` where `studentId == uid`, order by `startedAt desc` | `examSubmissions(studentId, startedAt desc)` |
| My Videos | `users/{uid}/unlocks` order by `unlockedAt desc`, limit 20; then lessons by ID + own progress | `users/{uid}/unlocks(unlockedAt desc)` (automatic) |
| Announcements | `announcements` order by `createdAt desc` | single-field (automatic) |
| Notifications | `notifications/{uid}/items` order by `createdAt desc` | single-field (automatic) |

**Teacher app**

| Screen | Query | Index |
|---|---|---|
| Students list | `users` order by `name`; optional filter `status == active|suspended` | single-field (automatic) for `name`; `users(status, name)` when filtering on status |
| Review queue (all homeworks) | collection group `homeworkSubmissions` where `status == needsReview`, order by `submittedAt` | collection-group `homeworkSubmissions(status, submittedAt)` |
| Review queue (all exams) | collection group `examSubmissions` where `status == needsReview` | collection-group `examSubmissions(status)` |
| Submissions for one homework / exam | `homeworkSubmissions` where `homeworkId == id`, `status == x`; `examSubmissions` where `examId == id`, `status == x` | `homeworkSubmissions(homeworkId, status)`, `examSubmissions(examId, status)` |
| Code batches | `unlockCodes` where `batchId == id`, `status == x` | `unlockCodes(batchId, status)` |
| Pending assistants | `staffRequests` where `status == pending`, order by `createdAt` | `staffRequests(status, createdAt)` |
| Audit log | `auditLogs` order by `at desc` | single-field (automatic) |
| Question bank | `questions` order by `createdAt desc` (search/tag filter: `tags` array-contains) | single-field; `questions(tags array-contains, createdAt desc)` |

**Pagination:** every list is paged — students 50 per page, submissions 100 per page, notifications 30 per page, question bank 50 per page, audit log 50 per page. The student lists (courses, lessons, exams, announcements) stay unpaged: a student's own set is small (a few dozen).

**Home and My Videos — query strategy (Firestore has no server-side joins):** each screen runs a few small indexed queries and joins by document ID in the app. The app caches the course/lesson catalog per session.

- **Continue watching:** `users/{uid}/progress` where `completed == false`, order by `updatedAt desc`, limit 5. For those `lessonId`s read lesson and course metadata (from the cached catalog or by ID) and drop any lesson whose course or lesson is no longer published. Shows `lastPosition` and opens the lesson at that position.
- **Upcoming exams:** one query `exams` where `status == published`, order by `startAt`, limit 10. Window state (`upcoming | open | closed`) is computed from `startAt`/`endAt` against server time; the card shows the next upcoming exams and any exam that is open now.
- **Pending homework:** (1) from the cached catalog collect published lesson IDs; (2) `homeworks` where `lessonId in <chunk of 10>` and `status == published`, skipping `kind == revision`; (3) one query `homeworkSubmissions` where `studentId == uid` and match by `homeworkId` in memory; (4) read `users/{uid}/deadlines` for per-student due dates. **Pending** = the effective due date (`deadlines/{homeworkId}.dueAt` if present, else `homeworks.dueAt`) is still in the future **and** no submission document exists. Show at most 5, soonest due first. Submitted homework lives in Homework history.
- **My Videos:** (1) `users/{uid}/unlocks` order by `unlockedAt desc`, limit 20 (paged); (2) read lesson metadata by ID in chunks (`where documentId() in [...]`, chunks of 10) — rules only return lessons that are still published in a published course, so hidden ones drop out; (3) read the student's `progress` documents for those lesson IDs and join by `lessonId` for the progress bar; `prerequisiteLessonId` labels come from the same lesson metadata.

---

## 6. Rules Matrix

Default deny everywhere. A collection or Storage path not listed below is closed to everyone. Every row must have allowed and denied emulator tests.

### Cross-cutting checks (rule helpers)

- `isSignedIn()`.
- `isActive()` — for a student, own `users/{uid}.status == 'active'` **and** `request.auth.token.email_verified == true`; for staff, `staff/{uid}.isActive == true`. **A suspended or not-yet-verified student can read only their own `users/{uid}` profile**; every other read and write is denied, even for content already unlocked. The app shows "Your account is suspended" or "Verify your email" accordingly.
- `isStaff()` — `staff/{uid}` exists with `isActive == true`. Covers both `teacher` and `assistant`, because they share operational permissions. `isTeacher()` is the same plus `role == 'teacher'`, used only for the `staff` collection and staff requests.
- `canAccessLesson(lessonId)` — the student is active (status active and email verified), the lesson is published, and its course is published. No groups.
- `isUnlocked(lessonId)` — an unlock exists for `lessonId`.
- **Published content is immutable:** once an exam or homework is published, its question documents cannot be changed or deleted. A homework or exam that already has any submission can no longer be unpublished back to draft or deleted. A published course/lesson can be unpublished (hidden) but not hard-deleted while unlocks or submissions may reference it.
- **Batch limit:** Firestore batches hold at most 500 writes; anything that fans out to the whole class (notifications, grading, imports) is written in chunks of about 400.
- **No answers in graded content:** a question document under a graded homework or an exam must not contain an `answer` field. Revision questions may.
- **App Check (Play Integrity)** is enforced for Firestore and Storage in the Firebase console. It is a service setting, not a rule, and is not exercised by the emulator.

### Firestore

Teachers and assistants share one set of operational permissions, so the matrix has two role columns: **Student** and **Staff** (teacher or assistant). The few teacher-only rights are written in the cell.

| Collection | Student | Staff (teacher and assistant) |
|---|---|---|
| `staff/{uid}` | read own (to detect activation); no list | read all. **Teacher only:** create, update, deactivate |
| `staffRequests/{uid}` | create own request (`uid` = own uid, `status == 'pending'`), read own; no list | read all. **Teacher only:** mark approved |
| `users/{uid}` | read own (even when suspended or unverified); create own with whitelisted fields (`createdAt == request.time`, `status == 'active'`, `deviceId == null`); update `name`/`phone` and `updatedAt` (active and verified only); set `deviceId` once while empty (active and verified); cannot change `status` and cannot change a set `deviceId` | read all; update `status` (suspend, reactivate), `deviceId = null` (reset) |
| `users/{uid}/unlocks` | read own; create own only via valid code; no update/delete | read all; create/delete (grant, revoke) |
| `users/{uid}/progress` | read/write own only when `canAccessLesson && isUnlocked` | read all |
| `users/{uid}/deadlines` | read own | read all; write |
| `notifications/{uid}/items` | read own; update `read` only | read all; create (chunked fan-out) |
| `courses` | read if published | read all; write |
| `lessons` | read if published and parent course accessible | read all; write |
| `lessonVideos` | get only, if `canAccessLesson && isUnlocked && status == 'ready'` (no list) | read all; write |
| `unlockCodes` | get one only if unused or used by self; update unused -> used by self (fields `status`, `usedBy`, `usedAt`); no list/create/delete | read/list; create; revoke unused |
| `codeBatches` | none | read all; create; update (revoke) |
| `questions` (bank) | none | read all; write |
| `homeworks` + `.../questions` | read if published and lesson accessible; no `answer` on homework questions | read all; write; question docs immutable after publish; unpublish back to draft or delete only while no submission exists |
| `homeworkKeys` | get only if own submission for that homework exists | read all; write |
| `homeworkSubmissions` | read own; create or update own before `dueAt` (deterministic ID, published, lesson accessible, due check incl. own extension; fields `answers`, `autoScore`, `status`, `submittedAt`; a resubmission must clear `reviews` to `{}`, `manualScore`, `finalScore`, `scoreVerified`, `gradedAt`, `gradedBy`); no delete | read all; update grading fields (`reviews`, `manualScore`, `finalScore`, `scoreVerified`, `status`, `gradedAt`, `gradedBy`); delete (resetAttempt) |
| `exams` | read if published | read all; write; unpublish back to draft or delete only while no submission exists |
| `exams/{id}/questions` | read only if own submission exists and (`inProgress && now <= deadline`, or exam `graded`) | read all; write; immutable after publish |
| `examKeys` | none | read; write |
| `examSubmissions` | read own; create own rule-checked (ID, empty answers, `startedAt == request.time`, published, window open); update own only while `inProgress`, `now <= deadline + 5s`, fields `answers`, `status`, `submittedAt`, only `inProgress -> submitted`; no delete | read all; grading fields (`autoScore`, `manualScore`, `finalScore`, `reviews`, `status`, `gradedAt`, `gradedBy`); delete (resetAttempt) |
| `announcements` | read (active and verified students only) | read all; write |
| `auditLogs` | none | create own entries; read all |

### Storage

| Path | Student | Staff (teacher and assistant) |
|---|---|---|
| `attachments/{courseId}/{lessonId}/{fileId}` | read if `canAccessLesson && isUnlocked` | read; write (PDF only, size cap, e.g. 20 MB); delete |
| `questionImages/homeworks/{homeworkId}/{qId}/{fileId}` | read if the homework is published and its lesson is accessible (same condition as the homework questions) | read; write; delete |
| `questionImages/exams/{examId}/{qId}/{fileId}` | read if own submission exists and (`inProgress && now <= deadline`, or exam `graded`) — same condition as the exam questions | read; write; delete |
| `questionImages/bank/{questionId}/{fileId}` | none | read; write; delete |
| anything else | none | none |

Notes:

- Storage rules call Firestore (`firestore.get` / `firestore.exists`), so every protected file read costs rule reads.
- Student uploads are not allowed anywhere in the MVP.
- A download URL already handed to a student stays valid after the unlock is revoked (bearer token, see 3.2).

### Rules tests

Each row has allowed and denied cases. Additional required cases: reading/writing an unlisted collection is denied; a suspended student is denied everything except reading their own profile; a student whose email is not verified is denied everything except reading their own profile; a student cannot change `status` and cannot change `deviceId` once set; an assistant can grade an exam and add content but cannot add or remove staff; editing or deleting a question of a published exam/homework is denied; writing an `answer` field into a graded question is denied; a second exam start is denied; writing answers after the deadline is denied; reading `examKeys` as a student is denied; reading `lessonVideos` while locked, suspended, or with the course unpublished is denied, and a video that is not `status == 'ready'` is denied; reading an attachment's Storage object in the same cases is denied; a homework resubmission before `dueAt` is allowed and must clear the previous manual grade and `reviews` (reset to `{}`), after `dueAt` it is denied; a student cannot write `reviews`, `manualScore` or `finalScore`; staff can add one `reviews.{qId}` entry while the submission stays `needsReview`; exam submissions have no deadline-extension field; a student can read their own `staffRequests/{uid}` and own `staff/{uid}` but cannot list either collection; unpublishing or deleting an exam/homework that already has a submission is denied; updating a submitted homework/exam as a student is denied.

---

## 7. Key Operations Contract (the future API)

These are the key operations, not an exhaustive list. Each is a Service method today and an endpoint later. Auth and builder CRUD stay direct Firestore writes in the MVP and join the contract when a backend exists.

| Operation | Future endpoint | Today implemented as |
|---|---|---|
| `registerDevice` | `POST /devices` | Write `deviceId` once |
| `createStaffRequest` / `approveAssistant` | `POST /staff/requests`, `POST /staff/requests/:uid/approve` | Assistant app creates own request; teacher approves by creating `staff/{uid}`; audit log |
| `generateCodes` | `POST /codes/batches` | Staff app creates hashed docs for one lesson |
| `revokeCodeBatch` | `POST /codes/batches/:id/revoke` | Staff marks unused codes revoked; audit log |
| `redeemCode(lessonId)` | `POST /unlocks/redeem` | Batched write checked by rules |
| `grantUnlock` / `revokeUnlock` | `POST` / `DELETE /unlocks/:id` | Staff write/delete; audit log |
| `getPlayback(lessonId)` | `GET /lessons/:id/playback` | Read `lessonVideos` (students: `status == 'ready'` only) |
| `uploadVideo` / `replaceVideo` | `POST /lessons/:id/video` | Teacher app creates the Bunny video, uploads from the phone, updates `lessonVideos` status; replace keeps the old video until the new one is ready |
| `getAttachmentUrl(lessonId, attachmentId)` | `GET /lessons/:id/attachments/:attachmentId` | Storage read under Storage rules |
| `saveProgress` | `PUT /progress/:lessonId` | Direct write |
| `publishHomework` / `publishExam` | `POST /…/publish` | Staff app copies safe questions with their custom points, sets `totalPoints` = sum of question points, writes keys |
| `submitHomework` | `POST /homeworks/:id/submit` | Client create/update; instant local grading of MCQ/TF; a resubmission before `dueAt` replaces the previous attempt |
| `recalcHomeworkScores` | `POST /homeworks/:id/recalculate` | Staff app recomputes objective scores, keeps `reviews`, recalculates `manualScore`/`finalScore`, sets `scoreVerified = true` |
| `saveAnswerReview` | `PATCH /submissions/:id/reviews/:qId` | Staff writes one entry `reviews.{qId}` (score 0..points, optional comment, reviewedAt, reviewedBy); the submission stays `needsReview` |
| `finishReview` | `POST /submissions/:id/review/complete` | Staff app requires every open question to have a review, then computes `manualScore` and `finalScore = autoScore + manualScore`, sets `graded`, `gradedAt`, `gradedBy`, creates the notification; re-running recalculates |
| `startExam` | `POST /exams/:id/start` | Create submission (rule-checked, online) |
| `saveExamAnswers` / `submitExam` | `PUT` / `POST /submissions/:id/…` | Update before derived deadline |
| `gradeExam` | `POST /exams/:id/grade` | After the window closes: staff app computes the objective scores in chunks of about 400 submissions and sets the exam `graded` in the final write; results visible immediately, submissions with open answers become `needsReview`; re-running is safe |
| `extendDeadline` | `POST /admin/deadlines` | Staff writes `users/{uid}/deadlines/{homeworkId}` (homework only; exams cannot be extended); audit log |
| `resetDevice` / `resetExamAttempt` | `POST /admin/…` | Staff writes + audit log |
| `deleteStudentData` | `DELETE /admin/students/:uid` | Staff app deletes the student's Firestore documents in batches (profile, unlocks, progress, deadlines, notifications, submissions); Auth account removed from the console per the runbook; audit log |
| `postAnnouncement` / `sendNotification` | `POST /announcements`, `/notifications` | Staff app writes; per-student notifications fan out in chunks of about 400 |
| `markNotificationRead` | `PATCH /notifications/:id` | Owner updates `read` |

There is no `releaseExamResults` operation: grading an exam is what makes results visible.

---

## 8. Key Flows

### Unlock

Locked lesson, enter code, `redeemCode`, listener sees the unlock, video opens. Edge cases: wrong lesson, used code, revoked code, double tap, same student retrying after a lost response.

### Watch

Open lesson, read `lessonVideos` (or get an attachment URL), play HLS with the moving watermark (name + phone, new random position every 10–15 s). Speed 0.75×–2×; completion counts real watched video seconds (accumulated, seeking ignored), so a 2× watch completes in half the real time. Progress saved every 15 s and on pause/exit. Completed at 90% of the video's real watched time. Resume from `lastPosition`.

### Video upload and replace

Teacher opens a lesson → Video → picks a video file from the phone. The app creates the video in the Bunny library and uploads it with progress, pause/resume and automatic retry; the record is `uploading`, then `processing` while Bunny transcodes, then `ready` (or `failed` with Retry). Students see nothing until `ready`. Status is refreshed from Bunny whenever the teacher app opens the lesson. Replacing a video keeps the old one playing for students until the new one is `ready`; then the record is promoted, the old video is deleted from Bunny, and unlocks and progress stay.

### Homework

Start, answer (draft saved locally), submit. **The result shows immediately:** MCQ/TF are scored on submit. If open questions exist, the result shows the objective part and status "Pending review"; once a teacher/assistant grades the open answers, the final score and comments appear in the app and a notification is created. **Unlimited attempts:** submitting again before the due date replaces the previous attempt (score, pending review and previous manual grade are reset); after `dueAt` submit is rejected unless a per-student deadline is set. When `showAnswers` is on, the result lists the correct answers.

### Revision

Practice mode, any number of times, nothing stored. The question documents include the answer and explanation on purpose. After the student picks an answer: if correct, show "Correct"; if not, show the student's answer marked wrong next to the correct answer, with the explanation. No score, no review queue, no notification; answers are not saved to Firestore.

### Exam

List shows Upcoming / Open now / Finished. Rules screen. Start (online only; server sets `startedAt`), questions load (shuffled per student when `shuffle` is on), answers autosave (debounced ~8 s), submit or time-up. **Switching apps or leaving the app submits the exam** by locking input, cancelling the debounce, flushing the latest answers, waiting for the server acknowledgment, submitting, and showing the confirmed submission state (steps in section 3.4). **If the app is killed** while the exam is in progress, the next launch sees the local "exam in progress" marker and submits the exam immediately with the server-saved answers — the student cannot continue. If the student never reopens, the exam is graded as submitted at the deadline. **Result:** the objective score appears as soon as staff tap **Grade exam** (only available after the window closes) and the app shows a notification; open answers show "Pending review" until staff grade them, then the final score and comments appear. Until **Grade exam**, the student sees only their own answers. Edge cases: app killed (see above; answers already saved on the server count), no internet (no offline mode: a banner warns that the connection dropped, the app keeps the unsaved answers on screen and retries; answers count only if the server receives them before the deadline), changed device clock (irrelevant).

### Grade exam

Available only once the exam window has closed. The staff app loads `examKeys` and every submission not yet graded, computes scores with `GradingService` (expired `inProgress` counts as `submitted`), and writes the submissions in chunks of about 400 with retries; a progress indicator shows n/N. The exam status becomes `graded` in the final write — that is what makes objective results visible to students. If a chunk fails or the app is interrupted, tapping **Grade exam** again continues from the submissions not yet written.

### Review queue

Items in `needsReview`: open homework answers (right after submit) and open exam answers (right after **Grade exam**). The list shows `n / total` reviewed and a **Resume** label when part of the review is already saved. Inside a submission, each open question shows the student's answer, the question's points, a score field (0 up to the points) and an optional comment. Each question is saved on its own with one small write (`reviews.{qId}`), so staff can grade some questions, close the app, lose connection or switch to another submission and come back later — the saved reviews remain and the next unreviewed question is shown. **Finish review** (enabled only when every open question is reviewed) calculates `manualScore` = sum of scores and `finalScore = autoScore + manualScore`, sets the submission `graded` with `gradedAt`/`gradedBy`, and creates a notification. Re-running it recalculates the same values. The student keeps seeing the objective result and "Pending review" for open answers while `needsReview`; the per-question scores and comments appear once the submission is `graded`.

### Onboarding

- **Bootstrap (once):** the teacher signs in once (Google or email + password), then `staff/{uid}` with `role: teacher` is added manually in the Firebase console.
- **Student registration:** sign up with email + password or Google Sign-In, then complete name and phone. The app creates `users/{uid}` with `status: active`; `deviceId` is bound on the first launch after the email is verified (immediately for Google accounts). Email/password accounts must tap the verification link before content opens; Google accounts are already verified. Once verified, the student lands directly on Home — there is no group to join.
- **Assistant onboarding:** the assistant signs in on the teacher app. With no `staff/{uid}`, the app creates `staffRequests/{uid}` (name, email) and shows "Waiting for activation". The teacher opens Assistants, approves the request, and `staff/{uid}` with `role: assistant` is created. The assistant now has the same operational permissions as the teacher, except managing staff. Removing the staff document locks the account out immediately.
- **Reinstall / new phone:** if the derived `deviceId` differs, the app blocks and says "Ask your teacher to reset your device". Staff taps Reset device; the next login binds the new device. Because `deviceId` comes from the platform ID, a reinstall on the same device usually keeps working.
- **Suspension:** staff set `status: suspended`; rules deny everything at once except reading the student's own profile, so the app shows a "suspended" screen. Unlocks, progress, submissions and grades are kept. Setting `status: active` restores everything.

### Admin tools

Revoke unlock (video and attachments lock again; an already-copied URL still works), revoke code batch, reset exam attempt (deletes the submission so the student can start again while the window is open and the exam is not graded), extend a homework deadline (exams cannot be extended), reset device. Every action writes an audit log.

### Account and session

- **Forgot password:** the Login screen has a link; the user enters their email and Firebase Auth sends the reset email. No staff involvement.
- **Email verification:** after registering with email/password the app shows "Verify your email" with a resend button; content stays locked (rules deny it) until the email is verified. Google accounts skip this.
- **Change password / change email:** in Settings; Firebase Auth requires a recent sign-in, and an email change needs re-verification.
- **Edit profile:** the student can change name and phone in Settings (rule-checked); the email address is managed by Auth.
- **Sign out / switch account:** clears the local session. On the teacher app, sign-out also removes the Bunny API key from the device keystore. Nothing queued is lost because there is no offline mode.

### Delete student data

Staff open Students → pick a student → **Delete student data** (confirm). The app deletes the student's Firestore documents in batches: `users/{uid}`, `unlocks/*`, `progress/*`, `deadlines/*`, `notifications/*`, and the student's `homeworkSubmissions` and `examSubmissions`; an audit log is written. The Firebase Auth account cannot be deleted from a client, so the teacher (or developer) deletes it in the Firebase console as described in the runbook. A backup export taken before the deletion can restore the data within its 30-day window.

### Exports

All exports are generated on the teacher's phone and shared with the Android share sheet (or saved to Downloads); no server.
- **Results CSV** (UTF-8 with BOM so Excel opens Arabic correctly): one row per student per assessment with student name, course, assessment title, kind (homework|exam), score, max points, status, submittedAt, gradedAt. Filters: course, assessment.
- **Code-sheet CSV and PDF:** the codes of one batch (code, batch, lesson title). The PDF embeds an Arabic-capable font so Arabic titles render correctly.

### Question import

Teacher opens Question bank → Import, downloads the CSV/Excel template, fills it in and picks the file. The app parses it on the device, validates every row and shows a per-row error report; valid rows are imported only after confirmation, in batches of about 400. Images cannot travel in a spreadsheet: they are attached per question in the app afterwards. Template details are in section 14.

### Announcements and notifications

Teacher posts an announcement; every active student sees it (students read `announcements` directly). Automatic notifications are created for: a new homework published, a new exam published, an exam graded, open-answer review finished, and an unlock granted. Fan-out is written in chunks of about 400. The student sees them in-app; marking read is their only write on them.

### Connectivity

The app requires an internet connection; there is deliberately **no offline mode**. Firestore's local persistence is disabled, so nothing is queued locally and no write can land late. When the connection drops, the app shows a banner, disables the actions that need the server (start exam, submit, redeem code, save progress) and retries when the connection is back. A homework draft is still kept on the device so typing is not lost, but it can only be submitted online. Every action that reaches the server is acknowledged or rejected at once, with a specific message (deadline passed, code already used, due date passed).

---

## 9. Screens

### Student app

Splash, Login/Register (email + password or Google), Forgot password, Verify email (resend), Home (Continue watching = progress ordered by `updatedAt`, Upcoming exams, Pending homework; query strategy in section 5), My Courses, Course, Lesson (player, files, homework), Unlock dialog, My Videos (unlocks joined with lesson metadata and progress), Homework history and grades, Homework attempt, Homework result (objective part immediately, updates after review, correct answers when `showAnswers`), Revision (instant per-question check), Exams list, Exam rules, Exam taking (timer, navigator, flag question), Exam result (objective score appears when staff have graded; open answers show "Pending review" until reviewed), Grades overview (chart; shows student name, course, assessment, score), Notifications, Profile and Settings (edit name/phone, language, change password, sign out, privacy policy link).

### Teacher dashboard (separate Flutter mobile app)

Login (email + password or Google; "Waiting for activation" screen for a new assistant, switching live on approval), Overview, Courses and Lessons, Video upload (from the phone: progress, pause/resume, retry, status, replace), Code generator (one lesson per code, batches, CSV/PDF export, search, revoke), Question bank (add/edit, CSV/Excel import), Homework builder, Exam builder, Review queue (per-question score + comment, resume n/total, Finish review), Grade exam (progress n/N), Students (progress, grades, suspend, reset device, reset attempt, revoke, extend homework deadline, delete student data), Results export, Announcements, Assistants (approve requests, remove), Audit log, Settings (language, change password, sign out — clears the Bunny key — Bunny key in device keystore).

---

## 10. Business Rules (defaults)

| Rule | Default |
|---|---|
| Sign-in | Email + password or Google Sign-In, for students and staff alike; no special staff login flow; "Forgot password" link by email |
| Account | Students can edit name and phone; email is managed by Firebase Auth (verify / change / reset); sign-out clears the Bunny key from the teacher device |
| Email verification | Required before an email/password student can open content: rules treat an unverified email like a pending account (own profile only). Google accounts are already verified |
| Connectivity | Internet required; no offline mode; every write reaches the server immediately or fails with a clear "no internet" state |
| Staff permissions | Assistants have the same operational permissions as the teacher; only managing staff (approving or removing assistants) is teacher-only |
| Homework attempts | Unlimited before `dueAt`; the latest attempt replaces the previous one and counts |
| Revision | Unlimited, ungraded, nothing stored; instant per-question feedback: correct shows "Correct"; wrong shows the student's answer marked wrong and the correct answer with its explanation |
| Exam attempts | 1 |
| Exam extension | None: an exam deadline is fixed at `min(startedAt + durationMin, endAt)`. Only homework deadlines can be extended per student |
| Grade exam | Available only after the exam window closes; writes in chunks; the exam becomes `graded` only after all submissions are written |
| Shuffle | When `shuffle` is on, exam question order is shuffled per student; options are not shuffled |
| Leaving an exam | Switching apps or going to background runs: lock input → cancel debounce → flush latest answers → wait for server acknowledgment → submit → show the confirmed submission state. If the app is killed, the next launch runs the same sequence (the student cannot continue); if never reopened, it is graded as submitted at the deadline. Saved answers count |
| Homework results | Objective parts immediately on submit; final result as soon as open answers are reviewed; correct answers shown when `showAnswers` is on |
| Exam results | Objective part visible immediately when staff tap **Grade exam**; open answers show "Pending review" until graded, then the final score appears; no separate release step |
| Points per question | Custom per question (copied from the question bank, editable in the builder); the total is the sum of question points. No equal-weight policy |
| Open-answer review | Each open question is reviewed on its own: score from 0 to the question's points plus an optional comment, saved per question so the review can be paused and resumed. **Finish review** calculates `manualScore` and `finalScore` once every open question is reviewed |
| Open question score | Teacher's/assistant's score is final |
| Score verification | **Recalculate** sets `scoreVerified`; verified results show a badge |
| Code | Single use, bound to first student, no expiry (good until used or revoked); targets one lesson |
| Unlock | Permanent unless revoked; one lesson per unlock |
| Video upload | From the teacher's phone in the teacher app only (progress, pause/resume, retry). No small size cap: files up to Bunny Stream's per-video maximum and recordings of several hours |
| Video status | `uploading → processing → ready`, or `failed` with a Retry button. Students see a video only when `ready` |
| Video replace | The new video replaces the old one once it is `ready`; the old Bunny video is then deleted. Unlocks and watch progress stay |
| Playback | HLS with speed 0.75×–2×; completion counts real watched video seconds (seeking ignored) |
| Watermark | Name and full phone number, moving to a random position every 10–15 seconds |
| Lesson order | Free. `prerequisiteLessonId` is only an advisory label ("Recommended after Lesson X"); it never blocks a student or requires 90% completion of the earlier lesson |
| Completion | 90% real watched time |
| Late homework | Rejected after `dueAt` unless a per-student deadline is set |
| Devices | 1 per student account; staff are not device-locked |
| Suspension | Immediate loss of access, reversible |
| Notifications | Created for: new homework published, new exam published, exam graded, open-answer review finished, unlock granted, announcement |
| Published exams/homework | Questions immutable; can be unpublished or deleted only while nobody has submitted |
| Unpublishing a course/lesson | Hides it and blocks playback; the unlock record is kept and works again after re-publish |
| Student deletion | Staff **Delete student data** removes all Firestore documents in batches; the Auth account is removed from the console (runbook) |

### How suspension behaves

Suspension is a lock staff flip on the Students screen (`users/{uid}.status = 'suspended'`), enforced by rules on every request, not by the app. While suspended, a student can still sign in and read their own profile, so the app can show "Your account is suspended — contact your teacher". Every other read and write is denied: no courses, lessons, videos, attachments, announcements or notifications; no progress writes; no homework or exam writes; no code redemption. Nothing is deleted — unlocks, progress, submissions, grades and the bound device stay as they were. If a student was in the middle of an exam, writes stop, the deadline keeps running, and answers already saved still count when the exam is graded. Setting `status` back to `active` restores everything at once.

### How unpublish behaves

`isPublished` is the on/off switch for content.

- **Course unpublished:** all its lessons disappear for students, even lessons that are still published, because access requires the course to be published. Playback of `lessonVideos` and attachments is denied.
- **Lesson unpublished:** only that lesson disappears; its unlock record is not touched. The rest of the course stays visible.
- **Nothing is lost:** unlock records, progress, submissions and grades are kept. Publishing again brings the lesson back with progress and grades intact. Draft courses, lessons, homeworks and exams are never visible to students.
- **Unpublish is a temporary hide, not a punishment.** To remove one student's access, revoke their unlock or suspend them.
- **Published exams and homework:** their questions are frozen. While nobody has submitted, staff can unpublish (status back to draft) or delete. Once a homework or exam has any submission, it can no longer be unpublished or deleted: it stays visible to students who took part (a graded exam stays readable for review), and submissions are kept.
- **Hard delete:** draft content can be deleted. Published courses and lessons, and anything students already have unlocks, progress or submissions for, can only be unpublished, because those records point to it.

---

## 11. Decisions and Assumptions Log

The single place to check what has been decided. Details live in the referenced sections.

### Product and access

| Topic | Decision |
|---|---|
| Teacher model | One teacher (owner) plus assistants. Every staff member can operate everything except managing staff. No per-course ownership |
| Sign-in | Email + password and Google Sign-In for everyone; no separate staff login flow; "Forgot password" by email |
| Account | Students can edit name and phone; email is managed by Firebase Auth; sign-out clears the Bunny key on the teacher device |
| Email verification | Required before an email/password student can open content; Google accounts are already verified |
| Class model | One teacher, one class: no groups, levels or join codes. Every active student with a verified email sees every published course, exam and announcement. The teacher shares only the app link |
| Unlock unit | One unlock code targets one lesson |
| Lesson order | Free; `prerequisiteLessonId` is only an advisory "Recommended after Lesson X" label, never enforced |
| Codes and expiry | Unlock codes never expire: they are single-use until used or revoked |
| Staff management | Assistants sign in on the teacher app, request activation, and the teacher approves them; the waiting screen updates live on approval. Managing staff is the only teacher-only right |
| Suspension | Blocks all access except the student's own profile; keeps all data; reversible |
| Unpublish | Hides content and stops playback; unlocks, progress and grades are kept. An exam or homework with any submission can no longer be unpublished |
| Student deletion | **Delete student data** in the teacher app removes all Firestore documents in batches; the Auth account is removed from the console |

### Results and grading

| Topic | Decision |
|---|---|
| Homework | Unlimited attempts before the due date; the latest attempt replaces the previous one and counts. Objective results immediately on submit; open answers "Pending review" until reviewed, then final score and notification. `showAnswers` shows the correct answers in the result |
| Revision | Unlimited, ungraded, nothing stored. Instant per-question feedback: correct shows "Correct"; wrong shows the student's answer marked wrong next to the correct answer with its explanation |
| Exams | One attempt, one window, deadline derived by rules from server time. Question order shuffled per student when `shuffle` is on. Switching apps or backgrounding submits the exam at once; if the app is killed, the next launch submits it immediately, or it is graded as submitted at the deadline if never reopened. **Grade exam** only after the window closes, in chunks; objective results visible immediately; open answers pending until reviewed |
| Scoring | Custom points per question, copied from the bank and editable in the builder; total = sum of question points |
| Open-answer review | One review entry per open question (`score` 0..points + optional comment), saved one question at a time so it can be paused and resumed; **Finish review** calculates `manualScore` and `finalScore` once every open question is reviewed |
| Results release | No separate release step |
| Background counter | Removed. Leaving the app: lock input → cancel debounce → flush answers → wait for acknowledgment → submit → confirmed state; after a kill the same sequence runs on next launch |
| Exam extension | Removed; an exam deadline is fixed and cannot be extended |
| Score verification | **Recalculate** sets `scoreVerified`; verified results show a badge |

### Platforms, data and scale

| Topic | Decision |
|---|---|
| Apps | Two Flutter apps (student, teacher) sharing one Dart package; Android only for the pilot; Arabic + English RTL |
| Connectivity | Internet required; no offline mode; Firestore local persistence disabled |
| Hosting region | Firestore and Storage: Middle East (`me-central1` or `me-central2`, permanent). Bunny Stream library in the nearest available region; video is delivered through Bunny's CDN |
| Backups | Firestore daily export only (30 days). Firebase Storage files and Bunny videos are not backed up; Auth accounts are not exported |
| Student age | 13 or older |
| Watermark | Student name and full phone number, moving to a random position every 10–15 seconds |
| Data kept | Name, phone, email, hashed device ID, progress, answers, grades, comments, notifications. Kept while enrolled; deleted by Delete student data + Auth console |
| Displayed information | Results and grade views/exports show student name, course name, assessment title, score |
| Question images | In Storage under `questionImages/...`, gated like the question itself; no public URLs |
| Video | Bunny Stream (HLS); uploaded and replaced from the teacher's phone with `uploading/processing/ready/failed` status; speed 0.75×–2×; lesson attachments and question images in Firebase Storage |
| Scale target | 500–1,000 students in total; the pilot is a smaller cohort drawn from those students |
| Content entry | Teacher enters the first real course during Sprints 4–6; question bank imported from CSV/Excel |
| Distribution | Play internal testing for the pilot (see section 15) |
| App updates | Minimum version enforced at start with Firebase Remote Config (`min_app_version`); a blocking "Update required" screen links to the Play listing |

### Assumptions to validate in Sprint 0

- Blaze billing is active on the dev and prod Firebase projects.
- Every student has an email address or Google account, and uses an Android phone with Play Services (no Huawei devices).
- Internet is available during lessons and exams.
- The project owner controls a dedicated Google account (and Bunny account) with 2FA.
- The teacher has an Android phone that can upload video to Bunny.

---

## 12. Non-Functional, Privacy and Compliance

### Platforms and devices

- Student and teacher apps: Android only for the pilot. No iOS build.
- Minimum Android 8.0 (API 26); target device is a 2 GB RAM phone; keep the app small (split per ABI).
- Arabic and English UI with RTL; content is shown as the teacher writes it (no automatic translation); Western digits for codes, timers and scores; text scaling supported up to 1.3; readable contrast and large touch targets on small screens.
- Results and grade views (on screen and in exports) show student name, course name, assessment title and score.

### Connectivity

- The app requires an internet connection. There is no offline mode.
- Firestore local persistence is disabled: writes are never queued on the device.
- No connection means a visible banner, disabled server actions (start exam, submit, redeem code, save progress) and automatic retry when the connection returns.
- A homework draft is kept on the device so typing is not lost; it is submitted only when online.
- Video playback needs the internet anyway.

### Privacy and data

- Data stored per student: name, phone, email, hashed device ID, progress, homework and exam answers, grades, review comments, notifications.
- Purpose: running the course, identifying the student, grading, and deterring sharing through the watermark.
- Who can see it: the student (own data), the teacher and assistants, plus the infrastructure providers (Firebase, Bunny Stream for video). No ads, no third-party analytics SDKs.
- Retention: kept while the student is enrolled; deleted on the teacher's request with **Delete student data** in the teacher app (all Firestore documents in batches), after which the Auth account is removed from the console per the runbook. No analytics history is kept.
- Students are 13 or older, so no Play Families requirements. A standard Play data-safety declaration and a privacy policy are still required.
- Privacy policy: one page (can be hosted on GitHub Pages) linked in both apps and in the Play listing. Crash reports carry no personal data.

### Watermark

- Moving overlay with the student's name and full phone number; it jumps to a random position every 10–15 seconds so it cannot simply be covered. It is visible to anyone who records the screen with another camera; that is accepted.

### App updates, rule changes and compatibility

- The app checks a minimum version at start using **Firebase Remote Config** (free, console-managed, no Functions): key `min_app_version`. Below it, a blocking "Update required" screen links to the Play listing. No custom server is needed; the alternative is a public `config/app` Firestore document, which adds a rules row and a read per launch.
- **Changing a rule:** rules are deployed from CI in seconds (`firebase deploy --only firestore:rules,storage:rules`) and take effect for every client immediately — no app release is needed.
  - **Compatible change** (adding a new collection, relaxing a check, tightening something the current app never does): deploy the rules; old builds keep working.
  - **Breaking change** (old builds would be denied something they do, or write a field the new rules reject): build the new app so it works with both the old and the new rules, publish it to internal testing, raise `min_app_version` to the new version (old builds now show "Update required"), then deploy the new rules. This order avoids locking anyone out.
  - **Rule bug or abuse in progress:** fix and redeploy the rules from git; if the fix breaks an old build, raise `min_app_version` and ship the matching app build at the same time. Rolling back a rule means re-deploying the previous file from git.
- **Normal app update:** publish a new versionCode to internal testing; users update from Play. No rules change is needed unless the feature adds collections or fields.

---

## 13. Account and Operations Security

- **Ownership:** a dedicated Google account for the Firebase and Bunny projects, not a personal account; 2FA enabled; billing owner plus one backup admin. **Firestore region: Middle East** (`me-central1` Doha or `me-central2` Dammam), chosen at project creation and permanent. Firebase Storage uses the same region; the Bunny Stream library is created in the nearest available region (Europe is acceptable since video is served through Bunny's CDN).
- **Teacher account:** same sign-in as everyone (email/password or Google). No extra in-app 2FA step; the teacher should use Google with 2FA or a strong unique password. Staff are trusted.
- **Email verification:** enforced by rules for every student with email/password (unverified = own profile only); Google accounts are already verified.
- **App Check:** Play Integrity enforced for Firestore and Storage from the pilot; debug tokens in development. No student uses a device without Play Services.
- **Backups:** a daily Firestore export to a Cloud Storage bucket, kept 30 days, run by an external scheduler (GitHub Actions with a service account) because there are no Cloud Functions. One restore drill before the pilot; the outcome is recorded in the runbook. **Scope is Firestore only:** Firebase Storage files (attachments, question images) and Bunny videos are not backed up — the originals kept by the teacher are the only copy — and Auth accounts are not exported (decided: no extra backup scope for the MVP).
- **Bunny Stream library setup (once, in the Bunny dashboard):** create an account, open Stream → Add Video Library (for example `teacher-platform`). The library gets a numeric `libraryId` (app config) and a Library API key with read/write access to that library's videos only. Keep token authentication off for the MVP; allowed-referrer lists do not protect native apps. All teacher uploads go through the library API from the teacher app, with the key stored in the phone's keystore; the dashboard is used only by the owner for administration (deleting a stuck video, rotating the key). The teacher app creates the video entry, uploads the file (resumable if the spike confirms it), maps Bunny's processing status to `processing`/`ready`/`failed`, and reads the playable HLS URL and auto thumbnail. Exact endpoints and fields are confirmed in the Sprint 0 spike and recorded in `docs/runbook.md`.
- **Incident runbook** (one page in the repo):
  - Lost or stolen staff phone: deactivate the staff document from the Firebase console, reset the account password.
  - Teacher account compromised: reset the password, disable the account in the console if needed, remove or recreate staff documents, review `auditLogs`.
  - Bunny API key leaked: rotate the library API key in the Bunny dashboard, re-enter it in the teacher app Settings, sign out other staff devices.
  - Wrong or accidental deletion: restore the latest export; changes made after the export are lost.
  - Student data deletion request: staff tap **Delete student data**, then the developer deletes the Auth account in the Firebase console (take an export first if the student may return).
- **Console access:** Firebase and Bunny consoles limited to the owner and the backup admin.

---

## 14. Onboarding and Content Operations

- **Scale:** 500–1,000 students in total; the pilot is a smaller cohort drawn from those students.
- **Students:** install the app from a Play internal-testing opt-in link, self-register with email/password or Google, verify the email (password accounts), and the courses, homework and exams are open immediately — no class code. No student accounts are created by the teacher.
- **Question bank import:** the teacher app ships a CSV/Excel template with one question per row and columns: `type` (mcq | truefalse | open), `text`, `optionA`, `optionB`, `optionC`, `optionD` (mcq only), `correct` (A–D for mcq, true/false for truefalse, the model answer for open), `points` (positive number), `explanation?`, `tags?` (comma-separated). The app parses the file on the phone, validates every row (known type, required text, enough options, valid `correct`, points > 0), shows a per-row error report with the row number, and imports only after confirmation, in batches of about 400. Duplicate text is not auto-blocked (tags help avoid mixes). Images cannot travel in a spreadsheet: they are attached per question in the app after import. Individual add/edit stays available. Bulk import is part of Sprint 4.
- **Content plan:** the teacher enters the first real course during Sprints 4–6, with the assistant helping. Pilot content target: 1 course, 2–4 lessons, 30–60 questions.
- **Support flow:** student → teacher → developer through one agreed channel (for example a WhatsApp/Telegram group). The teacher handles device resets, deadline extensions, suspension and **Delete student data**; the developer handles bugs and removing the Auth account.
- **Student FAQ:** how to register and verify the email, redeem a code, reset a forgotten password, what "Pending review" means, what happens when the internet drops, and that leaving an exam submits it.
- **Training:** one session plus a short written guide for the teacher and assistant before the pilot (codes, publishing homework and exams, Grade exam, review queue, reset tools).

---

## 15. Release and Pilot

Status: proposed defaults kept for later confirmation (B5 deferred). The flow below is how a build reaches the pilot once the defaults are confirmed.

| Topic | Proposed default |
|---|---|
| Play Console | A Play developer account is set up before Sprint 8. Pilot runs on the **internal testing** track (up to 100 testers by opt-in link, no review wait). A public production release needs 12 testers for 14 days first on new personal accounts; not needed for the pilot |
| Signing and distribution | Play App Signing; every pilot build is installed from Play internal testing only. Debug or sideloaded builds derive a different `deviceId` and look like a new phone. The upload keystore is backed up outside the repo |
| Crash reporting | Firebase Crashlytics in both apps, no personal data; a few anonymous usage events (lesson opened, exam started, exam submitted) |
| Pilot size | 20–50 students, the teacher and one assistant (a subset of the 500–1,000 target) |
| Pilot success criteria | ≥ 90% of pilot students finish an exam without help; the teacher runs a course + homework + exam + grading for two weeks without the developer; crash-free sessions ≥ 99%; at most one support request per two students |
| Feedback loop | 15-minute weekly call with the teacher during the pilot; a 5-question student survey after the first exam |
| Store readiness | Privacy policy URL (GitHub Pages is enough), Arabic + English listing, Play data-safety form, content rating questionnaire, app icon, screenshots |
| Time buffer | The 13-week roadmap has no slack. Plan 15–16 weeks including the pilot, or cut revision mode, grades charts, PDF export and question-bank images from the pilot |

Decisions still open before Sprint 0: app names and package IDs (B1.2). Firestore region is decided: Middle East.

### How a release reaches the pilot (flow)

1. **One-time setup (Sprint 0–1):** create the Play Console account (one-time fee), create both apps with their final package IDs, register the Android apps in Firebase, enable Play App Signing when the first build is uploaded. The upload keystore is generated once and backed up outside the repo.
2. **Rules and config:** deploy Firestore/Storage rules and indexes from CI (`firebase deploy --only firestore:rules,firestore:indexes,storage:rules`); set Remote Config (at minimum `min_app_version`); dev and prod Firebase projects created in the Middle East region.
3. **Build:** `flutter build appbundle --release` signed with the upload key; every release bumps `versionCode`/`versionName`. App Check (Play Integrity) and Crashlytics are on; no debug tokens.
4. **Upload:** Play Console → Internal testing → create release → upload the AAB → add release notes → roll out. Internal testing does not wait for a full production review.
5. **Invite:** add the teacher's Google account and the student testers (up to 100 per internal test) to the internal-testing email list; Play gives an opt-in URL. The teacher sends the link to the class. Testers open the link, accept, and install from Play.
6. **Updates:** publish a new AAB to internal testing; testers update from Play (or are prompted to). Because every install is Play-signed with the same key, the `ANDROID_ID`-derived `deviceId` and Play Integrity stay valid across updates. Sideloaded or debug APKs must not be used — a different signing key makes the device look like a new phone.
7. **Forcing an update:** raise `min_app_version` in Remote Config; old builds show the blocking "Update required" screen with the Play link.
8. **After the pilot:** going beyond 100 testers needs a closed/open testing track or production; new personal Play accounts must run 12 testers for 14 days before a production release. Decide that at the end of the pilot.

### Release checklist (ordered)

1. Package IDs and app names final; Firebase apps registered for both.
2. Keystore generated and backed up; Play App Signing enabled.
3. Privacy policy published and linked in both apps.
4. Default language on first launch follows the device; switchable in Settings (Arabic default for the pilot).
5. Release build: App Check (Play Integrity), Crashlytics, no debug tokens.
6. Both apps uploaded to internal testing; the teacher's device and 2–3 student devices verified.
7. Daily backup export running and one restore drill passed and recorded in `docs/runbook.md`.
8. Rules tests green on the release rules.
9. Teacher training session done, runbook and FAQ handed over.
10. Remote Config `min_app_version` set; rules tested against the exact pilot build.
11. Pilot cohort invited with the opt-in link.

---

## 16. Project Structure

```
repo/
  apps/
    student/
      lib/main.dart
      lib/features/<feature>/presentation/    screens, controllers, widgets
    teacher/
      lib/main.dart
      lib/features/<feature>/presentation/
  packages/
    shared/
      lib/core/        result, errors, server_time, di, theme, l10n, router helpers
      lib/features/<feature>/
        domain/        entities, repository interfaces, services, pure logic (grading, deadlines)
        data/          firebase_*_ds, mappers, (http_*_ds stub later)
  firestore.rules
  firestore.indexes.json
  storage.rules
  rules_tests/         (emulator tests)
  docs/api_contract.md (section 7 with request/response JSON per operation)
  docs/runbook.md      incident runbook, backup/restore steps, project setup notes
```

- Both apps depend on `packages/shared` and point at the same Firebase project.
- UI never imports Firebase; only `shared/data` does.
- DI example: `unlockRepository = useFirebase ? FirebaseUnlockRepository() : HttpUnlockRepository()`.
- `main_student.dart` / `main_teacher.dart` from the earlier draft are replaced by the two apps.

---

## 17. Roadmap (about 13 weeks)

| Sprint | Weeks | Deliverables |
|---|---|---|
| 0 | 1 | Finalize rules, wireframes, Firebase dev/prod, two-app workspace with shared package, CI, theme/i18n skeleton, rules-test harness |
| 1 | 2-3 | Auth (email/password + Google), forgot password, email verification, staff roles and staff requests (live activation), device lock, single-class visibility, courses/lessons CRUD, student course list, onboarding states |
| 2 | 4-5 | Video upload from the teacher's phone (progress, pause/resume, retry, status), `lessonVideos` gating, player with speed control, moving watermark, progress and resume, replace video, attachments + Storage rules |
| 3 | 6 | Codes (one lesson per code, no expiry): generate, export, redeem, revoke. My Videos screen |
| 4 | 7-8 | Question bank with CSV/Excel import + validation and images, homework builder with custom per-question points and publish, unlimited attempts with resubmission, instant objective results, per-question review (resumable, Finish review), history and grades |
| 5 | 9 | Revision mode (instant per-question feedback), in-app notifications with automatic triggers and chunked fan-out, announcements, onboarding/admin flows, force-update via Remote Config |
| 6 | 10-11 | Exams: builder with custom points, shuffle, rules-enforced timer, autosave, leaving/relaunch submit sequence, chunked **Grade exam** with immediate objective results, per-question open-answer review after |
| 7 | 12 | Grades overview, results and code-sheet exports, remaining admin tools (delete student data), audit log |
| 8 | 13 | Hardening: full rules tests, exam load test, Arabic QA, pilot with 20-50 students |

Rules and Storage tests for each feature are written in the sprint that builds the feature, not only in Sprint 8.

---

## 18. Testing

- **Rules tests (most important):** every allowed and denied case from section 6, for Firestore and Storage. Examples: redeeming a used code, reading `lessonVideos` or an attachment while locked / suspended / course unpublished, reading a video whose status is not `ready` (denied), writing answers after the deadline, starting an exam twice, writing scores as a student, reading `examKeys` as a student, an assistant grading an exam (allowed) versus adding staff (denied), editing a question of a published exam, adding `answer` to a graded question, suspended student access, an unverified email/password student reading content (denied), resubmitting a homework before `dueAt` (allowed, manual grade cleared) and after `dueAt` (denied), reading own `staffRequests`/`staff` doc but not listing them, unpublishing an exam/homework that already has a submission (denied).
- **Unit tests:** grading with custom points, final score from reviews (sum of per-question scores, Finish review enabled only when every open question is reviewed, recalculate idempotent), deadline derivation (exam deadline fixed, no extension), code normalization/hash, completion rule (including 2× speed), video status mapping and replace/promote logic, results-visible-on-grade logic, chunked grading and fan-out, homework resubmission reset (clears reviews and manual score), question-import validation, CSV export encoding (BOM, Arabic), notification triggers.
- **Widget/integration:** onboarding, unlock, homework with immediate result and resubmission, revision feedback (correct / wrong + correct answer), exam flow with a fake clock and a backgrounding test that checks the six submit steps (input locked, debounce cancelled, flush acknowledged, submitted, confirmed state shown), Review queue (save per-question score + comment, leave and resume, Finish review calculates the final score), teacher **Grade exam** making results appear, video upload with progress/status and replace promotion, Home/My Videos query strategy against the Firestore emulator, force-update screen.
- **Load test:** up to 1,000 simulated students starting an exam and autosaving (start with 300, then scale to the 500–1,000 target cohort); a 1,000-student exam grading run to prove the chunking and resume.
- **Manual checklist:** switch apps mid-exam (exam submits and shows the confirmed state), leave the exam in airplane mode (shows "Not submitted — no internet", nothing submitted, retries), force-kill mid-exam then reopen (submits immediately, cannot continue), force-kill and never reopen (treated as submitted at the deadline), start a review, kill the teacher app, reopen and resume (saved per-question reviews remain), airplane mode (clear "no internet" state, nothing queued), change device clock, two devices, wrong code many times, RTL on small screens, Arabic CSV opens correctly in Excel, upload a long video from a real phone, interrupt the network mid-upload and resume, replace a video while a student is watching (old keeps playing until the new one is ready), watermark moves, speed buttons.

---

## 19. Cost and Environments

Use the Blaze plan with budget alerts (alerts do not cap spending). The free Spark limits (about 50k reads and 20k writes per day) will not survive an exam day. Blaze does not require Functions.

Rules `get()`/`exists()` calls count as reads, so keep rule lookups few and cache lists in the app. Rough exam load: 1,000 students with debounced autosave is on the order of a few hundred thousand writes per exam. At US Blaze prices such an exam stays in the low tens of dollars at most.

Projects: dev and prod. CI runs lint, tests, and rules tests, then deploys rules and indexes. Schedule a daily Firestore export backup (external scheduler, since there are no Functions).

---

## 20. Risks

| Risk | Mitigation |
|---|---|
| Rules mistakes (they are the backend) | Emulator tests as a release gate, rules review before launch |
| Video piracy | Gated IDs, watermark, FLAG_SECURE, device lock; signed URLs later |
| Large phone upload fails on a weak or dropped connection | Pause/resume, automatic retry and a visible status; resumable upload checked in the Sprint 0 spike |
| A video stays `processing` if the teacher closes the app | Students never see a non-ready video; the teacher app refreshes the status from Bunny on next open |
| Attachment links shared | Gated Storage rules now; signed URLs later |
| Code leaks | Single-use, high-entropy, revoke, App Check |
| Score tampering | Exams graded only by the teacher app; homework "Recalculate" |
| Review interrupted (app closed, connection lost) | Each open question is saved as its own review entry; the queue shows n/total and resumes; Finish review is safe to re-run |
| Unlimited homework attempts with visible answer keys | Re-submitting to improve the score | Accepted: homework is practice; exams stay one attempt |
| Auto-submit on app switch / relaunch is client-enforced | A modified app or cleared app data bypasses the local marker; never reopening leaves the exam open to the deadline | Saved answers still count; backend exam mode later |
| Exam day load | Debounced autosave, load test, chunked grading |
| Firestore cost growth | Pagination, denormalization |
| Staff accounts are root: a compromised or careless staff device can read keys and change or delete anything | Staff are trusted; 2FA on the owner/project Google account; daily export backup; incident runbook |
| Accidental deletion by staff | Daily export + one restore drill before the pilot; published content is not hard-deletable |
| Single developer (bus factor) | Runbook and setup notes kept in the repo; project account with a backup admin |
| Scope creep | Freeze backlog until the pilot is done |

---

## 21. Migration to a Real Backend (done per feature)

1. Implement the endpoint with the contract from section 7.
2. Add `HttpXRepository` and switch DI for that feature.
3. Order by security value: `redeemCode`, `getPlayback` / `getAttachmentUrl` (signed URLs), `submitHomework` and grading, `saveProgress`, exam start/submit/grade, push notifications.
4. Backend verifies Firebase ID tokens first, so auth migrates last.
5. Tighten the rules afterwards (clients lose direct write access to unlocks, scores, and progress).

Optional later: Firestore to PostgreSQL export, then cutover.

---

## 22. Definition of Done (per feature)

Works in Arabic and English with RTL verified; rules tests (Firestore and Storage where relevant) pass; loading, empty, error and "no internet" states handled; operation goes through a Service (never UI to Firebase); audit log for staff actions; tested on a low-end Android device.

---

## 23. Next Steps

All confirmed decisions and assumptions are in section 11 (Decisions and Assumptions Log).

1. Write `firestore.rules`, `storage.rules` and the emulator tests for Sprints 1-3 against the data model in section 5.
2. Write the shared repository interfaces and `docs/api_contract.md` for the key operations in section 7.
3. Later: confirm or adjust the proposed defaults in section 15 (Release & Pilot); decide app names and package IDs.
4. Start the Sprint 0 spikes: batch-write rule access limits, Bunny upload from a real phone, backup export and one restore drill.

# Teacher Platform — API Contract (Future Backend)

Every operation below is currently a Service method in `packages/shared` backed by Firestore/Storage/Bunny Stream rules and data sources. When migrating to a backend per feature, implement the HTTP endpoint and switch the repository provider from `Firebase*Repository` to `Http*Repository`.

## Standard Error Codes

| Code | HTTP | Meaning |
|---|---|---|
| `UNAUTHENTICATED` | 401 | Missing or expired auth token |
| `FORBIDDEN` | 403 | Role, suspension, or email verification denied |
| `DEVICE_MISMATCH` | 403 | Student signed in on a different device |
| `NOT_FOUND` | 404 | Target document/code/lesson does not exist |
| `CONFLICT` | 409 | Duplicate attempt, already used code, or immutable content |
| `VALIDATION` | 400 | Invalid input or row validation failures |
| `RATE_LIMITED` | 429 | Too many requests |
| `EXAM_CLOSED` | 423 | Exam window closed or derived deadline passed |

---

## Operations

### `registerDevice` — `POST /devices`
- Request: `{ "deviceId": "sha256-ssaid" }`
- Response: `{ "deviceId": "sha256-ssaid", "deviceSetAt": "iso8601" }`

### `createStaffRequest` — `POST /staff/requests`
- Request: `{ "name": "string", "email": "string" }`
- Response: `{ "uid": "string", "status": "pending", "createdAt": "iso8601" }`

### `approveAssistant` — `POST /staff/requests/:uid/approve`
- Request: `{ "name": "string" }`
- Response: `{ "uid": "string", "role": "assistant", "isActive": true }`

### `generateCodes` — `POST /codes/batches`
- Request: `{ "lessonId": "string", "count": 50, "note": "optional" }`
- Response: `{ "batchId": "string", "codes": ["ABCD1234EFGH"] }` (plain codes returned once only)

### `revokeCodeBatch` — `POST /codes/batches/:id/revoke`
- Request: `{}`
- Response: `{ "batchId": "string", "revokedCount": 42 }`

### `redeemCode` — `POST /unlocks/redeem`
- Request: `{ "code": "ABCD-1234-EFGH", "lessonId": "string" }`
- Response: `{ "lessonId": "string", "codeId": "sha256", "unlockedAt": "iso8601" }`

### `grantUnlock` / `revokeUnlock` — `POST` / `DELETE /unlocks/:id`
- Grant Request: `{ "studentId": "string", "lessonId": "string" }`
- Response: `{ "studentId": "string", "lessonId": "string", "source": "grant" }`

### `getPlayback` — `GET /lessons/:id/playback`
- Response: `{ "provider": "bunny", "libraryId": "string", "videoId": "string", "hlsUrl": "string", "thumbnailUrl": "string", "durationSec": 3600, "status": "ready" }`

### `uploadVideo` / `replaceVideo` — `POST /lessons/:id/video`
- Request: `{ "filePath": "string", "fileName": "string", "isReplacement": false }`
- Response: `{ "lessonId": "string", "videoId": "string", "status": "uploading|processing|ready|failed" }`

### `getAttachmentUrl` — `GET /lessons/:id/attachments/:attachmentId`
- Response: `{ "url": "string", "expiresAt": null }`

### `saveProgress` — `PUT /progress/:lessonId`
- Request: `{ "lastPosition": 120, "watchedSeconds": 300, "completed": false, "viewCount": 1 }`
- Response: `{ "lessonId": "string", "completed": false, "updatedAt": "iso8601" }`

### `publishHomework` — `POST /homeworks/:id/publish`
- Request: `{ "homeworkId": "string" }`
- Response: `{ "homeworkId": "string", "status": "published", "totalPoints": 20 }`

### `submitHomework` — `POST /homeworks/:id/submit`
- Request: `{ "homeworkId": "string", "answers": { "q1": "optA", "q2": true, "q3": "text" } }`
- Response: `{ "submissionId": "hw_uid", "status": "submitted|needsReview", "autoScore": 10.0, "submittedAt": "iso8601" }`

### `recalcHomeworkScores` — `POST /homeworks/:id/recalculate`
- Request: `{ "homeworkId": "string" }`
- Response: `{ "processed": 120 }`

### `saveAnswerReview` — `PATCH /submissions/:id/reviews/:qId`
- Request: `{ "score": 4.5, "comment": "optional" }`
- Response: `{ "qId": "string", "score": 4.5, "reviewedAt": "iso8601" }`

### `finishReview` — `POST /submissions/:id/review/complete`
- Request: `{ "submissionId": "string" }`
- Response: `{ "submissionId": "string", "manualScore": 8.0, "finalScore": 18.0, "status": "graded" }`

### `publishExam` — `POST /exams/:id/publish`
- Request: `{ "examId": "string" }`
- Response: `{ "examId": "string", "status": "published", "totalPoints": 50 }`

### `startExam` — `POST /exams/:id/start`
- Request: `{ "examId": "string" }`
- Response: `{ "submissionId": "exam_uid", "startedAt": "iso8601", "deadlineAt": "iso8601" }`

### `saveExamAnswers` — `PUT /submissions/:id/answers`
- Request: `{ "answers": { "q1": "optB" } }`
- Response: `{ "savedAt": "iso8601" }`

### `submitExam` — `POST /submissions/:id/submit`
- Request: `{ "answers": { "q1": "optB" } }`
- Response: `{ "submissionId": "exam_uid", "status": "submitted", "submittedAt": "iso8601" }`

### `gradeExam` — `POST /exams/:id/grade`
- Request: `{ "examId": "string" }`
- Response: `{ "examId": "string", "gradedCount": 500, "status": "graded" }`

### `extendDeadline` — `POST /admin/deadlines`
- Request: `{ "studentId": "string", "homeworkId": "string", "dueAt": "iso8601" }`
- Response: `{ "studentId": "string", "homeworkId": "string", "dueAt": "iso8601" }`

### `resetDevice` — `POST /admin/students/:uid/reset-device`
- Request: `{}`
- Response: `{ "studentId": "string", "deviceId": null }`

### `resetExamAttempt` — `POST /admin/exams/:id/submissions/:uid/reset`
- Request: `{}`
- Response: `{ "examId": "string", "studentId": "string", "deleted": true }`

### `deleteStudentData` — `DELETE /admin/students/:uid`
- Request: `{}`
- Response: `{ "studentId": "string", "deletedDocs": 48, "note": "Delete Auth account in Firebase console." }`

### `postAnnouncement` — `POST /announcements`
- Request: `{ "title": "string", "body": "string", "notifyStudents": true }`
- Response: `{ "announcementId": "string", "createdAt": "iso8601" }`

### `markNotificationRead` — `PATCH /notifications/:id`
- Request: `{ "read": true }`
- Response: `{ "notificationId": "string", "read": true }`


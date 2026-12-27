# Teacher Platform — Operations Runbook

## 1. Firebase Project Setup (Dev & Prod)
- Dedicated Google account with 2FA enabled; owner + one backup admin.
- Region: Middle East (`me-central1` Doha or `me-central2` Dammam) — permanent.
- Enable **Blaze** billing with budget alerts.
- Enable Authentication providers: **Email/Password** and **Google**.
- Enable **App Check (Play Integrity)** for Firestore and Storage (debug tokens in dev).
- Enable **Remote Config** with key `min_app_version` (e.g. `1.0.0`).
- Deploy rules and indexes:
  ```bash
  firebase deploy --only firestore:rules,firestore:indexes,storage:rules
  ```
- Generate platform config for both apps:
  ```bash
  flutterfire configure
  ```

## 2. First Teacher Bootstrap
1. Teacher installs `apps/teacher` and signs in once with Google or Email/Password.
2. In Firebase Console -> Firestore -> create `staff/{uid}`:
   ```json
   {
     "role": "teacher",
     "name": "Teacher Name",
     "isActive": true,
     "createdAt": "<server timestamp>",
     "createdBy": "console-bootstrap"
   }
   ```
3. Future assistants sign in on the teacher app, submit `staffRequests/{uid}`, and are approved from **Assistants**.

## 3. Bunny Stream Setup (One-time)
1. Create a Bunny account with 2FA on the dedicated Google email.
2. Open **Stream -> Add Video Library** (nearest region, e.g. Europe).
3. Record the numeric `libraryId` (stored in app config) and copy the **Library API Key**.
4. Keep Token Authentication **off** for the MVP.
5. In the teacher app -> **Settings**, enter the Library API Key once (stored in Android keystore only, cleared on sign-out).
6. Key endpoints used by `BunnyStreamDatasource`:
   - Create video: `POST https://video.bunnycdn.com/library/{libraryId}/videos`
   - Upload binary: `PUT https://video.bunnycdn.com/library/{libraryId}/videos/{videoId}`
   - Poll status: `GET https://video.bunnycdn.com/library/{libraryId}/videos/{videoId}`
   - Delete old video: `DELETE https://video.bunnycdn.com/library/{libraryId}/videos/{videoId}`
   - Header: `AccessKey: <libraryApiKey>`
   - HLS URL: `https://{cdnHostname}/{videoId}/playlist.m3u8`

## 4. Backups & Restore Drill
- Daily Firestore export to a Cloud Storage bucket (30-day lifecycle), triggered by GitHub Actions service account.
- Scope: Firestore only (Storage files and Bunny videos rely on teacher originals; Auth accounts are not exported).
- Run one restore drill into dev before pilot and record the date and outcome here.

## 5. Incident Procedures
- **Lost or stolen staff phone:** Set `staff/{uid}.isActive = false` (or delete `staff/{uid}`) in Firebase Console; reset account password.
- **Compromised teacher account:** Reset password, disable in Auth Console if needed, review `auditLogs`, rotate staff documents.
- **Bunny API key leaked:** Rotate the Library API Key in Bunny Dashboard, re-enter in teacher app Settings, sign out all other staff devices.
- **Accidental deletion:** Restore latest Firestore daily export into a temporary project/database and recover missing documents.
- **Student data deletion request:** Teacher taps **Delete student data** in the teacher app (deletes Firestore docs in chunks of 400 and logs audit entry). Developer then deletes the student's **Firebase Auth** account in the Firebase Console.
- **Breaking rules change:** Release updated app build -> raise Remote Config `min_app_version` -> deploy new rules.


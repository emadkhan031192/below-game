# BELOW — Android

A mysterious silhouette escape game: 15 stages, no dialogue, one boy with a
red scarf. The game itself is a single self-contained HTML file
(`assets/game.html`); this Flutter project wraps it in a fullscreen,
landscape WebView for the Play Store.

- **Package:** `com.afzaleservices.below`
- **App name:** BELOW
- **Version:** 1.0.0+1 (in `pubspec.yaml` — bump there for every release)
- **minSdk 24 · targetSdk 36 · compileSdk 36**
- **Pinned tooling:** Flutter 3.38.0 (stable) · Dart ^3.10.0 · Java 17 ·
  AGP 8.11.1 · Kotlin 2.2.20 · Gradle 8.14 · `webview_flutter` 4.13.1
- Back button: first press pauses the game (sends Escape), second quick
  press asks before exiting. Screen stays on while playing.
- Progress is saved on-device only (WebView localStorage). No accounts, no
  analytics, no ads. Optional multiplayer is peer-to-peer between the two
  players' devices — there is no server. See `privacy-policy.html`.

## Updating the game

Replace `assets/game.html` with the new single-file build, bump `version:`
in `pubspec.yaml` (e.g. `1.0.1+2` — the `+N` build number must increase for
every Play upload), commit, and push. CI builds the rest.

## Building

### Option A — GitHub Actions (recommended, no local setup)

Every push (and manual runs from the Actions tab) runs
`.github/workflows/android.yml`, which builds and uploads two artifacts:

- `below-apk` — `app-release.apk`, for installing/testing on a phone.
- `below-aab` — `app-release.aab`, the file you upload to Play Console.

Download them from the finished workflow run's **Artifacts** section.

> ⚠️ Until the signing secrets below are added, CI signs with the **debug
> key**. Those builds install and play fine for testing, but Play will
> reject them and they must never be distributed as the real release.

### Option B — Locally

Requires Flutter 3.38.0 and Java 17.

```bash
flutter pub get
flutter run                 # on a connected phone/emulator
flutter build apk --release
flutter build appbundle --release
```

## Release signing (do this once, carefully)

> 🔐 **Never commit the keystore or its passwords to git.** They are already
> in `.gitignore` (`*.jks`, `key.properties`). Keep a backup of the keystore
> file **and** its passwords in your password manager / private Drive —
> if you lose them, you can never update the app on Play under the same
> listing again.

### 1. Create the upload keystore (once)

Run on your own computer (needs Java's `keytool`):

```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 \
  -validity 10000 -alias upload
```

It asks for a keystore password, your name/organisation details, and a key
password. **Save both passwords in your password manager immediately.**

### 2. Add the GitHub secrets

In the GitHub repo: **Settings → Secrets and variables → Actions → New
repository secret**. Add these four:

| Secret name          | Value                                                        |
|----------------------|--------------------------------------------------------------|
| `KEYSTORE_BASE64`    | The keystore file encoded as base64 (see below)              |
| `KEYSTORE_PASSWORD`  | The keystore password you set in step 1                      |
| `KEY_ALIAS`          | `upload` (the alias from step 1)                             |
| `KEY_PASSWORD`       | The key password you set in step 1                           |

To get the base64 value:

- **Windows (PowerShell):**
  `[Convert]::ToBase64String([IO.File]::ReadAllBytes("upload-keystore.jks")) | Set-Clipboard`
  then paste into the secret.
- **macOS/Linux:** `base64 -w0 upload-keystore.jks` (macOS: `base64 -i upload-keystore.jks`)
  and copy the output.

From the next push on, CI decodes the keystore, writes
`android/key.properties`, and signs the APK/AAB with your real upload key.
The workflow log says *"Release signing configured from secrets."* — check
for that line before uploading anything to Play.

### 3. (Optional) Sign local release builds

Create `android/key.properties` (gitignored) with:

```properties
storePassword=<keystore password>
keyPassword=<key password>
keyAlias=upload
storeFile=../upload-keystore.jks
```

and put `upload-keystore.jks` in the `android/` folder. Without this file,
local release builds also fall back to debug signing.

## Publishing on Google Play

1. **Play Console → Create app**: name `BELOW`, type *Game*, free.
   Package name is fixed by the AAB: `com.afzaleservices.below`.
2. **Store listing**: short/full description, the 512×512 icon from
   `play-store/icon-512.png`, a 1024×500 feature graphic, and phone
   screenshots (landscape, at least 2).
3. **Privacy policy URL**: host `privacy-policy.html` (e.g. GitHub Pages:
   repo *Settings → Pages → deploy from branch*, then use
   `https://<username>.github.io/<repo>/privacy-policy.html`). Replace the
   `[contact email to be added]` placeholder first.
4. **App content** declarations:
   - Data safety: *no data collected, no data shared* (progress is
     on-device only; multiplayer is direct peer-to-peer with no server).
   - Ads: *No ads*. Target audience / content rating questionnaire: answer
     for a silhouette escape game (mild, non-graphic peril; no dialogue).
   - Government apps / financial features etc.: *No*.
5. **Testing first**: upload the signed AAB to a *Closed testing* track,
   add tester emails, and install it on a real phone. Check: landscape
   fullscreen, back-button pause/exit, progress survives closing the app,
   sound, and (if used) two-player mode.
   Note: new personal developer accounts must run closed testing with at
   least 12 testers opted in for 14 continuous days before production
   access can be requested.
6. **Production**: once testing passes and production access is granted,
   promote the same AAB (or upload a fresh one with a higher `+N` build
   number) to the Production track and submit for review.
7. **Every update after that**: bump `version:` in `pubspec.yaml`, push,
   download the new signed AAB from CI, upload it as a new release.

## Project layout

```
lib/main.dart                  Flutter shell (WebView, back button, fullscreen)
assets/game.html               The whole game, one file
android/                       Android project (manifest, signing, icons)
play-store/icon-512.png        Play Store icon (512×512)
privacy-policy.html            Host this and link it in Play Console
.github/workflows/android.yml  CI: builds APK + AAB on every push
```

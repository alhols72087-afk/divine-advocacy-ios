# Google Play Console — Publishing Guide

Step-by-step checklist to publish Divine Advocacy from this repository to Google Play.

---

## Prerequisites

| Requirement | Details |
|-------------|---------|
| Google Play Developer account | $25 one-time registration at [play.google.com/console](https://play.google.com/console) |
| Android Studio (optional) | For local testing; CI handles production builds |
| JDK 17 | Required for local Gradle builds |
| `keytool` | Ships with JDK — used to generate the signing keystore |

---

## Step 1 — Generate a release keystore

Run once. Keep the `.jks` file and passwords in a password manager — **losing them means you can never update your app**.

```bash
keytool -genkey -v \
  -keystore divine-advocacy-release.jks \
  -alias divine-advocacy \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000
```

You will be prompted for:
- First/Last name, organisation, city, country
- Keystore password (save this as `STORE_PASSWORD`)
- Key password (save this as `KEY_PASSWORD`)

---

## Step 2 — Configure local signing (for local AAB builds)

```bash
cp keystore.properties.template keystore.properties
```

Edit `keystore.properties`:
```properties
storeFile=../divine-advocacy-release.jks   # path relative to android/app/
storePassword=YOUR_STORE_PASSWORD
keyAlias=divine-advocacy
keyPassword=YOUR_KEY_PASSWORD
```

Build a signed release AAB locally:
```bash
cd android
./gradlew bundleRelease
# Output: android/app/build/outputs/bundle/release/app-release.aab
```

---

## Step 3 — Add GitHub Secrets for CI/CD

In your GitHub repository: **Settings → Secrets and variables → Actions → New repository secret**

| Secret name | Value |
|-------------|-------|
| `KEYSTORE_BASE64` | `base64 -i divine-advocacy-release.jks` (paste full output) |
| `STORE_PASSWORD` | Keystore password |
| `KEY_ALIAS` | `divine-advocacy` |
| `KEY_PASSWORD` | Key password |
| `PLAY_SERVICE_ACCOUNT` | JSON key from Step 5 below |

**Encode the keystore:**
```bash
# macOS
base64 -i divine-advocacy-release.jks | pbcopy

# Linux
base64 divine-advocacy-release.jks | xclip -selection clipboard
```

---

## Step 4 — Create the app in Google Play Console

1. Go to [play.google.com/console](https://play.google.com/console)
2. Click **Create app**
3. Fill in:
   - App name: **Divine Advocacy**
   - Default language: **English (United States)**
   - App or game: **App**
   - Free or paid: **Free**
4. Accept the Declarations and click **Create app**

---

## Step 5 — Create a service account for CI/CD

This allows GitHub Actions to upload AABs automatically.

1. In Play Console → **Setup → API access**
2. Click **Link to a Google Cloud project** (or create one)
3. In Google Cloud Console → **IAM & Admin → Service accounts → Create service account**
   - Name: `github-actions-play-upload`
   - Role: **Service Account User**
4. Create a JSON key for the service account → download it
5. In Play Console → **Users and permissions → Invite new users**
   - Paste the service account email
   - Grant: **Release manager** (or **Release to production, exclude devices, and use app signing by Google Play**)
6. Paste the JSON file contents as the `PLAY_SERVICE_ACCOUNT` GitHub Secret

---

## Step 6 — Complete the store listing

In Play Console → **Store presence → Main store listing**:

Use the pre-filled content from `store-listing/`:

| Field | Source file |
|-------|-------------|
| Short description | `store-listing/short-description.txt` |
| Full description | `store-listing/full-description.txt` |
| Graphic assets | See `store-listing/store-listing-metadata.md` |

**Graphics you need to create:**
- 512 × 512 px PNG app icon (navy blue + gold scales)
- 1024 × 500 px feature graphic
- At least 2 phone screenshots (1080 × 1920 px recommended)

---

## Step 7 — Complete policy declarations

In Play Console → **Policy → App content**, complete:

- [ ] **Privacy policy** — host `store-listing/privacy-policy.md` on your website and paste the URL
- [ ] **Content rating** — complete IARC questionnaire (select: no violence, no sexual content, target 18+)
- [ ] **Target audience** — 18+ (legal professionals)
- [ ] **Data safety** — declare email (collected, not shared), case notes (stored locally only)
- [ ] **Ads** — no ads

---

## Step 8 — Upload the first AAB manually

For the very first release, Play Console requires a manual upload:

1. In Play Console → **Testing → Internal testing → Create new release**
2. Enable **Google Play App Signing** (recommended) — Google manages your upload key going forward
3. Upload `android/app/build/outputs/bundle/release/app-release.aab`
4. Add release notes → **Save and publish**
5. Add yourself as an internal tester under **Testers**

---

## Step 9 — Automate future releases via CI

After the first manual upload succeeds:

**Tag a release** to trigger the GitHub Actions workflow automatically:

```bash
git tag v1.0.0
git push origin v1.0.0
```

The `android-release.yml` workflow will:
1. Build a signed AAB with auto-incrementing `versionCode`
2. Upload to Play Store **Internal** track
3. Create a GitHub Release with the AAB attached

**Promote to production** in Play Console → Testing → Internal testing → Promote release → Production.

---

## Step 10 — Promote to production

Once internal testing passes:

1. Play Console → **Production → Create new release**
2. Select the previously tested AAB
3. Add rollout percentage (start at 10–20%)
4. **Submit for review** — Google review typically takes 1–3 days for new apps

---

## Version numbering

| Field | How it works |
|-------|--------------|
| `versionCode` | Auto-set by CI to `git rev-list --count HEAD` — always increases |
| `versionName` | Taken from the git tag (e.g. `v1.2.3` → `1.2.3`), or set manually in workflow_dispatch |

Play Store requires `versionCode` to strictly increase with each upload.

---

## Useful commands

```bash
# Build a local debug APK
cd android && ./gradlew assembleDebug

# Build a local release AAB (requires keystore.properties)
cd android && ./gradlew bundleRelease

# Install debug APK on a connected device
cd android && ./gradlew installDebug

# Run lint
cd android && ./gradlew lint

# Check all Gradle dependencies
cd android && ./gradlew app:dependencies
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `SigningConfig` not found | Check `keystore.properties` path — must be relative to `android/app/` |
| `versionCode` not increasing | CI uses git commit count; ensure you haven't rebased/squashed |
| AAB rejected by Play Console | Ensure `minSdk ≥ target device`, check content rating is complete |
| Service account 403 error | Confirm service account has Release Manager role in Play Console |
| `KEYSTORE_BASE64` decode error | Re-run `base64` command; ensure no line breaks in the secret value |

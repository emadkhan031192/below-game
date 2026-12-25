# BELOW — Play Console Closed Testing → Production Checklist

For a **personal** Play developer account, Google requires closed testing
with **at least 12 testers opted in continuously for 14 days** before the
app can apply for production access. Plan for this from day one — it is
the long pole, not the upload.

## 0. Before Play Console
- [ ] Final signed **AAB** (Android App Bundle) built and tested on a real
      phone (install, play stage 1, save/continue, Two Boys, Ghost Race).
- [ ] Package name decided and final — it can never change after the first
      upload. Confirm it matches the Android project.
- [ ] Version code/name set (e.g. 1.0.0); each new upload needs a higher
      version code.
- [ ] Privacy policy page written and hosted (see step 6).
- [ ] Support contact email ready (see `listing.md` placeholder).

## 1. Signing / upload key
- [ ] Generate the **upload keystore** once; enrol in **Play App Signing**
      (Google holds the app signing key, you sign uploads with the upload
      key — this is the standard, recoverable setup).
- [ ] Save the keystore file AND its passwords in the password manager and
      in the private Play-essentials backup **in the same sitting** — a
      backup file without its password is useless.
- [ ] Never share the keystore/passwords publicly or commit them to a
      public repo.
- [ ] If the upload key is ever lost, it can be reset via Play Console
      support — but only because Play App Signing is on. Do not skip it.

## 2. Create the app in Play Console
- [ ] Play Console → Create app → name: **BELOW: Mysterious Escape**
      (matches `listing.md` title).
- [ ] Default language, type = **Game**, free (price can never go from
      free to paid later — free is final, which matches the plan).
- [ ] Declarations: developer programme policies + US export laws — accept
      truthfully.

## 3. Store listing assets (this kit)
- [ ] App icon: `icon-512.png` (512×512) ✓ in kit
- [ ] Feature graphic: `feature-graphic.png` (1024×500) ✓ in kit
- [ ] Phone screenshots: `screenshots/` — 6 × 1920×1080 ✓ in kit
      ⚠️ **Honest note:** these screenshots are cropped from concept-art
      preview panels, not captured from the running game. They set the
      right mood, but Play policy requires screenshots to represent the
      actual app. **Before production submission, replace or confirm them
      with real gameplay captures** (same stages/framing is fine) — if a
      reviewer compares listing vs. app and they differ materially, that
      is a rejection risk. For closed testing they are acceptable as a
      starting point; do not forget this step.
- [ ] Title / short / full description from `listing.md` (paste exactly;
      check character counts in the form).
- [ ] Category: Games > Adventure; tags from `listing.md`.
- [ ] Contact email filled in (replace placeholder).
- [ ] Privacy policy URL filled in and opening publicly (step 6).

## 4. App content forms (required before any release)
- [ ] Privacy policy URL (step 6).
- [ ] App access: all functionality available without login → declare
      "no special access needed" (there is no account).
- [ ] Ads: **No ads** (current build).
- [ ] Content rating: complete IARC questionnaire using
      `content-rating.md` (expect Everyone 10+, Teen acceptable).
- [ ] Target audience: general/older audience — do **not** target children.
- [ ] Data safety: complete using `data-safety.md` (no data collected or
      shared; read the peer-to-peer note first).
- [ ] Government / financial / health declarations: not applicable — answer
      No where asked.

## 5. Closed testing track
- [ ] Testing → Closed testing → create track (e.g. "Closed Alpha").
- [ ] Upload the signed AAB; write short release notes.
- [ ] Add testers: an email list (Google accounts) or a Google Group.
      Recruit **more than 12** (aim 15–20) as buffer — people drop out,
      and the rule needs **12+ opted in continuously for 14 days**.
      Testers must be added in Play Console first, then opt in via the
      opt-in link, then install from Play.
- [ ] Roll out the closed release; wait for review (first review can take
      days — the 14-day clock runs on opted-in testers, so start early).
- [ ] Send testers the opt-in link + simple instructions; confirm each one
      actually opted in (Console shows the opted-in count).
- [ ] **Do not pause the track or remove testers** during the 14 days.
- [ ] Collect feedback (crashes, difficulty, controls, co-op code flow);
      fix and upload new builds to the same track as needed — updating the
      build does not reset tester opt-ins.
- [ ] Keep a simple log: date testers hit 12+, feedback received, fixes
      shipped. Google's production application asks about testing/feedback.

## 6. Privacy policy hosting (GitHub Pages)
- [ ] Write `privacy.html`: app name, developer (Afzal E Services), contact
      email, "no data collected/shared, no account, local save only",
      peer-to-peer co-op explanation, children's privacy line, date.
- [ ] Publish via GitHub Pages from a public repo (same pattern as other
      Afzal apps) and open the URL in a private/incognito window to prove
      it loads without login.
- [ ] Paste that exact URL into Play Console + `listing.md`.
- [ ] If the policy ever changes, update the page and the data-safety form
      together.

## 7. Apply for production
- [ ] After **14 continuous days with 12+ opted-in testers**, Play Console
      unlocks "Apply for production access".
- [ ] Answer the application honestly: who tested, what feedback came in,
      what was fixed, why the app is ready.
- [ ] Before applying, final checks:
  - [ ] Real gameplay screenshots in the listing (step 3 warning).
  - [ ] Listing text, rating, data safety and privacy policy all agree.
  - [ ] Production AAB is the tested build (promote the closed-track
        release or upload the final one).
  - [ ] Countries/regions selected for production.
- [ ] Submit production release; expect a further review period.
- [ ] After approval: keep testers thanked, monitor reviews/crashes in
      Console, and never change package name or signing setup.

## Common rejection traps for this app
- Placeholder/dead privacy URL or contact email.
- Screenshots that do not match the real game (concept art — fix above).
- Data-safety answers that contradict the build (SDKs, co-op networking).
- Targeting children in the audience form while content is dark/fear-based.
- Fewer than 12 testers staying opted in for the full 14 days.

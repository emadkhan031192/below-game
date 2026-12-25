# BELOW — Play Console Data Safety Form Answers

Position as designed: **the game collects no user data and shares no user
data.** Fill the form exactly as below, then re-verify against the final
release build (see "Verify before submitting").

## Form answers

1. **Does your app collect or share any of the required user data types?**
   → **No**
   (Selecting No means no data-type sections need completing. Play may still
   ask the security-practice questions below.)

2. **Is all of the user data collected by your app encrypted in transit?**
   → Not applicable / no data collected. If the form forces an answer,
     answer truthfully for the co-op connection (see peer-to-peer note).

3. **Do you provide a way for users to request that their data is deleted?**
   → Not applicable — no data is collected and there is no account. Local
     progress can be removed by the user at any time by clearing app storage
     or uninstalling.

## Why "No" is accurate for this design

- **No account / no sign-in:** no name, email, password or profile is created.
- **No analytics, ads or tracking SDKs** in the current build: no advertising
  ID, no device identifiers, no usage/diagnostic collection by the developer.
- **Local save only:** stage progress, secret scarves, theory-vote choices,
  settings and ghost recordings are stored on the player's own device.
  Nothing is uploaded to a developer server — there is no developer server.
- **Offline solo play:** the full solo game works with no connection.
- **Theory votes:** choices are kept on-device (any percentages shown are
  part of the game presentation, not collected from players). ⚠️ If votes
  are ever sent to a server, this form and the privacy policy MUST be
  updated before that build ships.

## Peer-to-peer (online co-op) note — read before submitting

Online co-op connects two players directly using a manually exchanged
invite/answer code; there is no developer-run server storing player data,
and no chat/voice/text is exchanged in-game.

However, any direct peer-to-peer connection technically exposes each
player's IP address to the other player's device (and a STUN service, if
one is used to establish the connection, sees IP addresses to do its job).
Google's data-safety definitions treat IP address as a data type, so:

- **Before submitting, confirm how the final build establishes co-op**
  (pure manual code exchange vs. a STUN/TURN service, and which one).
- If a third-party STUN/TURN service is used, consider declaring:
  *Device or other IDs / IP address — shared, for app functionality
  (establishing the co-op connection), not collected by the developer.*
  Declaring honestly is safer than a mismatch found in review.
- If it is purely device-to-device with no third party, "No data collected
  or shared" remains the intended answer — but keep this note on file as
  the reasoning.

## Verify before submitting (final build audit)

- [ ] No analytics/ads/crash-reporting SDK crept into the release build
      (check dependencies; even an unused SDK can trigger review questions).
- [ ] No network calls at app start / in solo mode.
- [ ] Permissions list matches the design (internet only if co-op needs it;
      no location, contacts, storage, microphone, camera).
- [ ] Privacy policy URL is live and says the same thing as this form.
- [ ] If anything above changed: update this file, the form, the privacy
      policy and `listing.md` together — never ship a mismatch.

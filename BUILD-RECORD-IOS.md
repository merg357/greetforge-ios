# GreetForge — iOS Twin Build Record

**Date:** 2026-12-18 · **Pattern:** Capacitor 7 + SPM, cloned from the
proven cardforge-ios twin (same lineage as the 45-app Play-port cohort).

- **Bundle ID:** com.mergifystudios.greetforge (parity with Play).
- **Web core:** byte-identical to the signed Android AAB asset
  (`www/index.html` and `ios/App/App/public/index.html` both equal the
  Play tree's `app-src/index.html` — verify with sha256 at read-back).
- **Plugin:** `GreetForgeBridgePlugin` — document-start user-script shim
  defining `AndroidBridge` (setSubScreen, openStore, getInstallInfo,
  openUrl), `ReviewBridge` → SKStoreReviewController (gated in the web
  core by the canonical fleet rule), `ForgeBridge` (savePng / sharePng /
  savePdf / printPng / savePdfExact / savePdfMulti via system share-save
  sheet, UIPrintInteractionController, UIGraphicsPDFRenderer — the
  half-fold and quarter-fold print PDFs ride on the exact/multi
  handlers). **NO purchase code anywhere** — $0.99 paid-upfront app.
- **Icons:** launch icon = the Play master (coral envelope, gold seal);
  Alt1 = cream envelope challenger; Alt2 = symbol on dark.
- **Listing pack:** `appstore/listing.md` (name/subtitle/keywords/price
  parity/Data Not Collected/staged status).
- **CI:** `.github/workflows/ios.yml` — compile-proof mode on push
  (unsigned archive, no secrets). **Run 50353468930 — completed /
  SUCCESS** (GitHub Actions API read-back 2026-12-18).
- **State:** BUILDING — queued behind the ASC declarations gate
  (ios-port-queue.md row 52). No ASC record, nothing submitted.

- **2026-12-18 update:** ORDER PRINTED CARDS hand-off added to the web core (→ 1strespondercards.com store home) and the app repriced FREE per Jim's pricing ruling; core re-synced byte-identical, new CI run follows this push.

- **CI after 2026-12-18 pricing-ruling resync:** run 50356739584 — **completed / SUCCESS** (GitHub Actions API read-back 2026-12-18).

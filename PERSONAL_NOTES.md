# Moonlight Personal (iOS/iPadOS) — personal fork

Based on upstream `moonlight-stream/moonlight-ios` master `adb8372` (2026-12-26), synced
2026-12-30: 50 commits on top of the original base `0f6c8043` (2026-12-15) — mostly security
hardening (HTTP response limits, serverinfo/IP validation, XML node types, no redirects/auth
challenges, redacted rikey), the discovery/pairing race fixes, the "new stable server identities"
migration (CryptoManager/DiscoveryManager, DataModel v1.11) and #748.
Submodule `moonlight-common-c` pin is upstream's `b926036` — it already contains our old
`bf0fe07` pin, the FEC packet-size fix (`632b66f`, #180/#181) and the stable-identity APIs.

Personal changes on branch `personal`:
- Bundle ID `com.qubex22.moonlight`, display name **Moonlight Personal**
  (so it coexists with the App Store Moonlight).
- Cherry-picked open PRs:
  - #748 Disable smart punctuation — **now merged upstream** (`08b8799`), commit dropped at sync
  - #738 Caps Lock + arrow keys in the keyboard toolbar, icon-size fix
    (conflict resolved against upstream's `UIButtonConfiguration` refactor)
- Personal: keyboard toolbar icon images are downscaled to the 18pt content area
  (`scaledToolbarImage`) — with `UIButtonConfiguration`, the 1x 90px assets were rendered at
  full size and clipped; the PR's constraints only fixed the pre-refactor custom buttons.
  Keyboard accessory rebuilt as one rounded panel (two centered UIStackView rows, no UIToolbar):
  main controls row + **F1–F12** keycap-style buttons (VK 0x70–0x7B, `createFunctionKeyButton:`).
- Controller fix: iOS 26+ SDK apps get UIPress arrow events from game controllers in addition to
  GameController input (SDL #14080), so D-pad/sticks were also sent as keyboard arrows. Ignore the
  `press.key == nil` arrow branch in `KeyboardSupport` when `[ControllerSupport getGamepadCount] > 0`
  (iOS only; tvOS keeps Siri Remote arrows). `getGamepadCount` now declared in ControllerSupport.h.
- Controller A-button fix: iPadOS 26 UIKit focus navigation activated the hidden KeyboardInputField
  (only UIKit control in the stream view) on select → on-screen keyboard popped up. `KeyboardInputField`
  now returns NO from `canBecomeFocused`; `KeyboardSupport` also consumes `UIPressTypeSelect` while a
  gamepad is connected.
- `.github/workflows/personal-ipa.yml`: builds an unsigned IPA on the GitHub-hosted
  `xcode-27` runner and attaches it to a GitHub release (`personal-<date>-<run>`).
  Push to `personal` or run the workflow manually from the Actions tab.

No code signing in CI; the IPA is signed for the device afterwards (SideStore / Sideloadly).

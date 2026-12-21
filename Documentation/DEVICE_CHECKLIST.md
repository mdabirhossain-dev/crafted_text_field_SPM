# Physical-device acceptance checklist

This checklist is intentionally separate from SDK compilation and simulator UI tests. Use a signed local Showcase build with synthetic input only. No production account, backend or genuine credential is necessary. Do not mark a hardware item as passed unless it was observed on the device.

## Setup and evidence

1. Apply the consolidation patch to the intended project and open `Examples/Showcase/Showcase.xcodeproj`.
2. Select the **Showcase** scheme and an authorized physical iPhone. Configure local development signing if Xcode requests it. Leave package deployment minimums unchanged.
3. Record the Xcode version, build revision, device model, OS version, Debug/Release configuration and date. Test both the smallest supported display available and a larger iPhone or iPad where possible.
4. Keep a short recording or written observation per scenario. Use only invented names, addresses, codes and passwords. Restore accessibility and display settings when finished. Do not include device identifiers or personal notifications in attachments.

## Accessibility and layout (A03, A04, A08, A10; C03, C05, C06, C07)

| Item | Procedure and expected result | Status |
| --- | --- | --- |
| VoiceOver | Turn on VoiceOver in Settings > Accessibility. In Studio, change Family and Variation, then enter and clear text. The label, editable value, semantic validation issue, clear/Undo actions and password visibility action must be reachable and announced meaningfully. One editor per field; decorative paths should not be focus stops. | Pending |
| Codes | Under Recipes or Studio, choose OTP and PIN. With VoiceOver, enter six synthetic digits, including a leading zero; confirm the single editor is discoverable, digit order remains logical and PIN/OTP history is not exposed. | Pending |
| Switch Control / Full Keyboard Access | Move between Studio fields, validation action and form controls using assistive navigation. All actions must be reachable without requiring an unannounced gesture. | Pending |
| Dynamic Type | Select the largest Accessibility text size in Settings > Accessibility > Display & Text Size > Larger Text. Check title wrapping, reading order, inline-to-above fallback, captions, buttons, errors and keyboard access on a narrow display. No clipping or overlapping value/title. | Pending |
| Contrast / transparency | Enable Increase Contrast and Reduce Transparency separately. In both Light and Dark mode, verify focus remains distinguishable and the message expresses invalidity without depending on color. Material styles should retain legible opaque fallback. | Pending |
| Localization and RTL | In Studio, switch English to Bangla to Arabic while the editor is focused. Use Right to left for Arabic. Enter an emoji family and native-language text. Confirm prompt/title and issue copy switch correctly, caret/draft survive, directional outlines mirror and OTP digit order remains sensible. | Pending |
| Native editing | Select and replace a middle range; paste grouped emoji; use Japanese marked-text composition, Bangla keyboard, dictation, hardware keyboard shortcuts and native Undo/Redo. Confirm accepted changes preserve suffix and caret without duplicate editing events. | Pending |
| Device layouts | On a smaller iPhone and iPad split view, examine all 16 style families in both appearances. Check normal, focused, invalid, filled-blurred, disabled and read-only states. Compare with Documentation/Snapshots rather than demanding pixel identity across OS font/rendering changes. | Pending |

## Motion, validation and haptics (A05, A06, A07, A09, A12; C03, C04, C08, C09)

| Item | Procedure and expected result | Status |
| --- | --- | --- |
| Moving label | In Motion > Fields, view Slide Up, Shrink Up, Floating and Floating Edge. Tap, type one character, remove the final character, clear, Undo and blur. Slide Up/Shrink Up follow content; Floating and Floating Edge also follow focus. Verify Floating Edge settles over the top border, remains there with text after blur, and returns inside after clearing and blurring. Test repeated rapid taps and replace operations. No duplicate prompt or lost first responder. | Pending |
| Paths and focus | Alternate focus rapidly between the trace, split trace, gradient trace, corner trace and underlines. Retarget from the currently animated value without jumps, stale segments or seam artifacts. Switch RTL and custom zero/nonzero radius in Studio. | Pending |
| Reduce Motion | Enable Settings > Accessibility > Motion > Reduce Motion. Repeat moving captions, line and trace transitions, expanding search, code wave and validation shake. The final state remains correct without travel or displacement; explicit .none produces the same snap behavior. | Pending |
| Error shake | Set Studio validation to manual, enter an invalid email and tap Validate. Expect one short shake only when motion is enabled. Submit the Form blank; only the first invalid field shakes/focuses. Ordinary typing and advisory messages must not shake. | Pending |
| Code wave | Enable Code success wave for OTP/PIN in Studio; complete a valid synthetic revision. Observe the stagger from cell to cell, then clear or change the value before the wave finishes. Obsolete animation must stop. A complete value with a failing rule is not treated as valid. | Pending |
| Haptics | Enable the feedback selection in Studio and supported system haptics on the real device. Try each available feedback policy, explicit failure, successful validation, code completion and repeated edits. Feel and record the expected pulse count; off emits none, repeated typing does not produce extra pulses, and a canceled revision does not emit stale feedback. Simulator cannot establish the tactile result. | Pending |
| Rail | Tap and blur Rail in light and dark modes; change radius, stroke and size, and test RTL. The accent grows while staying visibly clear of the vertical border and both corners. | Pending |
| Search and source export | Open Motion > Search, type Dh, select Dhaka, then cancel/collapse. In Styles search splitTrace and floatingOutline, transfer each to Studio, adjust title/radius and copy Swift. Paste to a scratch text file; confirm configuration follows the preview and the snippet excludes the editor's synthetic value. | Pending |
| Secret privacy | Use a synthetic password and code (never real credentials). Reveal password, background the app, return, clear and attempt Undo. It must conceal on return; protected inputs cannot be recovered by package clear history. Check local logs, generated code, event metadata, screenshots and clipboard for unintended copies of the marker. | Pending |

## Reference-phone performance and memory (A11, C10)

1. In Xcode, choose the Showcase scheme and Profile (Release optimization). Verify the exact device and OS. Open Recipes > 50-field performance lab.
2. Capture Instruments Time Profiler and Allocations; allow initial layout/keyboard warm-up. With one field focused, record **200 distinct accepted edits** while all 50 fields remain mounted. Use synthetic input and settle UI work between edits.
3. Measure component processing intervals from the beginning of a native edit callback to its synchronous binding/event completion. Do not mix AppKit host numbers, keyboard/automation delay, async server time or end-to-end rendering delay into that metric. If callback intervals cannot be isolated in Instruments, mark the reference-phone timing unmeasured rather than approximating it.
4. Sort the 200 durations and record the 190th (nearest-rank p95), median and maximum in milliseconds; target p95 < 4 ms. Verify one binding write and one edit event for every accepted edit.
5. Navigate into and out of the lab 20 times. Let deferred tasks/clear history expire; inspect Allocations/Memory Graph to confirm that removed forms, field controls and hosting views are released. Record retained counts and any unexpected growth.

| Model / OS | Revision / build | Median ms | p95 ms | Maximum ms | Accepted edits / events | Retained after 20 cycles | Result |
| --- | --- | ---: | ---: | ---: | --- | --- | --- |
| Physical iPhone | Release | — | — | — | — | — | Pending |

## Results

Add actual observations and linked evidence to `Documentation/VERIFICATION.md`. Record **passed**, **failed**, or **not performed** for each row. The Mac benchmark and simulator results are independent evidence, not substitutes for physical accessibility, tactile haptics or reference-phone timing.

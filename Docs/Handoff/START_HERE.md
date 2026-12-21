# Start here · CraftedTextField 2.0

**For one-file use** give `PROJECT_REQUIREMENTS.md` to Claude or Codex. It contains the product scope, API, Swift manifest, all 37 visual specifications and completion criteria. If a second file is possible, include `VISUAL_GUIDE.html`.

**For a new repository** extract the folder and use its contents as the working root. Keep the requirements, AGENTS.md and CLAUDE.md together. Have the agent copy `Reference/Package.swift` to the root when it creates the library target, test target and resource folders. That manifest is a template. The handoff contains specifications and verification helpers, not a built component.

**For an existing repository** put these files in `Docs/Handoff/` and point the agent there. Merge the relevant guidance with existing repository instructions. Preserve existing code and history. If available, add the approved v2 sample as a read-only comparison outside the compiler's source roots.

## First message

```text
Implement CraftedTextField as a native SwiftUI package using PROJECT_REQUIREMENTS.md. Read the repository and any supplied v2 sample first. Preserve its working public API and approved appearance. Follow the implementation plan in order, build a working vertical slice first, then complete the remaining milestones. Run the relevant tests after each change, maintain a progress log, and continue through documentation, sample app and verification. Report actual commands, results and any device checks still pending. Do not publish a release.
```

## What to open

| File | Purpose |
| --- | --- |
| PROJECT_REQUIREMENTS.md | Authoritative brief and acceptance criteria A01–A12. |
| VISUAL_GUIDE.html | Open locally in a modern browser. Inspect the field, choose a style, test focus and error, switch language and copy the target call site. |
| IMPLEMENTATION_PLAN.md | Ordered milestones, tests and evidence expected at each step. |
| DEVELOPER_GUIDE.md | Integration patterns, defaults, rules, custom rendering and troubleshooting. |
| AGENTS.md and CLAUDE.md | Instructions for the implementation assistant. |
| Reference/FieldAnatomy.png and .svg | Static light and dark references for visual comparison or upload as an image. |
| Reference/Package.swift | Ready-to-copy deployment settings for Swift Package Manager. |
| Reference/DesignTokens.json | Colors, measurements, styles, timings and policy defaults. |
| Verification/TEST_PLAN.md and Cases.json | Manual scenarios and machine-readable test inputs with expected outcomes. |
| Verification/check-platforms.sh and PlatformProbe.swift | Optional SDK availability check, independent of the future library. |

## Review in five minutes

1. Choose Orbit and Focus. Only the outside of the field should gain the focus emphasis.
2. Try a malformed email and choose Validate. Correct the address and validate again.
3. Clear ordinary text and choose Undo within five seconds. Compare with password reveal. No package undo belongs on secrets.
4. Choose OTP, clear the example with the keyboard and paste `০১ ২৩-৪৫`. Use Arabic to inspect the surrounding direction.
5. Switch to dark mode, browse the style catalog and inspect the motion spec. Compare the native build against these states.

The browser is a design reference. Native text selection, marked text, currency formatting on commit, real AutoFill, haptics, screen readers and form coordination need Apple-platform tests. The preview's sample fields explicitly require a value. Preview states such as Checking are held for inspection.

## Source fidelity

The accepted conversation defines seven style names and the product behavior. The original archive was unavailable for pixel and source comparison. The additional names and specific visual values are proposals. Use an original v2 sample if supplied to reconcile exact details and preserve compatibility. Start from the spec if working without that sample.

# CraftedTextField · Repository instructions

Read PROJECT_REQUIREMENTS.md before editing. Use IMPLEMENTATION_PLAN.md for order and Verification/TEST_PLAN.md for evidence. For appearance compare VISUAL_GUIDE.html, Reference/DesignTokens.json and any supplied original v2 sample. Follow the source priority in section 1. Report material discrepancies. A browser preview is never the shipped library.

- Build the SwiftUI package, importing example app, tests and documentation. Start by inspecting existing changes. Preserve unrelated work and existing public API.
- Support Swift 6 and the deployment targets in Reference/Package.swift. Use public APIs and no external runtime dependencies. Keep demo code outside the package product.
- Start with one working field. Keep a single native editing control, one binding and one outer focus treatment. Avoid re-creating the editor on style, language or state changes.
- Protect marked text, selection and accessibility. Keep sensitive data out of undo buffers, diagnostics, generated examples and test screenshots. Use synthetic fixtures.
- Keep validation, appearance and timing deterministic. Test the event sequence for stale results, loss of focus, submit races and timer expiry. Document any platform fallback.
- Work through every stage while feasible. Run relevant checks after each milestone. Record commands, destinations, outcomes and the next unfinished item in PROGRESS.md. Record a blocked check explicitly and continue independent work.
- Maintain compiling call sites in an importing client, DocC, release notes and the demo. Update tokens, visual references and tests together when changing a decision.
- Completion requires evidence for A01–A12. Avoid placeholders, mock success in production, disabled tests, undocumented scope cuts and unsupported claims.
- Leave external publishing, repository pushes, release tags, signing changes and license choice to the owner.

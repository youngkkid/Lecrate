# Lecrate · product specification

Independent, offline iPhone workshop for organizing crates and measuring rectangular fit. A user creates, names, edits and removes their own domain records. Detail routes: Fit, Inventory, Label. Settings includes the published HTTPS privacy policy with a bundled offline copy and persistent action milestones. No login, third-party SDK, remote routing or shipped sample data.

English. SwiftUI + MVVM. iOS 18 minimum with iPhone as target family. Data is encoded to an atomic JSON file in Application Support.

## Domain rules

**Fit workbench:** test all six axis permutations for an identical rectangular package. For each, multiply the three floored clearance ratios; return the best uniform grid. An empty crate, no padding, and a single orientation are assumed.

**Contents ledger:** list real item names and counts; search by crate name or its stored contents from the main index. Inventory is not automatically deducted from a geometric fit test.

**Packing slip:** generate and optionally share a plain-text crate label via the system share sheet. Nothing is transmitted automatically.

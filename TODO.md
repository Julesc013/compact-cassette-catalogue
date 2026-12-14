# C3 release board

Updated 14 December 2026. **1.2 stable is the next proposed release.** The public
prerelease remains [1.2 Beta 1](https://github.com/Julesc013/compact-cassette-catalogue/releases/tag/v1.2.0b1).
The baseline is unchanged. No open item below has been qualified for 1.2 stable.

## 1.2 stable

Preserve the existing WinForms interface, VB.NET project, DataSet, XML 1.1.0
and portable x86 and x64 .NET Framework 4.0 builds. Keep setup and the 1.3
layout changes outside this release. Use copies of real catalogues.

Track each reproduced defect with its own failing case, fix commit, evidence
on both builds and disposition on 1.3. The identifiers match the
[1.3 defect ledger](https://github.com/Julesc013/compact-cassette-catalogue/blob/f59e75e4b74816b047019a0c9081fa0a5a3d40a5/docs/testing/1.3.0-alpha3-defect-ledger.md).
A pass on 1.3 does not qualify the corresponding 1.2 change.

| Priority | Open work | Evidence needed before closure |
| --- | --- | --- |
| 1 | APP-001 to APP-003, pending edits and close | Exercise New, Open, scroll, File Exit and X. Cancel or failed save must stop the transition. One prompt per decision, no recursive exit. |
| 1 | APP-004 to APP-006, safe Open and Save | Stage and validate before replacing the active catalogue. Verify same-directory temporary writes, backup, readback and external changes. Inject write, lock, permission and replacement failures. Preserve the active path, dirty state and original bytes on failure. |
| 1 | APP-007 to APP-009, APP-013, tape integrity | Round-trip identifiers, creation date and both sides' recording fields. Prevent orphaned references, partial bulk writes and sequence reuse. |
| 2 | APP-011, APP-012, APP-014, lookups and counters | Edit the second model under one brand. Remove one unreferenced deck with unequal deck and tape counts. Reload repeatedly and verify both deck selectors. |
| 2 | APP-010, APP-015, preferences and diagnostics | Test existing and failed profile loads, offline launch, export to an unwritable folder and a missing browser. Keep optional failures local and visible. |
| 2 | Additional cross-version cases | Check first launch and Add Tape in different regional formats. Exercise catalogues missing metadata, rows with invalid values and external changes followed by Save As to the original file. |

## Release decisions and evidence

- [ ] Confirm the proposed 1.2.1 stable number before freezing. Beta 1 already
  reports 1.2.0 and compares only the number. Test the upgrade path using the
  published binaries. Keep the public feed separate from candidate metadata.
- [ ] Repeat the [original workflow checks](RELEASE_VALIDATION_1.2.0.md)
  on both exact portable candidates, including old-reader exchange, settings,
  cancellation, restart and the failure cases above. Record OS and runtime.
- [ ] Verify any claimed minimum OS on the exact package, or explicitly narrow
  that claim. The May record left XP SP3 untested.
- [ ] Review remaining defects, changes from Beta 1, hashes, rollback and
  release approval. Verify downloaded assets before any separate feed update.

## 1.3 Beta 1

Hold feature work during 1.2 stabilisation. For every 1.2 correction, prove the
same case on 1.3, record the existing fix or port the missing change. Preserve
the tagged Alpha 5 checkpoint and repeat qualification on changed bytes.

The [1.3 board](https://github.com/Julesc013/compact-cassette-catalogue/blob/dev/1.x/TODO.md),
[Alpha 5 record](https://github.com/Julesc013/compact-cassette-catalogue/blob/f59e75e4b74816b047019a0c9081fa0a5a3d40a5/release/validation/1.3.0-alpha.5-qualified.md)
and [Beta plan](https://github.com/Julesc013/compact-cassette-catalogue/blob/dev/1.x/docs/planning/1.3.0-beta.1.md)
cover the larger change set. Owner UI review, historical compatibility and
target-machine tests remain open. No Beta release is approved.

See [branch and feed rules](docs/governance/1x-current.md).

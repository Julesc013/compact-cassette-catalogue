# Current branch and release policy

Effective 14 December 2026. This decision supersedes the August branch assignments
and release order on the default branch. The August records preserve decisions
and evidence from their own checkpoints.

| Ref | Purpose |
| --- | --- |
| `master` | Default 1.x source and release checkpoints. The restoration itself carries the Beta 1 production tree. |
| `legacy/1.x` | Preserved reconstruction at `c4115b8`. Keep it as a comparison point. |
| `maintenance/1.2` | Proposed short-lived fixes branch from the restored master, once maintenance starts. |
| `dev/1.x` | 1.3 integration. Promote only a reviewed, qualified revision at release time. |
| `dev/2.x` | Paused. Keeps the 2.x sources, workflows and former master history. |

The restoration keeps former master [050b228](https://github.com/Julesc013/compact-cassette-catalogue/commit/050b2287eed71e12b78136e5f87ec4fb0ef268cf)
as first parent and [c4115b8](https://github.com/Julesc013/compact-cassette-catalogue/commit/c4115b82ea43fdd763685d862a08fe5c61db6dff)
as second parent. It selects the 1.x solution, application, setup sources, assets,
fixtures and build system. The previous 2.x checks depend on the 2.x tree.
The default branch runs 1.x checks. No existing tag is reassigned.

## Release order

1. Use the [release board](../../TODO.md) for the 1.2 maintenance scope. Record
   reproductions, fixes, qualification and any separately authorised release.
2. Check each regression on 1.3. Port missing corrections individually and
   reconcile duplicated changes before qualifying a new 1.3 candidate.
3. At release time merge the exact approved revision, preserving both histories.
   Verify the integrated tree and identity against the qualified inputs. Rebuild
   and requalify anything changed by conflict resolution. Keep the existing live
   feed until publication and verification. Never merge an unreviewed branch tip.

Do not resume the old 2.x promotion jobs against the restored master. A future
2.x restart needs a new checkpoint policy.

## Public update feed

Installed copies read the root `VERSION` from master. Its three lines remain
`1.2.0`, `Beta 1` and `14/05/2026`, byte-for-byte as on former master.
The historical 1.x trees instead say `Release`, as does the app's embedded
stage. These are historical source labels. [GitHub Releases](https://github.com/Julesc013/compact-cassette-catalogue/releases)
records the actual publication status. Do not infer a stable release from a
branch, tag or embedded string.

Before promoting 1.3, reconcile its branch-local feed assertions with the then
published feed. Historical evidence must retain its original values. Feed
promotion is a distinct, reviewed action after download and hash verification.

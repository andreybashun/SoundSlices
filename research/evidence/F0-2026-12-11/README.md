# F0 — scalar SoundSlices and C0: accepted correction, 2026-12-11

01 authorized fixing the exact locally verified C0 blob. This commit records the accepted correction and the original home-session evidence; it does not constitute another Lean run.

- Baseline: faa27db3f462bdb8ed7b00460893d096b8cd3c62
- Branch: research/multidimensional
- Original C0 blob: c4a84a4c35c1f1d84aca34c9e9afffeb582b6b78
- Accepted C0 blob: f59fc902408b1e4539103fa260905810c02186a1
- Both core copies unchanged: 11866cac0ab3a1eb07ed7e95625176d9021f3848
- Local receipt status: CANDIDATE_PASS_LOCAL (unchanged historical receipt).
- Windows, Lean 4.36.0; Mathlib 525a38e5c26ec2ab1b41ace89de78513ef389bf1.
- Elapsed: 927.403559 s; budget 180 minutes.
- Baseline C0 and baseline axiom gate: exit 1 (including sorryAx in failed C0). See the original logs alongside this note.
- Final build, core, C0, axiom gate and both rational controls: exit 0. 13/13 expected axiom profiles; propext, Classical.choice, Quot.sound only.
- All 59 evidence SHA-256 entries and all 58 command log digests verified against the returned archive.

## Evidence

[Full protocol (TAR.XZ)](ss04_evidence.tar.xz) contains all 60 files from the returned ss04_evidence.zip byte-for-byte, including the unedited receipt.json, baseline failures, candidate logs, exact candidate and rational controls. This is a lossless repackaging of the contents, not the original ZIP container.

- Original ZIP SHA-256: bcf50aef15bec802eaa880044c943f7547dfbbbdf4aab2d7d88530c2f5ccb8d8
- TAR.XZ SHA-256: 35215f2009d21f7b2646c680e96813e88eeb83659d9a1bd5486d584f8618d421
- TAR.XZ Git blob: 6f955b40078921c9002ef9ec594f774f29dc5d70
- Original receipt Git blob (computed from archive member): 865357b8aa7b629ba8b29f91d80fa4fbc96977a5
- [Exact candidate diff](candidate_diff.log)
- [Baseline C0 log](baseline_c0.log)
- [Baseline axiom gate log](baseline_repo_axiom_gate.log)

Extract with `tar -xf ss04_evidence.tar.xz`. Verify each of the 59 member digests in receipt.json; the receipt itself is retained without modification (including its original authorization flag).

## Scope

F0-M, F0-L and F0-S accepted in the agreed limited scope: conditional scalar algebraic core and C0; no weakening or change of theorem statements. The exact C0 patch changes only computability annotations and the proof of c0_slice_domain. The semantic gate is documented in [01 F0-S](https://github.com/andreybashun/Canon/blob/6c09f09c48b86de69d5f35a34296d155839967fc/docs/checks/01-ss04-semantic-gate-2026-12-11.md). All previous OPEN items remain: independently justified premises for general maps, existence and selection of fixed points, multidimensional and composition guarantees, numerical/physical implementation seams (eVTOL and quadcopter). No claim of minimality of all premises or general Sound Slicer acceptance.

No further theorem development, SS05, Canon Meta or new run was performed. The commit message requests CI skip.

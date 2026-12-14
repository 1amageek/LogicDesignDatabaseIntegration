# LogicDesignDatabaseIntegration

## Purpose and Scope
Host-only canonical logic facets. The package now requires macOS 27 to consume
the existing Runtime host deployment contract; portable domain modules are unchanged. Parent: [LSI](../../DESIGN.md).
Children: [Schema](Sources/LogicDesignDatabaseSchema/DESIGN.md),
[RuntimeAdapter](Sources/LogicDesignDatabaseRuntimeAdapter/DESIGN.md).

## Responsibilities and Boundaries
Own exact-base facet paging, stable projection, mutation admission and immutable
candidate integration using public DesignDatabase APIs. LogicEngine owns source,
actual-cell graph and proof meaning. No database backend bypass or release gate.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [LSI](../../DESIGN.md) | parent | Host integration | Composition | No portable database dependency |
| [Schema](Sources/LogicDesignDatabaseSchema/DESIGN.md) | child | Facets / canonical codec | Storage | Data is not proof authority |
| [RuntimeAdapter](Sources/LogicDesignDatabaseRuntimeAdapter/DESIGN.md) | child | Mutation/read | Admission | Actual-cell loader required |
| [DesignDatabase](../../Foundation/DesignDatabase/DESIGN.md) | depends on | Exact snapshot / plan / candidate | Persistence | One database per mutation |

## Architecture
```text
draft RTL/gate/power -> canonical facet -> public plan/candidate/snapshot
actual-cell receipt -> checked Runtime loader -> distinct artifact facet -> snapshot
snapshot actual-cell reference -> checked reload -> ephemeral verified owner
```

## Contracts and Invariants
The actual-cell facet retains an exact receipt reference with its source/library
closure owned by Runtime. It is independent of legacy draft RTL/gate facets; no
relationship to a draft facet or functional proof is inferred from stored data.
Admission and functional consumption require checked reload. Failed validation
publishes no candidate. Protected references never move implicitly.

## Verification and Change Impact
Integration tests own canonical paging, exact-base revisions, immutable publication,
actual receipt round-trip and corrupt/missing proof refusal. Runtime owns algorithms.

## Final Dependency Floor Compatibility

[Package.swift](Package.swift) owns the final exact CircuiteFoundation, database,
LogicDesign and LogicEngine selectors. Canonical logic and database source
contracts remain unchanged. Existing public Runtime tests verify this caller's
exact candidate read, RTL-derived invalidation, bounded live reads, retained exact
reopening and authorization. The existing actual-cell test consumes the lower
public checked loader and rejects another algorithm or corrupted proof body; this
package does not recreate that checker. Existing schema/reader/proof evidence
remains valid. This adoption changes no envelope, model, codec or proof law and
does not qualify an external cell library or manufacturing process.

The exact LogicEngine adoption removes its retired product and legacy Core/CLI
surface while preserving the current Core values and Runtime checked loader used
here. The existing public `actualCellReceiptCandidateRoundTripAndCorruptProofRefusal`
method verifies current receipt admission, checked loading, exact SQLite candidate
retention/reopening and algorithm/proof corruption refusal. This package's schema,
codec, runtime source and tests remain unchanged; RUP and verified-owner semantics
remain owned by [LogicEngine Runtime](../../Products/LogicEngine/Sources/LogicEngineRuntime/DESIGN.md).

## Public dependency compatibility

Use the published LogicDesign and LogicEngine dependency graph without
local overrides. Require exact resolved inputs and evidence from the current
checked actual-cell loader. Retain structural and functional results separately.
Verify exact candidate admission, SQLite reopen, bounded reads, authorization
and rejection of invalid receipts with the compatible DesignDatabase graph.
No host integration or cell qualification is inferred from persistence.

SwiftPM may omit version-only constraints of a transitive package during
product selection. A root adapter build must pin storage-kit 26.0807.0 for
the fixed framework namespace API. Only the framework may use StorageKit.

# ActualCellArtifacts

## Purpose and Scope
Parent: [LogicDesignDatabaseSchema](../DESIGN.md). No children.
Distinct actual-cell receipt storage value.

## Responsibilities and Boundaries
Retain a schema-v1 exact receipt binding. Canonical decoding validates the envelope only.
No synthesis, proof algorithm or implicit draft-to-source correspondence.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [Parent](../DESIGN.md) | parent | Facet integration | Host ownership | Data is not authority |
| [Runtime](../../../../../Products/LogicEngine/Sources/LogicEngineRuntime/DESIGN.md) | depends on | Exact receipt / checked loader | Functional meaning | Source, library and certificate remain required |

## Architecture
```text
exact receipt binding -> canonical facet pages
```

## Contracts and Invariants
Legacy gate facets are never promoted. Retained actual-cell references remain
bound to their own exact source closure, independently of mutable draft RTL.
Missing loader, changed input, graph, library or certificate fails admission.

## Verification and Change Impact
Actual-cell integration test owns database candidate round-trip and corruption
refusal. Lower Runtime tests own actual pin/function/state proof semantics.

# ActualCellArtifacts

## Purpose and Scope
Parent: [LogicDesignDatabaseRuntimeAdapter](../DESIGN.md). No children.
Distinct actual-cell receipt admission and checked consumption.

## Responsibilities and Boundaries
Require injected checked receipt loading during mutation admission and functional reads. Trusted host profile owns limits.
No synthesis, proof algorithm or implicit draft-to-source correspondence.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [Parent](../DESIGN.md) | parent | Facet integration | Host ownership | Data is not authority |
| [Runtime](../../../../../Products/LogicEngine/Sources/LogicEngineRuntime/DESIGN.md) | depends on | Exact receipt / checked loader | Functional meaning | Source, library and certificate remain required |

## Architecture
```text
exact receipt binding -> Runtime checked reload -> ephemeral verified synthesis
```

## Contracts and Invariants
Legacy gate facets are never promoted. Retained actual-cell references remain
bound to their own exact source closure, independently of mutable draft RTL.
Missing loader, changed input, graph, library or certificate fails admission.
The public `LogicSynthesisArtifactLoading.load` boundary owns current receipt
schema, algorithm and realization-policy admission, including startup and TIE
connectivity. The database envelope remains schema v1 and stores only its exact
artifact binding; it neither accepts a legacy receipt algorithm nor manufactures
proof authority from its persisted envelope.

## Verification and Change Impact
Actual-cell integration test owns database candidate round-trip and corruption
refusal. Lower Runtime tests own actual pin/function/state proof semantics.

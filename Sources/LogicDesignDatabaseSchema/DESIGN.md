# LogicDesignDatabaseSchema

## Purpose and Scope
Parent: [Package](../../DESIGN.md). Child: [ActualCellArtifacts](ActualCellArtifacts/DESIGN.md).
Host-only logic database contracts.

## Responsibilities and Boundaries
Own canonical facet values, validation, object projection and exact mutation plans.
Domain semantics and checked proof construction belong to lower owners.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [Package](../../DESIGN.md) | parent | Integration boundary | Host composition | No storage bypass |
| [ActualCellArtifacts](ActualCellArtifacts/DESIGN.md) | child | Exact receipts | New distinct facet | No legacy upgrade |

## Architecture
```text
canonical value -> exact identity plan -> checked mutation -> immutable pages
```

## Contracts and Invariants
Stored bytes grant no proof authority. Exact snapshot and content identity are
preserved. New artifact facets never reinterpret legacy gate bytes as real cells.

## Verification and Change Impact
LogicDesignDatabaseIntegrationTests owns exact candidate and snapshot behavior.

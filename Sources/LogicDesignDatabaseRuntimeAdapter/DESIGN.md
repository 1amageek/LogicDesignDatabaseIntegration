# LogicDesignDatabaseRuntimeAdapter

## Purpose and Scope
Parent: [Package](../../DESIGN.md). Child: [ActualCellArtifacts](ActualCellArtifacts/DESIGN.md).
Host-only logic database contracts.

## Responsibilities and Boundaries
Own public database mutation admission, bounded snapshot reads and Runtime proof consumption.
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

Each facet read enters the public Runtime live-read scope before deciding that a
facet is absent. Closed snapshots refuse both present and absent facets. Read
authorization is checked when opening an exact snapshot; this adapter does not
add immediate revocation to an already opened snapshot.

The immutable caller budget owns page count, scan size and document byte limits.
The default byte limit is 4,096 × 64 KiB, matching the existing page profile.
Callers may select another positive representable limit. Declared and cumulative
payload bytes are admitted before retaining scan pages or reserving a document
buffer. Metadata, contiguous ordinals, complete byte count and exact root are
verified before canonical decoding. Framework row decoding precedes this
adapter admission; this contract does not bound its private allocations.

RTL object identity planning, paired hierarchy projections and gate/power source
root invalidation retain their existing semantics.

## Runtime Flows
```text
exact snapshot -> live Runtime scope -> absent or bounded public page scan
    -> metadata/ordinal/byte/root checks -> canonical value -> invalidation
```

## State, Ownership, and Lifecycle
The reader and budget are immutable Sendable values. Scan pages, cumulative byte
count and assembly buffer are operation-local. Runtime owns snapshot leases and
close admission; no new shared state or target-dependent isolation is introduced.
The test owner closes snapshots and providers before deleting its unique SQLite
and artifact directory.

## Failure, Concurrency, and Constraints
A byte limit violation throws `documentByteBudgetExceeded`; incomplete or corrupt
pages remain typed read failures. No empty value or default digest replaces a
failed read. Async scopes own cleanup on success, early return and throw.
This module is host-only, so its evidence does not claim WASM or Embedded support.

## Verification and Change Impact
`LogicDesignDatabaseIntegrationTests.exactCandidateRoundTrip` uses authenticated
public Handle operations over actual SQLite to check closed absence, RTL/gate/
power publication, exact byte limits, corrupt metadata/payload/ordinals and roots.
`actualCellReceiptCandidateRoundTripAndCorruptProofRefusal` checks current public
receipt reload, missing loader, unsupported algorithm and corrupt proof refusal,
and retained exact revision reopening. Framework security is disabled only in
these isolated storage fixtures; this is not production security qualification.
Existing object identity/hierarchy, omitted identity, RTL invalidation and invalid
input tests remain regression owners. Lower LogicEngine Runtime owns startup,
TIE-cell and proof semantics; changes to that public contract require consumer
verification here, without duplicating its algorithm.

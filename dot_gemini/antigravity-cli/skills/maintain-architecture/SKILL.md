---
name: maintain-architecture
description: Create and keep an ARCHITECTURE.md accurate, covering project structure, core concepts, design patterns, key algorithms and complexity, concurrency, parallelism, distributed execution, data flow, invariants, and trade-offs. Use when starting or scaffolding a project, changing components or dependencies, refactoring, choosing or changing algorithms or synchronization, reviewing architecture, resuming work, or after any change that can make architecture documentation stale.
---

# Maintain Architecture

## Workflow

1. Inspect repository instructions, `README`, existing `ARCHITECTURE.md`, `docs/ARCHITECTURE.md`, `docs/adr`, `CONTEXT.md`, `AGENTS.md`, `CLAUDE.md`, source layout, tests, build files, configuration, and git state. Use existing location/name; otherwise create root `ARCHITECTURE.md`. Do not duplicate an existing architecture document.
2. Read the relevant sections before proposing changes. Before structural, algorithmic, concurrency, persistence, interface, deployment, or design changes, check current architecture constraints and decisions.
3. Gather evidence from current checkout: actual modules, call sites, data flows, configuration, tests, diagrams, generated code, and deployment files. Mark verified facts separately from inference. Do not invent components, complexity bounds, invariants, or guarantees. Include file/module references.
4. Create `ARCHITECTURE.md` using [REFERENCE.md](REFERENCE.md), or update only affected sections. Keep it accurate, concise, complete enough for a new contributor, and project-specific. Omit irrelevant sections; say `N/A`, `Unknown`, or `Not verified` only when useful.
5. Preserve accurate history; update statements that are now false. Keep deep rationale in ADRs; link ADRs and summarize active decisions. Update diagrams (Mermaid preferred), glossary, invariants, trade-offs, and known technical debt.
6. Make documentation updates in the same change as the code, tests, configuration, or infrastructure that invalidates them. Link `ARCHITECTURE.md` from `README` when appropriate.
7. Reconcile architecture at session end. Check renamed/removed modules, new dependencies, changed data flows, changed algorithm complexity, changed concurrency/parallelism, changed public contracts, changed build/deploy, new constraints, stale diagrams, stale references, and contradictions.

## Update triggers

Update immediately when any of these changes:

- component/module/service/library added, removed, renamed, replaced, or responsibility moved;
- dependency, technology, framework, runtime, platform, package manager, or major version changes;
- public API, CLI, event, message, schema, database, file format, or integration contract changes;
- data ownership, persistence, caching, serialization, migration, consistency, transaction, or error-recovery changes;
- data flow, control flow, request lifecycle, state transitions, ordering, or external side effects change;
- algorithm added/removed/replaced; inputs, outputs, invariants, correctness argument, numerical accuracy, time/space complexity, resource use, or benchmarks change;
- design pattern, architectural style, layering, boundary, extension point, plugin, strategy, pipeline, event-driven, CQRS, event sourcing, DDD, FP, OO, reactive, immutable, concurrent, distributed, or shared-memory choices change;
- concurrency or parallelism changes: threads, processes, async, tasks, coroutines, actors, channels, locks, atomics, barriers, queues, workers, pools, scheduling, cancellation, timeouts, backpressure, retry, idempotency, race avoidance, deadlock avoidance, memory model, ordering, sharding, partitioning, replication, consistency, batching, streaming, SIMD, GPU, accelerators, distributed execution, or scaling strategy;
- security, privacy, observability, performance, reliability, testing, build, CI/CD, environment, configuration, deployment, or operations strategy changes;
- known limitation, assumption, invariant, risk, trade-off, rejected alternative, technical debt, or decision rationale changes.

## Verification

- Re-read changed docs against changed code; check every referenced path, symbol, command, diagram, link, version, example, and claim.
- Run available formatting, link, Markdown, diagram, unit, integration, concurrency, stress, benchmark, or architecture checks. Run tests affected by behavior changes.
- Confirm no stale `TODO` claims, generated output, secrets, private data, or unverified performance claims. Confirm diagrams match code.
- Report what changed, what was verified, what was not checked, and any retained contradiction.

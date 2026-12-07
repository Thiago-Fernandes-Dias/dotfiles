# `ARCHITECTURE.md` template

Use only relevant sections. Keep prose tied to current code. Replace placeholders; do not leave invented claims.

````markdown
# Architecture

## 1. Overview

- Purpose: what the project does and for whom.
- Problem / context: motivating constraints and external systems.
- Goals / non-goals.
- Core user-visible or externally-visible behaviors.
- Scope boundaries.
- High-level summary in 3–7 sentences.
- Source references: `path/to/file`, `path/to/module`, tests, docs.

## 2. Technology stack

- Language(s), runtime(s), framework(s), standard library, package manager, test framework.
- Databases, caches, queues, object storage, search, external services, protocols.
- Build, formatting, linting, type checking, testing, CI/CD, containerization, infrastructure.
- Target platforms and supported versions.
- Major dependency choices and why; links to `Cargo.toml`, `package.json`, `pyproject.toml`, `go.mod`, `*.csproj`, `Dockerfile`, `docker-compose`, `infra`, etc.

## 3. Context

Mermaid `flowchart` or `C4Context` diagram if useful. Name actors, external systems, boundaries, trust boundaries, ownership, protocols, sync/async edges. Explain what is inside/outside project control.

## 4. High-level architecture

- Architectural style: layered, hexagonal/ports-and-adapters, clean architecture, onion, MVC, MVVM, MVI, event-driven, CQRS, event sourcing, microservices, modular monolith, serverless, plugin, pipeline, actor, reactive, dataflow, ECS, etc. State which apply; do not list aspirational patterns.
- Components/services/modules and responsibilities.
- Boundaries, interfaces, contracts, extension points, ownership.
- Control flow: main entry points and key paths.
- Data flow: inputs, transformations, outputs, persistence, side effects, error flow.
- Lifecycle: startup, shutdown, request/job/session lifecycle, resource acquisition/release.
- Deployment topology if relevant.

Mermaid `flowchart`, `sequenceDiagram`, `stateDiagram-v2`, or `classDiagram`. Keep diagrams accurate and minimal.

## 5. Project layout

```text
.
├── src/                  # ...
├── tests/                # ...
├── docs/                 # ...
└── ...
```

Explain directory conventions, generated files, vendor files, feature vs layer organization, naming conventions, package boundaries, private/public APIs, tests colocated or separated, migration/scripts locations.

## 6. Core concepts and design concepts

### Domain model

- Entities, value objects, aggregates, records, messages, events, commands, queries, resources, invariants, state machines.
- Business rules, validation, authorization, permissions, identity, time, locale, money, precision, units, versioning.

### Design patterns actually used

Name pattern, location, purpose, trade-off. Do not list patterns merely available.

Possible patterns: Factory, Abstract Factory, Builder, Prototype; Singleton; Adapter, Bridge, Composite, Decorator, Facade, Flyweight, Proxy; Chain of Responsibility, Command, Iterator, Mediator, Memento, Observer, State, Strategy, Template Method, Visitor; Dependency Injection, Inversion of Control, Service Locator; Repository, Unit of Work, Data Mapper, Active Record, DAO; DTO, Mapper, Serializer; Null Object; Functional patterns: pure functions, immutability, higher-order functions, composition, currying, monads, functors, lenses, pipelines, reducers; Architectural patterns: layers, ports/adapters, domain services, application services, infrastructure services, shared kernel, bounded contexts, anti-corruption layer, saga, outbox, inbox, transactional messaging, retry, circuit breaker, rate limiting, idempotency, optimistic/pessimistic concurrency, versioning, feature flags, plugins, strategy registry, worker queues, pub/sub, request/reply, streaming, batching, materialized views, read model, write model, cache-aside, read-through, write-through, write-behind, sharding, replication, leader election.

### Principles applied

SOLID, SRP, OCP, LSP, ISP, DIP, DRY, KISS, YAGNI, separation of concerns, high cohesion/low coupling, encapsulation, abstraction, modularity, composition over inheritance, least privilege, explicit dependencies, single source of truth, fail-fast, defensive programming, contracts, immutable shared state, resource safety, backwards compatibility. Explain concrete application, not slogans.

## 7. Key algorithms

For each nontrivial algorithm, algorithmic technique, numeric method, protocol, parsing routine, search, sort, ranking, compression, encoding, cryptography, optimization, graph/tree, dynamic programming, divide-and-conquer, greedy, randomized, approximation, streaming, machine learning, or domain-specific algorithm:

### `<name>`

- Location: `path/to/file`, function/module, tests, benchmarks.
- Purpose and callers.
- Inputs, outputs, preconditions, postconditions, invariants, data representation.
- Step-by-step algorithm / pseudocode only if it clarifies.
- Correctness argument: why outputs satisfy contract; termination; monotonicity; idempotency; accuracy/error bounds; numerical stability; edge cases; counterexamples; testing/proof notes.
- Complexity: worst-case, average-case, amortized, best-case, space, I/O, memory, network, energy; recurrences; dependence on input size, key length, output size, number of workers, data distribution; cache/locality; contention; startup overhead; trade-offs.
- Resource limits, streaming vs in-memory, batching, memoization/caching, early exit, fallbacks, failure modes.
- Parallel variant if any: work/span/depth, critical path, scalability, speedup, efficiency, bottlenecks, determinism, ordering, numerical reproducibility.
- References: papers, standards, docs, upstream implementations.

## 8. Concurrency

Distinguish:

- **Concurrency**: multiple tasks in progress; tasks need not run simultaneously.
- **Parallelism**: multiple computations executing simultaneously; requires available hardware/workers.
- **Asynchrony**: nonblocking waiting; async does not imply parallelism.
- **Distributed execution**: work across processes/machines; network, partition, clock, membership, and consistency concerns.
- **SIMD / vectorization / accelerators**: data-parallel execution inside CPU/GPU/accelerator instructions/kernels.

### Concurrency model

- Threads, processes, OS threads, green threads, coroutines, async tasks, futures/promises, actors, channels, event loops, reactive streams, worker pools, job queues, `async` runtimes, thread-per-request, event-driven, map-reduce, fork-join, pipeline, data parallelism, task parallelism, SIMD, GPU kernels, cluster jobs, distributed streams.
- Which units run concurrently; what is shared; what is owned; what is immutable; what runs on which thread/task/worker/node/device.
- Entry points, callbacks, event handlers, message handlers, jobs, consumers, producers, streaming operators.

### Shared state and synchronization

- Shared memory locations, shared mutable state, ownership transfer, thread confinement, immutable snapshots, copy-on-write, message passing.
- Locks, reentrant locks, read-write locks, mutexes, spinlocks, semaphores, condition variables, barriers, latches, atomics, compare-and-swap, transactional memory, `STM`, `MVar`, `Ref`, `Cell`, `Atomic`, `volatile`, `synchronized`, `channels`, `queues`, `select`, `multiplexing`, `single-thread confinement`.
- Lock scope/order, lock granularity, hold time, reentrancy, poisoning, fairness, starvation, priority inversion, `try_lock`, timeouts, upgrades, downgrades, recursive locks.
- Atomic operations, memory ordering, acquire/release, sequential consistency, happens-before, fences, ABA, false sharing, cache coherence, CPU memory model, GPU memory model, `Send`, `Sync`, `UnsafeCell`, `Sendable`, `Actor`, `Isolation`, `MainActor`.
- Immutable shared data, `Arc`, `Rc`, `shared_ptr`, `weak_ptr`, `Weak`, `RefCell`, `RwLock`, reference counting, garbage collection, memory reclamation, hazard pointers, epochs, object pooling, resource ownership.
- Database transactions, isolation level, locking, optimistic version checks, `SELECT FOR UPDATE`, serializable retries, `MVCC`, `ON CONFLICT`, `MERGE`, `UNIQUE`, `FOREIGN KEY`, `CHECK`, `CAS`, conditional writes, distributed locks, leases, fencing tokens.

### Ordering, scheduling, communication, backpressure

- Message ordering per key/channel/partition; FIFO/LIFO; priority; causal ordering; total ordering; happens-before; logical clocks; vector clocks; Lamport timestamps; wall-clock time; event time vs processing time; watermarks; late events; replay; sequence numbers; deduplication.
- Producers, consumers, brokers, mailboxes, channels, buffered vs unbuffered, queue bounds, overflow policy, dropping, rejection, shedding, pausing, throttling, rate limiting, token bucket, leaky bucket, semaphore, `async` backpressure, `Reactive Streams`, `Flow`, `Channel`, `Stream`, `Queue`, `BoundedQueue`, `Disruptor`, `RingBuffer`, `Kafka`, `RabbitMQ`, `SQS`, `Pulsar`, `NATS`, `Redis Streams`.
- Scheduler, ready queue, blocking queue, thread pool, `Executor`, `ExecutorService`, `ForkJoinPool`, `Dispatcher`, `EventLoop`, `Reactor`, `Proactor`, `Tokio`, `async-std`, `smol`, `trio`, `asyncio`, `GCD`, `DispatchQueue`, `OperationQueue`, `CoroutineScope`, `Dispatchers`, `Schedulers`, `WorkerPool`, `Batch`, `Parallel`, `PLINQ`, `Stream`, `Flow`, `Ray`, `Dask`, `Spark`, `Flink`, `Airflow`, `Temporal`, `Celery`, `Sidekiq`, `Resque`, `GoodJob`, `Oban`.
- Fairness, priority, preemption, cooperative cancellation, cancellation propagation, `CancellationToken`, `Cancellation`, `Scope`, `Resource`, `bracket`, `with`, `defer`, `finally`, `Drop`, `Close`, `Dispose`, `Disposable`, `Sendable`, `Cancel`, `Kill`, `Termination`, `Shutdown`.
- Timeouts, retries, retry backoff, jitter, retry budgets, circuit breakers, bulkheads, fallback, dead letter queues, poison messages, replay, redelivery, at-least-once, at-most-once, exactly-once claims, idempotency keys, deduplication, compensation, sagas, two-phase commit, `XA`, `Outbox`, `Inbox`, `Change Data Capture`.
- Failure handling under concurrency: partial failure, panic/exception isolation, `Supervisor`, `Restart`, `Restart Strategy`, `let-it-crash`, crash-only, fail-fast, `SupervisorJob`, `SupervisorScope`, `supervised`, `unhandled rejection`, `UnobservedTaskException`, `UnhandledException`, `Async` exception propagation.

### Correctness hazards

- Race conditions, data races, race-free vs race-condition-free, atomicity, check-then-act, read-modify-write, lost updates, ABA, torn reads/writes, visibility, reordering, stale reads, dirty reads, non-repeatable reads, phantom reads, write skew, lost writes, serializability, linearizability, sequential consistency, eventual consistency, causality, conflict, merge, CRDT, OT, version vectors, last-write-wins, conflict resolution, replicated state, split brain, leader election, quorum, `CAP`, `PACELC`, `FLP`, clock skew.
- Deadlock, livelock, starvation, lock convoy, priority inversion, contention, hot partitions, thundering herd, cache stampede, `singleflight`, `coalescing`, busy waiting, blocking in async, sync-over-async, async-over-sync, nested locks, lock ordering, cycle detection, watchdogs.
- Reentrancy, recursive callbacks, signal safety, fork safety, thread safety, async safety, task-local state, thread-local storage, `ThreadLocal`, `AsyncLocal`, `ContextVar`, `RequestContext`, ambient context.
- Resource leaks: unclosed files/sockets/database handles, unreleased permits, unbounded tasks, unbounded queues, unbounded memory, zombie processes, dangling threads, orphaned jobs, leaked subscriptions, double dispose, use-after-free, double-free, use-after-move, iterator invalidation, `memory`, `fd`, `handle`, `connection`, `pool`, `semaphore`, `lock`.
- Testing concurrency: deterministic tests, injected scheduler/clock, repeated runs, randomized ordering, shuffling, stress, soak, `TSan`, `ASan`, `UBSan`, `Helgrind`, `DRD`, `rr`, `loom`, `Shuttle`, `Miri`, `Valgrind`, `ThreadSanitizer`, `AddressSanitizer`, `JCStress`, `Lincheck`, `Property testing`, `Model checking`, `TLA+`, `Alloy`, `P`, `CSP`, `SPIN`, `QuickCheck`, `PropEr`, `Jepsen`, `Chaos`, `Fault injection`, benchmarks under contention, profiling, flamegraphs, scheduler diagnostics.
- Debugging notes: reproducible commands, environment, number of workers, CPU count, data size, ordering, scheduler, seed, randomization, logs, traces, metrics, hangs, flakes, minimization.

### Parallel scaling

- Partitioning / sharding: key selection, hashing, range, consistent hashing, locality, hot keys, skew, load balancing, rebalancing, migration, ownership, leases, epochs, versioning, `Actor`, `Virtual Actor`, `Cluster Sharding`, `ConsistentHash`, `Rendezvous`, `CRUSH`, `Ring`, `Slot`, `Shard`.
- Work decomposition: `map`, `reduce`, `scan`, `fold`, `filter`, `flatmap`, `group`, `join`, `window`, `batch`, `chunk`, `tile`, `recursive split`, `work stealing`, `work sharing`, `farm`, `pipeline`, `systolic`, `data parallel`, `task parallel`, `embarrassingly parallel`, `CPU-bound`, `I/O-bound`, `memory-bound`, `network-bound`, `GPU-bound`.
- Scaling: horizontal, vertical, elastic, autoscaling, max concurrency, pool size, queue size, batch size, chunk size, prefetch, pipeline depth, fan-out/fan-in, `Amdahl`, `Gustafson`, `speedup`, `efficiency`, `strong scaling`, `weak scaling`, `scalability`, `saturation`, `bottleneck`, `critical section`, `serialized fraction`, `overhead`, `startup`, `teardown`, `communication cost`, `synchronization cost`, `memory bandwidth`, `cache locality`, `false sharing`, `NUMA`, `denormalization`, `batching`, `coalescing`, `colocation`, `replication`, `read replicas`, `read/write splitting`, `cache`, `CDN`.
- Resource budgets: CPU, memory, disk, network, file descriptors, GPU memory, VRAM, queue slots, connections, worker count, thread count, process count, `RLIMIT`, `cgroups`, `Kubernetes resources`, `QoS`, `quota`, `backpressure`, `timeout`, `deadline`, `cancellation`, `retry budget`, `circuit breaker`.
- GPU / accelerator specifics when relevant: kernels, grid/block, warp/wavefront, shared memory, registers, occupancy, coalescing, bank conflicts, atomics, reductions, synchronization scope, streams, events, graphs, async copies, pinned memory, unified memory, `CUDA`, `ROCm`, `Metal`, `Vulkan`, `OpenCL`, `SYCL`, `TPU`, `NPU`, `FPGA`, numerical precision, `float16`, `bfloat16`, `tensor cores`.
- Distributed algorithm specifics when relevant: `Raft`, `Paxos`, `PBFT`, `Chain Replication`, `2PC`, `Saga`, `Gossip`, `SWIM`, `Chord`, `CRDT`, `Anti-entropy`, `Read Repair`, `Quorum`, `Consensus`, `Fencing`, `Discovery`, `Membership`, `Failure Detection`, `Rebalancing`, `Replication`, `Region`, `Zone`, `Cluster`, `Mesh`, `Service Discovery`, `Load Balancer`.
- Determinism vs reproducibility: stable ordering, stable reductions, seeded randomness, per-key RNG, replay, snapshot, checkpoint, exactly-once processing, numeric accuracy, tie breaking, version pinning, environment, hardware dependence.

## 9. State management

- State categories: persistent, ephemeral, derived, cached, session, request-local, task-local, global, shared, external, generated, secret.
- Ownership, source of truth, authority, mutation points, readers/writers, validation, invariants, transitions, versioning, history, audit, timestamps, deletion, archival, retention, recovery, backups, reconciliation.
- `CRUD`, create/read/update/delete, `CQRS`, read model, write model, event sourcing, snapshots, replay, projection, migration, schema evolution, serialization format, backwards/forwards compatibility.
- UI state if relevant: local vs global, server state, cache invalidation, optimistic updates, rollback, suspense, loading/error states, hydration, SSR, reactivity, subscriptions, derived state, memoization, `Observable`, `Signal`, `Store`, `Reducer`, `Atom`, `Bloc`, `Riverpod`, `Provider`, `Zustand`, `Redux`, `XState`, `Automerge`, `Yjs`.
- Session/auth state, cookies, tokens, `CSRF`, `CORS`, `OAuth`, `OIDC`, `JWT`, `SameSite`, `HttpOnly`, `Secure`, expiry, revocation, tenancy, impersonation, permissions, roles, claims. No secrets in doc; name secret references only.

## 10. Persistence

- Database type(s), schema, tables/collections, keys, indexes, constraints, triggers, views, materialized views, partitions, sharding, retention, archival, `TTL`, tombstones, soft delete.
- `ACID`, transactions, isolation, consistency, `WAL`, `MVCC`, replication, backups, point-in-time recovery, disaster recovery, restore testing, `RPO`, `RTO`, high availability, encryption at rest/in transit, access control, audit.
- Migrations, versioning, rollback, expand/contract, backfill, data repair, seeding, test data, `migration`, `schema`, `ORM`, generated queries, query checks.
- Caching layers, invalidation, TTL, stampede prevention, stale reads, versioning, warming, eviction, `LRU`, `LFU`, `FIFO`, `ARC`, distributed cache, cache keys, tenancy, serialization, size bounds, consistency.
- Object/file storage, blobs, `S3`, temporary files, atomic writes, `fsync`, rename, locks, permissions, path safety, symlinks, `..`, encoding, compression, checksums, encryption, deduplication, content addressing, `mmap`, `tempfile`.
- Search index, full-text, vector, graph, analytics, warehouse, lake, streaming logs, event store, `Kafka`, `ClickHouse`, `DuckDB`, `SQLite`, `PostgreSQL`, `MySQL`, `Redis`, `MongoDB`, `Cassandra`, `Scylla`, `Cockroach`, `Spanner`, `DynamoDB`, `Firestore`, `Elasticsearch`, `OpenSearch`, `Pinecone`, `Weaviate`, `Qdrant`, `Milvus`.

## 11. Interfaces and APIs

- Public APIs, internal APIs, CLI commands, GUI screens, web routes, RPC methods, events, webhooks, schemas, protocols, file formats, config formats, plugins, SDK, `ABI`, `FFI`.
- Requests / responses, parameters, return values, errors, status codes, headers, cookies, pagination, filtering, sorting, versioning, content negotiation, `CORS`, `CSRF`, `OpenAPI`, `GraphQL`, `gRPC`, `protobuf`, `Avro`, `JSON`, `YAML`, `XML`, `CSV`, `Parquet`.
- Preconditions, postconditions, invariants, side effects, ordering, concurrency safety, idempotency, rate limits, quotas, auth, authorization, tenancy, auditing, backwards compatibility, deprecation, feature flags, experiments, contract tests, fuzz tests, golden tests.
- Examples, generated docs, clients, server, mocks, testing, observability. No secrets.

## 12. Error handling and recovery

- Error taxonomy, `Result`, `Option`, exceptions, panic, `null`, `nil`, error codes, causes, context, retries, backoff, jitter, retryable vs permanent, poison, timeout, cancellation, partial success, compensation, rollback, transaction boundaries, cleanup, `defer`, `finally`, `Drop`, `Resource`, `Scope`.
- Validation, sanitization, escaping, injection, `XSS`, `SQL injection`, `CSRF`, `SSRF`, `XXE`, `RCE`, path traversal, deserialization, `DoS`, `ReDoS`, `TOCTOU`, secrets, privacy, permission checks.
- Recovery: retry, resume, checkpoint, snapshot, backup, restore, replay, restart, supervision, circuit breaker, fallback, graceful degradation, safe shutdown, drain, startup recovery, health checks, `readiness`, `liveness`, `startup`, `shutdown`, `SIGTERM`, `SIGINT`, `SIGKILL`, `panic hook`.
- User-visible error behavior; logs vs user messages; sensitive data redaction; `PII`, `PHI`, secrets; `observability`, `Sentry`, `OpenTelemetry`, `Prometheus`, `Grafana`, `Loki`, `Tempo`, `Jaeger`, `logs`, `metrics`, `traces`, `alerts`, `dashboards`.
- Incident response; runbooks; `postmortem`; known failure modes; recovery testing; chaos; `RTO`, `RPO`.

## 13. Security and privacy

- Trust boundaries, authentication, authorization, tenancy, `RBAC`, `ABAC`, `ACL`, `ReBAC`, `OAuth`, `OIDC`, `SAML`, `JWT`, `session`, `CSRF`, `XSS`, `SQL injection`, `command injection`, `path injection`, `SSRF`, `XXE`, `XSS`, `CSRF`, `CORS`, `CSP`, `HSTS`, `SameSite`, `Secure`, `HttpOnly`, `TLS`, `mTLS`, `encryption`, `hashing`, `password`, `secrets`, `keys`, `rotation`, `least privilege`, `sandbox`, `CSP`, `permissions`, `rate limits`, `audit`, `logging`, `PII`, `PHI`, `GDPR`, `data retention`, `data deletion`, `export`, `consent`, `license`, `supply chain`, `SBOM`, `dependency scanning`, `vulnerability scanning`, `signed artifacts`, `provenance`, `reproducible builds`.
- What is trusted, what is untrusted, what is validated, what is sanitized, what is escaped, what is encrypted, what is signed, what is authorized, what is logged. No secrets in document.

## 14. Performance and scalability

- Latency, throughput, p50/p95/p99, error rate, availability, durability, consistency, `SLO`, `SLI`, `SLA`, `RTO`, `RPO`, `QoS`, `capacity`, `load`, `scaling`, `memory`, `CPU`, `I/O`, `network`, `disk`, `GPU`, `energy`, `cost`, `startup`, `shutdown`, `idle`, `peak`, `burst`, `tail latency`, `queueing`, `backpressure`, `caching`, `pooling`, `batching`, `streaming`, `pagination`, `indexing`, `partitioning`, `replication`, `sharding`, `locality`, `cold start`, `GC`, `allocation`, `lock contention`, `contention`, `serialization`, `copying`, `compression`, `encryption`, `TLS`, `N+1`, `fan-out`, `fan-in`.
- Profiling, benchmarking methodology, baselines, regression budgets, flamegraphs, traces, histograms, `pprof`, `perf`, `VTune`, `Valgrind`, `Callgrind`, `Cachegrind`, `Massif`, `Heaptrack`, `AddressSanitizer`, `UndefinedBehaviorSanitizer`, `MemorySanitizer`, `ThreadSanitizer`, `JFR`, `Async Profiler`, `cProfile`, `py-spy`, `memray`, `Scalene`, `Ray`, `criterion`, `BenchmarkDotNet`, `hyperfine`, `k6`, `Locust`, `wrk`, `ab`, `JMeter`, `Vegeta`, `Gatling`.
- Realistic workloads, data volume, cardinality, skew, burstiness, locality, cache hit rate, concurrency levels, hardware, cloud region, network, cold/warm caches, `Amdahl`, `Gustafson`, `Universal Scalability Law`, `Little's Law`, `queueing theory`, `M/M/1`, `M/M/c`, `tail amplification`. Benchmarks are claims only if run under documented conditions.

## 15. Testing strategy

- Unit, integration, component, contract, end-to-end, smoke, regression, golden, snapshot, property, fuzz, mutation, fault-injection, chaos, stress, soak, load, performance, concurrency, race, determinism, migration, backwards-compatibility, security, accessibility, localization, visual, API, CLI, UI, acceptance, canary, shadow, synthetic, disaster-recovery tests.
- Fixtures, factories, test data, cleanup, isolation, testcontainers, emulators, mocks, fakes, spies, `Mox`, `Mock`, `NSubstitute`, `MSW`, `nock`, `WireMock`, `Pact`, `VCR`, `Hypothesis`, `QuickCheck`, `PropCheck`, `PropEr`, `Schemathesis`, `AFL`, `libFuzzer`, `cargo-fuzz`, `go-fuzz`, `Jazzer`.
- Coverage, branch, condition, mutation, coverage thresholds, flaky test policy, randomized order, repeated runs, timeouts, resource limits, platform matrix, sanitizers, model checking, invariants, metamorphic testing. What is checked in CI vs local only.

## 16. Build, tooling, and development workflow

- Build targets, generated code, code generation, bindings, `protobuf`, `OpenAPI`, `GraphQL`, `ORM`, migrations, formatters, linters, type checkers, tests, benchmarks, docs, packaging, releases, versioning, `SemVer`, `Conventional Commits`, `Changelog`, `ADR`.
- `.editorconfig`, strict lint configuration, restrictive checks, formatting checks, `max-warnings=0`, `TreatWarningsAsErrors`, `deny warnings`, `typecheck`, `test`, `lint`, `check`, `build`, `run`, `docs`, `clean`, `Make`, `just`, `Task`, `Ninja`, `Bazel`, `CMake`, `Meson`, `Cargo`, `Go`, `Maven`, `Gradle`, `sbt`, `dotnet`, `Composer`, `Bundler`, `uv`, `poetry`, `pip`, `npm`, `pnpm`, `Yarn`, `Bun`, `Deno`, `pnpm`, `Nx`, `Turbo`.
- Environment, secrets, `.env`, `.env.example`, `direnv`, `mise`, `asdf`, `Nix`, `Docker`, `Dev Container`, `Codespaces`, `CI`, `CD`, `PR`, `review`, `release`, `deploy`, `rollback`, `canary`, `staging`, `production`, `feature flags`, `migration lock`, `database lock`, `downtime`, `maintenance`, `backup`, `restore`, `monitoring`, `alerting`, `oncall`, `runbooks`. No secrets.

## 17. Constraints, invariants, assumptions

- Technical constraints, platform constraints, language/runtime versions, browser/OS/device, memory, disk, network, latency, throughput, consistency, security, compliance, licensing, privacy, legal, accessibility, i18n, localization, timezone, encoding, numeric, precision, ordering, compatibility, backwards/forwards compatibility, migration, deployment, cost, team, vendor, offline, air-gap, sandbox, generated, legacy.
- Invariants global/local; safety invariants; liveness; progress; fairness; ordering; atomicity; isolation; durability; referential integrity; type invariants; protocol invariants; concurrency invariants; resource bounds; reentrancy; idempotency; monotonicity; uniqueness; immutability; authorization invariants; audit.
- Assumptions and proof obligations; what happens if assumptions are violated; limits; undefined behavior; platform-specific behavior; known hazards; mitigations; verification.
- Non-goals and rejected requirements.

## 18. Trade-offs, alternatives, and decisions

### Trade-offs

Explain choices affecting correctness, simplicity, performance, scalability, memory, latency, throughput, reliability, consistency, availability, security, privacy, maintainability, testability, portability, operability, cost, developer experience, compatibility, vendor lock-in. What was optimized; what was sacrificed; conditions for revisiting.

### Alternatives considered

For each meaningful alternative: description, advantages, disadvantages, why rejected / when it would be better. Include no-change, simpler, library, framework, database, language, sync/async, concurrency model, architecture, algorithm, data structure, caching, sharding, consistency, deployment, testing, build options.

### Decision log / ADRs

Link `docs/adr/`, `docs/decisions/`, `ARCHITECTURE_DECISIONS.md`, `DECISIONS.md`, `CONTEXT.md`. Summarize active decisions; do not duplicate full ADRs. Fields if inline: status, date, context, decision, rationale, consequences, alternatives, owner, reviewers, supersedes/superseded-by. Keep current facts in this document; keep chronological rationale in ADRs.

## 19. Known technical debt, limitations, risks

- Current shortcuts, known bugs, stale checks, missing tests, missing docs, missing monitoring, missing migrations, missing types, unsafe code, disabled lint rules with rationale, skipped checks, perf cliffs, scalability limits, security gaps, compliance gaps, concurrency hazards, data inconsistencies, operational risks.
- Severity, impact, likelihood, owner, mitigation, remediation plan, blocking condition, trigger for revisiting; avoid silently preserving stale statements.

## 20. Operations and deployment

- Environments, infrastructure, networking, DNS, TLS, proxies, load balancers, CDN, firewalls, IAM, service accounts, secrets, configuration, feature flags, regions, availability zones, clusters, namespaces, tenancy, quotas, scaling policies, resource requests/limits, `CPU`, `memory`, `ephemeral storage`, `GPU`, `sidecars`, `init`, `probes`, `health`, `readiness`, `liveness`, `startup`, `shutdown`, `grace`, `termination`, `PDB`, `HPA`, `VPA`, `KEDA`, `Cron`, `Job`, `Worker`, `Service`, `Ingress`, `Gateway`, `Mesh`.
- Deployment strategy: rolling, blue-green, canary, shadow, recreate, A/B, feature flag, `GitOps`, `CI`, `CD`, `Argo`, `Flux`, `Helm`, `Kustomize`, `Terraform`, `Pulumi`, `CloudFormation`, `CDK`. Versioning, artifacts, signing, provenance, rollback, database migration ordering, schema compatibility, `expand-contract`, `drain`, `migration lock`, `downtime`, `blackout`, `backup`, `restore`, `DR`, `RPO`, `RTO`, `SLO`, `SLA`, `SLI`, `oncall`, `runbooks`, `postmortem`.
- Observability and incident response; logs, metrics, traces, profiling, alerts, dashboards, audit, correlation IDs, request IDs, `OpenTelemetry`, `Prometheus`, `Grafana`, `Loki`, `Tempo`, `Jaeger`, `Sentry`, `CloudWatch`, `Azure Monitor`, `GCP`. Sampling, retention, redaction, secrets, PII.

## 21. Glossary

Define domain and technical terms, acronyms, abbreviations, naming conventions, statuses, states, roles, permissions, events, messages, components, invariants, algorithms, patterns. Link canonical source or standard. Avoid restating code comments.

## 22. References

Official docs, standards, papers, books, repo docs, ADRs, diagrams, generated references, `CONTEXT.md`, `README`, source file references, test references, runbooks. Mark verified vs inferred.

## 23. Keeping this document updated

- Read before editing; update same change; reconcile session end; keep generated diagrams accurate; verify paths/links; check contradictions; run checks; state what changed; do not mark claims verified unless checked.
````

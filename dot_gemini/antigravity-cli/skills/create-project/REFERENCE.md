# Create-project reference

## `.editorconfig`

Create `.editorconfig` at repository root. Merge with an existing file; do not erase stricter local settings.

```ini
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
indent_style = space
indent_size = 4

[*.py]
indent_size = 4

[*.{js,jsx,mjs,cjs,ts,tsx,mts,cts,json,jsonc,json5,css,scss,sass,less,html,vue,svelte,yml,yaml}]
indent_size = 2

[*.rs]
indent_size = 4

[*.go]
indent_style = tab
indent_size = tab
tab_width = 4

[*.{c,h,cc,cpp,cxx,hpp,hh,hxx,cs,java,kt,kts,php,swift,scala}]
indent_size = 4

[*.{rb,rake,gemspec,dart,ex,exs}]
indent_size = 2

[*.{sh,bash,zsh,lua,erl,hrl,fs,fsx,ml,mli}]
indent_size = 4

[*.{r,R}]
indent_size = 4

[*.hs]
indent_size = 4

[*.sql]
indent_size = 4

[*.{ps1,psm1,psd1}]
indent_size = 4

[*.md]
max_line_length = off

[Makefile]
indent_style = tab

[*.mk]
indent_style = tab
```

Adjust `max_line_length`, quote style, final newline, or indentation only to match verified formatter settings; keep `.editorconfig`, linter, and formatter aligned.

## Language and framework selection

Use native ecosystem tooling; do not force one universal linter. Enable every supported check, then allow only documented, minimal exceptions. Run all checks with warnings treated as errors. Check current docs because rule names and plugin composition change.

### Python

- Core: Ruff with `select = ["ALL"]`, minimal documented ignores; Ruff formatter; strict mypy (`strict = true`) or strict Pyright. Run Security checks already included in Ruff; add Bandit if required. Restrictive exception: no `# noqa`, `# type: ignore`, or per-file ignores without a reason and issue/owner when the project permits.
- Django: Ruff Django rules; `django-stubs` + strict mypy; `python manage.py check`, migrations checks, `django` security checks; framework test runner.
- FastAPI / Starlette: strict types; Pydantic settings/models; OpenAPI/schema checks; async testing.
- Flask: strict types; app-factory tests; security scanner.
- Pytest: Ruff Pytest rules; strict markers/config; `pytest -W error`.
- Packaging: build + package metadata checks; dependency locking; `pip-audit`, `uv`/`poetry`/`pip-tools` lock checks as appropriate.

### JavaScript / TypeScript

- Core JS/TS: ESLint flat config; `@eslint/js` recommended; TypeScript ESLint `strictTypeChecked` + `stylisticTypeChecked`; Unicorn; Import; Promise; Regexp; Security; SonarJS; Node where appropriate; Prettier last with ESLint conflicts disabled. `tsc --noEmit`; `eslint . --max-warnings=0`. Enable strict TS settings including `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `noImplicitOverride`, `noFallthroughCasesInSwitch`, `noUnusedLocals`, `noUnusedParameters`, `noImplicitReturns`, `useUnknownInCatchVariables`.
- React: React, React Hooks, React Refresh, JSX a11y; React Compiler rules when used.
- Next.js: Next plugin + recommended/core-web-vitals, strict React/TS additions, a11y; framework type generation + build checks.
- Remix / React Router / TanStack: route/schema checks + React strict checks.
- Vue: `eslint-plugin-vue` strict/recommended + `vue-tsc`; component checks.
- Svelte: `eslint-plugin-svelte` + `svelte-check`, strict component checks.
- Angular: `angular-eslint`, strict templates, `tsc`, `ng test`, accessibility checks.
- Node: Node plugin, security, promise, import; environment correctness.
- Express / Fastify / Koa / Hono / NestJS: security, validation, async error checks; framework-specific plugins; contract/schema checks.
- CSS / SCSS / HTML: Stylelint strict + standard + order + no-duplicates; `html-validate` / `HTMLHint`; Prettier; axe/pa11y accessibility checks.
- Package ecosystem: `npm audit`, `pnpm audit`, `yarn audit`, `osv-scanner`, lockfile checks; `knip`, `ts-prune`, `madge`, `cspell` when supported.

### Rust

- Core: `cargo fmt --check`; Clippy `pedantic`, `nursery`, `cargo`, selected `restriction`, `all`, and `warnings` as errors; `-D warnings`; `unsafe_code = forbid`, `missing_docs`, `missing_debug_implementations`, `unreachable_pub`, and other supported `rustc` lints where compatible. `cargo test`, `cargo doc`, `cargo clippy --all-targets --all-features`, `cargo audit`, `cargo deny`.
- `Cargo.toml` `[lints]`; `clippy.toml`, `rustfmt.toml`, `deny.toml`.
- Async: `clippy::unused_async`, cancellation-safety review, `tokio` console or tracing checks when supported; no blanket `allow`.
- Frameworks: Axum, Actix, Rocket, Warp, Poem, Loco, Leptos, Dioxus, Yew, Sycamore, Tauri, Bevy, Clap, Serde, SQLx, SeaORM, Diesel, Tonic, Tower. Add framework-specific lints/tests; DB macro checks; API contract checks; frontend checks for web UI; bundle checks for Tauri.
- Unsafe: `miri`, sanitizers, loom/model checks when relevant; every unsafe block needs documented invariants; `cargo geiger` if used.

### Go

- Core: `gofmt`, `goimports`, `go vet`, `staticcheck`, `golangci-lint`; `.golangci.yml`. Enable `enable-all` or the broadest supported set with documented exclusions. Include correctness, error handling, security, concurrency, resource, complexity, formatting, naming, and documentation linters; useful examples include `errcheck`, `govet`, `gosec`, `revive`, `gocritic`, `gocyclo`, `nilerr`, `errorlint`, `exhaustive`, `noctx`, `bodyclose`, `sqlclosecheck`, `rowserrcheck`, `contextcheck`, `unused`, `unparam`, `misspell`, and `gofumpt` when available.
- `go test ./...`, `go test -race`, `go test -shuffle=on`, `go test -count=1`, `go test -cover`, `govulncheck`. Add `go test -asan`, `go test -msan`, `go test -fuzz`, `go test -bench`, or model checks when relevant and supported.
- Frameworks: Gin, Echo, Fiber, Chi, Gorilla Mux, `net/http`, Cobra, Viper, Kubernetes, gRPC, Connect, SQLC, Ent, GORM, pgx, Huma, Validator. Add framework-specific generation checks, OpenAPI/schema checks, Kubernetes checks, NilAway, shadow/vet analyzers, query checks, and contract tests.
- CLI `golangci-lint run --max-issues-per-linter=0 --max-same-issues=0`.

### C

- Core: `clang-format`, `clang-tidy`, `cppcheck`, `clang`, `gcc`, `scan-build`, `cpplint`, `include-what-you-use`. `-std=c11` or newer according to project; `-Wall -Wextra -Wpedantic -Werror -Wconversion -Wshadow -Wformat=2 -Wstrict-prototypes -Wmissing-prototypes -Wundef -Wvla -Walloca`, `-fanalyzer`, sanitizers (`address`, `undefined`, `leak`, `thread`, `memory` when supported), `CMake CMAKE_COMPILE_WARNING_AS_ERROR`. `clang-tidy` `checks: '*'` with documented exclusions, especially `cert-*`, `bugprone-*`, `clang-analyzer-*`, `misc-*`, `readability-*`, `portability-*`, `hicpp-*`.
- C11 threads / `pthreads`: lock ordering, atomic ordering, race checks, `Helgrind`, `ThreadSanitizer`; cancellation and signal safety.
- Safety standards: MISRA C, CERT C, CWE checks, stack usage, complexity limits, recursion checks. No `void *` leaks, unchecked returns, integer overflow, buffer overflows; require ownership conventions.
- Build systems: CMake, Meson, Ninja, Make, Bazel. Frameworks/libs: POSIX, Win32, GLib, SDL, raylib, Qt (C APIs), OpenSSL, SQLite, libuv, curl, protobuf-c. Run tests + sanitizers.

### C++

- Core: `clang-format`, `clang-tidy`, `cppcheck`, `include-what-you-use`, `clang`, `gcc`. C++17/20/23 according to project; `-Wall -Wextra -Wpedantic -Werror -Wconversion -Wshadow -Wold-style-cast -Wcast-align -Wunused -Woverloaded-virtual -Wnon-virtual-dtor -Wdouble-promotion`, `-fanalyzer`, sanitizers, `CMake CMAKE_COMPILE_WARNING_AS_ERROR`. `clang-tidy` checks `*` minus documented exclusions; CppCoreGuidelines, BugProne, Modernize, Performance, Readability, Misc, Portability, HICPP, CERT, Concurrency, CppCoreGuidelines-avoid-*.
- Type safety: no C-style casts, narrowing, unchecked `optional`, unchecked `expected`, null deref, lifetime issues, iterator invalidation, data races, false sharing; prefer RAII, `std::span`, `std::string_view`, `std::unique_ptr`, `std::shared_ptr`, `std::optional`, `std::variant`, `gsl`, `std::expected`.
- Concurrency: `clang-tidy` concurrency checks, `ThreadSanitizer`, `Helgrind`, `loom`-style tests where relevant; verify `std::atomic` ordering, `std::memory_order`, `std::jthread`, cancellation, lock ordering, `std::mutex`, `std::shared_mutex`, `std::condition_variable`, `std::latch`, `std::barrier`, `std::semaphore`, `std::async`, executors.
- Frameworks/libs: Boost, Qt, wxWidgets, GTKmm, FLTK, SFML, SDL, GLFW, OpenGL, Vulkan, CUDA, TBB, OpenMP, oneTBB, `abseil`, `fmt`, `spdlog`, `nlohmann::json`, `Catch2`, `GoogleTest`, `Benchmark`, `doctest`, `Boost.Test`. GoogleTest `--gtest_fail_on_environment_check_failure`; Qt checks; CUDA `compute-sanitizer`.

### C# / .NET

- Core: `.editorconfig` analyzer rules; `AnalysisMode.AllEnabledByDefault`; `AnalysisLevel=latest-all`; `TreatWarningsAsErrors=true`; `EnforceCodeStyleInBuild=true`; `Nullable=enable`; `WarningsAsErrors=*`; `CodeAnalysisTreatWarningsAsErrors=true`. `StyleCop.Analyzers`, `Roslynator.Analyzers`, `SonarAnalyzer.CSharp`, `Microsoft.CodeAnalysis.NetAnalyzers`, `Microsoft.CodeAnalysis.BannedApiAnalyzers`, Security analyzers; `dotnet format --verify-no-changes`; `dotnet test`; `dotnet build`; `dotnet list package --vulnerable`; `dotnet list package --outdated`.
- Frameworks: ASP.NET Core, Blazor, Minimal APIs, MVC, Razor Pages, SignalR, gRPC, Worker Services; EF Core; MediatR; FluentValidation; Serilog; xUnit/NUnit/MSTest; Moq/NSubstitute. Framework analyzers, API compatibility, migration checks, `dotnet ef`, OpenAPI checks, auth/security tests, `ASP.NET Core` strict template checks.
- Desktop/mobile: WPF, WinForms, MAUI, WinUI, Avalonia, Unity, Xamarin where retained; add UI accessibility, threading (`async`, `SynchronizationContext`, `CancellationToken`), binding, serialization, and platform checks. `System.Threading.Channels`, `Dataflow`, `Parallel`, `Task`, `ValueTask`, PLINQ; verify no sync-over-async, no unobserved tasks, no shared mutable state.
- `Directory.Build.props`, `Directory.Build.targets`, `global.json`, `NuGet.Config`; central package management. `csharp_style_*`, `dotnet_style_*`, `dotnet_diagnostic.*.severity=error`, `dotnet_analyzer_diagnostic.severity=error`, `generated_code` exclusions only.

### Java

- Core: `javac -Xlint:all -Werror`; Error Prone; NullAway; Checkstyle; Spotless or Spotless + Palantir/Eclipse/AOSP style; SpotBugs + `findsecbugs`; PMD; ArchUnit; OWASP Dependency-Check; `javadoc` strictness. `maven-compiler-plugin`, `maven-checkstyle-plugin`, `spotbugs-maven-plugin`, `pmd`, `jacoco`, `enforcer`, `dependency-check`, `versions`, `license`. Gradle `allWarningsAsErrors`, `options.compilerArgs`, `checkstyle`, `pmd`, `spotbugs`, `jacoco`, `forbiddenApis`, `dependency-check`. `mvn verify`, `gradle check`.
- Spring Boot: `spring-javaformat`, `spring-boot-starter-test`, Checkstyle Spring, `spring-javaformat`, `Spring Boot` configuration processor, `spring-boot-properties-migrator`, `spring-cloud-contract`, `Testcontainers`, `JUnit 5`, `Mockito`, `AssertJ`, `RestAssured`, `Spring Security Test`. Spring-specific rules; actuator; OpenAPI; `spring-boot` dev checks; `native-image` checks when relevant.
- Frameworks: Jakarta EE, Hibernate, JPA, MyBatis, JOOQ, Vert.x, Quarkus, Micronaut, Dropwizard, Play, Struts, JSF, Kafka, Akka, Reactor, RxJava, `Jackson`, `Gson`, `Protobuf`. Add `hibernate-enhance`, `querydsl`, `openapi`, `javadoc`, `api-diff`, `reactive` checks. `virtual threads`, `StructuredTaskScope`, `ExecutorService`, `CompletableFuture`, `ForkJoin`, `Flow`, `Atomic`, `Lock`, `ConcurrentHashMap` checks for races/deadlocks.
- Formatting baseline matching `.editorconfig`; no `@SuppressWarnings`, `@SuppressFBWarnings`, `//noinspection`, Checkstyle suppressions without scoped rationale.

### Kotlin

- Core: `ktlint`, `detekt`, `ktfmt`, `ksp`, `dokka`. Detekt build-upon-default + all available rules with scoped exclusions; `allWarningsAsErrors`; `explicitApi`; `jvmTarget`, `languageVersion`, `apiVersion`. `ktlintCheck`, `ktlintFormat`, `detekt`, `test`, `build`, `apiCheck`, `binaryCompatibilityValidator`, `dependencyCheck`. `kotlinx-coroutines`, `kotlinx.serialization`, `kotlinx-datetime`.
- Spring Boot: Kotlin Spring plugin, `kotlin-spring`, `kotlin-jpa`, `kotlin-allopen`, `kotlin-noarg`, `spring-javaformat`, `detekt`, `ktlint`, `spring-boot-starter-test`, `MockK`, `Mockito`, `JUnit 5`, `Testcontainers`. `kotlin.coroutines` checks; `runBlocking` restrictions; `Dispatchers`, `CoroutineScope`, `SupervisorJob`, `Flow`, `StateFlow`, `SharedFlow`, cancellation, `withContext`, `Mutex`, `Semaphore`, `Channel`, `kotlinx.atomicfu`.
- Android: `androidx`, `lint`, `ktlint`, `detekt`, `spotless`, `ksp`, `room`, `hilt`, `koin`, `compose`, `compose-lint`, `lintVital`, `test`, `connectedCheck`. Compose checks; `remember`, `LaunchedEffect`, `DisposableEffect`, `SideEffect`, state hoisting, recomposition, stability, `ViewModel`, `Flow`, `lifecycleScope`, `viewModelScope`, `StrictMode`.
- Frameworks: Ktor, Arrow, Koin, Coroutines, Serialization, SQLDelight, Kotest, Kotlinx-atomicfu, Kotlin Multiplatform. Kotlin MPP checks; JS/TS checks for JS target; Native checks; serialization checks. No suppressions without reason.

### Scala

- Core: `scalafmt`, `scalafix`, `Scalastyle`, `WartRemover`, `Scapegoat`, `Silencer`, `Acyclic`, `Scapegoat`, `Coursier`. `-Xfatal-warnings`, `-Xlint`, `-Wunused`, `-Wvalue-discard`, `-Wnonunit-statement`, `-Xcheckinit`, `-Ywarn-dead-code`, `-Ywarn-numeric-widen`. `sbt-tpolecat`, `sbt-scalafmt`, `sbt-scalafix`, `sbt-wartremover`, `sbt-doctest`, `sbt-header`, `sbt-updates`, `sbt-dependency-check`. `sbt scalafmtCheckAll`, `sbt scalafix`, `sbt test`, `sbt doc`.
- Frameworks: Cats, Cats Effect, ZIO, ZIO HTTP, Http4s, Akka / Pekko, Play, Finatra, Scalatra, Slick, Doobie, ScalikeJDBC, Shapeless, Typelevel. Cats/FP lints, `-Wnonunit-statement`, discard checks, effect tracking, `scalacheck`, `munit`, `scalatest`, `weaver`. Concurrency: Future vs effect discipline, `Cats Effect` fiber checks, `ZIO` supervision, `Akka` actor checks, backpressure, stream checks, cancellation, `Resource`, `Scope`, `MonadCancel`, `Atomic`, `Ref`, `Deferred`, `Queue`, `Semaphore`, `Latch`.
- Scala.js / Native: JS lint + `scalajs`, Native checks; `scalafmt`, `scalafix`. No `@SuppressWarnings`, `// scalafix:off`, `scalafix:ok`, `wartremover.excluded` without scoped rationale.

### PHP

- Core: `declare(strict_types=1);`; PHPStan level `max`, strict rules, deprecation rules, PHPStan extensions; Psalm `errorLevel=1`, `psalm` strict; PHP_CodeSniffer (PSR-12 + strict extras); PHP-CS-Fixer or Laravel Pint; Rector; PHPUnit; Infection; `composer validate`, `composer audit`, `roave/security-advisories`, `phpstan`, `psalm`, `phpcs`, `php-cs-fixer`, `rector`, `phpmd`, `phpcpd`, `phpstan-phpunit`, `phpstan-deprecation-rules`, `phpstan-strict-rules`, `phpstan-webmozart-assert`.
- `php -d error_reporting=E_ALL -d display_errors=1`, `php -l`, `PHP` strict types; no `@phpstan-ignore`, `@psalm-suppress`, `@phpcs`, `phpcs:disable`, `rector` skipped rules without scoped rationale.
- Laravel: `Larastan`, `laravel-pint`, `phpstan`, `psalm`, `php-cs-fixer`, `laravel-ide-helper`, `barryvdh`, `laravel-debugbar` dev only, `spatie`, `laravel-dusk`, `Pest`, `PHPUnit`, `Testcontainers`, `Laravel` strict migrations, `app` type checks, `Eloquent` type checks, `Octane`, `Horizon`, `Scout`. `php artisan test`, `php artisan migrate`, `php artisan config:cache`, `php artisan route:cache`, `php artisan view:cache`, `php artisan model:check`, `php artisan schedule`, `php artisan queue`.
- Symfony: `phpstan-symfony`, `phpstan-doctrine`, `phpstan-phpunit`, `php-cs-fixer`, `Pint`, `Symfony` coding standards, `Api Platform`, `Doctrine`, `Messenger`, `Workflow`, `Security`, `Serializer`, `Validator`. `bin/console lint`, `bin/console debug`, `cache`, `router`, `Doctrine`, `Symfony` PHPUnit bridge, `Flex` checks.
- WordPress / Drupal: PHPCS WordPress / Drupal standards, PHPStan WordPress / Drupal, `Psalm`, `Rector`, `PHPUnit`, `Behat`, `WP-CLI`, `Drush`, `composer`. WordPress hooks, escaping, sanitization, nonces, capabilities, i18n, WPCS; Drupal coding standards, hooks, services, cache, entities.

### Ruby

- Core: `RuboCop`, `rubocop-rails`, `rubocop-rspec`, `rubocop-performance`, `rubocop-thread_safety`, `rubocop-i18n`, `rubocop-capybara`, `rubocop-factory_bot`, `rubocop-minitest`, `rubocop-sequel`, `rubocop-sorbet`, `rubocop-md`, `Standard`, `Reek`, `Flog`, `Flay`, `Brakeman`, `bundler-audit`, `RubyAudit`, `RSpec`, `Minitest`, `Capybara`, `SimpleCov`. `AllCops`, `DisabledByDefault=false`, `NewCops=enable`, `SuggestExtensions=false` only when appropriate, strict `Metrics`, `Layout`, `Style`, `Lint`, `Security`, `Bundler`, `Gemspec`, `Naming`. `rubocop -A` separate; CI `rubocop --fail-level=warning`, `rspec`, `brakeman`, `bundler-audit`, `steep`, `sorbet`.
- Types: `Sorbet` `sig`, `srb tc`, `Steep`, `RBS`, `TypeProf`, `sorbet-runtime`, `T::Struct`, `T::Enum`, `T::Sig`, `T::Generic`, `T::Sig::WithoutRuntime` only with rationale. No `T.untyped`, `T.anything`, `sig { void }` shortcuts where strict types are possible; no `Sorbet` `# typed: false`, `# typed: ignore`, `Steep` ignore without scoped rationale. `sorbet` `--strict`, `--no-stdlib`, `--silence-dev-message`, `Steepfile`, `sorbet/rbi`.
- Rails: `rubocop-rails`, `rails_best_practices`, `Brakeman`, `Bundler::Audit`, `Pundit`, `Cancancan`, `Devise`, `SimpleForm`, `Haml` / `Slim` / `ERB`, `erblint`, `slim-lint`, `haml-lint`, `i18n`, `factory_bot`, `FactoryBot` syntax, `DatabaseCleaner`, `TestProf`, `RSpec`, `Capybara`, `Playwright`, `VCR`, `WebMock`. `bin/rails test`, `bin/rspec`, `bin/rails db:migrate`, `bin/rails db:test:prepare`, `bin/rails assets`, `bin/rails zeitwerk:check`, `bin/rails routes`, `bin/rails runner`, `bin/rails console`, `bin/rails db:schema`, `bin/rails db:seed`, `bin/rails credentials`. `rails` strict migrations, strong parameters, escaping, CSRF, session, cookies, secrets, `ActiveRecord`, `ActiveJob`, `ActionCable`, `Sidekiq`, `GoodJob`, `Solid Queue`. Check `bundler`, `rubygems`, `ruby` version.
- Other frameworks: Sinatra, Roda, Hanami, Grape, Rails Engine, Jekyll, Hugo-Ruby, `rack`, `puma`, `falcon`, `sidekiq`, `resque`, `good_job`, `kafka`, `amqp`, `grpc`. Add framework-specific lints/tests.

### Swift

- Core: `SwiftLint`, `SwiftFormat` or `swift-format`, `swiftc -warnings-as-errors`, strict concurrency checking, `swift test`, `swift build`, `Periphery`, `Sourcery`, `SwiftDocC`. SwiftLint `only_rules` / `opt_in_rules` broad, `strict`, `lenient=false`, `reporter`, `excluded` only generated/vendor, `disabled_rules=[]`, `warning_threshold=0`, no `swiftlint:disable`, `// swiftlint:disable`, `// swiftlint:enable` without scoped rationale. SwiftFormat `--lint`, `--verbose`, `--cache`. `Sendable`, `MainActor`, `nonisolated`, `isolated`, `actor`, `Task`, `TaskGroup`, `AsyncSequence`, `AsyncStream`, `Continuation`, `CheckedContinuation`, `Mutex`, `Atomic`, `OSAllocatedUnfairLock`, `DispatchQueue`, `Semaphore`, `DataRace`, `Cancellation`, `TaskLocal`, `Clock`, `Duration`. `swift test --parallel`, `swift test --sanitize=thread`, `--sanitize=address`, `--sanitize=undefined`, `tsan`, `asan`, `ubsan`.
- SwiftUI: SwiftUI accessibility, `Accessibility`, `Preview`, `View`, `Observable`, `Observation`, `Bindable`, `State`, `Binding`, `Environment`, `PreferenceKey`, `GeometryReader`, `Layout`, `Animation`, `Transaction`, `NavigationStack`, `Sheet`, `Popover`, `Focus`, `Scene`, `Window`, `App`. Snapshot tests; `ViewInspector`, `XCTest`, `swift-testing`, `XCTestExpectation`, `async` tests. UIKit: `UIView`, `UIViewController`, `AutoLayout`, `Dynamic Type`, `VoiceOver`, `UIAccessibility`, `Appearance`, `TraitCollection`, `Lifecycle`. Vapor, Hummingbird, Perfect, Kitura, gRPC, SwiftNIO, GraphQL; check server concurrency and resource safety.

### Objective-C

- Core: `clang-format`, `clang-tidy`, `OCLint`, `Infer`, `Clang Static Analyzer`, `-Wall -Wextra -Werror`, `-Wnullable-to-nonnull-conversion`, `-Wimplicit-atomic-properties`, `NS_ASSUME_NONNULL_BEGIN`, `NS_ASSUME_NONNULL_END`, `NS_DESIGNATED_INITIALIZER`, `NS_UNAVAILABLE`, `NS_REQUIRES_SUPER`, `nullable`, `nonnull`, `null_resettable`, `instancetype`. `static analyzer`, `Analyzer`, `Xcode` analyzer, `Address Sanitizer`, `Thread Sanitizer`, `UBSan`. `XCTest`, `OCMock`, `Kiwi`. Strict ARC; no retain cycles; `weakSelf` / `strongSelf`, `dispatch`, `NSOperation`, `NSOperationQueue`, `GCD`, locks, `os_unfair_lock`, `@synchronized`, `NSRecursiveLock`, `dispatch_semaphore`, `dispatch_group`, `dispatch_barrier`, `Memory` checks.
- Frameworks: Foundation, UIKit, AppKit, CoreData, CoreAnimation, AVFoundation, CoreBluetooth, Security, `XCTest`, `Swift` interop. Framework-specific checks. No `#pragma clang diagnostic ignored`, `NSInvocation` tricks, or `__unsafe` without scoped rationale.

### Dart / Flutter

- Core: `dart analyze --fatal-infos --fatal-warnings`, `dart format`, `dart test`, `dart pub`, `dart run`, `dart fix`. `very_good_analysis`, `lints`, `core`, `recommended`, `strict-casts`, `strict-inference`, `strict-raw-types`, `avoid_dynamic_calls`, `unawaited_futures`, `discarded_futures`, `cancel_subscriptions`, `close_sinks`, `literal_only_boolean_expressions`, `prefer_final_*`, `public_member_api_docs`, `package_api_docs`. `analyzer` `strong-mode`, `errors`, `warnings`, `hints` as errors. `dart test --test-randomize-ordering-seed=random`, coverage. `dependency_validator`, `leak_tracker`, `knockout`, `source_gen`, `build_runner`.
- Flutter: `flutter analyze`, `flutter test`, `flutter test --coverage`, `flutter format`, `flutter pub`, `flutter lints`, `flutter_style_guide`, `flutter_plugin_tools`, `integration_test`, `golden` tests, `widget` tests, `patrol`, `flutter_driver`, `flutter_test`. Widgets, `State`, `StatelessWidget`, `StatefulWidget`, `BuildContext`, `Key`, `GlobalKey`, `InheritedWidget`, `Provider`, `Riverpod`, `Bloc`, `Cubit`, `Flutter Bloc`, `GetX`, `Stacked`, `MobX`, `Redux`, `GoRouter`, `AutoRoute`. `dispose`, `mounted`, `setState`, `WidgetsBinding`, `Scheduler`, `MediaQuery`, `Theme`, `Semantics`, accessibility, `Semantics`, `ExcludeSemantics`, `MergeSemantics`, `Focus`, `Form`, validation, localization, `intl`. `iOS`, `Android`, `Web`, `Desktop`, `Windows`, `macOS`, `Linux` checks. Flutter Strict Mode; no `dart:mirrors` on Flutter; no generated files unchecked.

### Elixir / Erlang

- Elixir: `mix format`, `mix format --check-formatted`, `mix compile --warnings-as-errors`, `Credo` `--strict`, `Dialyxir`, `Doctor`, `Sobelow`, `MixAudit`, `Boundary`, `Still`, `ExCoveralls`, `ExDoc`. `mix test`, `mix test.watch`, `mix test --trace`, `mix test --max-failures=1`, property testing, `StreamData`, `PropCheck`, `Mox`, `Bypass`, `ExVCR`. `Credo` all checks; `dialyzer` PLT; `@spec`, `@type`, `@doc`, `@moduledoc`, `@impl`, `@derive`, `@enforce_keys`; no `@dialyzer`, `@credo`, `# credo:disable`, `Code.compiler_options(ignore_module_conflict...)`.
- Concurrency: `GenServer`, `Supervisor`, `DynamicSupervisor`, `Task`, `Task.Supervisor`, `Agent`, `Registry`, `GenStage`, `Flow`, `Broadway`, `Process`, `send`, `receive`, `spawn`, `spawn_link`, `monitor`, `trap_exit`, `ETS`, `Mnesia`, `Phoenix`, `LiveView`, `Ecto`, `Oban`, `Broadway`, `RabbitMQ`, `Kafka`. Verify message ordering, backpressure, cancellation, shutdown, `handle_info`, `handle_call`, `handle_cast`, `call`, `cast`, `reply`, `noreply`, supervision strategies, restart intensity, `Process.sleep` restrictions, `Receive` timeouts, `GenServer` `handle_continue`, `Task.async`, `Task.await`, `Task.await_many`, `Task.yield`, `Stream.async`, `Flow`.
- Phoenix / Ecto: `Credo`, `Sobelow`, `mix phx`, `mix ecto`, `mix ecto.migrate`, `mix test`, `ExUnit`, `Ecto.Changeset`, `Ecto.Query`, `Ecto.Schema`, `Ecto.Repo`, `Ecto.Multi`, `Ecto.Sandbox`, `preload`, `assoc`, `constraints`, `Phoenix` router/pipeline checks, `LiveView`, `HEEx`, `HTML`, `JS`, `esbuild`, `tailwind`. Security checks for CSRF, XSS, SQL injection, secrets, auth.
- Erlang: `erlc -Werror`, `Dialyzer`, `Xref`, `PropEr`, `Common Test`, `EUnit`, `Rebar3`, `rebar3_lint`, `elvis`, `erlfmt`, `xref`, `dialyzer`, `hipe`, `supervisor`, `gen_server`, `gen_statem`, `gen_event`, `ets`, `mnesia`, `sys`, `dbg`, `trace`, `logger`. `-Wall`, `-Wunused`, `-Wunsafe`, `-Wshadow`, `-Werror`. Strict `spec`, `type`, `callback`, `optional_callbacks`, `record`, `behaviour`. Concurrency checks; no silently dropped messages; bounded mailboxes; backpressure; cancellation; process leaks.

### Haskell

- Core: `GHC` `-Wall -Werror`, `-Wcompat`, `-Widentities`, `-Wmissing-export-lists`, `-Wmissing-import-lists`, `-Wmissing-signatures`, `-Wname-shadowing`, `-Wincomplete-patterns`, `-Wincomplete-uni-patterns`, `-Wincomplete-record-updates`, `-Wpartial-fields`, `-Wredundant-constraints`, `-Wunused-packages`, `-Wunused-type-patterns`, `-Wnoncanonical-monad-instances`, `-Wstar-is-type`, `-Wprepositive-qualified-module`. `HLint`, `Stan`, `Weeder`, `Doctest`, `Ormolu` / `Fourmolu`, `stylish-haskell`, `cabal check`, `stack`, `Cabal`, `Hackage`, `Nix`. `cabal test`, `stack test`, `hspec`, `tasty`, `QuickCheck`, `SmallCheck`, `Hedgehog`, `hedgehog`, `LeanCheck`. No `{-# OPTIONS_GHC -w #-}`, `-fno-warn`, `hlint ignore`, `Stan` ignore without scoped rationale.
- Frameworks: Servant, Scotty, Yesod, Warp, Conduit, Pipes, Streaming, Lens, Aeson, Text, ByteString, Vector, UnorderedContainers, Stm, Async. `-threaded`, `-rtsopts`, `-with-rtsopts`, `+RTS`, `-N`, `-s`, `-xc`, `-h`, `eventlog`, `async`, `stm`, `MVar`, `TMVar`, `TChan`, `TQueue`, `TBQueue`, `QSem`, `QSemN`, `killThread`, `mask`, `bracket`, `finally`, `onException`, `withAsync`, `race`, `concurrently`, `mapConcurrently`, `pooledMapConcurrently`, `atomically`, `orElse`, `retry`, `check`, `throwSTM`, `catch`, `throwIO`, `evaluate`, `force`, `deepseq`. Verify purity, exceptions, resource safety, immutability, evaluation order, space leaks, thunks, strictness, `seq`, `bang`, `Strict`, `StrictData`, `UNPACK`, `INLINABLE`, `SPECIALIZE`.

### OCaml

- Core: `dune`, `ocamlformat`, `ocaml-lsp`, `ocamlfind`, `opam`, `Merlin`. `dune build @fmt`, `dune build`, `dune runtest`, `dune lint`, `dune fmt`. Strict compiler warnings; `-w +a`, `-warn-error +a`, `-strict-sequence`, `-strict-formats`, `-principal`, `-safe-string`, `-short-paths`, `-warn-missing-record-field-pattern`, `-warn-partial-match`, `-warn-unused`, `-warn-unused-pattern`, `-warn-unused-unit`. `OUnit`, `Alcotest`, `QCheck`, `Crowbar`, `Bisect`, `Odoc`.
- Strict type checking; `option`, `result`, `variant`, `polymorphic variant`, `phantom`, `GADT`, `module`, `functor`, `signature`, `mli`, `effects`, `algebraic effects`. `Lwt`, `Async`, `Eio`, `Domain`, `Domains`, `Mutex`, `Semaphore`, `Atomic`, `Condition`, `Channel`, `Stream`, `Seq`, `par`, `Task`. Frameworks: Dream, Eio, Riot, Opium, Cohttp, Mirage, Js_of_ocaml, Reason, BuckleScript. No blanket `Obj.magic`, `unsafe`, `external`, warnings disabled, or ignored results.

### F#

- Core: `dotnet fantomas`, `FSharpLint`, `Ionide`, `F# Analyzers`, `Paket`, `FAKE`. `dotnet format`, `dotnet test`, `dotnet build`, `TreatWarningsAsErrors`. `FSharpChecker`, `FSharp.Compiler.Service`, `FSharp.Core`. `FsUnit`, `Expecto`, `FsCheck`, `Unquote`, `xUnit`, `NUnit`.
- Type checking: `option`, `Result`, `Choice`, `DiscriminatedUnion`, `Record`, `Sequence`, `Async`, `Task`, `ValueTask`, `MailboxProcessor`, `Agent`, `Channel`, `Hopac`, `Reactive`. `async`, `let!`, `do!`, `return!`, `match!`, `CancellationToken`, `SemaphoreSlim`, `lock`, `Mutex`, `ReaderWriterLockSlim`, `ConcurrentDictionary`, `ConcurrentQueue`, `ConcurrentBag`, `BlockingCollection`. Frameworks: Suave, Saturn, Giraffe, Falco, ASP.NET Core F#, Elmish, Fable, Avalonia.FuncUI, FSharp.Data, SQLProvider. No `#nowarn`, `!`, unchecked casts, or `unbox` without scoped rationale.

### Lua

- Core: `luacheck`, `Selene`, `StyLua`, `LuaFormatter`, `EmmyLua`, `LuaLS`, `LDoc`. `luacheck --codes --ranges`, `lua -W`, strict `_G`, `std`, `globals`, `read_only`, `max_line_length`, `max_cyclomatic_complexity`, `max_line_count`. `busted`, `LuaUnit`, `TestMore`, `Telescope`. `luarocks`, `LuaJIT`.
- Concurrency / runtime: coroutine checks; `coroutine`, `resume`, `yield`, `wrap`, `status`, `close`, `isyieldable`, event loop, `luv`, `luvit`, `OpenResty`, `ngx`, `Neovim`. Frameworks: Neovim plugins, LÖVE, LuaRocks, OpenResty, Kong, APISIX, World of Warcraft, Redis Lua, Fennel, MoonScript. Check sandboxing, globals, `nil`, truthiness, integer/float, table mutation, metatables, `__index`, `__newindex`, `__metatable`, `__call`, `__gc`, finalizers, weak tables, resource cleanup, strict `local`. No `load`, `loadstring`, `eval`, `os.execute`, `io.popen`, `dofile`, `require` dynamic paths without validation.

### Shell

- Bash / POSIX sh: `ShellCheck`, `shfmt`, `checkbashisms`, `shellharden`, `beep`, `Bash` strict `set -euo pipefail`, `set -E`, `set -o errtrace`, `set -o functrace`, `IFS`, `LC_ALL`, `PATH`, `umask`, `trap`, `mktemp`, `trap EXIT`, `command -v`, `getopts`, quoting, `[[ ]]`, `(( ))`, arrays, `mapfile`, `readarray`, `wait`, `jobs`, `xargs -0`, `find -print0`. `shellcheck -o all`, `shellcheck -x`, `shellcheck -S style`, `shellcheck -S warning`, `shellcheck -f checkstyle`, `shfmt -d`, `shfmt -w`, `shfmt -i`, `shfmt -ci`, `shfmt -sr`, `shfmt -kp`. `bats`, `shunit2`, `shellspec`. Check Bash vs POSIX; no `eval`, `source` untrusted, word-splitting, globbing, `cd` failures, command injection, `rm -rf`, `sudo`, secrets.
- Zsh / Fish / Ksh / Nushell: use matching linters/formatters and strict settings; test target shell.

### PowerShell

- Core: `PSScriptAnalyzer`, `PSScriptAnalyzerSettings.psd1`, `Invoke-ScriptAnalyzer -EnableExit`, `Invoke-Formatter`, `PSScriptAnalyzer` strict rules + `PSScriptAnalyzer` custom rules, `Pester`, `InjectionHunter`, `PSReviewUnusedParameter`, `PSUseDeclaredVarsMoreThanAssignments`. `Set-StrictMode -Version Latest`, `$ErrorActionPreference='Stop'`, `$PSNativeCommandUseErrorActionPreference`, `$PSStyle`, `$PSDefaultParameterValues`. `PSScriptAnalyzer` `IncludeDefaultRules`, `Severity`, `Rules`, `ExcludeRules`, `IncludeRules`, `CustomRulePath`. `PSScriptAnalyzer` `PSAvoidUsingCmdletAliases`, `PSAvoidUsingInvokeExpression`, `PSAvoidUsingPlainTextForPassword`, `PSAvoidUsingWriteHost`, `PSUseApprovedVerbs`, `PSUseSingularNouns`, `PSUseOutputTypeCorrectly`, `PSAvoidGlobalVars`, `PSAvoidAssignmentToAutomaticVariable`, `PSUsePSCredentialType`, `PSAvoidUsingConvertToSecureStringWithPlainText`.
- Type checking / frameworks: `PSScriptAnalyzer`, `Pester`, `PowerShell` class checks, `PowerShell` 7+, `Windows PowerShell`, `Az`, `AWS.Tools`, `Microsoft.Graph`, `PSDesiredStateConfiguration`, `DSC`, `Pester`, `PSScriptAnalyzer`. `Import-Module`, `Get-Command`, `Get-Help`, `Get-Module`, `Update-Help`. Concurrency: `ForEach-Object -Parallel`, `Start-Job`, `Start-ThreadJob`, `Start-Process`, `ThrottleLimit`, `Runspace`, `RunspacePool`, `Synchronized`, `ConcurrentDictionary`, `Mutex`, `SemaphoreSlim`, `Wait-Job`, `Receive-Job`, `Stop-Job`, `Remove-Job`. Check `$using`, `Job`, `Runspace`, `Cancellation`, `Timeout`, `Stop-Job`. No `Invoke-Expression`, `iex`, `Add-Type`, `Reflection`, `Unblock-File`, `ExecutionPolicy Bypass`, `-Force`, secrets in transcript.

### SQL

- Core: `SQLFluff`, `SQLFluff` dialect matching database, `sqlfmt`, `SQLCheck`, `SQLLint`; `SQLFluff lint`, `SQLFluff fix`, `SQLFluff format`. Dialects: PostgreSQL, MySQL, MariaDB, SQLite, SQL Server, Oracle, BigQuery, Snowflake, DuckDB, ClickHouse, Trino, Presto, Athena, Spark SQL, Redshift.
- Enable all supported rules for layout, capitalization, references, conventions, structure, ambiguity, unnecessary code, typing; only exclude documented dialect conflicts. Check `NULL`, three-valued logic, `JOIN` fan-out, `GROUP BY`, `ORDER BY`, `DISTINCT`, `UNION`, `UNION ALL`, `EXISTS`, `IN`, `NOT IN`, type coercion, collation, time zones, numeric precision, transaction isolation, locking, `SELECT FOR UPDATE`, `ON CONFLICT`, `MERGE`, `RETURNING`, idempotency, reversible migrations. Query plans, indexes, `EXPLAIN`, `EXPLAIN ANALYZE`, N+1, pagination.
- Frameworks / migration tools: Ecto, ActiveRecord, Entity Framework Core, Django ORM, SQLAlchemy, Prisma, Drizzle, Sequelize, TypeORM, Knex, jOOQ, Exposed, MyBatis, Hibernate, Room, SQLDelight, GORM, sqlx, Flyway, Liquibase, Alembic, Sqitch. ORM schema diff; migration lock checks; `sqlc` generated code; query lint. No interpolated SQL; parameterized queries only.

### Zig

- Core: `zig fmt`, `zig fmt --check`, `zig build`, `zig build test`, `zig test`, `zig run`, `zig cc`, `zig c++`; `zls`, `zlint`, `ZigLint`, `ziglint`, `Alea`, `Doctest`. Enable safety checks in `Debug` / `ReleaseSafe`; `-freference-trace`, `-fno-strip`, `-fno-omit-frame-pointer`, `-fsanitize-c`, `-fsanitize-thread`, sanitizers when supported. `std.debug`, `std.testing`, `std.heap`, `std.mem`, `std.ArrayList`, `std.BoundedArray`, `std.Thread`, `std.atomic`, `std.Mutex`, `std.Condition`, `std.Semaphore`, `std.Channel`. Check allocator correctness, `defer`, `errdefer`, `try`, `catch`, `unreachable`, `undefined`, `optional`, `error union`, `comptime`, `inline`, `packed`, `extern`, `align`, `slice`, `sentinel`, `sentinel-terminated`, integer overflow, `@setRuntimeSafety`, `@intCast`, `@ptrCast`, `@alignCast`, `@bitCast`, `@truncate`, `@enumFromInt`, `@intFromEnum`, `@ptrFromInt`, `@intFromPtr`, `@cImport`, `@cInclude`, `@cDefine`.
- `std.Thread`, `std.Thread.spawn`, `std.Thread.join`, `std.Thread.detach`, `std.Thread.Condition`, `std.Thread.ResetEvent`, `std.Thread.WaitGroup`, `std.atomic.Value`, `std.atomic.Ordering`, `std.atomic.fence`, `@atomicLoad`, `@atomicStore`, `@atomicRmw`, `@cmpxchgWeak`, `@cmpxchgStrong`, `@fence`. Verify cancellation, shared state, memory ordering, `Send`, `Sync`, worker pools, backpressure, `std.Io` async when supported. Frameworks: Ziggy, Capy, Zap, Mach, TigerBeetle, libxev, zig-network, web server, Gamedev, WASM. No `unreachable`, `undefined`, `@ptrCast`, `@intCast`, `@cImport`, `@panic`, or silent `catch` without scoped rationale.

### R

- Core: `lintr`, `styler`, `formatR`, `pkgcheck`, `goodpractice`, `R CMD check`, `R CMD check --as-cran`, `testthat`, `roxygen2`, `pkgdown`, `knitr`, `R Markdown`, `Quarto`. Enable broad `lintr` rules; check `NA`, `NaN`, `Inf`, `NULL`, `NaN`, truthiness, `T`/`F`, `1:length`, `seq_along`, `seq_len`, `sapply`, `vapply`, `apply`, type checks, vectorization, `data.table`, `dplyr`, `tidyverse`, `arrow`, `duckdb`, `DBI`, `dbplyr`. `R CMD check`, `R CMD build`, `R CMD INSTALL`, `Rscript`, `renv`, `pak`, `pkgload`, `devtools`.
- Concurrency: `future`, `furrr`, `parallel`, `snow`, `Rmpi`, `callr`, `mirai`, `async`, `promises`, `later`, `Rcpp`, `cpp11`, `RcppParallel`, `RcppThread`, `RcppArmadillo`. Check copy-on-write, memory, `gc`, `plan`, `multisession`, `multicore`, `cluster`, `fork`, `RNG`, `set.seed`, `.Random.seed`, cluster cleanup, `Rcpp` safety, BLAS threading. Frameworks: Shiny, Quarto, R Markdown, plumber, Bioconductor, Tidyverse. Security checks; no `eval`, `system`, `system2`, `shell`, `source`, `read.csv` unchecked, injection, secrets.

### Julia

- Core: `JuliaFormatter`, `JuliaLint`, `StaticLint`, `Aqua`, `JET`, `ExplicitImports`, `Pkg`, `Revise`, `Pluto`, `Documenter`, `Profile`, `BenchmarkTools`. `Pkg.test`, `Pkg.instantiate`, `Pkg.precompile`, `Pkg.audit`, `Pkg.compat`. Julia `--check-bounds=yes`, `--depwarn=error`, `--warn-overwrite=yes`, `--project`, `--startup-file=no`. `@test`, `@testset`, `@test_throws`, `@test_logs`, `@inferred`, `@code_warntype`, `@code_typed`, `@time`, `@allocated`, `@benchmark`, `@profile`.
- Type checking / concurrency: check `Any`, `Missing`, `Nothing`, `Some`, `Vector`, `Matrix`, `Array`, `SubArray`, `StaticArrays`, `struct`, `mutable struct`, `abstract type`, `where`, `::`. `Threads`, `@threads`, `@spawn`, `@async`, `@sync`, `@everywhere`, `@distributed`, `Distributed`, `SharedArray`, `RemoteChannel`, `Channel`, `ReentrantLock`, `SpinLock`, `Semaphore`, `Condition`, `Atomic`, `Threads.Atomic`, `@atomic`, `lock`, `unlock`, `fetch`, `wait`, `yield`, `cancel`, `threadpool`. Check data races, capture, exception propagation, ordering, backpressure, GC roots, `finalizer`, RNG, BLAS threading. Frameworks: Flux, Lux, Knet, Symbolics, ModelingToolkit, DifferentialEquations, JuMP, Optimization, HTTP, Genie, PackageCompiler, `CUDA`, `AMDGPU`, `Metal`, `KernelAbstractions`, `GPU`.

## Web, infrastructure, data, and other frameworks

- Frontend builds: Vite, Webpack, Rollup, esbuild, Parcel, Turborepo, Nx, Bazel, Bun, Deno, pnpm, npm, Yarn. Add `eslint`, `stylelint`, `prettier`, `knip`, `cspell`, `vitest`, `jest`, `playwright`, `cypress`, `storybook`, `lighthouse`, `axe`. Browser / Node / Edge runtimes; TypeScript DOM types; framework checks.
- Frontend frameworks: React, Vue, Svelte, Solid, Qwik, Astro, Next.js, Nuxt, Remix, Gatsby, Eleventy, Hugo, Jekyll, Docusaurus, VitePress, Angular. Add template linting, accessibility, i18n, SSR/hydration, routing, schema, SEO, image, font, bundle-size checks.
- Backend JS/TS frameworks: Express, Fastify, Koa, Hono, NestJS, Adonis, Feathers, tRPC, GraphQL, Apollo, Relay, Prisma, Drizzle, Sequelize, TypeORM, Knex, Socket.IO, Fastify, Mercurius, BullMQ, Temporal, Restate. Add request validation, auth, rate limiting, logging, tracing, contract tests, OpenAPI, security, database, queue checks.
- Data science: Python Jupyter, pandas, NumPy, SciPy, scikit-learn, PyTorch, TensorFlow, JAX, Keras, Lightning, FastAI, XGBoost, LightGBM, CatBoost, Polars, Dask, Ray, Spark. Add `ruff`, strict mypy, `mypy-pandas`, `pandas-stubs`, `numpy`, `pytest`, `hypothesis`, `Great Expectations`, `Deepchecks`, `TensorBoard`, `W&B`, `MLflow`, `ONNX`, `mypy`, reproducibility, numeric, schema, model, data-drift checks. R checks above.
- Infrastructure: Dockerfile `hadolint`, `trivy`, `dockle`, `grype`, `syft`, `checkov`; Kubernetes `kube-linter`, `kubeconform`, `kubeval`, `kubectl`, `helm`, `kustomize`, `checkov`, `kics`, `polaris`, `kube-score`, `kubeaudit`, `stern`, `k9s`. K8s checks. Terraform / OpenTofu `tflint`, `tfsec`, `trivy`, `checkov`, `kics`, `terraform fmt`, `terraform validate`, `terraform test`, `terraform plan`, `terragrunt`, `infracost`, `driftctl`. CloudFormation / CDK `cfn-lint`, `cfn-nag`, `Checkov`, `taskcat`, `cdk-nag`, `cdk synth`, `cdk test`. Ansible `ansible-lint`, `yamllint`, `molecule`, `ansible-playbook --check`, `ansible-test`. Nomad `nomad fmt`, `nomad validate`, `nomad plan`. Pulumi `pulumi preview`, `pulumi test`, `tsc`, `ruff`, etc.
- Markup / serialization: Markdown `markdownlint-cli2`, `markdownlint`, `Prettier`, `Vale`, `cspell`; YAML `yamllint`, `Prettier`, `Spectral`, `check-jsonschema`, `kubeconform`; JSON `jsonlint`, `check-jsonschema`, `Prettier`, `jq`, `ajv`; XML `xmllint`, `xmlstarlet`, `XSD`, `Schematron`; Protobuf `buf lint`, `buf format`, `buf breaking`, `protoc`; GraphQL `@graphql-eslint/eslint-plugin`, `graphql-schema-linter`, `graphql-inspector`, `Prettier`; OpenAPI `spectral`, `redocly`, `swagger-cli`, `openapi-generator`.
- Shell scripts embedded in other tools, SQL embedded in apps, generated code, notebooks, templates: run appropriate language checks plus embedded checks; generated files excluded from hand-editing but verify generator output is current.
- Mobile / desktop: React Native, Expo, Flutter, MAUI, Qt, Electron, Tauri, Wails, SwiftUI, UIKit, Compose, Xamarin, WPF, WinUI. Add platform checks, accessibility, i18n, signing, permissions, secrets, sandbox, entitlements, packaging, update, store checks.
- ML / AI: PyTorch, TensorFlow, JAX, ONNX, LangChain, LlamaIndex, LangGraph, transformers. Add prompt/response schema checks, token budget checks, model version pinning, evaluation, tracing, secrets scanning, dependency scanning.
- Fallback for any unlisted language/framework: choose linter + formatter + type checker + security checker + test runner officially recommended by the ecosystem; enable all strict flags; add `.editorconfig`; create strict CI check; document exceptions. If no linter exists, create custom checks for formatting, forbidden patterns, static invariants, docs, security; run tests + sanitizers + fuzzing when available; note limitation.

## Common restrictive-linter configuration filenames

`.editorconfig`, `.ruff.toml`, `ruff.toml`, `pyproject.toml`, `mypy.ini`, `pyrightconfig.json`, `.flake8`, `setup.cfg`, `.pre-commit-config.yaml`, `eslint.config.js`, `eslint.config.mjs`, `eslint.config.cjs`, `eslint.config.ts`, `.eslintrc`, `.eslintrc.json`, `.prettierrc`, `prettier.config.js`, `tsconfig.json`, `jsconfig.json`, `.stylelintrc`, `.htmlvalidate.json`, `clippy.toml`, `rustfmt.toml`, `Cargo.toml`, `deny.toml`, `.golangci.yml`, `.golangci.yaml`, `staticcheck.conf`, `.clang-format`, `.clang-tidy`, `.cppcheck`, `CMakeLists.txt`, `meson.build`, `.editorconfig`, `.globalconfig`, `Directory.Build.props`, `Directory.Build.targets`, `Directory.Packages.props`, `StyleCop.json`, `checkstyle.xml`, `pmd-ruleset.xml`, `spotbugs-exclude.xml`, `suppressions.xml`, `detekt.yml`, `.editorconfig`, `ktlint`, `.scalafmt.conf`, `.scalafix.conf`, `wartremover`, `phpstan.neon`, `phpstan.neon.dist`, `psalm.xml`, `.php-cs-fixer.php`, `.php-cs-fixer.dist.php`, `pint.json`, `phpcs.xml`, `.rubocop.yml`, `.rubocop_todo.yml`, `sorbet/config`, `sorbet/rbi`, `Steepfile`, `RBS`, `.swiftlint.yml`, `.swift-format`, `.swiftformat`, `analysis_options.yaml`, `dart_test.yaml`, `.sqlfluff`, `.sqlfluffignore`, `tox.ini`, `noxfile.py`, `Ruff`, `Credo`, `.formatter.exs`, `.credo.exs`, `.dialyzer`, `dialyzer`, `.ocamlformat`, `dune`, `.fantomas`, `FSharpLint.json`, `luacheckrc`, `.luacheckrc`, `stylua.toml`, `selene.toml`, `PSScriptAnalyzerSettings.psd1`, `.markdownlint.json`, `.yamllint.yml`, `.tflint.hcl`, `.golangci`, `buf.yaml`, `buf.gen.yaml`. Match actual tool documentation.

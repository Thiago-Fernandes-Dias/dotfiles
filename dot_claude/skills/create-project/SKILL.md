---
name: create-project
description: Scaffold new software projects with restrictive, ecosystem-appropriate linting, formatting, type checks, a complete per-language .editorconfig, and initial architecture documentation. Use when creating, scaffolding, initializing, or bootstrapping a new project in any language or framework.
---

# Create Project

## Workflow

1. Inspect repository instructions, existing files, language and framework versions, package manager, test framework, CI, and target platforms.
2. Choose ecosystem-appropriate tooling from [REFERENCE.md](REFERENCE.md); check current official docs (Context7 when available) before writing version-specific configuration. Check which tools are installed; install project-local development dependencies rather than global tools when the ecosystem supports it.
3. Use official project scaffolding when available; preserve framework conventions and create only the minimal structure needed.
4. Always create or update root `.editorconfig`. Start from the common template in [REFERENCE.md](REFERENCE.md), add sections for every language in the project, and align settings with the formatter. Never overwrite an existing `.editorconfig` blindly.
5. Always create or update restrictive lint configuration for every language and framework. Enable the broadest supported correctness, style, security, complexity, import, formatting, type, and framework checks. Require zero warnings (`max-warnings=0`, `--deny-warnings`, `TreatWarningsAsErrors`, or ecosystem equivalent).
   - Disable rules only with minimal scope and a short written rationale; no blanket disabling or weakening checks to obtain a green build.
   - Exclude only generated, vendored, dependency, build, and cache outputs.
   - If an existing config is stricter, keep it; merge requirements instead of replacing it.
   - Do not invent config keys; verify current tool documentation.
6. Add `lint`, `format`, `check`, `typecheck`, and `test` scripts or equivalent Make/CI targets where the ecosystem supports them. `check` runs formatting verification, lint, type checks, tests, and relevant security checks. Keep auto-fix separate from read-only CI checks.
7. Use `maintain-architecture` to create `ARCHITECTURE.md`; if that skill is unavailable, create it from its template and keep it accurate. Link it from `README.md` when appropriate.
8. Run formatter, linter, type checker, tests, and build. Fix findings; report any check not run or any retained exception explicitly. Confirm `.editorconfig`, linter config, and `ARCHITECTURE.md` exist.

## Minimum output

```text
.editorconfig
<restrictive-linter-configuration-for-each-language-and-framework>
ARCHITECTURE.md
README.md                    # link added when appropriate
<package-or-build-configuration> # scripts/targets added when appropriate
```

Match actual filenames to ecosystem conventions; see [REFERENCE.md](REFERENCE.md).

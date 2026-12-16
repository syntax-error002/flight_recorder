# Contributing to `flight_blackbox` (`flight_recorder`)

Thank you for your interest in contributing to **flight_blackbox** (`https://github.com/syntax-error002/flight_recorder`)! Whether you are fixing a bug, improving documentation, adding tests, or participating through **Elite Coders Winter of Code (`woc-2027`)**, this guide walks you through setting up your environment and submitting a pull request.

---

## 1. Prerequisites

Make sure you have the following installed locally:

- **Git** (`>= 2.x`)
- **Flutter SDK** (`>= 3.10.0`, includes the Dart SDK `>= 3.0.0 <4.0.0` — see `pubspec.yaml`)

Verify your toolchain:

```bash
git --version
flutter --version
dart --version
```

---

## 2. Local Setup

1. **Fork** the repository on GitHub (`syntax-error002/flight_recorder`), then clone your fork:

   ```bash
   git clone https://github.com/<your-username>/flight_recorder.git
   cd flight_recorder
   ```

2. **Add the upstream remote** so you can stay up to date with `main`:

   ```bash
   git remote add upstream https://github.com/syntax-error002/flight_recorder.git
   git fetch upstream
   ```

3. **Install dependencies**:

   ```bash
   flutter pub get
   ```

4. **Verify static analysis and tests pass** before making any changes:

   ```bash
   dart analyze
   flutter test
   ```

5. *(Optional)* **Set up and run the example app**:

   ```bash
   cd example
   flutter pub get
   flutter test
   # To launch the demo app on an available device/emulator:
   flutter run
   ```

6. *(Optional)* **Try the Synthesizer CLI** from the repository root:

   ```bash
   dart run flight_blackbox:synthesize --help
   ```

---

## 3. Project Structure

```text
flight_recorder/
├── bin/
│   └── synthesize.dart          # Pure-Dart CLI (`dart run flight_blackbox:synthesize`)
├── example/                     # Flutter demo app showcasing FlightRecorder & FlightRecorderOverlay
├── lib/
│   ├── flight_blackbox.dart     # Main Flutter library entrypoint
│   ├── flight_blackbox_core.dart# Pure-Dart core entrypoint (no dart:ui dependency)
│   └── src/
│       ├── core/                # Ring buffer, event models, redaction, crypto, semantic resolver
│       ├── interceptors/        # Pointer, navigation, HTTP, WebSocket, IME, platform channel, error
│       ├── recorder/            # FlightRecorder controller, FlightConfig, FlightBlackbox entrypoint
│       ├── serializer/          # Encrypted .eflightlog serializer
│       ├── synthesis/           # testWidgets & DI harness code generators
│       ├── testing/             # FlightReplayServer & pointer replay helpers
│       └── ui/                  # FlightRecorderOverlay diagnostic widget
└── test/                        # Unit, integration, and E2E synthesizer tests
```

> **Note:** `lib/flight_blackbox_core.dart` and `bin/synthesize.dart` must remain pure Dart (no `package:flutter/...` or `dart:ui` imports) so the CLI can run in headless CI environments without Flutter GUI bindings.

---

## 4. Finding & Claiming Issues (`woc-2027`)

- Look for open issues tagged with **`woc-2027`** (and **`good first issue`** for starter tasks): [open `woc-2027` issues](https://github.com/syntax-error002/flight_recorder/issues?q=is%3Aissue+is%3Aopen+label%3Awoc-2027).
- Comment on the issue to ask for assignment before starting work so multiple contributors do not duplicate effort.
- If you want to propose a new bug fix or enhancement, open an issue first to align with the maintainers on scope.

### Assignment rules

- **Wait to be assigned.** An issue is yours once a maintainer assigns it to you on GitHub. Asking in a comment is not the same as being assigned.
- **First come, first served.** When several people ask for the same issue, the earliest request is considered first.
- **One starter issue at a time.** Hold at most one assigned `good first issue` at a time, so every participant gets a chance. Once your PR is merged, ask for the next one.
- **PRs for unassigned issues** may be closed or put on hold if the issue is assigned to someone else.
- **Stay active.** If an assigned issue has no PR or progress update for **7 days**, it may be unassigned and offered to the next person. Comment on the issue if you need more time or help.
- **CI approval for first-time contributors.** GitHub asks a maintainer to approve workflow runs on a first-time contributor's PR, so your checks may show *"waiting for approval"* until a maintainer approves them. This is expected.

---

## 5. Development Workflow

1. **Create a feature branch** from the latest `main`:

   ```bash
   git checkout main
   git pull upstream main
   git checkout -b fix/short-descriptive-name
   ```

   Suggested branch prefixes: `feat/`, `fix/`, `docs/`, `test/`, `chore/`.

2. **Make your changes** and add/update tests in `test/` covering new behavior or bug fixes.

3. **Format, analyze, and test** before committing:

   ```bash
   dart format lib test bin
   dart analyze
   flutter test
   ```

   If your change touches public APIs used by `example/`, also run:

   ```bash
   cd example && flutter pub get && dart analyze && flutter test
   ```

4. **Commit using [Conventional Commits](https://www.conventionalcommits.org/)** (as used in `CHANGELOG.md`):

   - `feat(redaction): add phone number redact rule`
   - `fix(synthesizer): handle empty route stack`
   - `docs: clarify CLI flags in README`
   - `test(ring-buffer): cover capacity=1 wraparound`

5. **Push and open a Pull Request** against `main`:

   ```bash
   git push -u origin fix/short-descriptive-name
   ```

---

## 6. Pull Request Checklist

Before requesting a review from maintainers/mentors, confirm:

- [ ] Your PR links the related issue (e.g., `Closes #12`).
- [ ] Changes are focused and scoped to a single issue.
- [ ] `dart analyze` reports zero issues.
- [ ] `flutter test` passes with all existing and new tests.
- [ ] `dart format` has been run on modified Dart files.
- [ ] Pure-Dart files under `bin/` and `lib/flight_blackbox_core.dart` do not import `flutter` or `dart:ui`.
- [ ] Documentation (`README.md` / docstrings) is updated if user-facing behavior changed.

---

## 7. Code of Conduct

Everyone taking part in this project is expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md). Be respectful and patient with other contributors and reviewers.

---

## 8. License

By contributing to this repository, you agree that your contributions will be licensed under the **BSD 3-Clause License** (see [LICENSE](LICENSE)).

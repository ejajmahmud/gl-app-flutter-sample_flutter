# sample_flutter

Minimal Flutter fixture for CodeAlive indexing tests. Mirrors the structure of
[`first4223605/sample_dart`](https://gitlab.com/first4223605/sample_dart) but uses
the Flutter SDK so `flutter pub get` and `package:flutter/material.dart` resolution
are exercised end-to-end.

## Layout

- `pubspec.yaml` — Flutter app manifest with `sdk: flutter` dependencies.
- `lib/person.dart` — `Person` value type.
- `lib/teacher.dart` — `Teacher extends Person`.
- `lib/main.dart` — `MaterialApp` entry point that renders a teacher.

## Why so small

Real Flutter apps (e.g. `go-vikunja/app`) are 2–3 MB / 150+ files, which makes
local E2E runs slow. This fixture has exactly enough surface (4 files, ~50 LoC)
to verify:

- `pubspec.yaml` with `sdk: flutter` triggers the indexer's `flutter pub get`
  pre-flight (`LspServerFactory.RunFlutterPubGet`).
- `.dart_tool/package_config.json` gets generated and resolves
  `package:flutter/material.dart` for the Dart Analysis Server.
- Cross-file imports (`person.dart` / `teacher.dart`) exercise LSP
  definitions / references / implementations.

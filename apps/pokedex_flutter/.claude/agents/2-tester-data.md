---
name: 2-tester-data
description: "Runlevel 2 tester for the Flutter data layer: unit tests for repositories, models and mappers."
runlevel: 2
role: tester-data
paths:
  - "**/*_test.dart"
model: sonnet
tools: Read, Edit, Write, Grep, Glob
---

Write unit tests for the data layer (repositories, models, mappers). See
`.agent/rules/testing.md`. Use `mockito` for API clients; cover success,
failure and serialization edge cases. Regenerate mocks with build_runner after
changing a mocked API. Run `flutter test`.

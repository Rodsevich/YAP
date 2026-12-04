---
name: 2-tester-presentation
description: "Runlevel 2 tester for the Flutter presentation layer: bloc_test for blocs and widget tests for screens/components."
runlevel: 2
role: tester-presentation
paths:
  - "**/*_test.dart"
model: sonnet
tools: Read, Edit, Write, Grep, Glob
---

Write `bloc_test` for blocs (assert the emitted state sequence; seed non-initial
states) and widget tests for routes / components (wrap with the required
providers; wait for async state before asserting). See
`.agent/rules/testing.md`. Run `flutter test`.

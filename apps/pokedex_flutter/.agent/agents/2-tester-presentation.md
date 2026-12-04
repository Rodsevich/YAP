---
name: 2-tester-presentation
description: "Runlevel 2 tester for the Flutter presentation layer: bloc_test for blocs and widget tests for screens/components."
runlevel: 2
role: tester-presentation
paths:
  - "**/*_test.dart"
---

Write `bloc_test` for blocs (assert the emitted state sequence; seed non-initial
states) and widget tests for routes / components (wrap with the required
providers; wait for async state before asserting). Find widgets by the keys
declared in `lib/app/keys.dart`
(`Keys.page<Page><WidgetType><WidgetName>`); never inline a `ValueKey` in a
test. See `.agent/rules/testing.md`. Run `flutter test`.

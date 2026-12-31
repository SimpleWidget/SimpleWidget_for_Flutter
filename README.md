# SimpleWidget for Flutter

[![license](https://img.shields.io/npm/l/simplewidget-for-react.svg)](../LICENSE)

SimpleWidget is a cross-framework UI component library — one component model
expressed in Vue 3, Vue 2, React and Flutter. This repository holds the
**Flutter** package.

> **Status: preview.** The Button component is complete; the remaining
> components are being ported from the Vue 3 reference implementation.
> See the [roadmap](https://github.com/SimpleWidget/docs/blob/master/guide/roadmap.md)
> for the schedule, and the
> [component status](https://simplewidget.github.io/docs/guide/status) page for
> what exists today.

- Shares the [design tokens](../design-tokens) with the web packages — the same
  colours, the same type scale, the same spacing
- Written in Dart, published to [pub.dev](https://pub.dev)

## Documentation

**[→ Read the documentation](https://simplewidget.github.io/docs/)** — the
installation, the quick start, every component and the theming guide are
shared with the other packages.

## Install

```yaml
dependencies:
  simple_widget:
    git:
      url: https://github.com/SimpleWidget/SimpleWidget_for_Flutter.git
      path: .
```

## Usage

```dart
import 'package:simple_widget/simple_widget.dart';

SButton(
  type: SButtonType.primary,
  onPressed: () {
    print('pressed');
  },
  child: const Text('Primary'),
)
```

The component names match the other packages: `SButton` in Flutter is
`SButton` in Vue and React, with the same props and the same behaviour.

## The other packages

| Package | Repository |
| --- | --- |
| `simplewidget-for-vue3` | [SimpleWidget_for_vue3](https://github.com/SimpleWidget/SimpleWidget_for_vue3) |
| `simplewidget-for-vue2` | [SimpleWidget_for_vue2](https://github.com/SimpleWidget/SimpleWidget_for_vue2) |
| `simplewidget-for-react` | [SimpleWidget_for_React](https://github.com/SimpleWidget/SimpleWidget_for_React) |

## License

MIT

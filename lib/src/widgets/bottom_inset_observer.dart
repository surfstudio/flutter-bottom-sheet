import 'dart:ui' show FlutterView;

import 'package:flutter/widgets.dart';

/// Callback invoked when the bottom view inset changes.
typedef BottomInsetChangeListener = void Function(
  BottomInsetChanges change,
);

/// Observes bottom view inset changes, typically caused by
/// the software keyboard.
class BottomInsetObserver with WidgetsBindingObserver {
  BottomInsetObserver(FlutterView view)
      : _view = view,
        _currentInset = view.viewInsets.bottom / view.devicePixelRatio {
    WidgetsBinding.instance.addObserver(this);
  }

  final FlutterView _view;
  final _changeListeners = <BottomInsetChangeListener>[];

  double _currentInset;

  @override
  void didChangeMetrics() {
    final newInset = _view.viewInsets.bottom / _view.devicePixelRatio;
    final delta = newInset - _currentInset;

    if (delta == 0) return;

    _currentInset = newInset;

    final change = BottomInsetChanges(
      currentInset: newInset,
      delta: delta,
    );

    for (final listener in List.of(_changeListeners)) {
      listener(change);
    }
  }

  void addListener(BottomInsetChangeListener listener) {
    _changeListeners.add(listener);

    if (_currentInset > 0) {
      listener(
        BottomInsetChanges(
          currentInset: _currentInset,
          delta: 0,
        ),
      );
    }
  }

  void removeListener(BottomInsetChangeListener listener) {
    _changeListeners.remove(listener);
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _changeListeners.clear();
  }
}

/// Represents a change in the bottom view inset.
class BottomInsetChanges {
  const BottomInsetChanges({
    required this.delta,
    required this.currentInset,
  });

  final double delta;
  final double currentInset;
}

import 'dart:ui' show FlutterView;

import 'package:bottom_sheet/src/widgets/bottom_inset_observer.dart';
import 'package:material_ui/material_ui.dart';

/// Widget that calls [handler] when viewInsets.bottom changes.
class ChangeInsetsDetector extends StatefulWidget {
  final Widget child;
  final BottomInsetChangeListener? handler;

  const ChangeInsetsDetector({
    required this.child,
    super.key,
    this.handler,
  });

  @override
  State<ChangeInsetsDetector> createState() => _ChangeInsetsDetectorState();
}

class _ChangeInsetsDetectorState extends State<ChangeInsetsDetector> {
  BottomInsetObserver? _insetObserver;
  FlutterView? _view;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final view = View.of(context);

    if (_view == view) return;

    _insetObserver?.dispose();
    _view = view;

    _insetObserver = BottomInsetObserver(view)
      ..addListener(_insetChangeHandler);
  }

  void _insetChangeHandler(BottomInsetChanges change) {
    widget.handler?.call(change);
  }

  @override
  void dispose() {
    _insetObserver?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

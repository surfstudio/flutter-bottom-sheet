import 'package:bottom_sheet/src/widgets/bottom_inset_observer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BottomInsetObserver insetObserver;

  void setUpObserver(WidgetTester tester) {
    tester.view.viewInsets = FakeViewPadding.zero;

    insetObserver = BottomInsetObserver(tester.view);

    addTearDown(() {
      insetObserver.dispose();
      tester.view.resetViewInsets();
    });
  }

  testWidgets(
    'When the bottom padding changes, change listener must be called',
    (tester) async {
      setUpObserver(tester);

      final pixelRatio = tester.view.devicePixelRatio;

      late BottomInsetChanges currentChange;

      void onChange(BottomInsetChanges change) {
        currentChange = change;
      }

      insetObserver.addListener(onChange);

      tester.view.viewInsets = const FakeViewPadding(bottom: 25);

      expect(currentChange.currentInset, moreOrLessEquals(25 / pixelRatio));
      expect(currentChange.delta, moreOrLessEquals(25 / pixelRatio));

      tester.view.viewInsets = const FakeViewPadding(bottom: 35);

      expect(currentChange.currentInset, moreOrLessEquals(35 / pixelRatio));
      expect(currentChange.delta, moreOrLessEquals(10 / pixelRatio));

      insetObserver.removeListener(onChange);

      tester.view.viewInsets = const FakeViewPadding(bottom: 45);

      expect(currentChange.currentInset, moreOrLessEquals(35 / pixelRatio));
      expect(currentChange.delta, moreOrLessEquals(10 / pixelRatio));
    },
  );

  testWidgets(
    'Change listener calls when inset > 0',
    (tester) async {
      setUpObserver(tester);

      BottomInsetChanges? currentChange;

      void onChange(BottomInsetChanges change) {
        currentChange = change;
      }

      tester.view.viewInsets = const FakeViewPadding(bottom: 25);

      insetObserver.addListener(onChange);

      expect(currentChange, isNotNull);
      expect(
        currentChange!.currentInset,
        moreOrLessEquals(25 / tester.view.devicePixelRatio),
      );
      expect(currentChange!.delta, 0);
    },
  );

  testWidgets(
    'If dispose BottomInsetObserver change listener should not be called',
    (tester) async {
      setUpObserver(tester);

      var isChange = false;

      void onChange(BottomInsetChanges _) {
        isChange = true;
      }

      insetObserver
        ..addListener(onChange)
        ..dispose();

      tester.view.viewInsets = const FakeViewPadding(bottom: 25);

      expect(isChange, false);
    },
  );
}

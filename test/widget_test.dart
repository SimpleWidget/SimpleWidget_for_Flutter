import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_widget/simple_widget.dart';

void main() {
  group('SButton', () {
    testWidgets('renders its child', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SButton(child: Text('Press me')),
          ),
        ),
      );

      expect(find.text('Press me'), findsOneWidget);
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var pressed = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SButton(
              onPressed: () => pressed++,
              child: const Text('Press me'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Press me'));
      expect(pressed, 1);
    });

    testWidgets('does not call onPressed when disabled', (tester) async {
      var pressed = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SButton(
              disabled: true,
              onPressed: () => pressed++,
              child: const Text('Press me'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Press me'));
      expect(pressed, 0);
    });

    testWidgets('applies the text colour of its type', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SButton(
              type: SButtonType.primary,
              child: Text('Press me'),
            ),
          ),
        ),
      );

      final text = tester.widget<Text>(find.text('Press me'));
      // The button sets the colour through the ambient text style, so the
      // label itself carries no colour of its own.
      expect(text.style, isNull);
      final context = tester.element(find.text('Press me'));
      expect(
        DefaultTextStyle.of(context).style.color,
        SimpleWidgetTokens.textPrimary,
      );
    });

    testWidgets('scales its height with its size', (tester) async {
      Future<double> heightOf(SButtonSize size) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SButton(size: size, child: const Text('Press me')),
            ),
          ),
        );
        return tester.getSize(find.byType(SButton)).height;
      }

      final large = await heightOf(SButtonSize.large);
      final middle = await heightOf(SButtonSize.middle);
      final small = await heightOf(SButtonSize.small);
      final mini = await heightOf(SButtonSize.mini);

      expect(large, greaterThan(middle));
      expect(middle, greaterThan(small));
      expect(small, greaterThan(mini));
    });
  });
}

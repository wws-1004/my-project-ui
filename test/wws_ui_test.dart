import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wws_ui/wws_ui.dart';

void main() {
  testWidgets(
    'widgets work with MaterialApp alone and block duplicate submits',
    (tester) async {
      var submits = 0;
      Widget app(bool busy) => MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: SurfaceCard(
            child: AppButton(
              label: '保存',
              busy: busy,
              onPressed: () => submits++,
            ),
          ),
        ),
      );

      await tester.pumpWidget(app(false));
      final button = find.byType(FilledButton);
      expect(tester.getSize(button).height, AppMetrics.buttonHeight);
      await tester.tap(button);
      expect(submits, 1);

      await tester.pumpWidget(app(true));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(button);
      expect(submits, 1);
    },
  );

  testWidgets('search delegates editing and clearing to the host', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var query = '';
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: CompactSearchField(
            controller: controller,
            hint: '搜索',
            onChanged: (value) => query = value,
            onClear: controller.clear,
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Canton');
    expect(query, 'Canton');
    await tester.tap(find.byTooltip('清空搜索'));
    expect(controller.text, isEmpty);
  });

  test('unknown project themes fall back to the light default', () {
    expect(
      ProjectPalette.background('other'),
      ProjectPalette.background('default'),
    );
    expect(ProjectPalette.isDark('other'), isFalse);
    expect(ProjectPalette.isDark('underArmour'), isTrue);
  });
}

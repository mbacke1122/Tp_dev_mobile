import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_dev_mobile/pages/page_parametre.dart';

void main() {
  testWidgets('drawer opens and notification item closes without a popup',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PageParametre()),
    );

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Gmail'), findsOneWidget);
    expect(find.text('Toutes les boîtes'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('99+'), findsNothing);
    expect(find.textContaining('nouv'), findsNothing);
    expect(find.text('1'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Paramètres'),
      ),
      findsOneWidget,
    );
    expect(find.byType(AlertDialog), findsNothing);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Gmail'), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('drawer contains the lower navigation items',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PageParametre()),
    );

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();

    expect(find.text('Gérer les abonnements'), findsOneWidget);
    expect(find.text('Applications Google'), findsOneWidget);
    expect(find.text('Agenda'), findsOneWidget);
    expect(find.text('Contacts'), findsOneWidget);
    expect(find.text('155'), findsNothing);
    expect(find.text('46'), findsNothing);
    expect(find.text('Nouveau'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Paramètres'),
      ),
      findsOneWidget,
    );
  });
}

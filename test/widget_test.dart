import 'package:flutter_test/flutter_test.dart';

import 'package:mini_catalog_app/main.dart';

void main() {
  testWidgets('Ana sayfa basligi gorunur', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogApp());

    expect(find.textContaining('Teknoloji Aksesuar'), findsOneWidget);
  });
}

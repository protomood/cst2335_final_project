// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:cst2335_final_project/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlightBookingApp());

    // Verify dashboard title is present.
    expect(find.text('CST2335 Dashboard'), findsOneWidget);
    expect(find.text('Customers\n(Mahmoud Abou Salem)'), findsOneWidget);
    expect(find.text('Airplanes\n(Michael Muliro)'), findsOneWidget);
    expect(find.text('Reservations\n(Avin Malik)'), findsOneWidget);
    expect(find.text('Flights\n(Nissen Sandigu)'), findsOneWidget);
  });
}

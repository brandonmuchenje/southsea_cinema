import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/views/basket_screen.dart';
import 'package:southsea_cinema/views/menu_screen.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';
import 'package:southsea_cinema/widgets/movie_card.dart';

void main() {
  setUp(() {
    rootBundle.clear();
  });

  testWidgets('MenuScreen shows movie cards and basket button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();

    expect(find.byType(MenuScreen), findsOneWidget);
    expect(find.byType(MovieCard), findsWidgets);
    expect(find.byType(BasketButton), findsOneWidget);
  });

  testWidgets('Scrolling the menu reaches the last movie',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Sharknado'), 150);
    await tester.pumpAndSettle();

    expect(find.text('Sharknado'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tapping basket button navigates to BasketScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BasketButton));
    await tester.pumpAndSettle();

    expect(find.byType(BasketScreen), findsOneWidget);
    expect(find.text('Your basket is empty'), findsOneWidget);
  });
}

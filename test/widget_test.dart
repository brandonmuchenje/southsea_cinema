import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/views/menu_screen.dart';
import 'package:southsea_cinema/views/movie_listing.dart';
import 'package:southsea_cinema/widgets/movie_card.dart';

void main() {
  setUp(() {
    rootBundle.clear();
  });

  group('MovieCard widget tests', () {
    testWidgets('displays movie title and description',
        (WidgetTester tester) async {
      const movie = Movie(
        id: 'm1',
        name: 'Haunted Heists 2026',
        description: 'A scary movie about robbing a haunted house',
        ageRating: 'PG',
        price: 10.99,
        imagePath: 'assets/images/OIP.jpg',
        screeningTime: 'Thursday 22 Oct 2026 18:00',
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MovieCard(movie: movie),
          ),
        ),
      );

      expect(find.text('Haunted Heists 2026'), findsOneWidget);
      expect(find.text('A scary movie about robbing a haunted house'),
          findsOneWidget);
    });

    testWidgets('displays price and screening time',
        (WidgetTester tester) async {
      const movie = Movie(
        id: 'm1',
        name: 'Haunted Heists 2026',
        description: 'A scary movie about robbing a haunted house',
        ageRating: 'PG',
        price: 10.99,
        imagePath: 'assets/images/OIP.jpg',
        screeningTime: 'Thursday 22 Oct 2026 18:00',
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MovieCard(movie: movie),
          ),
        ),
      );

      expect(find.text('£10.99 • Thursday 22 Oct 2026 18:00'), findsOneWidget);
      expect(find.text('BOOK NOW'), findsOneWidget);
    });
  });

  group('App smoke tests', () {
    testWidgets('App displays MenuScreen as home', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      expect(find.byType(MenuScreen), findsOneWidget);
      expect(find.text('Southsea Cinema'), findsOneWidget);
    });

    testWidgets('Displays movie cards with names and prices',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      expect(find.text('Haunted Heists 2026'), findsOneWidget);
      expect(find.text('White Chicks'), findsOneWidget);
      expect(find.text('£10.99 • Thursday 22 Oct 2026 18:00'), findsOneWidget);
      expect(find.text('£10.99 • Friday 23 Oct 2026 20:00'), findsOneWidget);
      expect(find.text('BOOK NOW'), findsWidgets);
    });

    testWidgets(
        'Tapping BOOK NOW navigates to MovieListing with selected movie',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('BOOK NOW').first);
      await tester.pumpAndSettle();

      expect(find.byType(MovieListing), findsOneWidget);
      expect(find.text('Haunted Heists 2026'), findsOneWidget);
      expect(find.text('Thursday 22 Oct 2026 18:00'), findsOneWidget);
    });

    testWidgets('MovieListing asks for a ticket when none are selected',
        (WidgetTester tester) async {
      const movie = Movie(
        id: 'test',
        name: 'Test Movie',
        description: 'Test description',
        ageRating: 'PG',
        price: 5.0,
        imagePath: 'assets/images/OIP.jpg',
        screeningTime: 'Monday 1 Jan 2026 12:00',
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: MovieListing(movie: movie),
        ),
      );

      await tester.tap(find.text('Add to Basket'));
      await tester.pump();

      expect(find.text('Please select at least 1 ticket'), findsOneWidget);
    });
  });
}

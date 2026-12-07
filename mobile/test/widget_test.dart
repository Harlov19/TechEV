import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:techev/app/app.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/usecase/usecase.dart';
import 'package:techev/features/events/data/datasources/event_local_datasource.dart';
import 'package:techev/features/events/data/repositories/event_repository_impl.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';
import 'package:techev/features/events/domain/repositories/event_repository.dart';
import 'package:techev/features/events/domain/usecases/get_events.dart';

void main() {
  test('GetEvents use case filters by category and city cleanly', () async {
    const repository = EventRepositoryImpl(SeedEventLocalDataSource());
    const getEvents = GetEvents(repository);

    final result = await getEvents(
      const EventFilterQuery(
        category: EventCategory.aiMl,
        cityFilter: 'All Ethiopia',
      ),
    );

    expect(result, isA<Success<List<TechEvent>>>());
    final items = (result as Success<List<TechEvent>>).data;
    expect(items.length, 1);
    expect(items.first.title, 'Practical LLM Engineering Workshop');
  });

  testWidgets('Discover screen filters, navigates to detail, and syncs Saved tab',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TechEvApp());
    await tester.pumpAndSettle();

    expect(find.text('Addis Ababa'), findsOneWidget);
    expect(find.text('Addis AI Builders Hackathon 2026'), findsOneWidget);

    // Filter by AI / ML
    await tester.tap(find.text('AI / ML'));
    await tester.pumpAndSettle();

    expect(find.text('Practical LLM Engineering Workshop'), findsOneWidget);
    expect(find.text('Addis AI Builders Hackathon 2026'), findsNothing);

    // Open Event Detail
    await tester.tap(find.text('Practical LLM Engineering Workshop'));
    await tester.pumpAndSettle();

    expect(find.text('Original Announcement'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);

    // Save from detail screen
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsAtLeastNWidgets(1));

    // Return and verify Saved tab
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Saved Events'), findsOneWidget);
    expect(find.text('Practical LLM Engineering Workshop'), findsOneWidget);
  });

  testWidgets('Theme toggle switches between Light and Dark semantic palettes',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TechEvApp());
    await tester.pumpAndSettle();

    final initialCtx = tester.element(find.text('Upcoming Tech Events'));
    expect(initialCtx.isDark, isFalse);

    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pumpAndSettle();

    final darkCtx = tester.element(find.text('Upcoming Tech Events'));
    expect(darkCtx.isDark, isTrue);
  });

  testWidgets('Design System Gallery renders core primitives',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TechEvApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.palette_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Design System Gallery'), findsOneWidget);
    expect(find.text('Typography Scale'), findsOneWidget);
    expect(find.text('Semantic Pills'), findsOneWidget);
  });
}

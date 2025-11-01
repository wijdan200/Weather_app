// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_weather/main.dart';
import 'package:flutter_weather/features/data/repository/WeatherRepositoryImpl.dart';
import 'package:flutter_weather/features/data/datasource/weather_remote.dart';

void main() {
  testWidgets('Weather app shows fetch button initially', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    final repository = WeatherRepositoryImpl(WeatherRemoteDataSource());
    await tester.pumpWidget(MyApp(repository: repository));

    // Verify that the fetch weather button is displayed.
    expect(find.text('Fetch Weather'), findsOneWidget);
    expect(find.text('Weather App'), findsOneWidget);
  });

  testWidgets('Weather app button is tappable', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    final repository = WeatherRepositoryImpl(WeatherRemoteDataSource());
    await tester.pumpWidget(MyApp(repository: repository));

    // Verify that the fetch weather button is displayed.
    expect(find.text('Fetch Weather'), findsOneWidget);

    // Tap the fetch weather button.
    await tester.tap(find.text('Fetch Weather'));
    await tester.pump();

    // After tapping, we should see loading indicator (for a moment)
    // Note: In a real test, you'd want to mock the repository
    // to avoid making actual network calls
  });
}

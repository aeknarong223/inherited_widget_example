import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inherited_widget_example/services/my_provider.dart';
import 'package:inherited_widget_example/services/shared_object.dart';
import 'package:inherited_widget_example/widgets/my_consumer.dart';

void main() {
  group('MyConsumer', () {
    testWidgets('should display initial counter value as 0', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(body: MyConsumer()),
          ),
        ),
      );

      // Assert
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('should display "Add" button', (WidgetTester tester) async {
      // Arrange
      final sharedObject = SharedObject();

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(body: MyConsumer()),
          ),
        ),
      );

      // Assert
      expect(find.text('Add'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('should increment counter when Add button is tapped', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(body: MyConsumer()),
          ),
        ),
      );

      // Act
      await tester.tap(find.text('Add'));
      await tester.pump();

      // Assert
      expect(find.text('0'), findsNothing);
      expect(find.text('1'), findsOneWidget);
      expect(sharedObject.counter, 1);
    });

    testWidgets('should increment counter multiple times', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(body: MyConsumer()),
          ),
        ),
      );

      // Act - Tap 3 times
      await tester.tap(find.text('Add'));
      await tester.pump();

      await tester.tap(find.text('Add'));
      await tester.pump();

      await tester.tap(find.text('Add'));
      await tester.pump();

      // Assert
      expect(find.text('3'), findsOneWidget);
      expect(sharedObject.counter, 3);
    });

    testWidgets('should display custom initial counter value', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();
      sharedObject.updateCounter(10);

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(body: MyConsumer()),
          ),
        ),
      );

      // Assert
      expect(find.text('10'), findsOneWidget);

      // Act - Increment once
      await tester.tap(find.text('Add'));
      await tester.pump();

      // Assert
      expect(find.text('11'), findsOneWidget);
    });
  });
}

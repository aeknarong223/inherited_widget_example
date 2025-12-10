import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inherited_widget_example/services/my_provider.dart';
import 'package:inherited_widget_example/services/shared_object.dart';

void main() {
  group('MyProvider', () {
    testWidgets('should provide SharedObject to descendant widgets', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();
      SharedObject? retrievedObject;

      await tester.pumpWidget(
        MyProvider(
          sharedObject: sharedObject,
          child: Builder(
            builder: (context) {
              retrievedObject = MyProvider.of(context);
              return Container();
            },
          ),
        ),
      );

      // Assert
      expect(retrievedObject, equals(sharedObject));
    });

    testWidgets('should return the same SharedObject instance', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();
      sharedObject.updateCounter(42);

      await tester.pumpWidget(
        MyProvider(
          sharedObject: sharedObject,
          child: Builder(
            builder: (context) {
              final retrieved = MyProvider.of(context);
              expect(retrieved.counter, 42);
              return Container();
            },
          ),
        ),
      );
    });

    testWidgets('should make SharedObject accessible deep in widget tree', (
      WidgetTester tester,
    ) async {
      // Arrange
      final sharedObject = SharedObject();
      sharedObject.updateCounter(100);
      SharedObject? deeplyNestedObject;

      await tester.pumpWidget(
        MaterialApp(
          home: MyProvider(
            sharedObject: sharedObject,
            child: Scaffold(
              body: Column(
                children: [
                  Row(
                    children: [
                      Builder(
                        builder: (context) {
                          deeplyNestedObject = MyProvider.of(context);
                          return Container();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Assert
      expect(deeplyNestedObject, equals(sharedObject));
      expect(deeplyNestedObject?.counter, 100);
    });

    test('updateShouldNotify should return false', () {
      // Arrange
      final sharedObject1 = SharedObject();
      final sharedObject2 = SharedObject();

      final provider1 = MyProvider(
        sharedObject: sharedObject1,
        child: Container(),
      );

      final provider2 = MyProvider(
        sharedObject: sharedObject2,
        child: Container(),
      );

      // Act
      final shouldNotify = provider1.updateShouldNotify(provider2);

      // Assert
      expect(shouldNotify, false);
    });
  });
}

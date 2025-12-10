import 'package:flutter_test/flutter_test.dart';
import 'package:inherited_widget_example/services/shared_object.dart';

void main() {
  group('SharedObject', () {
    test('should initialize counter with 0', () {
      // Arrange & Act
      final sharedObject = SharedObject();

      // Assert
      expect(sharedObject.counter, 0);
    });

    test('should update counter value correctly', () {
      // Arrange
      final sharedObject = SharedObject();

      // Act
      sharedObject.updateCounter(5);

      // Assert
      expect(sharedObject.counter, 5);
    });

    test('should handle multiple sequential updates', () {
      // Arrange
      final sharedObject = SharedObject();

      // Act & Assert
      sharedObject.updateCounter(10);
      expect(sharedObject.counter, 10);

      sharedObject.updateCounter(20);
      expect(sharedObject.counter, 20);

      sharedObject.updateCounter(0);
      expect(sharedObject.counter, 0);
    });

    test('should handle negative counter values', () {
      // Arrange
      final sharedObject = SharedObject();

      // Act
      sharedObject.updateCounter(-5);

      // Assert
      expect(sharedObject.counter, -5);
    });
  });
}

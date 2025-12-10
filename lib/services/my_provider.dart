import 'package:flutter/material.dart';
import 'package:inherited_widget_example/services/shared_object.dart';

class MyProvider extends InheritedWidget {
  final SharedObject sharedObject;

  MyProvider({required this.sharedObject, required super.child});

  @override
  bool updateShouldNotify(covariant MyProvider oldWidget) {
    return false;
  }

  static SharedObject of(BuildContext context) {
    MyProvider provider = context
        .dependOnInheritedWidgetOfExactType<MyProvider>()!;
    return provider.sharedObject;
  }
}

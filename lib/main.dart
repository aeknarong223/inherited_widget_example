import 'package:flutter/material.dart';
import './services/my_provider.dart';
import './services/shared_object.dart';
import './widgets/my_consumer.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return MyProvider(
      sharedObject: SharedObject(), 
      child: MaterialApp(
        title: 'Passing data',
        home: Scaffold(body: MyConsumer()),
      )
    );
  }
}
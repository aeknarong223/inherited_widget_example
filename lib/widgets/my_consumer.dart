import 'package:flutter/material.dart';
import '../services/my_provider.dart';
import '../services/shared_object.dart';

class MyConsumer extends StatefulWidget {
  @override
  State<MyConsumer> createState() => _MyConsumerState();
}

class _MyConsumerState extends State<MyConsumer> {
  @override
  Widget build(BuildContext context) {
    SharedObject sharedObject = MyProvider.of(context);
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(sharedObject.counter.toString(), style: TextStyle(fontSize: 30),),
          ElevatedButton(onPressed: () {
            setState(() {
              sharedObject.updateCounter(sharedObject.counter + 1);
            });
          }, 
          child: Text("Add"))
        ],
      ),
    );
  }
}
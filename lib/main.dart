import 'package:flutter/material.dart';
import 'package:spin_the_wheel/widget/wheel_list.dart';
import 'widget/wheel_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: Text("Spin the Wheel", style: TextStyle(color: Colors.white),), 
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
        ),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.6,
                child: WheelWidget(),
              ),

              Padding(
                padding: EdgeInsets.only(top: 10),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.3,
                  child: WheelList()
                ),
              ),
            ],
          ),
        )));
  }
}


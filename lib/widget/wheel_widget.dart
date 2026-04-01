import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'dart:async';

import 'package:spin_the_wheel/data/notifiers.dart';

class WheelWidget extends StatefulWidget {
  const WheelWidget({super.key});

  @override
  State<WheelWidget> createState() => _WheelWidgetState();
}

class _WheelWidgetState extends State<WheelWidget> {
  StreamController<int> selected = StreamController<int>();

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

  String result = "";

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selected.add(Fortune.randomInt(0, wheelOptionsList.value.length));
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: 500,
            child: ValueListenableBuilder(
              valueListenable: wheelOptionsList,
              builder: (context, value, child) {
                return FortuneWheel(
                  selected: selected.stream,
                  animateFirst: false,
                  onAnimationEnd: () => showResult(),
                  onFocusItemChanged: (itemIdx) {
                    result = wheelOptionsList.value[itemIdx];
                  },
                  items: value
                      .map((item) => FortuneItem(child: Text(item)))
                      .toList(),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                selected.add(
                  Fortune.randomInt(0, wheelOptionsList.value.length),
                );
              });
            },
            child: Text("Click to spin!"),
          ),
        ],
      ),
    );
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text("Randomizer Result"),
              content: Text(result),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Ok"),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Try again"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

/* FortuneWheel(
                // Stream for selected index
                selected: selected.stream,
                animateFirst: false,

                items: [
                  for (var it in _ideas)
                    FortuneItem(child: Text(it)), // Wheel items
                ],
              ), */

import 'package:flutter/material.dart';
import 'package:spin_the_wheel/data/notifiers.dart';

class WheelList extends StatefulWidget {
  const WheelList({super.key});

  @override
  State<WheelList> createState() => _WheelListState();
}

class _WheelListState extends State<WheelList> {
  TextEditingController newItemsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Items"),
        TextField(
          controller: newItemsController,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Type an item...",
          ),
          onEditingComplete: () {
            addItemToWheel(newItemsController.text);
          },
        ),
        FilledButton(
          onPressed: () {
            addItemToWheel(newItemsController.text);
          },
          child: Text("+ Add"),
        ),

        Divider(thickness: 1),

        // Added Items List!
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Added Items"),
            TextButton(onPressed: () {
              List<String> newList = ["Option 1", "Option 2"];
              wheelOptionsList.value = newList;
            }, child: Text("Clear all"))
          ],
        ),
        
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          child: SingleChildScrollView(
            child: ValueListenableBuilder(
              valueListenable: wheelOptionsList,
              builder: (context, value, child) {
                return Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: value
                        .map(
                          (item) => Chip(
                            label: Text(item),
                            onDeleted: () {
                              removeItemFromWheel(item);
                            },
                          ),
                        )
                        .toList(),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  void addItemToWheel(String newItem) {
    // Add the new item and replace the ValueNotifier (needed to trigger ValueListenableBuilder)
    List<String> newList = List.from(wheelOptionsList.value);
    newList.add(newItem);
    wheelOptionsList.value = newList;

    // clear textbox
    newItemsController.text = "";
  }

  void removeItemFromWheel(String item) {
    // check if list has at least 2 values if deletion happens (WheelFortune needs 2 items to work)
    if (wheelOptionsList.value.length <= 2) {
      showDialog(context: context, barrierDismissible: true, builder: (context) {
        return AlertDialog(
          title: Text("You can't delete this!"),
          content: Text("The wheel needs at least 2 items! Please add more items before deleting any."),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text("Ok... :("))
          ],
        );
      },);
    } else {
      List<String> newList = List.from(wheelOptionsList.value);
      newList.remove(item);
      wheelOptionsList.value = newList;
    }

  }
}

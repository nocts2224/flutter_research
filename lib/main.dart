import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('ListCycle')),
        body: ListCycle(),
      ),
    );
  }
}

// Enum for different modification options
enum ModifyOption { doubleValue, squareValue, addTen }

class ListCycle extends StatefulWidget {
  @override
  _ListCycleState createState() => _ListCycleState();
}

class _ListCycleState extends State<ListCycle> {
  // List to store user-added items
  List<int> items = [1, 2, 3, 4, 5];
  // Text controller for input field
  final TextEditingController _controller = TextEditingController();
  // Current modification function
  ModifyOption modifyOption = ModifyOption.doubleValue;

  // Mapping of ModifyOption to actual functions
  int Function(int) get modifyItem {
    switch (modifyOption) {
      case ModifyOption.squareValue:
        return (item) => item * item;
      case ModifyOption.addTen:
        return (item) => item + 10;
      case ModifyOption.doubleValue:
      default:
        return (item) => item * 2;
    }
  }

  // Method to update the list by adding a new item
  void _addItem() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        items.add(int.tryParse(_controller.text) ?? 0);
        _controller.clear(); // Clear input after adding
      });
    }
  }

  // Method to update the modification function based on user's choice
  void _changeModificationFunction(ModifyOption newOption) {
    setState(() {
      modifyOption = newOption;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Modified list by applying the selected modification function
    List<int> modifiedItems = items.map((item) => modifyItem(item)).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          // Input field and add button
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter a number',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: _addItem,
                tooltip: 'Add Item',
              ),
            ],
          ),
          SizedBox(height: 20),
          // Dropdown to choose the modification function
          DropdownButton<ModifyOption>(
            value: modifyOption,
            items: [
              DropdownMenuItem(
                value: ModifyOption.doubleValue,
                child: Text('Double the Number'),
              ),
              DropdownMenuItem(
                value: ModifyOption.squareValue,
                child: Text('Square the Number'),
              ),
              DropdownMenuItem(
                value: ModifyOption.addTen,
                child: Text('Add 10'),
              ),
            ],
            onChanged: (newOption) {
              if (newOption != null) {
                _changeModificationFunction(newOption);
              }
            },
          ),
          SizedBox(height: 20),
          // Displaying the modified list
          Text(
            'Modified List:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          // Displaying the list with modified items
          ...modifiedItems.map((item) => ListTile(title: Text('Item: $item'))),
        ],
      ),
    );
  }
}

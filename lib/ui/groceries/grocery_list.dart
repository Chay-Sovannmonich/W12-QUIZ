import 'package:flutter/material.dart';
import '/models/grocery.dart';
import '../../data/mock_grocery_repository.dart';
import 'grocery_form.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  final List<Grocery> _groceryItems = [...dummyGroceryItems];

  void onCreate(BuildContext context) async {
    // TODO-4 - Navigate to the form screen using the Navigator push 
    final result = await Navigator.of(context).push<Grocery>(
      MaterialPageRoute(builder: (context) => const NewItem()),
    );  
    if(result == null) {
      return;
    }  
    setState(() {
      _groceryItems.add(result);
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (_groceryItems.isNotEmpty) {
      content = ListView.builder(
        itemCount: _groceryItems.length,
        itemBuilder: (ctx, index) => GroceryTile(grocery: _groceryItems[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(
            onPressed: () => onCreate(context),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: content,
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 15,
        height: 15,
        decoration: BoxDecoration(
          color: grocery.category.color,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      title: Text(
        grocery.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onBackground,
        ),
      ),
      subtitle: Text(
        grocery.category.label,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.7),
        ),
      ),
      trailing: Text(
        '${grocery.quantity}x',
        style: TextStyle(
          fontSize: 10,
        ),
      ),
    );
  }
}
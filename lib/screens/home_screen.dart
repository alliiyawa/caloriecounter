import 'package:flutter/material.dart';
import 'add_food_screen.dart';
import 'package:caloriecounter/screens/models/food_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<FoodItem> _foods = [];
  int get totalCalories {
    int sum = 0;
    for (final food in _foods) {
      sum += food.calories;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Счетчик калорий')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Всего: $totalCalories ккал',
              style: const TextStyle(fontSize: 20),
            ),
          ),
          Expanded(
            child: Center(
              child: _foods.isEmpty
                  ? const Center(
                      child: Text(
                        'Список продуктов пока пуст',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _foods.length,
                      itemBuilder: (context, index) {
                        final food = _foods[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: ListTile(
                            leading: Image.file(
                              food.image,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            title: Text(food.name),
                            subtitle: Text('${food.calories} ккал'),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddFoodScreen()),
          );
          if (result != null && result is FoodItem) {
            setState(() {
              _foods.add(result);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

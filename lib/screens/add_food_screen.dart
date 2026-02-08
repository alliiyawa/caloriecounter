import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import 'package:caloriecounter/screens/models/food_item.dart';

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<StatefulWidget> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  File? _image;
  String? _name;
  int? _calories;
  bool _loading = false;

  Future<void> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: source);
    if (file != null) {
      setState(() => _image = File(file.path));
    }
  }

  Future<Map<String, dynamic>> recognizeFood(File image) async {
    await Future.delayed(const Duration(seconds: 1));
    final foods = ['Яблоко', 'Банан', 'Шоколад', 'Молоко', 'Хлеб', 'Салат'];
    final calories = Random().nextInt(1000);

    return {
      'name': foods[Random().nextInt(foods.length)],
      'calories': calories,
    };
  }

  Future<void> _recognize() async {
    if (_image == null) return;

    setState(() {
      _loading = true;
    });

    final result = await recognizeFood(_image!);

    setState(() {
      _name = result['name'];
      _calories = result['calories'];
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добавить продукт')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _pick(ImageSource.camera),
                  child: const Text('Камера'),
                ),
                ElevatedButton(
                  onPressed: () => _pick(ImageSource.gallery),
                  child: const Text('Галерея'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_image != null) Image.file(_image!, height: 150),
            if (_image != null) ...[
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _recognize,
                child: const Text('Распознать продукт'),
              ),
            ],
            if (_name != null && _calories != null) ...[
              const SizedBox(height: 10),
              Text(
                'Продукт: $_name\nКалории: $_calories ккал',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
            ],
            if (_name != null && _calories != null) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_image != null) {
                        final food = FoodItem(
                          name: _name!,
                          calories: _calories!,
                          image: _image!,
                        );
                        Navigator.pop(context, food);
                      }
                    },
                    child: const Text('Добавить'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Отмена'),
                  ),
                ],
              ),
            ],
            if (_loading)
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: CircularProgressIndicator(),
              ),
          ],
        ),
      ),
    );
  }
}

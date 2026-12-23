import 'package:flutter/material.dart';

class AiChefPage extends StatefulWidget {
  const AiChefPage({super.key});

  @override
  State<AiChefPage> createState() => _AiChefPageState();
}

class _AiChefPageState extends State<AiChefPage> {
  List<String> products = [
    "Яйца",
    "Курица",
    "Сыр",
    "Помидоры",
    "Макароны",
    "Молоко",
    "Картофель",
    "Лук",
  ];
  Set<String> selectedProducts = {};

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Что есть в холодильнике?",
            style: TextStyle(
              fontSize: 18,
              color: const Color.fromARGB(255, 24, 96, 73),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var product in products)
                FilterChip(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  selectedColor: Color(0xFF4A943E),
                  backgroundColor: const Color(0xFFFCFBF7),
                  label: Text(product),
                  checkmarkColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selectedProducts.contains(product)
                        ? Colors.white
                        : Colors.black,
                  ),
                  selected: selectedProducts.contains(product),
                  onSelected: (bool isSelected) {
                    setState(() {
                      if (isSelected) {
                        selectedProducts.add(product);
                      } else {
                        selectedProducts.remove(product);
                      }
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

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
  String? generatedRecipe;

  final TextEditingController controller = TextEditingController();

  void _addCustomProduct() {
    String customProduct = controller.text.trim();
    if (customProduct.isNotEmpty) {
      setState(() {
        if (!products.contains(customProduct)) {
          products.add(customProduct);
        }
        selectedProducts.add(customProduct);
        controller.clear();
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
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
                    onDeleted: () {
                      setState(() {
                        products.remove(product);
                        selectedProducts.remove(product);
                      });
                    },
                    deleteIconColor: selectedProducts.contains(product)
                        ? Colors.white
                        : Colors.black,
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
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted: (_) => _addCustomProduct(),
                    decoration: InputDecoration(
                      hintText: "Введите тег",
                      hintStyle: TextStyle(color: Colors.grey.shade500),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFFCFBF7),
                      prefixIcon: Icon(Icons.edit_outlined),
                      suffixIcon: IconButton(
                        onPressed: _addCustomProduct,
                        icon: Icon(Icons.add),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFFD98327),
                          width: 1.5,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: TextButton(
                onPressed: selectedProducts.isEmpty
                    ? null
                    : () {
                        setState(() {
                          generatedRecipe = selectedProducts.join(', ');
                        });
                      },
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 217, 131, 39),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade400,
                ),
                child: Text("Придумать рецепт (${selectedProducts.length})"),
              ),
            ),
            const SizedBox(height: 16),
            if (generatedRecipe != null)
              Container(
                padding: EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFFCFBF7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(generatedRecipe!),
              ),
          ],
        ),
      ),
    );
  }
}

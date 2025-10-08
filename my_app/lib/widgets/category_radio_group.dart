import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatefulWidget {
  final ValueChanged<String?> onCategoryChanged;
  final String? initialCategory;

  const CategoryRadioGroup({
    super.key,
    required this.onCategoryChanged,
    this.initialCategory,
  });

  @override
  State<CategoryRadioGroup> createState() => _CategoryRadioGroupState();
}

class _CategoryRadioGroupState extends State<CategoryRadioGroup> {
  String? _selectedCategory;
  final List<String> categories = ['Electronics', 'Furniture', 'Clothing'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        ...categories.map((category) {
          return RadioListTile<String>(
            title: Text(category),
            value: category,
            groupValue: _selectedCategory,
            onChanged: (String? value) {
              setState(() {
                _selectedCategory = value;
                widget.onCategoryChanged(value);
              });
            },
          );
        }).toList(),
      ],
    );
  }
}
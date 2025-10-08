import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart'; 
import '../widgets/category_radio_group.dart';
import '../widgets/result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _serialNumberController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  String? _selectedCategory;

  @override
  void dispose() {
    _productNameController.dispose();
    _serialNumberController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  // --- Validation Functions ---

  String? _validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }
    return null;
  }

  String? _validateSerialNumber(String? value) {
    if (_validateRequired(value) != null) return _validateRequired(value);
    final num = int.tryParse(value!);
    if (num == null || num <= 0) {
      return 'Please enter a positive whole number serial number.';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    if (_validateRequired(value) != null) return _validateRequired(value);
    final num = double.tryParse(value!);
    if (num == null || num <= 0) {
      return 'Please enter a positive price.';
    }
    return null;
  }

  // --- Submission Logic ---

  void _submitForm() {
    final isFormFieldsValid = _formKey.currentState!.validate();
    final isCategorySelected = _selectedCategory != null;

    if (isFormFieldsValid && isCategorySelected) {
      // Gumawa ng Product Data object, i-convert ang text int/double
      final productData = ProductData.fromForm({
        'productName': _productNameController.text,
        'serialNumber': int.parse(_serialNumberController.text),
        'price': double.parse(_priceController.text),
        'category': _selectedCategory!,
      });

      // Summary dialog
      ResultDialog.show(
        context: context,
        title: 'Product Registration Summary',
        content: productData.toString(),
      );

      // I-reset ang form
      _formKey.currentState!.reset();
      _productNameController.clear();
      _serialNumberController.clear();
      _priceController.clear();
      setState(() {
        _selectedCategory = null;
      });
    } else if (!isCategorySelected) {
      // Kung walang category, magpapakita ng snackbar
       ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(content: Text('Please select a product category.')),
       );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration',
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        )
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Product Name
              CustomTextFormField(
                controller: _productNameController,
                labelText: 'Product Name',
                prefixIcon: Icons.shopping_bag,
                validator: _validateRequired,
              ),
              const SizedBox(height: 16.0),

              // Serial Number
              CustomTextFormField(
                controller: _serialNumberController,
                labelText: 'Serial Number',
                prefixIcon: Icons.qr_code,
                keyboardType: TextInputType.number,
                validator: _validateSerialNumber,
              ),
              const SizedBox(height: 16.0),

              // Price
              CustomTextFormField(
                controller: _priceController,
                labelText: 'Price (\₱)',
                prefixIcon: Icons.money,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: _validatePrice,
              ),
              const SizedBox(height: 16.0),

              // Category
              CategoryRadioGroup(
                initialCategory: _selectedCategory,
                onCategoryChanged: (category) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              ),
              const SizedBox(height: 24.0),

              // Submit Button
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 20),
                ),
                child: const Text('Enter', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
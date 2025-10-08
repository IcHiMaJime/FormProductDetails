import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart'; 
import '../widgets/result_dialog.dart'; 

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedGender = 'Male';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if(_formKey.currentState!.validate()) {
      final userData = UserData.fromController (
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        gender: _selectedGender,
      );
      
      ResultDialog.show(
        context: context, 
        title: 'User Registration Summary', 
        content: userData.toString(), // Gumagamit ng UserData.toString()
      );

      // I-reset ang form
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      setState(() {
        _selectedGender = 'Male';
      });
    }
  }

  // Validators
  String? _validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }
    return null;
  }
  
  String? _validateEmail(String? value) {
    if (_validateRequired(value) != null) return _validateRequired(value);
    if(!value!.contains('@')) {
      return 'Please enter a valid email address.';
    }
    return null;
  }
  
  String? _validatePhone(String? value) {
    if (_validateRequired(value) != null) return _validateRequired(value);
    if (!RegExp(r'^[0-9]+$').hasMatch(value!)) {
        return 'Phone number should only contain digits.';
    }
    return null;
  }


  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Registration Form',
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
            children: [
              CustomTextFormField(
                controller: _nameController,
                labelText: 'Full Name',
                prefixIcon: Icons.person,
                validator: _validateRequired,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _emailController,
                labelText: 'Email Address',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _phoneController,
                labelText: 'Phone Number',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: _validatePhone,
              ),
              const SizedBox(height: 16),
              GenderRadioGroup(
                  selectedGender: _selectedGender,
                  onChanged: (value){
                    setState(() {
                      _selectedGender = value!;
                    });
                  },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Submit',
                  style: TextStyle(fontSize: 16),
                )),
            ],
          ),
        ),
      ),
    );
  }
}
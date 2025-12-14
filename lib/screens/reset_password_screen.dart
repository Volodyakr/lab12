import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; // для jsonEncode
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();

  Future<void> _submitReset() async {
    final uri = Uri.parse('https://lab12.requestcatcher.com/reset');
    final headers = {'Content-Type': 'application/json'};
    final body = jsonEncode({'email': _loginController.text});

    try {
      final response = await http.post(uri, headers: headers, body: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Запит на скидання паролю надіслано')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Помилка: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Помилка надсилання запиту')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FlutterLogo(size: 100),
              CustomTextField(
                controller: _loginController,
                label: "Логін або Email",
                validator: Validators.email,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _submitReset();
                  }
                },
                child: Text("Скинути пароль"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Назад до авторизації"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _submitRegister() async {
    final uri = Uri.parse('https://lab12.requestcatcher.com/register');
    final body = {
      'username': _usernameController.text,
      'email': _loginController.text,
      'password': _passwordController.text,
    };
    await http.post(uri, body: body);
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
                controller: _usernameController,
                label: "Ім’я користувача",
                validator: Validators.requiredField,
              ),
              CustomTextField(
                controller: _loginController,
                label: "Логін (Email)",
                validator: Validators.email,
              ),
              CustomTextField(
                controller: _passwordController,
                label: "Пароль",
                validator: Validators.password,
                obscure: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _submitRegister();
                  }
                },
                child: Text("Зареєструватися"),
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
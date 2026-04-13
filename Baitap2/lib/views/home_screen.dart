import 'package:flutter/material.dart';
import '../models/user.dart';
import '../utils/validators.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Enter username',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.validateUsername,
              ),
              SizedBox(height: 20),
              CustomButton(
                title: 'Go to Profile',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final user = User(name: _controller.text.trim());

                    Navigator.pushNamed(
                      context,
                      '/profile',
                      arguments: user,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}